// F05.1: complete sample-clock APU, single time-shared DSP and shared
// envelope DDA. The pre-existing module name is retained for test compatibility.
// Each voice owns two independent envelopes, noise owns one.
module ahn8_apu_f050(
 input wire clk,rst,sample_tick,
 input wire [7:0] addr,wdata,input wire write_commit,
 output reg [7:0] rdata,
 output wire ready,initialized,
 output reg sample_valid,output reg signed [15:0] left,right
);
 localparam [5:0] CLEAR=0,IDLE=1,CMD0=2,CMD1=3,CMD2=4,CMD3=5,
  CMD_M=6,CMD_C=7,V_START=8,V_PARAM=9,
  ENV_R0=10,ENV_R1=11,ENV_R2=12,ENV_R3=13,ENV_R4=14,ENV_OP=15,
  ENV_MUL=16,ENV_WAIT=17,LEVEL_MUL=18,LEVEL_WAIT=19,OP_RESULT=20,ENV_ADV=21,
  DIV0=22,DIV1=23,DIV2=24,DIV3=25,DIV4=26,
  SAVE0=27,SAVE1=28,SAVE2=29,M_DEPTH=30,C_PHASE=31,
  V_GAIN=32,V_WAIT=33,PAN_L=34,PAN_L_WAIT=35,PAN_R=36,PAN_R_WAIT=37,
  RATIO=38,WRITE_M=39,WRITE_C=40,N_NEXT=41,MIX_L=42,MIX_L_WAIT=43,
  MIX_R=44,MIX_R_WAIT=45,FINISH=46,ENTRY=47,DECAY_ENTRY=48;
 localparam [2:0] OFF=0,ATTACK=1,DECAY=2,SUSTAIN=3,RELEASE=4;
 reg [5:0] state;
 reg [7:0] clear_index;
 reg [2:0] selector;
 reg [3:0] voice; // 8 = noise
 reg control;
 reg [7:0] master,mod_active,car_active,status;
 reg pending_tick,command_mode,operator_car;
 reg [3:0] command;
 reg [15:0] pitch_low;
 reg [2:0] param_index;
 reg algorithm;
 // F08.1.0: read static coefficients immediately before their DSP slot.
 // No parallel volume, pan, ratio, depth or operator level copies.
 // F09.6.0: phase values are reread from voice RAM, not mirrored.
 reg [23:0] increment;
 reg [9:0] carrier_index;
 // m holds modulator, noise, or post-volume sample (disjoint lifetimes).
 reg signed [15:0] m,c;
 reg signed [19:0] sum_l,sum_r;
 reg signed [15:0] mix_left;
 reg [7:0] noise_rate,noise_divider;
 reg [14:0] lfsr;
 wire noise=voice==8;
 wire [7:0] active=mod_active|car_active;
 wire voice_reg=addr>=8'h10&&addr<=8'h22&&addr!=8'h13;
 // Indices 25..30 in row zero were unused by the voice registers.
 // Noise rate remains a register for the same-edge divider restart test.
 wire noise_reg=(addr>=8'h31 && addr<=8'h36);
 wire [7:0] cpu_addr=noise_reg ? {5'b00011,addr[2:0]} : {selector,~addr[4],addr[3:0]};
 wire param_we=state==CLEAR || (write_commit&&(voice_reg||noise_reg)&&state==IDLE);
 reg [7:0] render_addr;
 wire [7:0] param_addr=state==CLEAR?clear_index:state==IDLE?cpu_addr:render_addr;
 function [7:0] default_param;
 input [4:0] i;
 begin case(i)
  6,26:default_param=128;7:default_param=16;
  9,12,14,17,29:default_param=255;
  default:default_param=0;
 endcase end
 endfunction
 wire [7:0] param_wr_data=state==CLEAR?default_param(clear_index[4:0]):addr==8'h14 ?{7'b0,wdata[0]}:wdata;
 (* ram_style="block" *) reg [7:0] parameters[0:255];
 reg [7:0] param_q;
 always @(posedge clk)begin
  if(param_we)parameters[param_addr]<=param_wr_data;
  else param_q<=parameters[param_addr];
 end
 always @* begin
  case(addr)
   0:rdata={7'b0,control};1:rdata=master;2:rdata={5'b0,selector};3:rdata=status;
   8'h30:rdata=noise_rate;
   default:rdata=(voice_reg||noise_reg) ? param_q : 8'hFF;
  endcase
 end
 // Single 32-bit port, 16 words per voice, three words per envelope.
 // W0 value, stage, quotient, error high bit; W1 remaining, duration/128;
 // W2 remainder, error low bits. Unused addresses reserved for future use.
 (* ram_style="block" *) reg [31:0] voice_ram[0:255];
 reg [31:0] voice_q;
 reg [7:0] state_addr;
 reg state_we;
 reg [31:0] state_data;
 always @(posedge clk)begin
  if(state_we)voice_ram[state_addr]<=state_data;
  else voice_q<=voice_ram[state_addr];
 end
 reg [2:0] env_stage;
 reg [15:0] env_value,env_rem;
 // Attack/release command time and reciprocal entry time share a latch.
 reg [7:0] env_q,env_decay,env_sustain,entry_time;
 reg [16:0] env_error,env_remaining;
 reg [9:0] env_units;
 wire [16:0] env_duration={env_units,7'b0};
 wire [15:0] prepared_amp=env_stage==OFF?16'b0:env_stage==SUSTAIN?{env_sustain,env_sustain}:env_value;
 // F09.7.3: envelope DDA uses the existing 24-bit phase/mix
 // adder during ENV_WAIT, LEVEL_MUL and ENV_ADV. The first two slots
 // are after the amplitude multiply and before envelope save. Only
 // the carry bit must survive between slots.
 wire env_advance=(env_stage!=OFF && env_stage!=SUSTAIN && env_remaining!=1);
 reg env_step_carry;
 wire [8:0] amp_step={1'b0,env_q}+{8'b0,env_step_carry};
 // F05.3.3: one envelope parameter selection network and direct state RAM offsets.
 reg [4:0] env_read_param;
 reg [1:0] env_word;
 always @* begin
  env_read_param=operator_car?5'd15:5'd10;
  env_word=0;
  case(state)
   ENV_R1:begin env_read_param=operator_car?5'd16:5'd11;env_word=1;end
   ENV_R2:begin env_read_param=operator_car?5'd17:5'd12;env_word=2;end
   ENV_R3:env_read_param=operator_car?5'd18:5'd13;
   SAVE1:env_word=1;
   SAVE2:env_word=2;
   default:begin end
  endcase
  if(noise)case(state)
   ENV_R0:env_read_param=27;
   ENV_R1:env_read_param=28;
   ENV_R2:env_read_param=29;
   ENV_R3:env_read_param=30;
   default:begin end
  endcase
 end
 wire [3:0] env_state_word={operator_car,~operator_car,env_word};
 wire [7:0] envelope_parameter=param_q;
 // Quarter-wave sine plus reciprocal table share a single initialized ROM.
 reg [9:0] sine_addr;
 reg rom_recip;
 reg [7:0] recip_addr;
 wire signed [15:0] sine_data;
 wire [15:0] recip_data;
 ahn8_audio_rom rom(.clk(clk),.sine_addr(sine_addr),.recip(rom_recip),.recip_addr(recip_addr),.sine_data(sine_data),.recip_data(recip_data));
 // Shared multiplier. Register product then quotient before subsequent DSP
 // input. This removes F05.0's 48 ns product -> divide -> DSP path.
 reg signed [17:0] mul_a;
 reg [15:0] mul_b;
 // F06.1.3: expand only gain coefficients. Raw FM depth and envelope
 // division products still use their original unscaled operands.
 // Parameter RAM is a synchronous one-cycle read. The master FSM
 // schedules every read one state before the consuming multiply.
 wire [7:0] level_gain=param_q;
 wire [7:0] pan_gain=param_q;
 wire [7:0] volume=param_q;
 wire [7:0] depth=param_q;
 wire [7:0] ratio=param_q;
 reg signed [32:0] product;
 reg [31:0] ratio_product;
 always @(posedge clk)if(state==RATIO)ratio_product<=increment*ratio;
 always @(posedge clk)product<=mul_a*$signed({1'b0,mul_b});
 // {g,g} = 257*g, and 65535 = 257*255. Both gain formats now use
 // the same signed divide. Write P = H*65535 + (H+L), H=floor(P/65536).
 // Gain inputs are bounded by 9*32767/8 after mixing and 32767 before.
 // For P >= 0, add one if H+L >= 65535. For P < 0, truncate toward
 // zero by adding one only when H+L > 0. Keep the existing pipeline cut.
 wire signed [16:0] gain_hi=product[32:16];
 // Unsigned low-word sum: positive H needs carry or all ones;
 // negative H needs carry and a nonzero low word.
 reg signed [16:0] gain_base;
 reg gain_inc;
 // F09.7.5: three independent sums packed in a 54-bit hard DSP ALU.
 // Lane 0: 16+16 -> 17 bits, no carry into lane 1.
 // Lane 1: 18+1 -> 19 bits (bit 35 is the overflow guard).
 // Lane 2: sign-extended 17+17, low 17 bits only.
 wire [53:0] dsp_gain_a={1'b0,m[15],m,1'b0,gain_base[16],gain_base,1'b0,gain_hi[15:0]};
 wire [53:0] dsp_gain_b={1'b0,c[15],c,18'b0,gain_inc,1'b0,product[15:0]};
 wire [53:0] dsp_gain_out;
 ahn8_apu_dsp_add54 gain_dsp(.a(dsp_gain_a),.b(dsp_gain_b),.y(dsp_gain_out));
 wire [16:0] fold=dsp_gain_out[16:0];
 always @(posedge clk)begin
  gain_base<=gain_hi;
  gain_inc<=product[32] ? (fold[16] && (|fold[15:0])) : (fold[16] || (&fold[15:0]));
 end
 wire signed [17:0] gain=dsp_gain_out[34:17];
 wire signed [16:0] additive_sum=dsp_gain_out[52:36];
 wire signed [16:0] additive_half=(additive_sum+(additive_sum<0?17'sd1:17'sd0))>>>1;
 wire signed [19:0] mix_source=state==MIX_L?sum_l:sum_r;
 reg [23:0] add_a,add_b;
 wire add_cin=(state==DIV3||state==DIV4||state==DIV1||
               state==LEVEL_MUL||(state==ENV_ADV&&env_stage!=ATTACK));
 // Low lane: (2*A+1)+(2*B+cin). Bits 24:1 give A+B+cin
 // modulo 2^24, bit 25 absorbs unsigned overflow.
 // Upper lane: signed mix rounding, low 20 bits, then arithmetic shift.
 wire [19:0] mix_bias=mix_source[19]?20'd7:20'd0;
 wire [53:0] dsp_phase_a={8'b0,mix_source,1'b0,add_a,1'b1};
 wire [53:0] dsp_phase_b={8'b0,mix_bias,1'b0,add_b,add_cin};
 wire [53:0] dsp_phase_out;
 ahn8_apu_dsp_add54 phase_dsp(.a(dsp_phase_a),.b(dsp_phase_b),.y(dsp_phase_out));
 wire [23:0] add_result=dsp_phase_out[24:1];
 wire signed [19:0] mix_rounded=dsp_phase_out[45:26];
 wire signed [19:0] mix_div=mix_rounded>>>3;
 // Subtraction uses complemented operand; carry-in is supplied below.
 always @* begin
  add_a=0;add_b=0;
  case(state)
   // F05.3.1: reuse the phase/mix adder in mutually exclusive envelope states.
   ENTRY:begin add_a={16'b0,entry_time};add_b={15'b0,entry_time,1'b0};end
   DIV1:begin add_a=0;add_b={7'h7f,~env_duration};end
   DIV3:begin add_a={8'b0,env_rem};add_b={8'hff,~product[15:0]};end
   // First accumulate the 18-bit biased error (bit 17 is the wrap test).
   ENV_WAIT:begin add_a={8'b0,env_rem};add_b={6'b0,1'b1,env_error};end
   // Correction is modulo 2^17: the discarded bit 17 cannot affect it.
   LEVEL_MUL:begin add_a={7'b0,env_error};add_b={7'h7f,~env_duration};end
   // Update amplitude modulo 2^16, including decrement carry-in.
   ENV_ADV:begin add_a={8'b0,env_value};
                 add_b=env_stage==ATTACK ? {15'b0,amp_step} : ~{15'b0,amp_step};end
   DIV4:begin add_a={8'b0,env_rem};add_b={8'hff,~env_duration[15:0]};end
   C_PHASE:begin add_a=voice_q[23:0];add_b=product[23:0]<<2;end
   WRITE_M:begin add_a=voice_q[23:0];add_b=ratio_product[27:4];end
   ENV_MUL:begin add_a=voice_q[23:0];add_b=increment;end
   PAN_R:begin add_a={{4{sum_l[19]}},sum_l};add_b={{6{gain[17]}},gain};end
   RATIO,N_NEXT:begin add_a={{4{sum_r[19]}},sum_r};add_b={{6{gain[17]}},gain};end
   default:begin end
  endcase
 end
 function signed [15:0] clip16;
 input signed [17:0] x;
 begin clip16=x>18'sd32767 ?16'sh7fff:x< -18'sd32768 ?16'sh8000:x[15:0];end
 endfunction
 // Commands accepted on an exact sample tick take priority. Render begins
 // after that accepted command; later transactions wait until render ends.
 assign ready=state==IDLE&&!pending_tick&&!rst;
 // APU initialization is an epoch flag, not a render-state decode.
 // Preserve the clear completion edge and immediate reset masking.
 reg init_done;
 assign initialized=init_done&&!rst;
 wire actual_note_on=command[1]&&!command[2]&&!command[3];
 wire command_gate=|command[3:1];
 // Entry setup uses a reciprocal estimate, then checks the exact remainder.
 // floor(2^24/N) has <1/256 error for a 16-bit numerator; q is exact
 // or one too small. Correction in DIV4 guarantees exact integer division.
 task entry;
 input [2:0] stage_next;
 input [15:0] value_next,delta;
 input [7:0] time_next;
 begin
  env_stage<=stage_next;env_value<=value_next;env_rem<=delta;
  env_error<=0;entry_time<=time_next;
  state<=ENTRY;
 end
 endtask
 task enter_decay;
 begin
  if(env_decay==0)begin env_stage<=SUSTAIN;env_value<={env_sustain,env_sustain};state<=SAVE0;end
  else entry(DECAY,16'hffff,{~env_sustain,~env_sustain},env_decay);
 end
 endtask
 always @* begin
  render_addr={voice[2:0],5'd0};
  state_addr={voice,4'd0};state_we=0;state_data=0;
  sine_addr=operator_car?carrier_index:voice_q[23:14];
  rom_recip=0;recip_addr=entry_time;
  mul_a=0;mul_b=0;
  case(state)
   CLEAR:begin state_we=1;state_addr=clear_index;end
   CMD0:render_addr={voice[2:0],5'd0};
   CMD1:render_addr={voice[2:0],5'd1};
   CMD2:render_addr={voice[2:0],5'd2};
   CMD3:begin state_addr={voice,4'd2};state_we=command[0];state_data={8'b0,(param_q[7]?24'h7fffff:{param_q,pitch_low})};end
   CMD_M:begin state_we=1;state_addr={voice,4'd0};end
   CMD_C:begin state_we=1;state_addr={voice,4'd1};end
   V_START:begin render_addr={voice[2:0],5'd4};state_addr={voice,4'd0};end
   V_PARAM:state_addr={voice,(param_index==0 ? 4'd1 : 4'd2)};
   ENV_WAIT:render_addr={voice[2:0],noise ? 5'd25 : (operator_car ? 5'd14 : 5'd9)};
   V_WAIT,PAN_L_WAIT:render_addr={voice[2:0],noise ? 5'd26 : 5'd6};
   PAN_R_WAIT:render_addr={voice[2:0],5'd7};
   ENV_R0,ENV_R1,ENV_R2:begin state_addr={voice,env_state_word};render_addr={voice[2:0],env_read_param};end
   ENV_R3:render_addr={voice[2:0],env_read_param};
   // M_DEPTH reads carrier phase for C_PHASE. ENV_OP rereads it for
   // the carrier ENV_MUL write; carrier_index is already latched.
   ENV_OP:if(operator_car && !command_mode)state_addr={voice,4'd1};
   ENV_MUL:begin if(operator_car && !noise)begin state_we=1;state_addr={voice,4'd1};state_data={8'b0,add_result};end mul_a=noise?(lfsr[0]?18'sd32767:-18'sd32767):{{2{sine_data[15]}},sine_data};mul_b=prepared_amp;end
   LEVEL_MUL:begin mul_a=gain;mul_b={level_gain,level_gain};end
   ENTRY:rom_recip=1;
   DIV1:begin mul_a={2'b0,env_rem};mul_b=recip_data;end
   DIV2:begin mul_a={1'b0,env_duration};mul_b={8'b0,product[31:24]};end
   SAVE0,SAVE1,SAVE2:begin
    // SAVE2 leads directly to M_DEPTH, V_GAIN or the noise PAN_L.
    render_addr={voice[2:0],noise ? 5'd26 : (operator_car ? 5'd5 : 5'd8)};
    state_addr={voice,env_state_word};state_we=1;
    case(state)
     SAVE0:state_data={4'b0,env_error[16],env_q,env_stage,env_value};
     SAVE1:state_data={5'b0,env_units,env_remaining};
     default:state_data={env_rem,env_error[15:0]};
    endcase
   end
   M_DEPTH:begin state_addr={voice,4'd1};mul_a={{2{m[15]}},m};mul_b={8'b0,depth};end
   V_GAIN:begin mul_a=algorithm?{additive_half[16],additive_half}:{{2{c[15]}},c};mul_b={volume,volume};end
   PAN_L:begin mul_a=noise?{{2{m[15]}},m}:gain;mul_b={~pan_gain,~pan_gain};end
   PAN_R:begin mul_a={{2{m[15]}},m};mul_b={pan_gain,pan_gain};end
   RATIO:begin end
   WRITE_M:begin state_addr={voice,4'd0};state_we=1;state_data={8'b0,add_result};end
   // Keep the original slot, preserving render and bus handshake timing.
   WRITE_C:begin end
   MIX_L:begin mul_a=mix_div[17:0];mul_b={master,master};end
   MIX_R:begin mul_a=mix_div[17:0];mul_b={master,master};end
   default:begin end
  endcase
 end
 always @(posedge clk)begin
  sample_valid<=0;
  if(rst)begin
   state<=CLEAR;init_done<=0;clear_index<=0;selector<=0;control<=0;master<=255;mod_active<=0;car_active<=0;status<=0;
   pending_tick<=0;left<=0;right<=0;command_mode<=0;operator_car<=0;voice<=0;
   noise_rate<=0;env_step_carry<=0;
   noise_divider<=0;lfsr<=15'h7fff;
  end else begin
   if(sample_tick&&state!=CLEAR)pending_tick<=1;
   case(state)
    CLEAR:begin if(clear_index==255)begin state<=IDLE;init_done<=1;end else clear_index<=clear_index+1'b1;end
    IDLE:begin
     if(write_commit&&!pending_tick)begin
      case(addr)
       0:control<=wdata[0];1:master<=wdata;2:selector<=wdata[2:0];
       8'h13:begin
        voice<={1'b0,selector};operator_car<=0;command<=wdata[3:0];command_mode<=1;
        if(wdata[0])state<=CMD0;
        else if(|wdata[3:1])state<=wdata[1]&&!wdata[3]&&!wdata[2]?CMD_M:ENV_R0;
       end
       8'h30:begin if(noise_rate!=wdata)noise_divider<=0;noise_rate<=wdata;end
       8'h37:if(|wdata[3:1])begin
        voice<=8;operator_car<=0;command<=wdata[3:0];command_mode<=1;state<=ENV_R0;
        if(wdata[1]&&!wdata[3]&&!wdata[2])begin lfsr<=15'h7fff;noise_divider<=0;end
       end
       default:begin end
      endcase
     end else if(sample_tick||pending_tick)begin
      pending_tick<=0;command_mode<=0;sum_l<=0;sum_r<=0;voice<=0;operator_car<=0;state<=V_START;
     end
    end
    CMD0:state<=CMD1;
    CMD1:begin pitch_low[7:0]<=param_q;state<=CMD2;end
    CMD2:begin pitch_low[15:8]<=param_q;state<=CMD3;end
    CMD3:state<=actual_note_on?CMD_M:command_gate?ENV_R0:IDLE;
    CMD_M:state<=CMD_C;
    CMD_C:state<=ENV_R0;
    V_START:begin
     operator_car<=0;
     if(command_mode||active[voice[2:0]])begin param_index<=0;state<=V_PARAM;end
     else if(voice==7)begin voice<=8;state<=ENV_R0;end
     else voice<=voice+1'b1;
    end
    V_PARAM:begin
     // Preserve the original seven slots and therefore MMIO wait times.
     case(param_index)
      0:begin algorithm<=param_q[0];end
      1:begin end
      2:increment<=voice_q[23:0];
      default:begin end
     endcase
     if(param_index==6)state<=ENV_R0;else param_index<=param_index+1'b1;
    end
    ENV_R0:state<=ENV_R1;
    ENV_R1:begin
     env_value<=voice_q[15:0];env_stage<=voice_q[18:16];env_q<=voice_q[26:19];env_error[16]<=voice_q[27];
     entry_time<=envelope_parameter;state<=ENV_R2;
    end
    ENV_R2:begin env_remaining<=voice_q[16:0];env_units<=voice_q[26:17];env_decay<=envelope_parameter;state<=ENV_R3;end
    ENV_R3:begin env_error[15:0]<=voice_q[15:0];env_rem<=voice_q[31:16];env_sustain<=envelope_parameter;state<=ENV_R4;end
    ENV_R4:begin if(command[2])entry_time<=envelope_parameter;state<=ENV_OP;end
    ENV_OP:begin
     if(!command_mode)state<=ENV_MUL;
     else if(command[3])begin env_stage<=OFF;env_value<=0;state<=SAVE0;end
     else if(command[2])begin
      if(env_stage==OFF||entry_time==0)begin env_stage<=OFF;env_value<=0;state<=SAVE0;end
      else entry(RELEASE,env_value,env_value,entry_time);
     end else if(command[1])begin
      if(entry_time==0)enter_decay;
      else entry(ATTACK,0,16'hffff,entry_time);
     end else state<=SAVE0;
    end
    ENV_MUL:state<=ENV_WAIT;
    ENV_WAIT:begin
     if(env_advance)begin
      env_error<=add_result[16:0];env_step_carry<=!add_result[17];
     end
     state<=LEVEL_MUL;
    end
    LEVEL_MUL:begin
     if(env_advance && env_step_carry)env_error<=add_result[16:0];
     state<=LEVEL_WAIT;
    end
    LEVEL_WAIT:state<=OP_RESULT;
    OP_RESULT:begin
     if(!noise&&operator_car)c<=gain[15:0];else m<=gain[15:0];
     state<=ENV_ADV;
    end
    ENV_ADV:begin
     state<=SAVE0;
     if(env_stage==SUSTAIN)env_value<={env_sustain,env_sustain};
     else if(env_stage!=OFF)begin
      if(env_remaining==1)begin
       if(env_stage==ATTACK)enter_decay;
       else if(env_stage==DECAY)begin env_stage<=SUSTAIN;env_value<={env_sustain,env_sustain};end
       else begin env_stage<=OFF;env_value<=0;end
      end else begin
       env_remaining<=env_remaining-1'b1;
       env_value<=add_result[15:0];
      end
     end
    end
    DECAY_ENTRY:enter_decay;
    ENTRY:begin
     env_units<=add_result[9:0];
     state<=DIV1;
    end
    DIV1:begin env_remaining<=env_duration;env_error<=add_result[16:0];state<=DIV2;end
    DIV2:begin env_q<=product[31:24];state<=DIV3;end
    DIV3:begin env_rem<=add_result[15:0];state<=DIV4;end
    DIV4:begin if({1'b0,env_rem}>=env_duration)begin env_q<=env_q+1'b1;env_rem<=add_result[15:0];end state<=SAVE0;end
    SAVE0:state<=SAVE1;
    SAVE1:state<=SAVE2;
    SAVE2:begin
     if(!noise)begin
      if(operator_car)car_active[voice[2:0]]<=env_stage!=OFF;
      else mod_active[voice[2:0]]<=env_stage!=OFF;
     end
     if(command_mode)begin
      if(noise||operator_car)state<=IDLE;
      else begin operator_car<=1;state<=ENV_R0;end
     end else if(noise)state<=PAN_L;
     else if(operator_car)state<=V_GAIN;
     else state<=M_DEPTH;
    end
    M_DEPTH:state<=C_PHASE;
    C_PHASE:begin carrier_index<=algorithm?voice_q[23:14]:add_result[23:14];operator_car<=1;state<=ENV_R0;end
    V_GAIN:state<=V_WAIT;
    V_WAIT:state<=PAN_L; // registered gain consumed in next state
    PAN_L:state<=PAN_L_WAIT;
    PAN_L_WAIT:state<=PAN_R;
    PAN_R:begin sum_l<=add_result[19:0];state<=PAN_R_WAIT;end
    PAN_R_WAIT:state<=noise?N_NEXT:RATIO;
    RATIO:begin sum_r<=add_result[19:0];state<=WRITE_M;end
    WRITE_M:state<=WRITE_C;
    WRITE_C:begin
     operator_car<=0;
     if(voice==7)begin voice<=8;state<=ENV_R0;end
     else begin voice<=voice+1'b1;state<=V_START;end
    end
    N_NEXT:begin
     sum_r<=add_result[19:0];
     if(noise_divider==noise_rate)begin noise_divider<=0;lfsr<={lfsr[0]^lfsr[1],lfsr[14:1]};end
     else noise_divider<=noise_divider+1'b1;
     state<=MIX_L;
    end
    MIX_L:state<=MIX_L_WAIT;
    MIX_L_WAIT:state<=MIX_R;
    MIX_R:begin mix_left<=clip16(gain);state<=MIX_R_WAIT;end
    MIX_R_WAIT:state<=FINISH;
    FINISH:begin left<=control?mix_left:16'b0;right<=control?clip16(gain):16'b0;status<=active;sample_valid<=1;state<=IDLE;end
    default:begin state<=CLEAR;init_done<=0;end
   endcase
   // V_GAIN has consumed m. Reuse it for the post-volume sample as
   // PAN_L launches; noise already holds its own result there.
   if(state==PAN_L&&!noise)m<=gain[15:0];
  end
 end
endmodule


// Two-input unsigned addition modulo 2^54. All registers are bypassed.
// The vendor default ALU mode is 0; ACCLOAD=0 selects zero instead of
// the accumulator. No cascade, CE, clock or reset is used by this datapath.
// UG287E, ALU54D table 4-2. Keep the hardware path as the default.
module ahn8_apu_dsp_add54(input wire [53:0] a,b,output wire [53:0] y);
`ifdef VERILATOR
 assign y=a+b;
`elsif AHN8_DSP_BEHAVIORAL
 assign y=a+b;
`else
 ALU54D dsp(
  .A(a),.B(b),.CASI(55'b0),.ASIGN(1'b0),.BSIGN(1'b0),
  .ACCLOAD(1'b0),.CE(1'b1),.CLK(1'b0),.RESET(1'b0),
  .DOUT(y),.CASO()
 );
 defparam dsp.AREG=1'b0;
 defparam dsp.BREG=1'b0;
 defparam dsp.ASIGN_REG=1'b0;
 defparam dsp.BSIGN_REG=1'b0;
 defparam dsp.ACCLOAD_REG=1'b0;
 defparam dsp.OUT_REG=1'b0;
 defparam dsp.B_ADD_SUB=1'b0;
 defparam dsp.C_ADD_SUB=1'b0;
`endif
endmodule
