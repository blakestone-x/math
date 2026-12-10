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
int word[N][6],sq[N][4],G[24][N]; U adj[3][N][B]; int xtype[N][N];
long long seed=0, four=0, big=0, isos=0, win=0;set<array<int,9>> hset;
int ham(int a,int b){int z=a^b;return __builtin_popcount((z|z>>1)&0x555);}
int ed(int a,int b){unsigned v=~0u,m=0;int d=6;for(int i=0;i<6;i++){unsigned e=sq[a][word[b][i]],h=(((e&v)+v)^v)|e,j=e|m,p=m|~(h|v),n=v&h;d+=(p>>5&1)-(n>>5&1);p=2*p+1;n*=2;v=n|~(j|p);m=j&p;}return d;}
int eis(int a,int b){return (min(a,b)<<12)|max(a,b);}
void init(){array<int,4>p={0,1,2,3};int t=0;do{for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++){word[x][j]=x>>(10-2*j)&3;sq[x][word[x][j]]|=1<<j;y=4*y+p[word[x][j]];}G[t][x]=y;}t++;}while(next_permutation(p.begin(),p.end()));
for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){int h=ham(a,b);if(h>=4&&ed(a,b)==h){xtype[a][b]=xtype[b][a]=h;adj[h-4][a][b/64]|=1ull<<(b%64);adj[h-4][b][a/64]|=1ull<<(a%64);}}}
void add(array<int,9>q){win++;array<int,9>can;can.fill(N);for(int t=0;t<24;t++){array<int,9>r;for(int i=0;i<9;i++)r[i]=G[t][q[i]];sort(r.begin(),r.end());can=min(can,r);}hset.insert(can);}
int mode;long long triangles=0;int selected[9];
// The six supplementary words form three colored disjoint edges, with only neutral cross-pairs.
void outer(int dep,int*V,int n,int prev){
 if(n<2*(3-dep))return;int h=(mode==1&&dep==0)?6:4;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(xtype[V[i]][V[j]]==h){int e=eis(V[i],V[j]);if(e<=prev)continue;selected[3+2*dep]=V[i];selected[4+2*dep]=V[j];
 if(dep==2){array<int,9>q;copy(selected,selected+9,q.begin());add(q);continue;}
 int X[4096],k=0;for(int a=0;a<n;a++)if(xtype[V[i]][V[a]]==5&&xtype[V[j]][V[a]]==5)X[k++]=V[a];
 if(k>=2*(2-dep))outer(dep+1,X,k,(h==4)?e:-1);
 }}
void tripleStart(int lo,int hi){for(int aa=lo;aa<hi;aa++)for(int bb=aa+1;bb<N;bb++)if(xtype[aa][bb]==6){int id=eis(aa,bb);bool ok=1;for(int t=0;t<24;t++)if(eis(G[t][aa],G[t][bb])<id){ok=0;break;}if(!ok)continue;seed++;for(int rev=0;rev<2;rev++){if(!mode&&rev)continue;int a=rev?bb:aa,b=rev?aa:bb;U S[B];for(int j=0;j<B;j++)S[j]=adj[1][a][j]&adj[1][b][j];for(int j=0;j<B;j++){U z=adj[2][a][j]&adj[(mode?4:6)-4][b][j];while(z){int d=64*j+__builtin_ctzll(z);z&=z-1;if(eis(a,d)<id||(!mode&&eis(b,d)<id))continue;triangles++;int V[N],n=0;for(int s=0;s<B;s++){U m=S[s]&adj[1][d][s];while(m){V[n++]=64*s+__builtin_ctzll(m);m&=m-1;}}if(n<6)continue;selected[0]=a;selected[1]=b;selected[2]=d;outer(0,V,n,-1);}}}}}
void finish(int a,int b,int c,int d,const U*V){int vv[N],n=0;for(int j=0;j<B;j++){U z=V[j];while(z){vv[n++]=64*j+__builtin_ctzll(z);z&=z-1;}}big++;int h=(mode==3)?6:4;
for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(xtype[vv[i]][vv[j]]==h){
 if(mode==3&&eis(vv[i],vv[j])<eis(c,d))continue;
 int W[N],t=0;for(int z=0;z<n;z++)if(xtype[vv[i]][vv[z]]==5&&xtype[vv[j]][vv[z]]==5)W[t++]=vv[z];if(t<3)continue;
 for(int x=0;x<t;x++)for(int y=x+1;y<t;y++)if(xtype[W[x]][W[y]]==4||xtype[W[x]][W[y]]==6)for(int z=y+1;z<t;z++){int v[]={xtype[W[x]][W[y]],xtype[W[x]][W[z]],xtype[W[y]][W[z]]};int r=0,bm=0;for(int tt:v){r+=(tt==4);bm+=(tt==6);}if(r==mode&&bm==3-mode)add({a,b,c,d,vv[i],vv[j],W[x],W[y],W[z]});}}}
void run(int lo,int hi){for(int a=lo;a<hi;a++)for(int b=a+1;b<N;b++)if(xtype[a][b]==6){int id=eis(a,b);bool ok=1;for(int t=0;t<24;t++)if(eis(G[t][a],G[t][b])<id){ok=0;break;}if(!ok)continue;seed++;U S[B];vector<int>vals;for(int j=0;j<B;j++){U z=S[j]=adj[1][a][j]&adj[1][b][j];while(z){vals.push_back(j*64+__builtin_ctzll(z));z&=z-1;}}
for(int c:vals){if(c<a)continue;U T[B];for(int j=0;j<B;j++)T[j]=S[j]&adj[1][c][j];for(int j=c/64;j<B;j++){U z=S[j]&adj[2][c][j];if(j==c/64)z&=(~0ull<<(c%64)) & ~(1ull<<(c%64));while(z){int d=j*64+__builtin_ctzll(z);z&=z-1;four++;U Y[B];int n=0;for(int f=0;f<B;f++)n+=__builtin_popcountll(Y[f]=T[f]&adj[1][d][f]);if(n>=5)finish(a,b,c,d,Y);}}}}}
int main(int ac,char**av){mode=atoi(av[1]);int lo=ac>2?atoi(av[2]):0,hi=ac>3?atoi(av[3]):N;init();if(mode<2)tripleStart(lo,hi);else run(lo,hi);for(auto&p:hset){printf("HALF:");for(int x:p)printf(" %d",x);puts("");}fprintf(stderr,"r=%d [%d,%d) anchors %lld triangles %lld four %lld embeddings %lld classes %zu\n",mode,lo,hi,seed,triangles,four,win,hset.size());}
