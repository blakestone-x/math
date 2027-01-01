// Exact finite subgroup enumeration: non-Case-I lattice crosspolytopes in dimension six.
// Every check uses integers. See accompanying proof for the completeness induction.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int DIM=6, MAXN=687, CASEMAX=210, FREECASEMAX=194;
using V=array<int,DIM>; using W6=array<int64_t,DIM>; using M=array<W6,DIM>;
struct Group { M Q{}; V gen{}; bool cyclic=false, case1=false; int minlee=0; vector<V> elements; vector<uint64_t> packed; array<uint64_t,36> pairSig{}; };
struct Bucket { vector<Group> gs; unordered_set<uint64_t> cyclic_keys; unordered_map<uint64_t,vector<int>> noncyclic_hash; };
array<Bucket,MAXN+1> B;
array<int,MAXN+1> sp{}; array<bool,MAXN+1> need{},asparent{};
long long extCandidates=0,extTests=0,basePrefixes=0,baseRaw=0,baseAccepted=0,baseFreeAccepted=0,totalNC=0,totalNCFree=0,totalNCCyclic=0;int maxNCOrd=0,maxNCFree=0;
int mod(int64_t a,int p){int x=a%p;return x<0?x+p:x;}
int inv(int a,int p){for(int b=1;b<p;b++)if(a*b%p==1)return b;abort();}
int lee(int a,int N){return min(a,N-a);}
int gcdV(const V&v,int N){for(int x:v)N=gcd(N,x);return N;}
int rowgcd(const M&Q,int i,int N){int64_t d=N;for(int64_t x:Q[i])d=gcd(d,x);return (int)d;}
uint64_t pack(const V&v){uint64_t s=0;for(int x:v){assert(0<=x&&x<1024);s=(s<<10)|unsigned(x);}return s;}
V sortedAbs(V a,int N){for(int&i:a)i=lee(mod(i,N),N);sort(a.begin(),a.end());return a;}
uint64_t canonCyclic(V a,int N,bool case1){
  uint64_t best=~uint64_t(0);
  if(case1){
    for(int x:a)if(gcd(x,N)==1){int u=inv(mod(x,N),N);V b{};for(int i=0;i<6;i++)b[i]=mod(u*a[i],N);best=min(best,pack(sortedAbs(b,N)));}
    assert(best!=~uint64_t(0));
  }else{
    for(int u=1;u<N;u++)if(gcd(u,N)==1){V b{};for(int i=0;i<6;i++)b[i]=mod(u*a[i],N);best=min(best,pack(sortedAbs(b,N)));}
  }
  return best;
}
vector<V> elements(const Group&G,int N){
 if(!G.cyclic)return G.elements;
 vector<V>E(N);for(int k=0;k<N;k++)for(int i=0;i<6;i++)E[k][i]=mod(k*G.gen[i],N);return E;
}
int directmin(const V&a,int N){
 int m=3*N;for(int k=1;k<=N/2;k++){int s=0;for(int x:a)s+=lee(k*x%N,N);m=min(m,s);}return m;
}
// Complete Case-I enumeration via a two-coordinate tail intersection.
void buildCase1(int N){
 const int K=N/2,A=K+1;
 vector<pair<int,int>> pairs;vector<int> first(A);
 for(int a=0;a<A;a++){first[a]=(int)pairs.size();for(int b=a;b<A;b++)pairs.push_back({a,b});}
 const int NP=pairs.size(), W=(NP+63)/64;
 vector<vector<int>> L(A,vector<int>(K));
 for(int a=0;a<A;a++)for(int k=0;k<K;k++)L[a][k]=lee(a*(k+1)%N,N);
 vector<uint64_t> mask((size_t)K*(N+1)*W);
 vector<int> count((size_t)K*(N+1));
 auto ptr=[&](int k,int t){return &mask[((size_t)k*(N+1)+t)*W];};
 for(int k=0;k<K;k++){
   for(int j=0;j<NP;j++){auto[a,b]=pairs[j];ptr(k,L[a][k]+L[b][k])[j/64]|=1ULL<<(j%64);}
   for(int t=N-1;t>=0;t--){auto d=ptr(k,t),s=ptr(k,t+1);for(int w=0;w<W;w++)d[w]|=s[w];}
   for(int t=0;t<=N;t++){auto z=ptr(k,t);int c=0;for(int w=0;w<W;w++)c+=__builtin_popcountll(z[w]);count[k*(N+1)+t]=c;}
 }
 vector<uint64_t> bits(W);vector<int> active(W),req(K);vector<int> p2(K),p3(K);
 for(int a=0;a<A;a++)for(int b=a;b<A;b++){
   for(int k=0;k<K;k++)p2[k]=L[1][k]+L[a][k]+L[b][k];
   for(int c=b;c<A;c++){
     ++basePrefixes;
     int min1=NP+1,min2=NP+1,k1=-1,k2=-1;
     bool reject=false;
     for(int k=0;k<K;k++){
       int t=N-p2[k]-L[c][k];req[k]=t;
       if(t<=0)continue;
       int pop=count[k*(N+1)+t];
       if(pop==0){reject=true;break;}
       if(pop<min1){min2=min1;k2=k1;min1=pop;k1=k;}
       else if(pop<min2){min2=pop;k2=k;}
     }
     if(reject)continue;
     int start=first[c],w0=start/64,m=0;
     auto u=(k1>=0?ptr(k1,req[k1]):ptr(0,0));
     auto v=(k2>=0?ptr(k2,req[k2]):ptr(0,0));
     for(int w=w0;w<W;w++){uint64_t z=u[w]&v[w];if(w==w0)z&=~0ULL<<(start%64);if(z){bits[w]=z;active[m++]=w;}}
     if(!m)continue;
     for(int k=0;k<K&&m;k++)if(k!=k1&&k!=k2&&req[k]>0){auto z=ptr(k,req[k]);int mm=0;for(int j=0;j<m;j++){int w=active[j];if((bits[w]&=z[w]))active[mm++]=w;}m=mm;}
     for(int j=0;j<m;j++){int w=active[j];auto z=bits[w];while(z){int digit=__builtin_ctzll(z);z&=z-1;int id=64*w+digit;assert(id<NP);auto[d,e]=pairs[id];V g{1,a,b,c,d,e};++baseRaw;
        uint64_t key=pack(sortedAbs(g,N));if(key!=canonCyclic(g,N,true))continue;
        assert(B[N].cyclic_keys.insert(key).second);
        int minimum=directmin(g,N);assert(minimum>=N);if(N>FREECASEMAX)assert(minimum==N);
        Group G;G.cyclic=G.case1=true;G.gen=g;G.minlee=minimum;
        for(int i=0;i<6;i++)G.Q[i][i]=N;for(int i=0;i<6;i++)G.Q[i][0]=g[i];
        B[N].gs.push_back(move(G));++baseAccepted;if(minimum>N)++baseFreeAccepted;
     }}
   }
 }
}
vector<V> nullspace(const M&Q,int D,int p,bool onlyFaithful){
 vector<V> rows;for(int i=0;i<6;i++)if(!onlyFaithful||rowgcd(Q,i,D)==1){V v{};for(int j=0;j<6;j++)v[j]=mod(Q[i][j],p);rows.push_back(v);}
 vector<int> piv;int r=0;
 for(int j=0;j<6;j++){
   int at=r;while(at<(int)rows.size()&&rows[at][j]==0)at++;if(at==(int)rows.size())continue;
   swap(rows[r],rows[at]);int invj=inv(rows[r][j],p);for(int k=0;k<6;k++)rows[r][k]=mod(rows[r][k]*invj,p);
   for(int l=0;l<(int)rows.size();l++)if(l!=r&&rows[l][j]){int a=rows[l][j];for(int k=0;k<6;k++)rows[l][k]=mod(rows[l][k]-a*rows[r][k],p);}
   piv.push_back(j);r++;
 }
 vector<V>Z;for(int j=0;j<6;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){
   V v{};v[j]=1;for(int l=0;l<r;l++)v[piv[l]]=mod(-rows[l][j],p);Z.push_back(v);
 }
 return Z;
}
uint64_t mix64(uint64_t x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
uint64_t fingerprint(const vector<V>&E,int N){
 uint64_t h=0;for(const auto&v:E)h+=mix64(pack(sortedAbs(v,N)));return h;
}
array<uint64_t,36> pairSignature(const vector<V>&E,int N){
 array<uint64_t,36> s{};
 for(const auto&v:E){V a{};for(int i=0;i<6;i++)a[i]=lee(v[i],N);for(int i=0;i<6;i++)for(int j=0;j<6;j++)s[6*i+j]+=mix64((uint64_t)a[i]*1024+a[j]);}
 return s;
}
// Hashes ONLY reject unequal invariants. Actual inclusion under a signed
// permutation of all six basis vectors, and equal subgroup sizes, proves equality.
bool equivalent(const M&Q,const array<uint64_t,36>&sig,const Group&G,int N){
 V p{},used{},o{},o2{};for(int i=0;i<6;i++){o[i]=rowgcd(Q,i,N);o2[i]=rowgcd(G.Q,i,N);}
 M rows{}; // each row is the residue vector of one basis generator
 for(int l=0;l<6;l++)for(int i=0;i<6;i++)rows[l][i]=mod(Q[i][l],N);
 function<bool(int)> go=[&](int i){
   if(i==6){
     for(int sign=0;sign<32;sign++){bool ok=true;
       for(int l=0;l<6;l++){V v{};for(int j=0;j<6;j++){int x=rows[l][j];if(j>0&&(sign&(1<<(j-1)))&&x)x=N-x;v[p[j]]=x;}
         if(!binary_search(G.packed.begin(),G.packed.end(),pack(v))){ok=false;break;}
       }
       if(ok)return true;
     }
     return false;
   }
   for(int j=0;j<6;j++)if(!used[j]&&o[i]==o2[j]){
     bool ok=true;for(int k=0;k<i;k++)if(sig[6*i+k]!=G.pairSig[6*j+p[k]]){ok=false;break;}
     if(ok){p[i]=j;used[j]=1;if(go(i+1))return true;used[j]=0;}
   }
   return false;
 };
 return go(0);
}
void extend(const Group&G,const vector<V>&E,int D,int p){
 int N=D*p;if(D==p){bool zero=false;for(int i=0;i<6;i++)if(rowgcd(G.Q,i,D)==D)zero=true;if(!zero)return;} // F_p^2 has a coordinate kernel; p^2 cyclic is Case I.
 auto Z=nullspace(G.Q,D,p,true);int z=Z.size();if(z==0)return;
 vector<V> EZ(E.size());for(size_t i=0;i<E.size();i++)for(int j=0;j<6;j++)EZ[i][j]=p*E[i][j];
 auto candidate=[&](V a){
   ++extCandidates;
   int pivot=0;while(pivot<6&&a[pivot]==0)pivot++;assert(pivot<6);int u=inv(a[pivot],p);for(int&i:a)i=mod(i*u,p);assert(a[pivot]==1);
   V v{};for(int i=0;i<6;i++){int64_t val=0;for(int j=0;j<6;j++)val+=G.Q[i][j]*a[j];v[i]=mod(val,N);}
   // Check not Case I independently of the nullspace construction.
   for(int i=0;i<6;i++)if(gcd(p*rowgcd(G.Q,i,D),v[i])==1)abort();
   int minimum=p*G.minlee;
   for(int k=1;k<=p/2;k++){
     V vk{};for(int j=0;j<6;j++)vk[j]=k*v[j]%N;
     for(const auto&h:EZ){
       int s=0;for(int j=0;j<6;j++){int x=h[j]+vk[j];if(x>=N)x-=N;s+=lee(x,N);}
       if(s<N)return;
       minimum=min(minimum,s);
     }
   }
   ++extTests;
   M Q{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)Q[i][j]=(j==pivot?v[i]:p*G.Q[i][j]);
   // Replacing pivot column by Q*a/p is exact; reducing numerator entries mod N adds integer vectors.
   // The resulting generating set still spans the superlattice, but reduced basis need not be a basis.
   // Keep the unreduced numerator for pivot to preserve the actual basis.
   for(int i=0;i<6;i++){int64_t val=0;for(int j=0;j<6;j++)val+=G.Q[i][j]*a[j];Q[i][pivot]=val;}
   vector<V>EE;EE.reserve(N);for(int k=0;k<p;k++){V vk{};for(int j=0;j<6;j++)vk[j]=k*v[j]%N;for(const auto&h:EZ){V x{};for(int j=0;j<6;j++){x[j]=h[j]+vk[j];if(x[j]>=N)x[j]-=N;}EE.push_back(x);}}
   // Test cyclic by finding an element of order N; no group classification oracle is used.
   V generator{};bool cy=false;
   for(const auto&h:EE)if(gcdV(h,N)==1){generator=h;cy=true;break;}
   if(cy){uint64_t key=canonCyclic(generator,N,false);if(!B[N].cyclic_keys.insert(key).second)return;}
   else{ /* tested below */ }
   Group H;H.Q=Q;H.cyclic=cy;H.case1=false;H.gen=generator;H.minlee=minimum;
   if(!cy){uint64_t fp=fingerprint(EE,N);auto& bucket=B[N].noncyclic_hash[fp];H.pairSig=pairSignature(EE,N);for(int id:bucket)if(equivalent(Q,H.pairSig,B[N].gs[id],N))return;bucket.push_back(B[N].gs.size());H.packed.reserve(N);for(auto&h:EE)H.packed.push_back(pack(h));sort(H.packed.begin(),H.packed.end());H.elements=move(EE);}
   B[N].gs.push_back(move(H));
 };
 // Enumerate one vector on each line of the nullspace. Coefficients before t zero, t one.
 for(int t=0;t<z;t++){
   function<void(int,V)> go=[&](int k,V a){if(k==z){candidate(a);return;}for(int c=0;c<p;c++){go(k+1,a);for(int j=0;j<6;j++)a[j]=(a[j]+Z[k][j])%p;}};
   go(t+1,Z[t]);
 }
}
int main(int argc,char**argv){
 int cap=MAXN;if(argc>1)cap=atoi(argv[1]);assert(cap>=195&&cap<=MAXN); bool dump=(argc>2&&string(argv[2])=="dump");
 for(int n=2;n<=cap;n++){if(!sp[n]){for(int k=n;k<=cap;k+=n)if(!sp[k])sp[k]=n;}}
 // Process all target sizes and their deterministic parent chains.
 for(int n=2;n<=cap;n++){need[n]=true;int d=n/sp[n];if(d>1)asparent[d]=true;}
 auto now=chrono::steady_clock::now();int maxOrd=CASEMAX,maxFree=FREECASEMAX;
 for(int N=2;N<=cap;N++)if(need[N]){
   long long priorE=extCandidates,priorT=extTests,priorP=basePrefixes,priorA=baseAccepted;
   int p=sp[N],D=N/p;
   if(D>1)for(const auto&G:B[D].gs){auto E=elements(G,D);extend(G,E,D,p);}
   int noncase=B[N].gs.size(),free=0,cy=0;
   for(const auto&G:B[N].gs){if(G.minlee>N)free++;if(G.cyclic)cy++;}
   totalNC+=noncase;totalNCFree+=free;totalNCCyclic+=cy;if(noncase){maxNCOrd=N;maxOrd=max(maxOrd,N);}if(free){maxNCFree=N;maxFree=max(maxFree,N);}
   if((N>CASEMAX&&noncase)||(N>FREECASEMAX&&free)){
      auto&G=B[N].gs[0];fprintf(stderr,"NEW ABOVE CASE-I THRESHOLD order %d nc=%d free=%d min=%d\n",N,noncase,free,G.minlee);
      for(auto&r:G.Q){for(auto a:r)fprintf(stderr,"%lld ",(long long)a);fprintf(stderr,"\n");}
   }
   if(N<=CASEMAX){
      buildCase1(N);
   }
   // Drop hash tables after construction, as no later parent writes this bucket.
   B[N].cyclic_keys.clear();B[N].cyclic_keys.rehash(0);B[N].noncyclic_hash.clear();B[N].noncyclic_hash.rehash(0);
   double sec=chrono::duration<double>(chrono::steady_clock::now()-now).count();
   fprintf(stdout,"N=%d p=%d parent=%d nc=%d (cy=%d free=%d) c1=%lld ext=%lld pass=%lld pref=%lld sec=%.3f\n",N,p,D,noncase,cy,free,baseAccepted-priorA,extCandidates-priorE,extTests-priorT,basePrefixes-priorP,sec);fflush(stdout);
 }
 if(dump){for(int n=2;n<=cap;n++)for(const auto&G:B[n].gs)if(!G.case1){printf("CLASS %d %d %d",n,G.minlee,(int)G.cyclic);for(auto&r:G.Q)for(auto a:r)printf(" %lld",(long long)a);printf("\n");}}
 printf("DONE cap=%d maxOrd=%d maxFree=%d maxNCOrd=%d maxNCFree=%d extCandidates=%lld extPass=%lld basePrefixes=%lld baseRaw=%lld baseAccepted=%lld baseFreeAccepted=%lld totalNC=%lld totalNCFree=%lld totalNCCyclic=%lld\n",cap,maxOrd,maxFree,maxNCOrd,maxNCFree,extCandidates,extTests,basePrefixes,baseRaw,baseAccepted,baseFreeAccepted,totalNC,totalNCFree,totalNCCyclic);
 if(cap==MAXN)assert(baseAccepted==410366&&baseFreeAccepted==108986);
}

