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
struct Occ {unsigned a,b,c,block;};unsigned wm[N];
bool plus1(Occ h,int x,Occ&o){unsigned m=wm[x],v=h.b&m;if((m&h.c)||(v&h.block))return false;unsigned newb=(v|v>>1|v>>2|v>>3)&0x111111u;
 o={h.a|m,h.b|(h.a&m),h.c|v,h.block|15u*newb};return true;}


int root,blue[6],mode,first,last;U ex[N][B];long long visits[7]={},poss=0;int gh[N],minid[N];
array<int,9> row;int RV[N];long long ext[10],emb=0;
void record(){array<int,9>v=row;for(int i=0;i<N&&i<9;i++){int q=0;for(int j=0;j<9;j++)if(i!=j)q+=xtype[v[i]][v[j]]==6;if(q<3||q>5)return;}emb++;
for(int rev=0;rev<2;rev++){if(rev)for(int&v_:v)v_=RV[v_];array<int,9>best;best.fill(N);for(int g=0;g<24;g++){array<int,9>z;for(int j=0;j<9;j++)z[j]=toRaw(G[g][v[j]]);sort(z.begin(),z.end());best=min(best,z);}hset.insert(best);}}
void rest(int d,const U*R,int lo,Occ h){ext[d]++;unsigned must=d==8?(~h.b)&0xffffff:d==7?(~h.a)&0xffffff:0;for(int j=lo/64;j<B;j++){U x=R[j];if(j==lo/64)x&=~0ull<<(lo%64);while(x){int a=64*j+__builtin_ctzll(x);x&=x-1;if((wm[a]&must)!=must)continue;Occ v;if(!plus1(h,a,v))continue;row[d]=a;if(d==8){record();continue;}U T[B];int n=0;for(int k=j;k<B;k++){T[k]=R[k]&ex[a][k];n+=__builtin_popcountll(T[k]);}if(n>=8-d)rest(d+1,T,a+1,v);}}}
void star(int d,const U *S,const U *R,int lo,Occ h){if(d<0||d>5||mode<3||mode>5)abort();visits[d]++;
if(d==mode){int n=0;for(int i=0;i<B;i++)n+=__builtin_popcountll(R[i]);if(n>=8-mode){poss++;row[0]=root;for(int j=0;j<d;j++)row[j+1]=blue[j];rest(d+1,R,0,h);}return;}
for(int k=lo/64;k<B;k++){U z=S[k];if(k==lo/64)z&=(~0ull<<(lo%64));while(z){int x=64*k+__builtin_ctzll(z);z&=z-1;Occ v;if(!plus1(h,x,v))continue;
U T[B],F[B];int n=0;for(int j=0;j<B;j++){T[j]=S[j]&ex[x][j];F[j]=R[j]&ex[x][j];n+=__builtin_popcountll(F[j]);}if(n<8-mode)continue;blue[d]=x;star(d+1,T,F,x+1,v);}}}
int main(int ac,char**av){init();for(int x=0;x<N;x++){int v=N,z=0;for(int j=0;j<6;j++){z=4*z+(toRaw(x)>>(2*j)&3);wm[x]|=1u<<(4*j+word[x][j]);}z=toId[z];for(int g=0;g<24;g++)v=min(v,min(G[g][x],G[g][z]));minid[x]=v;RV[x]=z;for(int j=0;j<B;j++){gh[x]+=__builtin_popcountll(adj[2][x][j]);ex[x][j]=adj[0][x][j]|adj[2][x][j];}}
for(mode=3;mode<=5;mode++){for(int i=0;i<7;i++)visits[i]=0;poss=0;int lo=ac>1?atoi(av[1]):0,hi=ac>2?atoi(av[2]):N;for(root=lo;root<hi;root++)if(minid[root]==root){U S[B],V[B];for(int j=0;j<B;j++)S[j]=adj[2][root][j],V[j]=adj[0][root][j];for(int j=0;j<N;j++)if(make_pair(gh[j],minid[j])<make_pair(gh[root],minid[root])){S[j/64]&=~(1ull<<(j%64));V[j/64]&=~(1ull<<(j%64));}
Occ h;plus1(Occ{},root,h);star(0,S,V,0,h);}
printf("mode %d stars",mode);for(auto t:visits)printf(" %lld",t);printf(" leaves %lld\n",poss);fflush(stdout);}for(auto&s:hset){printf("HALF:");for(int x:s)printf(" %d",x);puts("");}fprintf(stderr,"extensions");for(auto v:ext)fprintf(stderr," %lld",v);fprintf(stderr," complete embeddings %lld halfsets %zu\n",emb,hset.size());}
