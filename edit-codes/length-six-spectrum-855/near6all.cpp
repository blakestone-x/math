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


void add(array<int,9>q){record(q);for(int &v:q)v=RV[v];record(q);}
struct Occ {unsigned a,b,c,block;};unsigned wm[N];
bool plus1(Occ h,int x,Occ&o){unsigned m=wm[x],v=h.b&m;if((m&h.c)||(v&h.block))return false;unsigned newb=(v|v>>1|v>>2|v>>3)&0x111111u;
 o={h.a|m,h.b|(h.a&m),h.c|v,h.block|15u*newb};return true;}


int X[9];long long nodes[8],tails=0;
void extras(const U *S,Occ h){vector<int>V;unsigned must=~h.a&0xffffff;for(int k=0;k<B;k++){U v=S[k];while(v){int y=k*64+__builtin_ctzll(v);v&=v-1;if((wm[y]&must)==must)V.push_back(y);}}for(int i=0;i<(int)V.size();i++){int y=V[i];Occ q;if(!plus1(h,y,q))continue;unsigned need=~q.b&0xffffff;for(int j=i+1;j<(int)V.size();j++){int z=V[j];if((wm[z]&need)!=need||ham(y,z)!=5||xtype[y][z]==5)continue;Occ p;if(!plus1(q,z,p))continue;array<int,9>a;copy(X,X+7,a.begin());a[7]=y;a[8]=z;add(a);tails++;}}}
void dfs(int d,const U*S,int lo,Occ h){nodes[d]++;int need=7-d;for(int w=lo/64;w<B;w++){U z=S[w];if(w==lo/64)z&=~0ull<<(lo%64);while(z){int x=64*w+__builtin_ctzll(z);z&=z-1;if(!d&&mword[x]!=x)continue;Occ q;if(!plus1(h,x,q))continue;X[d]=x;if(d&&!canonical(X,d+1))continue;U T[B];int n=0;for(int k=0;k<B;k++)n+=__builtin_popcountll(T[k]=S[k]&adj[1][x][k]);if(n<need-1+2)continue;if(need==1){nodes[7]++;extras(T,q);}else dfs(d+1,T,x+1,q);}}}
int main(){init();syminit();for(int x=0;x<N;x++)for(int j=0;j<6;j++)wm[x]|=1u<<(4*j+word[x][j]);U S[B];fill(S,S+B,~0ull);dfs(0,S,0,Occ{});int hist[7]={};for(auto&s:hset){int m=6;for(int i=0;i<9;i++)for(int j=0;j<i;j++)m=min(m,ed(s[i],s[j]));hist[m]++;printf("SET %d",m);for(int x:s)printf(" %d",x);puts("");}fprintf(stderr,"core nodes");for(auto t:nodes)fprintf(stderr," %lld",t);fprintf(stderr," raw embeddings %lld oriented halfsets %zu minED",tails,hset.size());for(auto n:hist)fprintf(stderr," %d",n);fputc('\n',stderr);}
