#include <cstdio>
#include <array>
#include <vector>
#include <set>
#include <algorithm>
#include <fstream>
#include <sstream>
#include <cstdlib>
#include <string>
using namespace std;const int N=4096;int W[N][6],G[24][N];
struct H{array<int,9> rows;array<int,9> type;array<int,9> order;int h[9][9],kind;};vector<H>C;set<array<int,9>> uniq;
int h6(int x,int y){int z=x^y;return __builtin_popcount((z|(z>>1))&0x555555);}
struct B{int mask[4],sym[12];};B blocks[9][9];int mapr[9],chosen[9],ap[9];long long ncase=0,nn=0,full=0; 
int ed(const B&a,const B&b){unsigned vp=~0u,vm=0;int s=12;for(int j=0;j<12;j++){unsigned eq=a.mask[b.sym[j]],v=eq|vm,t=(((eq&vp)+vp)^vp)|eq,p=vm|~(t|vp),m=vp&t;s+=(int)(p>>11&1)-(int)(m>>11&1);p=p*2+1;m*=2;vp=m|~(v|p);vm=p&v;}return s;}
void rec(const H&a,const H&b,int at,int used){if(at==9){puts("WIN");for(int j=0;j<9;j++){for(int s:blocks[j][mapr[j]].sym)printf("%d",s);puts("");}fflush(stdout);exit(0);}
int i=a.order[at];int rt=((a.type[i]&1)<<1)|((a.type[i]&2)>>1);for(int y=0;y<9;y++){if((used>>y&1)||b.type[y]!=rt)continue;bool ok=1;for(int q=0;q<at;q++){int j=a.order[q],z=mapr[j];if(a.h[i][j]+b.h[y][z]!=10||ed(blocks[i][y],blocks[j][z])!=10){ok=0;break;}}if(ok){mapr[i]=y;rec(a,b,at+1,used|1<<y);}}}
int main(int ac,char**av){array<int,4> pp={0,1,2,3};int p=0;do{for(int x=0;x<N;x++){int v=x,y=0;for(int j=5;j>=0;j--){W[x][j]=v%4;v/=4;}for(int j=0;j<6;j++)y=4*y+pp[W[x][j]];G[p][x]=y;}p++;}while(next_permutation(pp.begin(),pp.end()));ifstream in(av[1]);string raw((istreambuf_iterator<char>(in)),{});size_t pos=0;while((pos=raw.find("HALF: ",pos))!=string::npos){pos+=6;array<int,9>a;bool ok=1;for(int i=0;i<9;i++){if(pos>=raw.size()||raw[pos]<'0'||raw[pos]>'9'){ok=0;break;}int v=0;while(pos<raw.size()&&raw[pos]>='0'&&raw[pos]<='9'){v=10*v+raw[pos++]-'0';}a[i]=v;if(i<8&&pos<raw.size()&&raw[pos]==' ')pos++;}if(!ok)continue;
array<int,9>can;can.fill(N+1);for(int g=0;g<24;g++){array<int,9>b;for(int i=0;i<9;i++)b[i]=G[g][a[i]];sort(b.begin(),b.end());can=min(can,b);}uniq.insert(can);}
for(auto&r:uniq){H h{};h.rows=r;for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){int d=h.h[i][j]=h.h[j][i]=h6(r[i],r[j]);if(d==4)h.type[i]|=1,h.type[j]|=1;if(d==6)h.type[i]|=2,h.type[j]|=2;}for(int i=0;i<9;i++)h.order[i]=i,h.kind+=(h.type[i]==3);sort(h.order.begin(),h.order.end(),[&](int i,int j){return h.type[i]!=h.type[j]?h.type[i]>h.type[j]:i<j;});C.push_back(h);}
fprintf(stderr,"half profiles %d\n",(int)C.size());for(auto &a:C)for(auto&b:C)if(a.kind==b.kind){for(int g=0;g<24;g++){ncase++;for(int i=0;i<9;i++)for(int j=0;j<9;j++){auto &x=blocks[i][j];fill(x.mask,x.mask+4,0);for(int t=0;t<12;t++){int z=x.sym[t]=t<6?W[a.rows[i]][t]:W[G[g][b.rows[j]]][t-6];x.mask[z]|=1u<<t;}}rec(a,b,0,0);}}printf("ordered phase tests %lld wins 0\n",ncase);}
