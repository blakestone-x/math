#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <string>
using namespace std;
using U=uint64_t;const int N=4096, B=64;
int word[N][6],sq[N][4],G[24][N]; U adj[3][N][B]; unsigned char xtype[N][N];
long long seed=0, four=0, big=0, isos=0, win=0;set<array<int,9>> hset;
int ham(int a,int b){int z=a^b;return __builtin_popcount((z|z>>1)&0x555);}
int ed(int a,int b){unsigned v=~0u,m=0;int d=6;for(int i=0;i<6;i++){unsigned e=sq[a][word[b][i]],h=(((e&v)+v)^v)|e,j=e|m,p=m|~(h|v),n=v&h;d+=(p>>5&1)-(n>>5&1);p=2*p+1;n*=2;v=n|~(j|p);m=j&p;}return d;}
int eis(int a,int b){return (min(a,b)<<12)|max(a,b);}
void init(){array<int,4>p={0,1,2,3};int t=0;do{for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++){word[x][j]=x>>(10-2*j)&3;sq[x][word[x][j]]|=1<<j;y=4*y+p[word[x][j]];}G[t][x]=y;}t++;}while(next_permutation(p.begin(),p.end()));
for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){int h=ham(a,b);if(h>=4&&ed(a,b)==h){xtype[a][b]=xtype[b][a]=h;adj[h-4][a][b/64]|=1ull<<(b%64);adj[h-4][b][a/64]|=1ull<<(a%64);}}}
void add(array<int,9>q){win++;array<int,9>can;can.fill(N);for(int t=0;t<24;t++){array<int,9>r;for(int i=0;i<9;i++)r[i]=G[t][q[i]];sort(r.begin(),r.end());can=min(can,r);}hset.insert(can);}

// The twelve digits are three red and then three blue edges.
// Roles 0,1 are the first blue edge. If the second blue edge is disjoint
// its two endpoints immediately follow. Other roles are ordered by red degree.
int rel[9][9],deg[9][2],roles[9],twin[9],nf,cur[9];
int val[10][9][4096],sz[10][9],same[9];
U front[10][9][64];long long depths[10]={};
void template9(string s){int old[9][9];for(auto&r:old)fill(r,r+9,5);for(int i=0;i<9;i++)old[i][i]=0;for(int i=0;i<6;i++){int a=s[2*i]-'1',b=s[2*i+1]-'1';old[a][b]=old[b][a]=i<3?4:6;deg[a][i>=3]++;deg[b][i>=3]++;}
vector<int>o;for(int j=6;j<12;j++){int a=s[j]-'1';if(find(o.begin(),o.end(),a)==o.end())o.push_back(a);}int oldnf=o.size();vector<int>rest;for(int i=0;i<9;i++)if(find(o.begin(),o.end(),i)==o.end())rest.push_back(i);sort(rest.begin(),rest.end(),[&](int a,int b){return deg[a][0]!=deg[b][0]?deg[a][0]>deg[b][0]:a<b;});o.insert(o.end(),rest.begin(),rest.end());nf=min(4,oldnf);for(int i=0;i<9;i++)for(int j=0;j<9;j++)rel[i][j]=old[o[i]][o[j]];
for(int j=0;j<9;j++){twin[j]=-1;for(int i=0;i<j;i++){bool ok=true;for(int t=0;t<9;t++)if(t!=i&&t!=j&&rel[i][t]!=rel[j][t])ok=false;if(ok)twin[j]=i;}}
for(int j=nf;j<9;j++){same[j]=j;for(int i=nf;i<j;i++){bool ok=1;for(int t=0;t<nf;t++)if(rel[t][i]!=rel[t][j])ok=0;if(ok){same[j]=i;break;}}}}
void restSearch(int d){depths[d]++;if(d==9){array<int,9>x;copy(cur,cur+9,x.begin());add(x);return;}
int lb=(twin[d]<0?-1:cur[twin[d]]);for(int i=0;i<sz[d][d];i++){
int x=val[d][d][i];if(x<=lb)continue;bool ok=1;cur[d]=x;
for(int j=d+1;j<9;j++){int h=rel[d][j],n=0,pr=0;for(int t=0;t<sz[d][j];t++){int w=val[d][j][t];if(xtype[x][w]==h)val[d+1][j][n++]=w;}sz[d+1][j]=n;if(!n){ok=0;break;}}
if(ok)restSearch(d+1);}}
void finishBlue(int last){bool ok=1;for(int j=nf;j<9;j++){
int n=0;if(same[j]!=j){int k=same[j];n=sz[nf][k];copy(val[nf][k],val[nf][k]+n,val[nf][j]);}
else{auto&f=front[nf-1][j];auto&bit=adj[rel[nf-1][j]-4][last];
for(int s=0;s<64;s++){U z=f[s]&bit[s];while(z){val[nf][j][n++]=64*s+__builtin_ctzll(z);z&=z-1;}}}
sz[nf][j]=n;if(!n){ok=0;break;}}if(ok){big++;restSearch(nf);}}
void blue(int d){int lb=(twin[d]<0?-1:cur[twin[d]]);for(int j=0;j<64;j++){U z=front[d][d][j];while(z){int x=64*j+__builtin_ctzll(z);z&=z-1;if(x<=lb)continue;cur[d]=x;if(d==nf-1){four++;finishBlue(x);continue;}
for(int t=d+1;t<9;t++){auto &bits=adj[rel[d][t]-4][x];for(int w=0;w<64;w++)front[d+1][t][w]=front[d][t][w]&bits[w];}blue(d+1);}}}
void run9(int lo,int hi){for(int a=lo;a<hi;a++)for(int b=a+1;b<N;b++)if(xtype[a][b]==6){int id=eis(a,b);bool ok=1;for(int t=0;t<24;t++)if(eis(G[t][a],G[t][b])<id){ok=0;break;}if(!ok)continue;seed++;
for(int rev=0;rev<2;rev++){if(rev&&twin[1]==0)continue;cur[0]=rev?b:a;cur[1]=rev?a:b;
for(int j=2;j<9;j++){auto&A=adj[rel[0][j]-4][cur[0]];auto&B=adj[rel[1][j]-4][cur[1]];for(int s=0;s<64;s++)front[2][j][s]=A[s]&B[s];}blue(2);}}}
int main(int ac,char**av){if(ac<2)return 1;int lo=ac>2?atoi(av[2]):0,hi=ac>3?atoi(av[3]):N;init();template9(av[1]);run9(lo,hi);for(auto&p:hset){printf("HALF:");for(int x:p)printf(" %d",x);puts("");}fprintf(stderr,"template %s [%d,%d) anchors %lld anchor-embeddings %lld viable %lld embeddings %lld classes %zu\n",av[1],lo,hi,seed,four,big,win,hset.size());}
