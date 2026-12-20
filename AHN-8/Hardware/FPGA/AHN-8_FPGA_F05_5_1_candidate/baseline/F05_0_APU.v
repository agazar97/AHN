// F05.0: time-shared, eight-voice FM/additive APU + noise.
// Zero-time ADSR transitions only; nonzero ramp registers retain readback.
// Audio writes are serialized with a sample render. No guest address changes.
module ahn8_apu_f050(
 input wire clk,rst,sample_tick,
 input wire [7:0] addr,wdata,
 input wire write_commit,
 output reg [7:0] rdata,
 output wire ready,initialized,
 output reg sample_valid,
 output reg signed [15:0] left,right
);
 localparam [5:0] CLEAR=0,IDLE=1,CMD0=2,CMD1=3,CMD2=4,CMD3=5,
  CMD_M=6,CMD_C=7,V_START=8,V_PARAM=9,M_SINE=10,M_ENV=11,M_LEVEL=12,
  M_DEPTH=13,C_SINE=14,C_ENV=15,C_LEVEL=16,V_GAIN=17,PAN_L=18,PAN_R=19,
  RATIO=20,WRITE_M=21,WRITE_C=22,N_START=23,N_ENV=24,N_LEVEL=25,N_L=26,N_R=27,
  MIX_L=28,MIX_R=29,FINISH=30;
 reg [5:0] state;
 reg [7:0] clear_index;
 reg [2:0] selector,voice;
 reg control;reg [7:0] master,gates,status;
 reg pending_tick;
 reg [3:0] command;
 reg [15:0] pitch_low;
 reg [4:0] param_index;
 reg algorithm;
 reg [7:0] volume,pan,ratio,depth,mod_level,mod_sus,car_level,car_sus;
 reg [23:0] mod_phase,car_phase,increment;
 reg signed [15:0] m,v;
 reg signed [19:0] sum_l,sum_r;
 reg signed [15:0] mix_left;
 reg noise_gate;
 reg [7:0] noise_rate,noise_volume,noise_pan,noise_attack,noise_decay,noise_sustain,noise_release,noise_divider;
 reg [14:0] lfsr;
 wire voice_reg=addr>=8'h10&&addr<=8'h22&&addr!=8'h13;
 wire [7:0] cpu_addr={selector,addr[4:0]-5'd16};
 wire param_we=state==CLEAR || (write_commit&&voice_reg);
 wire [7:0] param_addr=state==CLEAR?clear_index:state==IDLE?cpu_addr:render_addr;
 function [7:0] default_param;
 input [4:0] i;
 begin case(i)
  6:default_param=128;7:default_param=16;
  9,12,14,17:default_param=255;
  default:default_param=0;
 endcase end
 endfunction
 wire [7:0] param_wr_data=state==CLEAR?default_param(clear_index[4:0]):addr==8'h14 ?{7'b0,wdata[0]}:wdata;
 (* ram_style="block" *) reg [7:0] parameters[0:255];
 reg [7:0] param_q;
 reg [7:0] render_addr;
 // Explicit no-change on CPU writes; avoids unsupported read-before-write.
 always @(posedge clk)begin
  if(param_we)parameters[param_addr]<=param_wr_data;
  else param_q<=parameters[param_addr];
 end
 always @* begin
  case(addr)
   0:rdata={7'b0,control};1:rdata=master;2:rdata={5'b0,selector};3:rdata=status;
   8'h30:rdata=noise_rate;8'h31:rdata=noise_volume;8'h32:rdata=noise_pan;
   8'h33:rdata=noise_attack;8'h34:rdata=noise_decay;8'h35:rdata=noise_sustain;8'h36:rdata=noise_release;
   default:rdata=voice_reg?param_q:8'hFF;
  endcase
 end
 // Phase state word order: mod, carrier, committed pitch, spare.
 (* ram_style="block" *) reg [23:0] voice_ram[0:31];
 reg [23:0] voice_q;
 reg [4:0] state_addr;
 reg state_we;
 reg [23:0] state_data;
 always @(posedge clk)begin
  if(state_we)voice_ram[state_addr]<=state_data;
  else voice_q<=voice_ram[state_addr];
 end
 reg [9:0] sine_addr;
 wire signed [15:0] sine_data;
 ahn8_sine_rom sine(.clk(clk),.addr(sine_addr),.data(sine_data));
 // Shared signed multiplier for the whole engine; pipeline product.
 reg signed [23:0] mul_a;
 reg [7:0] mul_b;
 reg signed [32:0] product;
 always @(posedge clk)product<=mul_a*$signed({1'b0,mul_b});
 // Exact truncation toward zero for signed gain P/255, for |P|<=2^24-1.
 wire [23:0] mag=product[32] ? -product[23:0] : product[23:0];
 wire [15:0] hi=mag[23:8];
 wire [16:0] fold1={1'b0,hi}+{9'b0,mag[7:0]};
 wire [9:0] fold2={1'b0,fold1[7:0]}+{1'b0,fold1[16:8]};
 wire signed [17:0] gain_mag=$signed({2'b0,hi})+$signed({9'b0,fold1[16:8]})+(fold2>=10'd255 ?18'sd1:18'sd0);
 wire signed [17:0] gain=product[32]?-gain_mag:gain_mag;
 wire signed [16:0] additive_sum=$signed(m)+$signed(gain[15:0]);
 wire signed [16:0] additive_half=(additive_sum+(additive_sum<0?17'sd1:17'sd0))>>>1;
 wire signed [19:0] l_div=(sum_l+(sum_l<0?20'sd7:20'sd0))>>>3;
 wire signed [19:0] r_div=(sum_r+(sum_r<0?20'sd7:20'sd0))>>>3;
 wire [23:0] phase_offset=car_phase+(product[23:0]<<2);
 function signed [15:0] clip16;
 input signed [17:0] x;
 begin clip16=x>18'sd32767 ?16'sh7fff:x< -18'sd32768 ?16'sh8000:x[15:0];end
 endfunction
 assign ready=state==IDLE&&!sample_tick&&!pending_tick&&!rst;
 assign initialized=state!=CLEAR&&!rst;
 always @* begin
  render_addr={voice,5'd0};
  state_addr={voice,2'd0};state_we=0;state_data=0;
  sine_addr=mod_phase[23:14];
  mul_a=0;mul_b=0;
  case(state)
   CLEAR:begin state_we=clear_index<32;state_addr=clear_index[4:0];end
   CMD0:render_addr={voice,5'd0};
   CMD1:render_addr={voice,5'd1};
   CMD2:render_addr={voice,5'd2};
   CMD3:begin state_addr={voice,2'd2};state_we=command[0];state_data=param_q[7]?24'h7fffff:{param_q,pitch_low};end
   CMD_M:begin state_we=1;state_addr={voice,2'd0};end
   CMD_C:begin state_we=1;state_addr={voice,2'd1};end
   V_START:begin render_addr={voice,5'd4};state_addr={voice,2'd0};end
   V_PARAM:begin
    render_addr={voice,param_index+5'd1};
    if(param_index==4)state_addr={voice,2'd1};
    else state_addr={voice,2'd2};
   end
   M_ENV:begin mul_a={{8{sine_data[15]}},sine_data};mul_b=mod_sus;end
   M_LEVEL:begin mul_a={{6{gain[17]}},gain};mul_b=mod_level;end
   M_DEPTH:begin mul_a={{6{gain[17]}},gain};mul_b=depth;end
   C_SINE:sine_addr=algorithm?car_phase[23:14]:phase_offset[23:14];
   C_ENV:begin mul_a={{8{sine_data[15]}},sine_data};mul_b=car_sus;end
   C_LEVEL:begin mul_a={{6{gain[17]}},gain};mul_b=car_level;end
   V_GAIN:begin mul_a=algorithm?{{7{additive_half[16]}},additive_half}:{{6{gain[17]}},gain};mul_b=volume;end
   PAN_L:begin mul_a={{6{gain[17]}},gain};mul_b=8'd255-pan;end
   PAN_R:begin mul_a={{8{v[15]}},v};mul_b=pan;end
   RATIO:begin mul_a=increment;mul_b=ratio;end
   WRITE_M:begin state_addr={voice,2'd0};state_we=1;state_data=mod_phase+product[27:4];end
   WRITE_C:begin state_addr={voice,2'd1};state_we=1;state_data=car_phase+increment;end
   N_START:begin mul_a=lfsr[0]?24'sd32767:-24'sd32767;mul_b=noise_gate?noise_sustain:8'd0;end
   N_ENV:begin mul_a={{6{gain[17]}},gain};mul_b=noise_volume;end
   N_LEVEL:begin mul_a={{6{gain[17]}},gain};mul_b=8'd255-noise_pan;end
   N_L:begin mul_a={{8{v[15]}},v};mul_b=noise_pan;end
   MIX_L:begin mul_a={{4{l_div[19]}},l_div};mul_b=master;end
   MIX_R:begin mul_a={{4{r_div[19]}},r_div};mul_b=master;end
   default:begin end
  endcase
 end
 always @(posedge clk)begin
  sample_valid<=0;
  if(rst)begin
   state<=CLEAR;clear_index<=0;selector<=0;control<=0;master<=255;gates<=0;status<=0;
   pending_tick<=0;left<=0;right<=0;noise_gate<=0;
   noise_rate<=0;noise_volume<=0;noise_pan<=128;noise_attack<=0;noise_decay<=0;noise_sustain<=255;noise_release<=0;
   noise_divider<=0;lfsr<=15'h7fff;
  end else begin
   if(sample_tick&&state!=CLEAR)pending_tick<=1;
   case(state)
    CLEAR:begin
     if(clear_index==255)state<=IDLE;else clear_index<=clear_index+1'b1;
    end
    IDLE:begin
     if(sample_tick||pending_tick)begin pending_tick<=0;status<=gates;sum_l<=0;sum_r<=0;voice<=0;state<=V_START;end
     else if(write_commit)begin
      case(addr)
       0:control<=wdata[0];1:master<=wdata;2:selector<=wdata[2:0];
       8'h13:begin
        voice<=selector;command<=wdata[3:0];
        if(wdata[3]||wdata[2])gates[selector]<=0;
        else if(wdata[1])gates[selector]<=1;
        if(wdata[0])state<=CMD0;
        else if(wdata[1]&&!wdata[3]&&!wdata[2])state<=CMD_M;
       end
       8'h30:begin if(noise_rate!=wdata)noise_divider<=0;noise_rate<=wdata;end
       8'h31:noise_volume<=wdata;8'h32:noise_pan<=wdata;
       8'h33:noise_attack<=wdata;8'h34:noise_decay<=wdata;8'h35:noise_sustain<=wdata;8'h36:noise_release<=wdata;
       8'h37:if(wdata[3]||wdata[2])noise_gate<=0;else if(wdata[1])begin noise_gate<=1;lfsr<=15'h7fff;noise_divider<=0;end
       default:begin end
      endcase
     end
    end
    CMD0:state<=CMD1;
    CMD1:begin pitch_low[7:0]<=param_q;state<=CMD2;end
    CMD2:begin pitch_low[15:8]<=param_q;state<=CMD3;end
    CMD3:state<=command[1]&&!command[3]&&!command[2]?CMD_M:IDLE;
    CMD_M:state<=CMD_C;
    CMD_C:state<=IDLE;
    V_START:begin
     if(gates[voice])begin param_index<=4;state<=V_PARAM;end
     else if(voice==7)state<=N_START;else voice<=voice+1'b1;
    end
    V_PARAM:begin
     case(param_index)
      4:begin algorithm<=param_q[0];mod_phase<=voice_q;end
      5:begin volume<=param_q;car_phase<=voice_q;end
      6:begin pan<=param_q;increment<=voice_q;end
      7:ratio<=param_q;8:depth<=param_q;9:mod_level<=param_q;12:mod_sus<=param_q;14:car_level<=param_q;17:car_sus<=param_q;
      default:begin end
     endcase
     if(param_index==17)state<=M_SINE;else param_index<=param_index+1'b1;
    end
    M_SINE:state<=M_ENV;
    M_ENV:state<=M_LEVEL;
    M_LEVEL:state<=M_DEPTH;
    M_DEPTH:begin m<=gain[15:0];state<=C_SINE;end
    C_SINE:state<=C_ENV;
    C_ENV:state<=C_LEVEL;
    C_LEVEL:state<=V_GAIN;
    V_GAIN:state<=PAN_L;
    PAN_L:begin v<=gain[15:0];state<=PAN_R;end
    PAN_R:begin sum_l<=sum_l+{{2{gain[17]}},gain};state<=RATIO;end
    RATIO:begin sum_r<=sum_r+{{2{gain[17]}},gain};state<=WRITE_M;end
    WRITE_M:state<=WRITE_C;
    WRITE_C:begin if(voice==7)state<=N_START;else begin voice<=voice+1'b1;state<=V_START;end end
    N_START:state<=N_ENV;
    N_ENV:state<=N_LEVEL;
    N_LEVEL:begin v<=gain[15:0];state<=N_L;end
    N_L:begin sum_l<=sum_l+{{2{gain[17]}},gain};state<=N_R;end
    N_R:begin
     sum_r<=sum_r+{{2{gain[17]}},gain};
     if(noise_divider==noise_rate)begin noise_divider<=0;lfsr<={lfsr[0]^lfsr[1],lfsr[14:1]};end
     else noise_divider<=noise_divider+1'b1;
     state<=MIX_L;
    end
    MIX_L:state<=MIX_R;
    MIX_R:begin mix_left<=clip16(gain);state<=FINISH;end
    FINISH:begin left<=control?mix_left[15:0]:16'b0;right<=control?clip16(gain):16'b0;sample_valid<=1;state<=IDLE;end
    default:state<=CLEAR;
   endcase
  end
 end
endmodule
