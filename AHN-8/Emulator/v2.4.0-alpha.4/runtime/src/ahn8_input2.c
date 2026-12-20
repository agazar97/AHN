#include <ahn8_console.h>
static uint16_t shift,release,extended,caps,pause_bytes,layout,mods,dead,queued;
uint16_t ahn8_console_set_layout(uint16_t value){if(value>2)return AHN8_INVALID;layout=value;dead=queued=0;return 0;}
uint16_t ahn8_console_modifiers(void){return (shift?1:0)|(caps?2:0)|mods;}
static const uint8_t normal[128]={
0,0,0,0,0,0,0,0,0,0,0,0,0,0,96,0,
0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0,
0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0,
0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0,
0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0,
0,0,39,0,91,61,0,0,0,0,0,93,0,92,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
};
static const uint8_t upper[128]={
0,0,0,0,0,0,0,0,0,0,0,0,0,0,126,0,
0,0,0,0,0,81,33,0,0,0,90,83,65,87,64,0,
0,67,88,68,69,36,35,0,0,32,86,70,84,82,37,0,
0,78,66,72,71,89,94,0,0,0,77,74,85,38,42,0,
0,60,75,73,79,41,40,0,0,62,63,76,58,80,95,0,
0,0,34,0,123,43,0,0,0,0,0,125,0,124,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
};
uint16_t ahn8_console_key(void)
{
    uint16_t c,v,accent;
    if(queued){v=queued;queued=0;return v;}
    for(;;)
    {
        c=ahn8_key();if(c==AHN8_EMPTY)return 0;
        if(pause_bytes){pause_bytes--;continue;}
        if(c==0xE1){pause_bytes=7;release=0;extended=0;continue;}
        if(c==0xE0){extended=1;continue;}
        if(c==0xF0){release=1;continue;}
        if(extended)
        {
            extended=0;
            if(c==0x11){if(release)mods=mods&~16;else mods=mods|16;release=0;continue;}
            if(c==0x14){if(release)mods=mods&~4;else mods=mods|4;release=0;continue;}
            if(release){release=0;continue;}
            if(c==0x6B)return AHN8_KEY_LEFT;if(c==0x74)return AHN8_KEY_RIGHT;
            if(c==0x75)return AHN8_KEY_UP;if(c==0x72)return AHN8_KEY_DOWN;
            if(c==0x6C)return AHN8_KEY_HOME;if(c==0x69)return AHN8_KEY_END;
            if(c==0x70)return AHN8_KEY_INSERT;if(c==0x7D)return AHN8_KEY_PAGEUP;if(c==0x7A)return AHN8_KEY_PAGEDOWN;
            if(c==0x71)return AHN8_KEY_DELETE;if(c==0x5A)return 10;
            continue;
        }
        if(c==0x12||c==0x59)
        {
            v=c==0x12?1:2;if(release)shift=shift&~v;else shift=shift|v;
            release=0;continue;
        }
        if(c==0x14||c==0x11){v=c==0x14?4:8;if(release)mods=mods&~v;else mods=mods|v;release=0;continue;}
        if(release){release=0;continue;}
        if(c==0x58){caps=!caps;continue;}
        if(c==0x05)return AHN8_KEY_F1;if(c==0x04)return AHN8_KEY_F3;
        if(c==0x06)return AHN8_KEY_F2;
        if(c==0x0D)return 9;
        if(c==0x5A)return 10;
        if(c==0x66)return 8;
        if(c==0x76)return 27;
        if(c>=128)continue;
        v=normal[c];
        if(layout==2 && (c==0x1A||c==0x35))v=c==0x1A?'y':'z';
        if(layout==1)
        {
            if(c==0x4C)return ((shift!=0)!=caps)?209:241;
            if(mods&16)
            {
                if(c==0x1E)return '@';if(c==0x26)return '#';if(c==0x25)return '~';
                if(c==0x0E)return 92;if(c==0x54)return '[';if(c==0x5B)return ']';if(c==0x52)return '{';if(c==0x5D)return '}';
            }
            if(c==0x52){dead=shift?2:1;continue;}
            if(c==0x54){dead=shift?3:4;continue;}
            if(c==0x5D)return ((shift!=0)!=caps)?199:231;
            if(c==0x0E)return shift?170:186;
            if(c==0x4E)return shift?'?':39;
            if(c==0x55)return shift?191:161;
            if(c==0x5B)return shift?'*':'+';
            if(c==0x41)return shift?';':',';
            if(c==0x49)return shift?':':'.';
            if(c==0x4A)return shift?'_':'-';
            if(c==0x61)return shift?'>':'<';
            if(shift)
            {
                if(c==0x1E)return '"';if(c==0x26)return 183;
                if(c==0x36)return '&';if(c==0x3D)return '/';if(c==0x3E)return '(';
                if(c==0x46)return ')';if(c==0x45)return '=';
            }
        }
        if(layout==2)
        {
            uint16_t low=0,high=0;
            if(c==0x61){low=237;high=205;}
            if(c==0x0E)return shift?167:48;
            if(c==0x45){low=246;high=214;}
            if(c==0x4E){low=252;high=220;}
            if(c==0x55){low=243;high=211;}
            if(c==0x54){low=129;high=128;}
            if(c==0x5B){low=250;high=218;}
            if(c==0x4C){low=233;high=201;}
            if(c==0x52){low=225;high=193;}
            if(c==0x5D){low=131;high=130;}
            if(low)return ((shift!=0)!=caps)?high:low;
        }
        if(v>=97&&v<=122){if((shift!=0)!=caps)v=v-32;}
        else if(shift)v=upper[c];
        if(v&&dead)
        {
            accent=dead;dead=0;
            if(v==' ')return accent==1?180:accent==2?168:accent==3?94:96;
            if(accent==1)
            {
                if(v=='a')return 225;if(v=='e')return 233;if(v=='i')return 237;if(v=='o')return 243;if(v=='u')return 250;
                if(v=='A')return 193;if(v=='E')return 201;if(v=='I')return 205;if(v=='O')return 211;if(v=='U')return 218;
            }
            if(accent==2)
            {
                if(v=='a')return 228;if(v=='e')return 235;if(v=='i')return 239;if(v=='o')return 246;if(v=='u')return 252;
                if(v=='A')return 196;if(v=='E')return 203;if(v=='I')return 207;if(v=='O')return 214;if(v=='U')return 220;
            }
            if(accent==4)
            {
                if(v=='a')return 224;if(v=='e')return 232;if(v=='i')return 236;if(v=='o')return 242;if(v=='u')return 249;
                if(v=='A')return 192;if(v=='E')return 200;if(v=='I')return 204;if(v=='O')return 210;if(v=='U')return 217;
            }
            if(accent==3)
            {
                if(v=='a')return 226;if(v=='e')return 234;if(v=='i')return 238;if(v=='o')return 244;if(v=='u')return 251;
                if(v=='A')return 194;if(v=='E')return 202;if(v=='I')return 206;if(v=='O')return 212;if(v=='U')return 219;
            }
            queued=v;return accent==1?180:accent==2?168:accent==3?94:96;
        }
        if(v)return v;
    }
}
