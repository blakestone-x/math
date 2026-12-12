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
int QG[48][N],mword[N],mpair[N][N],RV[N];vector<int>tom[448][N];
void syminit(){for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++)y=(y<<2)|((x>>(2*j))&3);RV[x]=y;int v=N;
for(int g=0;g<48;g++){int z=QG[g][x]=G[g%24][g>=24?y:x];v=min(v,z);if(z<448)tom[z][x].push_back(g);}mword[x]=v;}
for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)if(xtype[x][y]==5){int v=-1;for(int g=0;g<48;g++){int e=eis(QG[g][x],QG[g][y]);if(v<0||e<v)v=e;}mpair[x][y]=mpair[y][x]=v;}}
bool canonical(int*P,int n){int x=P[0],y=P[1];if(mword[P[n-1]]<x)return false;int base=eis(x,y);for(int j=0;j<n-1;j++)if(mpair[P[j]][P[n-1]]<base)return false;
 // The first two rows of the partial core are now minimal among all transforms: earlier pairs passed already.
 for(int i=0;i<n;i++)for(int g:tom[x][P[i]])if(g){int q[9];bool has=0;for(int j=0;j<n;j++){q[j]=QG[g][P[j]];has|=q[j]==y;}if(!has)continue;sort(q,q+n);if(lexicographical_compare(q,q+n,P,P+n))return false;}return true;}
void record(array<int,9>q){win++;array<int,9>can;can.fill(N);for(int t=0;t<24;t++){array<int,9>r;for(int i=0;i<9;i++)r[i]=G[t][q[i]];sort(r.begin(),r.end());can=min(can,r);}hset.insert(can);}


void add(array<int,9>q){record(q);for(int&v:q)v=RV[v];record(q);}
struct Occ {unsigned a,b,c,block;};unsigned wm[N];
bool plus1(Occ h,int x,Occ&o){unsigned m=wm[x],v=h.b&m;if((m&h.c)||(v&h.block))return false;unsigned newb=(v|v>>1|v>>2|v>>3)&0x111111u;
 o={h.a|m,h.b|(h.a&m),h.c|v,h.block|15u*newb};return true;}
int W[9],nas[4096],nanc=0;long long core[5],outerC[7],raw=0;
void extras(int d,const int*V,int n,Occ h){
 outerC[d]++;int need=6-d;if(n<need)return;
 for(int i=0;i<=n-need;i++){int x=V[i];Occ q;if(!plus1(h,x,q))continue;W[3+d]=x;if(need==1){array<int,9>s;copy(W,W+9,s.begin());add(s);continue;}
 int VV[4096],nn=0;auto row=xtype[x];for(int j=i+1;j<n;j++)if(row[V[j]])VV[nn++]=V[j];if(nn>=need-1)extras(d+1,VV,nn,q);
 }}
void start(int d,const U*S,int lo,Occ h,int first,int last){
 core[d]++;for(int w=lo/64;w<64;w++){U b=S[w];if(w==lo/64)b&=~0ull<<(lo%64);while(b){int x=w*64+__builtin_ctzll(b);b&=b-1;if(!d&&(x<first||x>=last||mword[x]!=x))continue;Occ q;if(!plus1(h,x,q))continue;
 U T[B];int pop=0;for(int i=0;i<B;i++)pop+=__builtin_popcountll(T[i]=S[i]&adj[1][x][i]);if(pop<8-d)continue;W[d]=x;if(d&& !canonical(W,d+1))continue;
 if(d!=2){start(d+1,T,x+1,q,first,last);continue;}
 core[3]++;int v[N],n=0;for(int i=0;i<B;i++){U z=T[i];while(z){v[n++]=64*i+__builtin_ctzll(z);z&=z-1;}}extras(0,v,n,q);
 }}}
int main(int ac,char**av){int lo=ac>1?atoi(av[1]):0,hi=ac>2?atoi(av[2]):N;init();syminit();for(int x=0;x<N;x++){bool ok=1;for(int g=0;g<24;g++)if(G[g][x]<x)ok=0;nas[x]=ok;for(int j=0;j<6;j++)wm[x]|=1u<<(4*j+word[x][j]);}
 U S[B];fill(S,S+B,~0ull);start(0,S,0,Occ{},lo,hi);for(auto&s:hset){printf("HALF:");for(int x:s)printf(" %d",x);puts("");}
 fprintf(stderr,"range %d %d cores",lo,hi);for(auto x:core)fprintf(stderr," %lld",x);fprintf(stderr," extra levels");for(auto x:outerC)fprintf(stderr," %lld",x);fprintf(stderr," completions %lld canonical %zu\n",win,hset.size());}
