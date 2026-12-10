#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <array>
#include <vector>
#include <cstring>
#include <cstdint>
using namespace std;using U=uint64_t;
const int N=4096;int sig[4],W[N][6],F[N][12],M[N][4],fid[N],idmap[N][N],P[9],ct[6][4],gidx[N],gmin[N];U A[N][64];
struct O{int x,y,xx[12],full,flip,m[4];};vector<O> oq;vector<array<int,4>> G;vector<array<int,N>> GA;vector<vector<int>> GO;vector<vector<U>> B;
int lo=0,hi=4096;long long cnt[9]={}, nplanes=0,nedges=0,hs=0,eds=0;
int enc(const int*x,int n){int a=0;for(int i=0;i<n;i++)a=a*4+x[i];return a;}
int ham(int a,int b){int z=a^b;return __builtin_popcount((z|(z>>1))&0x555555);}
int dist(const int*m,const int*y){unsigned vp=~0u,vm=0;int s=12;for(int j=0;j<12;j++){unsigned eq=m[y[j]],xv=eq|vm,xh=(((eq&vp)+vp)^vp)|eq,ph=vm|~(xh|vp),mh=vp&xh;s+=(int)(ph>>11&1)-(int)(mh>>11&1);ph=ph*2+1;mh*=2;vp=mh|~(xv|ph);vm=ph&xv;}return s;}
void init(int k){for(int i=0;i<4;i++)sig[i]=i;if(k>0)swap(sig[0],sig[1]);if(k>1)swap(sig[2],sig[3]);array<int,4>s={0,1,2,3};do{bool ok=1;for(int i=0;i<4;i++)if(s[sig[i]]!=sig[s[i]])ok=0;if(ok)G.push_back(s);}while(next_permutation(s.begin(),s.end()));
for(int i=0;i<N;i++){int x=i;for(int j=5;j>=0;j--){F[i][j]=W[i][j]=x%4;F[i][11-j]=sig[x%4];x/=4;}for(int j=0;j<12;j++)M[i][F[i][j]]|=1u<<j;fid[i]=enc(F[i],12);}
GA.resize(G.size());for(int i=0;i<N;i++){gmin[i]=i;for(int t=0;t<(int)G.size();t++){int b=0;for(int j=0;j<6;j++)b=4*b+G[t][W[i][j]];GA[t][i]=b;if(b<gmin[i])gmin[i]=b,gidx[i]=t;}}
for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(ham(i,j)==5){if(dist(M[i],F[j])==10)A[i][j/64]|=1ull<<(j%64);
O o{};int yy[12];for(int z=0;z<6;z++){o.xx[z]=W[i][z];o.xx[11-z]=sig[W[j][z]];yy[z]=W[j][z];yy[11-z]=sig[W[i][z]];}for(int z=0;z<12;z++)o.m[o.xx[z]]|=1u<<z;if(dist(o.m,yy)==10){o.full=enc(o.xx,12);o.flip=enc(yy,12);o.x=i;o.y=j;idmap[i][j]=idmap[j][i]=oq.size();oq.push_back(o);}}
int S=oq.size(),ct=(S+63)/64;GO.resize(G.size());for(int t=0;t<(int)G.size();t++){GO[t].resize(S);for(int i=0;i<S;i++){auto&o=oq[i];GO[t][i]=idmap[GA[t][o.x]][GA[t][o.y]];}}
B.resize(N);for(int i=0;i<N;i++){B[i].resize(ct);if(gmin[i]!=i)continue;for(int j=0;j<S;j++){auto &o=oq[j];if(ham(fid[i],o.full)==10&&dist(M[i],o.xx)==10)B[i][j/64]|=1ull<<(j%64);}}
for(int i=0;i<N;i++)if(gmin[i]!=i){auto &tmp=B[gmin[i]];auto &g=GO[gidx[i]];for(int j=0;j<S;j++)if((tmp[g[j]/64]>>(g[j]%64))&1ull)B[i][j/64]|=1ull<<(j%64);}
fprintf(stderr,"orbits %d; built adjacency\n",S);}
long long h1=0,h2=0,pass=0,ge=0,tri=0;int wx[9];
void triples(const vector<int>&s){int m=s.size();if(m<3)return;cnt[3]++;h1+=m;h2+=1ll*m*(m-1)/2;
vector<int>ls(m),rs(m);for(int i=0;i<m;i++){ls[i]=oq[s[i]].full;rs[i]=oq[s[i]].flip;}
vector<vector<int>> G(m);for(int a=1;a<m;a++){int l=ls[a],r=rs[a];auto &o=oq[s[a]];for(int b=0;b<a;b++){int p=ls[b];if(ham(l,p)!=10||ham(r,p)!=10)continue;pass++;
auto &v=oq[s[b]];if(dist(o.m,v.xx)!=10)continue;int yy[12];for(int j=0;j<12;j++)yy[j]=sig[v.xx[11-j]];if(dist(o.m,yy)!=10)continue;ge++;
auto&la=G[a]; auto&lb=G[b];int i=0,j=0;while(i<(int)la.size()&&j<(int)lb.size()){if(la[i]<lb[j])i++;else if(la[i]>lb[j])j++;else {int c=la[i];printf("WIN:");for(int t=0;t<3;t++)printf(" f%d",P[t]);for(int t:{a,b,c})printf(" (%d,%d)",oq[s[t]].x,oq[s[t]].y);puts("");fflush(stdout);exit(0);}}la.push_back(b);}}}
void dfs(int depth,const U*C,vector<U>& ob,const vector<int>&list){cnt[depth]++;for(int s=0;s<64;s++){U v=C[s];while(v){int bit=__builtin_ctzll(v);v&=v-1;int x=64*s+bit;if(depth==0&&(x<lo||x>=hi||gmin[x]!=x))continue;
bool ok=1;for(int j=0;j<6;j++)if(ct[j][W[x][j]]>=3){ok=0;break;}if(!ok)continue;P[depth]=x;

U T[64];fill(T,T+s,0);T[s]=v&A[x][s];int pop=__builtin_popcountll(T[s]);for(int j=s+1;j<64;j++){T[j]=C[j]&A[x][j];pop+=__builtin_popcountll(T[j]);}if(pop+1+depth<3)continue;
for(int j=0;j<6;j++)ct[j][W[x][j]]++;if(depth==0)dfs(1,T,B[x],list);else if(depth==1){vector<U>nb(ob.size());for(int i=0;i<(int)nb.size();i++)nb[i]=ob[i]&B[x][i];dfs(2,T,nb,list);}
else if(depth==2){vector<int>l;for(int i=0;i<(int)ob.size();i++){U f=ob[i]&B[x][i];while(f){l.push_back(64*i+__builtin_ctzll(f));f&=f-1;}}triples(l);}else{vector<int>l;for(int z:list)if(B[x][z/64]>>(z%64)&1ull)l.push_back(z);if(l.size()>=2)dfs(4,T,ob,l);}for(int j=0;j<6;j++)ct[j][W[x][j]]--;}}}
int main(int ac,char**av){int k=atoi(av[1]);if(ac>2)hi=atoi(av[2]);if(ac>3)lo=atoi(av[3]); init(k);U all[64];fill(all,all+64,~0ull);vector<U>nb;vector<int>l;dfs(0,all,nb,l);printf("members %lld pairs %lld ham %lld geodesic %lld: ",h1,h2,pass,ge);printf("type %d [%d,%d):",k,lo,hi);for(int i=0;i<6;i++)printf(" %lld",cnt[i]);printf("; viable %lld memberships %lld ham_pairs %lld edit_pairs %lld\n",nplanes,nedges,hs,eds);}
