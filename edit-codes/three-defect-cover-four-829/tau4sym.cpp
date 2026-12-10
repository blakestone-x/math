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

int X[9],ismin[N],FB[4096],BB[4096];U exc[N][B];long long core[6],q1visit=0,early=0,three=0,term=0;
struct Cand{int w,t,r;Occ o;};
void finish(int a,int b,Cand c,Occ e,int red,int blue){
 unsigned req=(~e.b)&0xffffff;int l=req&4095,h=req>>12,base=BB[l]*64+BB[h],fm=FB[l]*64+FB[h];
 for(int bits=fm;;bits=(bits-1)&fm){int z=base|bits;int xx=xtype[a][z],yy=xtype[b][z],zz=xtype[c.w][z];if(xx&&yy&&zz){int r=red+(xx==4)+(yy==4)+(zz==4),s=blue+(xx==6)+(yy==6)+(zz==6);if(r<=3&&s<=3){int u=0,v=0;bool ok=1;for(int i=0;i<5;i++){int f=xtype[X[i]][z];if(!f){ok=0;break;}u+=(f==4);v+=(f==6);}int q=u+v;if(ok&&r+u==3&&s+v==3&&(q>c.t||q==c.t&&z>c.w)){array<int,9>T{};copy(X,X+5,T.begin());T[5]=a;T[6]=b;T[7]=c.w;T[8]=z;add(T);}}}if(!bits)break;}}
void hook(const U*P,const U*D,Occ h){Cand A[N];int n=0,m=0;
 for(int j=0;j<B;j++){U v=P[j];while(v){int x=64*j+__builtin_ctzll(v);v&=v-1;Occ o;if(!plus1(h,x,o))continue;int r=0;for(int i=0;i<5;i++)r+=xtype[X[i]][x]==4;A[n++]={x,1,r,o};}}if(n<2)return;m=n;q1visit+=n;bool init2=0;
 for(int i=0;i<n-1;i++){auto a=A[i];for(int j=i+1;j<n;j++){auto b=A[j];int g=xtype[a.w][b.w];if(!g)continue;Occ o;if(!plus1(a.o,b.w,o))continue;int r=a.r+b.r+(g==4),s=2-a.r-b.r+(g==6);if(r>3||s>3)continue;unsigned must=(~o.a)&0xffffff;early++;
 if(!init2&&g==5){for(int w=0;w<B;w++){U z=D[w];while(z){int c=64*w+__builtin_ctzll(z);z&=z-1;Occ t;if(!plus1(h,c,t))continue;int rr=0;for(int k=0;k<5;k++)rr+=xtype[X[k]][c]==4;A[m++]={c,2,rr,t};}}init2=1;}
 int ub=g==5?m:n;for(int k=j+1;k<ub;k++){Cand c=A[k];if((wm[c.w]&must)!=must)continue;int u=xtype[a.w][c.w],v=xtype[b.w][c.w];if(!u||!v)continue;int rr=r+c.r+(u==4)+(v==4),ss=s+c.t-c.r+(u==6)+(v==6);if(rr>3||ss>3||rr+ss+c.t>6)continue;Occ f;if(!plus1(o,c.w,f))continue;three++;finish(a.w,b.w,c,f,rr,ss);}
 }}}
void dfs(int d,const U*S,const U*P,const U*D,int lo,Occ h,int first,int last){core[d]++;int rem=5-d;
for(int w=lo/64;w<B;w++){U z=S[w];if(w==lo/64)z&=~0ull<<(lo%64);while(z){int x=64*w+__builtin_ctzll(z);z&=z-1;if(!d&&(x<first||x>=last||mword[x]!=x))continue;Occ q;if(!plus1(h,x,q))continue;X[d]=x;if(d&& !canonical(X,d+1))continue;U T[B],P2[B],D2[B];int ol=0;
for(int k=0;k<B;k++){U a=adj[1][x][k],b=exc[x][k];T[k]=S[k]&a;P2[k]=(P[k]&a)|(S[k]&b);D2[k]=(D[k]&a)|(P[k]&b);if(rem==1)ol+=__builtin_popcountll(P2[k]);}
if(rem==1){core[5]++;if(ol>=2)hook(P2,D2,q);}else dfs(d+1,T,P2,D2,x+1,q,first,last);
}}}
int main(int ac,char**av){int lo=ac>1?atoi(av[1]):0,hi=ac>2?atoi(av[2]):N;init();syminit();for(int y=0;y<4096;y++){for(int j=0;j<3;j++){int t=(y>>(4*j))&15;if(!t)FB[y]|=3<<(4-2*j);else if((t&(t-1))==0)BB[y]|=__builtin_ctz(t)<<(4-2*j);}}
for(int x=0;x<N;x++){bool ok=1;for(int g=0;g<24;g++)if(G[g][x]<x)ok=0;ismin[x]=ok;for(int j=0;j<6;j++)wm[x]|=1u<<(4*j+word[x][j]);for(int j=0;j<B;j++)exc[x][j]=adj[0][x][j]|adj[2][x][j];}
U S[B],Z[B]={};fill(S,S+B,~0ull);dfs(0,S,Z,Z,0,Occ{},lo,hi);for(auto&s:hset){printf("HALF:");for(int x:s)printf(" %d",x);puts("");}fprintf(stderr,"range %d %d pure",lo,hi);for(auto x:core)fprintf(stderr," %lld",x);fprintf(stderr," q1 %lld early %lld three %lld embeddings %lld classes %zu\n",q1visit,early,three,win,hset.size());}
