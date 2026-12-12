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
#ifdef _OPENMP
#include <omp.h>
#endif
int main(int ac,char**av){int k=atoi(av[1]);init(k);int S=oq.size(),GG=G.size();int s0=ac>2?atoi(av[2]):0,s1=ac>3?atoi(av[3]):S;
vector<int>a0(S),fr(S),to(S),inv(GG),canon,ls(S),rs(S);vector<array<int,12>> yy(S);
for(int g=0;g<GG;g++)for(int h=0;h<GG;h++){bool ok=1;for(int j=0;j<4;j++)if(G[h][G[g][j]]!=j)ok=0;if(ok)inv[g]=h;}
for(int i=0;i<S;i++){int a=i,h=0;for(int g=1;g<GG;g++)if(GO[g][i]<a)a=GO[g][i],h=g;a0[i]=a;to[i]=h;fr[i]=inv[h];if(a==i)canon.push_back(i);ls[i]=oq[i].full;rs[i]=oq[i].flip;for(int j=0;j<12;j++)yy[i][j]=sig[oq[i].xx[11-j]];}
vector<vector<int>> adj(S);long long total=0,labels=0;
#pragma omp parallel for schedule(dynamic,20) reduction(+:total,labels)
for(int v=0;v<(int)canon.size();v++){int a=canon[v];auto&o=oq[a];auto&V=adj[a];int l=ls[a],r=rs[a];for(int b=0;b<S;b++){if(ham(l,ls[b])!=10||ham(r,ls[b])!=10)continue;labels++;if(dist(o.m,oq[b].xx)!=10||dist(o.m,yy[b].data())!=10)continue;V.push_back(b);}total+=V.size();}
fprintf(stderr,"canonical %d/%d; Hamming neighbors %lld; directed edge representatives %lld\n",(int)canon.size(),S,labels,total);
long long edges=0,triangles=0,quads=0,one=0;
#pragma omp parallel for schedule(dynamic,10) reduction(+:edges,triangles,quads,one)
for(int v=0;v<(int)canon.size();v++){int a=canon[v];if(a<s0||a>=s1)continue;auto &list=adj[a];if(list.size()<3)continue;vector<int>fixed;for(int u=0;u<N;u++)if(B[u][a/64]>>(a%64)&1ull)fixed.push_back(u);if(fixed.empty())continue;
vector<U> nA((S+63)/64);for(int b:list)if(b>a)nA[b/64]|=1ull<<(b%64);
for(int b:list)if(b>a){vector<int>fb;for(int u:fixed)if(B[u][b/64]>>(b%64)&1ull)fb.push_back(u);if(fb.empty())continue;edges++;vector<int>X;
const auto &map=GO[fr[b]];for(int raw:adj[a0[b]]){int c=map[raw];if(c>b&&(nA[c/64]>>(c%64)&1ull))X.push_back(c);}
if(X.size()<2)continue;sort(X.begin(),X.end());for(int h=0;h+1<(int)X.size();h++){int cc=X[h];vector<int>fc;for(int u:fb)if(B[u][cc/64]>>(cc%64)&1ull)fc.push_back(u);if(fc.empty())continue;triangles++;auto &mo=GO[to[cc]],&nc=adj[a0[cc]];for(int t=h+1;t<(int)X.size();t++){int d=X[t];if(!binary_search(nc.begin(),nc.end(),mo[d]))continue;quads++;for(int u:fc)if(B[u][d/64]>>(d%64)&1ull){
#pragma omp critical
{printf("WIN k=%d fixed %d:",k,u);for(int z:{a,b,cc,d})printf(" (%d,%d)",oq[z].x,oq[z].y);puts("");fflush(stdout);exit(0);}one++;}}}}}
printf("type %d [%d,%d) viable edges %lld partial triangles %lld four-orbits %lld complete %lld\n",k,s0,s1,edges,triangles,quads,one);}
