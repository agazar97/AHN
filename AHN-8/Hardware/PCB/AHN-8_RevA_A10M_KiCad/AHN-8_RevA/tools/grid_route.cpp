#include <queue>
#include <vector>
#include <cmath>
#include <algorithm>
#include <cstdint>
struct Node {float f;int i; bool operator<(const Node& n)const{return f>n.f;}};
extern "C" int route(int W,int H,const uint8_t* obs,const uint8_t* vm,int sx,int sy,int sl,int ex,int ey,int el,int* out,int cap){
 const int N=W*H,S=2*N;std::vector<float> g(S,1e20);std::vector<int> prev(S,-1);std::priority_queue<Node> q;
 auto heur=[&](int x,int y){return (float)std::hypot(x-ex,y-ey);};
 for(int l=0;l<2;l++)if((sl&(1<<l))&&!obs[l*N+sy*W+sx]){int i=l*N+sy*W+sx;g[i]=0; q.push({heur(sx,sy),i});}
 int end=-1;int dx[]={1,1,0,-1,-1,-1,0,1},dy[]={0,1,1,1,0,-1,-1,-1};
 while(!q.empty()){
 auto n=q.top();q.pop();int l=n.i/N,j=n.i%N,x=j%W,y=j/W;
 if(n.f>g[n.i]+heur(x,y)+.001)continue;
 if(x==ex&&y==ey&&(el&(1<<l))){end=n.i;break;}
 for(int d=0;d<9;d++){
 int xx=x,yy=y,ll=l;float c=18;
 if(d<8){xx+=dx[d];yy+=dy[d];if(xx<0||xx>=W||yy<0||yy>=H)continue;c=(d%2?1.414214:1)*(l?1.12:1.0);
 if(d%2 && (obs[l*N+y*W+xx]||obs[l*N+yy*W+x]))continue;}
 else{if(vm[j])continue;ll=1-l;}
 int k=ll*N+yy*W+xx;if(obs[k])continue;
 if(g[n.i]+c<g[k]){g[k]=g[n.i]+c;prev[k]=n.i;q.push({g[k]+heur(xx,yy),k});}
 }}
 if(end<0)return 0;std::vector<int> path;for(int z=end;z>=0;z=prev[z])path.push_back(z);
 std::reverse(path.begin(),path.end());if((int)path.size()>cap)return -1;for(int i=0;i<(int)path.size();i++)out[i]=path[i];return path.size();
}
