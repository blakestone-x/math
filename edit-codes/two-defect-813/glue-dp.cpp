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
using E=array<int,2>;struct H{array<int,9> rows;array<int,9> type;array<int,9> order;int h[9][9];long long key,dual;};vector<H>C;set<array<int,9>> uniq;
long long key(E a,E b,E c,E d){long long best=0x7fffffffffffffffLL;for(int p=0;p<64;p++){E x[4]={a,b,c,d};if(p&1)swap(x[0],x[1]);if(p&2)swap(x[2],x[3]);int mark[9]={},t=0;long long v=0;for(int j=0;j<4;j++){if((p>>(j+2))&1)swap(x[j][0],x[j][1]);for(int z:x[j]){if(!mark[z])mark[z]=++t;v=v*10+mark[z];}}best=min(best,v);}return best;}
int h6(int x,int y){int z=x^y;return __builtin_popcount((z|(z>>1))&0x555555);}
struct B{int mask[4],sym[12];};B blocks[9][9];int mapr[9],chosen[9],ap[9];long long ncase=0,nn=0,full=0; 
int ed(const B&a,const B&b){int p[13],q[13];for(int j=0;j<=12;j++)p[j]=j;for(int i=0;i<12;i++){q[0]=i+1;for(int j=0;j<12;j++)q[j+1]=min({q[j]+1,p[j+1]+1,p[j]+(a.sym[i]!=b.sym[j])});copy(q,q+13,p);}return p[12];}
void rec(const H&a,const H&b,int at,int used){if(at==9){puts("WIN");for(int j=0;j<9;j++){for(int s:blocks[j][mapr[j]].sym)printf("%d",s);puts("");}fflush(stdout);exit(0);}
int i=a.order[at];int rt=(a.type[i]%4)*4+a.type[i]/4;for(int y=0;y<9;y++){if((used>>y&1)||b.type[y]!=rt)continue;bool ok=1;for(int q=0;q<at;q++){int j=a.order[q],z=mapr[j];if(a.h[i][j]+b.h[y][z]!=10||ed(blocks[i][y],blocks[j][z])!=10){ok=0;break;}}if(ok){mapr[i]=y;rec(a,b,at+1,used|1<<y);}}}
int main(int ac,char**av){array<int,4> pp={0,1,2,3};int p=0;do{for(int x=0;x<N;x++){int v=x,y=0;for(int j=5;j>=0;j--){W[x][j]=v%4;v/=4;}for(int j=0;j<6;j++)y=4*y+pp[W[x][j]];G[p][x]=y;}p++;}while(next_permutation(pp.begin(),pp.end()));string raw;for(int i=1;i<ac;i++){ifstream in(av[i]);raw+=string((istreambuf_iterator<char>(in)),{});raw+="\n";}size_t pos=0;while((pos=raw.find("HALF: ",pos))!=string::npos){pos+=6;array<int,9>a;bool ok=1;for(int i=0;i<9;i++){if(pos>=raw.size()||raw[pos]<'0'||raw[pos]>'9'){ok=0;break;}int v=0;while(pos<raw.size()&&raw[pos]>='0'&&raw[pos]<='9'){v=10*v+raw[pos++]-'0';}a[i]=v;if(i<8&&pos<raw.size()&&raw[pos]==' ')pos++;}if(!ok)continue;
array<int,9>can;can.fill(N+1);for(int g=0;g<24;g++){array<int,9>b;for(int i=0;i<9;i++)b[i]=G[g][a[i]];sort(b.begin(),b.end());can=min(can,b);}uniq.insert(can);}
for(auto&r:uniq){H h{};h.rows=r;vector<E>red,blue;for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){int d=h.h[i][j]=h.h[j][i]=h6(r[i],r[j]);if(d==4){red.push_back({i,j});h.type[i]++;h.type[j]++;}if(d==6){blue.push_back({i,j});h.type[i]+=4;h.type[j]+=4;}}if(red.size()!=2||blue.size()!=2){fprintf(stderr,"BAD data\n");return 1;}h.key=key(red[0],red[1],blue[0],blue[1]);h.dual=key(blue[0],blue[1],red[0],red[1]);int freq[16]={};for(int i=0;i<9;i++)h.order[i]=i,freq[h.type[i]]++;sort(h.order.begin(),h.order.end(),[&](int i,int j){if(freq[h.type[i]]!=freq[h.type[j]])return freq[h.type[i]]<freq[h.type[j]];return h.type[i]!=h.type[j]?h.type[i]>h.type[j]:i<j;});C.push_back(h);}
fprintf(stderr,"half profiles %d\n",(int)C.size());if(getenv("COUNT")){vector<long long>k;for(auto&a:C)k.push_back(a.key);sort(k.begin(),k.end());k.erase(unique(k.begin(),k.end()),k.end());long long rt=0;for(auto j:k){int t=0,u=0;for(auto&a:C){t+=(a.key==j);u+=(a.dual==j);}printf("key %lld: %d dual %d\n",j,t,u);rt+=24ll*t*u;}printf("phase count %lld\n",rt);return 0;}for(auto &a:C)for(auto&b:C)if(a.key==b.dual){for(int g=0;g<24;g++){ncase++;for(int i=0;i<9;i++)for(int j=0;j<9;j++){auto &x=blocks[i][j];fill(x.mask,x.mask+4,0);for(int t=0;t<12;t++){int z=x.sym[t]=t<6?W[a.rows[i]][t]:W[G[g][b.rows[j]]][t-6];x.mask[z]|=1u<<t;}}rec(a,b,0,0);}}printf("ordered phase tests %lld wins 0\n",ncase);}
