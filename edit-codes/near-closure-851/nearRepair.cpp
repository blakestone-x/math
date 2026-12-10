#include <algorithm>
#include <array>
#include <cstdio>
#include <string>
#include <vector>
#include <cassert>
using namespace std;using U=unsigned long long;constexpr int L=12;
struct W{unsigned raw=0,eq[4]{};int a[12]{};};
W enc(unsigned n){W w;w.raw=n;for(int j=0;j<L;j++){w.a[j]=(n>>(22-2*j))&3;w.eq[w.a[j]]|=1<<j;}return w;}
int ham(const W&a,const W&b){unsigned z=a.raw^b.raw;return __builtin_popcount((z|z>>1)&0x555555);}
int ed(const W&a,const W&b){unsigned v=~0u,m=0;int d=L;for(int i=0;i<L;i++){unsigned e=a.eq[b.a[i]],h=(((e&v)+v)^v)|e,j=e|m,p=m|~(h|v),n=v&h;d+=((p>>11)&1)-((n>>11)&1);p=2*p+1;n*=2;v=n|~(j|p);m=j&p;}return d;}
int K;array<W,9>A;vector<W>C;int inc[12][4],ct[12][4],oc[12],gs[9],fr[12],tag[12];long long calls=0,raw=0,neigh=0,depth[10],wins=0,nIn=0;unsigned char adjm[1]{};
void gen(int d,unsigned n){if(d==12){raw++;W w=enc(n);for(int i=0;i<K;i++)if(ed(A[i],w)!=10)return;C.push_back(w);return;}int pos=fr[d];for(int l=0;l<4;l++){if(!(tag[pos]>>l&1))continue;bool ok=1;for(int i=0;i<K;i++){gs[i]+=(A[i].a[pos]==l);if(gs[i]>2||gs[i]+11-d<2)ok=0;}if(ok)gen(d+1,n|unsigned(l)<<(22-2*pos));for(int i=0;i<K;i++)gs[i]-=(A[i].a[pos]==l);}}
bool balanced(int d,const W&w){for(int j=0;j<12;j++)if(ct[j][w.a[j]]>=3||(ct[j][w.a[j]]==2&&oc[j]))return false;return true;}
void add(const W&w,int z){for(int j=0;j<12;j++){int&v=ct[j][w.a[j]];if(z<0&&v==3)oc[j]--;v+=z;if(z>0&&v==3)oc[j]++;}}
vector<vector<U>>E;int blocks;void dfs(int d,const vector<U>&s){depth[d]++;
if(d==9){printf("WIN");for(auto&w:A){printf(" ");for(int c:w.a)printf("%d",c);}puts("");fflush(stdout);wins++;return;}for(int j=0;j<blocks;j++){U v=s[j];while(v){int k=__builtin_ctzll(v)+64*j;v&=v-1;if(!balanced(d,C[k]))continue;A[d]=C[k];if(d==8){dfs(9,s);continue;}vector<U>t(blocks);int tot=0;for(int b=j;b<blocks;b++)tot+=__builtin_popcountll(t[b]=s[b]&E[k][b]);if(tot<8-d)continue;add(C[k],1);dfs(d+1,t);add(C[k],-1);}}}
int main(int ac,char**av){K=atoi(av[1]);char q[32];int mx=0;while(scanf("%16s",q)==1){nIn++;for(int i=0;i<K;i++){if(i)assert(scanf("%16s",q)==1);unsigned n=0;for(int j=0;j<12;j++)n=4*n+q[j]-'0';A[i]=enc(n);}fill_n(&ct[0][0],48,0);fill(oc,oc+12,0);for(int i=0;i<K;i++)add(A[i],1);for(int j=0;j<12;j++){fr[j]=j;tag[j]=0;for(int h=0;h<4;h++)if(ct[j][h]<2||(ct[j][h]==2&&!oc[j]))tag[j]|=1<<h;}sort(fr,fr+12,[&](int a,int b){return __builtin_popcount(tag[a])<__builtin_popcount(tag[b]);});C.clear();gen(0,0);mx=max(mx,int(C.size()));neigh+=C.size();blocks=(C.size()+63)/64;E.assign(C.size(),vector<U>(blocks));if(K<8)for(int i=0;i<(int)C.size();i++)for(int j=i+1;j<(int)C.size();j++)if(ham(C[i],C[j])==10&&ed(C[i],C[j])==10)E[i][j/64]|=1ull<<(j%64);
vector<U>v(blocks,~0ull);if(C.size()%64)v.back()=(1ull<<(C.size()%64))-1;dfs(K,v);}
printf("fixed %d anchor sets %lld Hamming-balanced neighbor candidates %lld geodesic neighbors %lld max pool %d search nodes",K,nIn,raw,neigh,mx);for(int i=K;i<=9;i++)printf(" %lld",depth[i]);printf(" full extensions %lld\n",wins);}
