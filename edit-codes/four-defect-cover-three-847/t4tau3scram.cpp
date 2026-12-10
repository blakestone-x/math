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
int toRaw(int x){return (37*x+1327)&4095;} int toId[N];
int ham(int a,int b){int z=toRaw(a)^toRaw(b);return __builtin_popcount((z|z>>1)&0x555);}
int ed(int a,int b){int p[7],q[7];for(int j=0;j<=6;j++)p[j]=j;for(int i=1;i<=6;i++){q[0]=i;for(int j=1;j<=6;j++)q[j]=min({q[j-1]+1,p[j]+1,p[j-1]+(word[a][i-1]!=word[b][j-1])});copy(q,q+7,p);}return p[6];}
int eis(int a,int b){return (min(a,b)<<12)|max(a,b);}
void init(){for(int i=0;i<N;i++)toId[toRaw(i)]=i;array<int,4>p={0,1,2,3};int t=0;do{for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++){word[x][j]=toRaw(x)>>(10-2*j)&3;sq[x][word[x][j]]|=1<<j;y=4*y+p[word[x][j]];}G[t][x]=toId[y];}t++;}while(next_permutation(p.begin(),p.end()));
for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){int h=ham(a,b);if(h>=4&&ed(a,b)==h){xtype[a][b]=xtype[b][a]=h;adj[h-4][a][b/64]|=1ull<<(b%64);adj[h-4][b][a/64]|=1ull<<(a%64);}}}
int QG[48][N],mword[N],mpair[N][N],RV[N];vector<int>tom[N];
void syminit(){for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++)y=(y<<2)|((toRaw(x)>>(2*j))&3);y=toId[y];RV[x]=y;int v=N;
for(int g=0;g<48;g++){int z=QG[g][x]=G[g%24][g>=24?y:x];v=min(v,z);}mword[x]=v;for(int g=0;g<48;g++)if(QG[g][x]==v)tom[x].push_back(g);}
for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)if(xtype[x][y]==5){int v=-1;for(int g=0;g<48;g++){int e=eis(QG[g][x],QG[g][y]);if(v<0||e<v)v=e;}mpair[x][y]=mpair[y][x]=v;}}
bool canonical(int*P,int n){int x=P[0],y=P[1];if(mword[P[n-1]]<x)return false;int base=eis(x,y);for(int j=0;j<n-1;j++)if(mpair[P[j]][P[n-1]]<base)return false;
 // The first two rows of the partial core are now minimal among all transforms: earlier pairs passed already.
 for(int i=0;i<n;i++)if(mword[P[i]]==x)for(int g:tom[P[i]])if(g){int q[9];bool has=0;for(int j=0;j<n;j++){q[j]=QG[g][P[j]];has|=q[j]==y;}if(!has)continue;sort(q,q+n);if(lexicographical_compare(q,q+n,P,P+n))return false;}return true;}
void record(array<int,9>q){win++;array<int,9>can;can.fill(N);for(int t=0;t<24;t++){array<int,9>r;for(int i=0;i<9;i++)r[i]=toRaw(G[t][q[i]]);sort(r.begin(),r.end());can=min(can,r);}hset.insert(can);}


void add(array<int,9>q){record(q);for(int &v:q)v=RV[v];record(q);}
struct Occ {unsigned a,b,c,block;};unsigned wm[N];
bool plus1(Occ h,int x,Occ&o){unsigned m=wm[x],v=h.b&m;if((m&h.c)||(v&h.block))return false;unsigned newb=(v|v>>1|v>>2|v>>3)&0x111111u;
 o={h.a|m,h.b|(h.a&m),h.c|v,h.block|15u*newb};return true;}

int X[9],ismin[N];U all[N][B];long long core[7],trip=0,ev=0,v1=0,v2=0,witnesses=0; // pilot optionally audited by full DP
struct Wd{int x,r,b,q;Occ o;};bool operator<(Wd a,Wd b){return a.q==b.q?a.x<b.x:a.q<b.q;}
int tag[N];Wd scratch[N];
void hook(const U*E,Occ h){Wd A[N];int n=0;for(int w=0;w<B;w++){U z=E[w];while(z){int x=64*w+__builtin_ctzll(z);z&=z-1;Occ v;if(!plus1(h,x,v))continue;int r=0,b=0;for(int i=0;i<6;i++){int g=xtype[x][X[i]];r+=g==4;b+=g==6;}if(r>4||b>4||!r&&!b||r+b>6)continue;A[n++]={x,r,b,r+b,v};}}
 if(n<3)return;ev+=n;
 for(int i=0;i<n;i++){auto a=A[i];if(a.q>2)continue;int x=a.x;v1++;
 // After the seventh row, every still-absent letter must occur in BOTH remaining rows.
 unsigned must=(~a.o.a)&0xffffff;
 for(int j=0;j<n;j++){auto b=A[j];if(!(a<b)||a.q+2*b.q>8)continue;int y=b.x;if((wm[y]&must)!=must)continue;
 int g=xtype[x][y];if(!g)continue;int r=a.r+b.r+(g==4),bl=a.b+b.b+(g==6);if(r>4||bl>4||r+bl+b.q>8)continue;Occ v;if(!plus1(a.o,y,v))continue;v2++;
 // Scan the remaining halfwords in the same prefiltered file. The last row must hit every underfull cell.
 unsigned demand=(~v.b)&0xffffff;
 for(int k=0;k<n;k++){auto d=A[k];if(!(b<d)||(wm[d.x]&demand)!=demand)continue;int u=xtype[x][d.x],v_=xtype[y][d.x];if(!u||!v_)continue;
 if(r+d.r+(u==4)+(v_==4)!=4||bl+d.b+(u==6)+(v_==6)!=4)continue;Occ f;if(!plus1(v,d.x,f))continue;array<int,9>s{};copy(X,X+6,s.begin());s[6]=x;s[7]=y;s[8]=d.x;add(s);
 }}}}
void dfs6(int d,const U*S,const U*E,int lo,Occ h,int first,int last){core[d]++;int need=6-d;for(int w=lo/64;w<B;w++){U b=S[w];if(w==lo/64)b&=~0ull<<(lo%64);while(b){int x=64*w+__builtin_ctzll(b);b&=b-1;if(!d&&(x<first||x>=last||mword[x]!=x))continue;Occ q;if(!plus1(h,x,q))continue;X[d]=x;if(d&& !canonical(X,d+1))continue;U T[B],F[B];
 if(need==1){for(int j=0;j<B;j++)F[j]=E[j]&all[x][j];core[6]++;hook(F,q);continue;}
 int nc=0;for(int j=w;j<B;j++)nc+=__builtin_popcountll(T[j]=S[j]&adj[1][x][j]);if(nc<need-1)continue;for(int j=0;j<B;j++)F[j]=E[j]&all[x][j];dfs6(d+1,T,F,x+1,q,first,last);
 }}}
int main(int ac,char**av){int lo=ac>1?atoi(av[1]):0,hi=ac>2?atoi(av[2]):N;init();syminit();for(int x=0;x<N;x++){bool ok=1;for(int g=0;g<24;g++)if(G[g][x]<x)ok=0;ismin[x]=ok;for(int j=0;j<6;j++)wm[x]|=1u<<(4*j+word[x][j]);for(int j=0;j<B;j++)all[x][j]=adj[0][x][j]|adj[1][x][j]|adj[2][x][j];}
 U S[B];fill(S,S+B,~0ull);dfs6(0,S,S,0,Occ{},lo,hi);for(auto&s:hset){printf("HALF:");for(int x:s)printf(" %d",x);puts("");}fprintf(stderr,"range %d %d pure",lo,hi);for(auto x:core)fprintf(stderr," %lld",x);fprintf(stderr," valid-ext-total %lld first %lld penultimate %lld embeddings %lld classes %zu\n",ev,v1,v2,win,hset.size());}

