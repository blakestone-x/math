// E132: exact nonlifting circuits, color order and witness radius capacity.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using ll=long long;
using K=array<int,7>;
using P=array<ll,4>;
using Q=array<int,4>;
const int p=524287;
int inv[p];
int m(ll x){int r=x%p;return r+(r<0?p:0);}
template<class A> struct Hash{size_t operator()(A const&a)const{size_t h=0x517cc1b727220a95ull;for(int x:a)h=(h^x)*0x100000001b3ull;return h;}};
int lead(K const&a){for(int i=0;i<7;i++)if(a[i])return i;return 7;}
K canonical(K a){int j=lead(a);assert(j<7);int n=inv[a[j]];for(int&x:a)x=m(ll(x)*n);return a;}
K sub(K a,K const&b,int c){if(c)for(int j=0;j<7;j++)a[j]=m(a[j]-ll(c)*b[j]);return a;}
using Basis=vector<pair<int,K>>;
void insert(Basis &B,K a){
 for(auto&[j,b]:B)a=sub(a,b,a[j]);
 int j=lead(a);assert(j<7);a=canonical(a);
 for(auto&[k,b]:B)b=sub(b,a,b[j]);
 B.emplace_back(j,a);
}
const P old[4]={{1,0,0,0},{0,0,1,0},{1,2,1,0},{4,4,1,0}};
struct Pat{Q ix;int w;};
struct Raw{K k;array<int,7> g;vector<Pat>L;set<int>types;};
struct Dir{K k;array<int,7> g;vector<Raw>L;int n=0,c=0;};
struct R{K k;vector<int> J;int n=0,c=0;};
struct Out{ll planes=0,spans=0,rank4=0,order=0,hit=0;set<P>G;};
int wt(int n,int c){return 4*n+min(4,2*c);}
P linear(P a,P const&b,ll c=1){for(int j=0;j<4;j++)a[j]+=c*b[j];return a;}
P scale(P a,ll x){for(ll &y:a)y*=x;return a;}
P shifted(P a){assert(a[3]==0);return {0,a[0],a[1],a[2]};}
int sum(K const&k){return accumulate(k.begin(),k.end(),0);}
int at(K const&k,int j){return j==7?-sum(k):k[j];}
vector<Q> four(){
 vector<Q> F;for(int a=0;a<8;a++)for(int b=a+1;b<8;b++)for(int c=b+1;c<8;c++)for(int d=c+1;d<8;d++)F.push_back({a,b,c,d});return F;
}
array<int,7> gaps(K const&k){
 array<int,7> g;int x=-sum(k);for(int j=0;j<7;j++){g[j]=x;x+=k[6-j];}return g;
}
bool ok2(Dir const&a,Dir const&b){
 auto&x=a.g;auto&y=b.g;
 for(int i=0;i<7;i++)if(x[i]||y[i]){
  bool lo=0,hi=0;
  for(int j=0;j<7;j++){int s=x[i]*y[j]-y[i]*x[j];lo|=s<0;hi|=s>0;}
  if(!lo||!hi)return false;
 }
 return true;
}
bool ok3(Dir const&a,Dir const&b,Dir const&c){
 auto&x=a.g;auto&y=b.g;auto&z=c.g;
 for(int i=0;i<7;i++)for(int j=0;j<i;j++){
  int u=y[i]*z[j]-z[i]*y[j],v=z[i]*x[j]-x[i]*z[j],w=x[i]*y[j]-y[i]*x[j];
  if(!u&&!v&&!w)continue;
  bool lo=0,hi=0;for(int k=0;k<7;k++){int s=u*x[k]+v*y[k]+w*z[k];lo|=s<0;hi|=s>0;}
  if(!lo||!hi)return false;
 }
 return true;
}
void gen(vector<Dir>&L,array<int,8>const&C,Q const&I){
 const Q pats[]={{1,0,0,1},{2,1,0,1},{2,1,0,0},{3,1,0,2},{3,2,0,1},{3,2,1,0}};
 int b=find(C.begin(),C.end(),1)-C.begin(),d=find(C.begin(),C.end(),3)-C.begin();
 vector<Raw> A;unordered_map<K,int,Hash<K>> G;
 for(int typ=0;typ<6;typ++){
  int n=pats[typ][0]+1;
  Q r={};
  auto rec=[&](auto&&rec,int depth,int s)->void{
   if(depth!=n){for(int j=s;j<=8-(n-depth);j++){r[depth]=j;rec(rec,depth+1,j+1);}return;}
   int u=0;for(int j=0;j<n;j++)u+=C[r[j]]>=4;
   if(u<(typ?2:1))return;
   Q ix;array<int,8> B{};for(int j=0;j<4;j++){ix[j]=r[pats[typ][j]];B[ix[j]]+=j==0||j==3?2:-2;}
   B[b]++;B[d]--;K k;copy_n(B.begin(),7,k.begin());
   auto g=gaps(k);if(*min_element(g.begin(),g.end())>=0||*max_element(g.begin(),g.end())<=0)return;
   if(none_of(I.begin(),I.end(),[&](int j){return B[j]!=0;}))return;
   auto [it,f]=G.emplace(k,A.size());if(f)A.push_back({k,g,{},{}});
   auto &v=A[it->second];v.types.insert(typ);v.L.push_back({ix,typ?4:2});
  };
  rec(rec,0,0);
 }
 G.clear();
 for(auto&a:A){
  K k=a.k;for(int&v:k)v=m(v);k=canonical(k);
  auto [it,f]=G.emplace(k,L.size());if(f)L.push_back({k,a.g,{}});
  auto &v=L[it->second];v.c+=a.types.count(0);v.n+=a.types.size()-a.types.count(0);v.L.push_back(move(a));
 }
 stable_sort(L.begin(),L.end(),[](Dir const&a,Dir const&b){return (a.n>0)>(b.n>0);});
}
ll det3(ll M[3][3]){
 return M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])
       -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
       +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]);
}
struct Pencil{ll d;array<P,8>Y;array<ll,8>V;};
Pencil pencil(vector<Dir>const&L,array<int,3>const&B,array<int,8>const&C,Q const&I){
 ll S[3][4];P Z[3]={};
 for(int i=0;i<3;i++){
   auto const&k=L[B[i]].L[0].k;
   for(int j=0;j<4;j++)S[i][j]=at(k,I[j])/2;
   for(int j=0;j<8;j++)if(C[j]<4)Z[i]=linear(Z[i],old[C[j]],-at(k,j));
   for(ll &v:Z[i]){assert(!(v%2));v/=2;}
 }
 ll M[3][3],d=0;array<int,3>J{};int f;
 for(f=0;f<4;f++){
  for(int a=0,b=0;a<4;a++)if(a!=f)J[b++]=a;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)M[i][j]=S[i][J[j]];
  if((d=det3(M))!=0)break;
 }
 Pencil P0{d,{},{}};if(!d)return P0;
 P0.V[I[f]]=d;
 for(int j=0;j<3;j++){
  for(int i=0;i<3;i++)M[i][j]=-S[i][f];
  P0.V[I[J[j]]]=det3(M);
  for(int q=0;q<3;q++){
   for(int i=0;i<3;i++)M[i][j]=Z[i][q];
   P0.Y[I[J[j]]][q]=det3(M);
  }
  for(int i=0;i<3;i++)M[i][j]=S[i][J[j]];
 }
 for(int j=0;j<8;j++)if(C[j]<4)P0.Y[j]=scale(old[C[j]],d);
 return P0;
}
bool pos2(P const&v,int ord){
 auto[a,b,c,d]=v;assert(!d);
 return ord==1?(a+b+c>0||2*a+15*b+28*c>0||a+14*b+196*c>0):
 (1849*a+43*b+c>0||86*a+44*b+2*c>0||a+b+c>0);
}
bool root3(P const&v,int ord){
 auto[a,b,c,d]=v;
 P z=ord==1?P{a+b+c+d,3*a+16*b+29*c+42*d,3*a+29*b+224*c+588*d,a+14*b+196*c+2744*d}:
 P{79507*a+1849*b+43*c+d,5547*a+1935*b+87*c+3*d,129*a+87*b+45*c+3*d,a+b+c+d};
 return !z[0]||(*min_element(z.begin(),z.end())<0&&*max_element(z.begin(),z.end())>0);
}
map<ll,vector<ll>>divs;
vector<ll>const& dd(ll s){
 s=abs(s);auto [i,f]=divs.try_emplace(s);auto &v=i->second;
 if(f)for(ll j=1;j*j<=s;j++)if(s%j==0){v.push_back(j);if(j*j!=s)v.push_back(s/j);}
 return v;
}
map<P,bool>irr;
bool irreduc(P const&a){
 if(!a[0])return false;
 auto [it,f]=irr.try_emplace(a,true);if(!f)return it->second;
 auto[d,c,b,e]=a;
 for(ll n:dd(d))for(ll q:dd(e))if(gcd(n,q)==1)for(ll p:{n,-n}){
   __int128 x=p,y=q;
   if(d*y*y*y+c*x*y*y+b*x*x*y+e*x*x*x==0){it->second=false;return false;}
 }
 return true;
}
template<class A> void arr(A const&a){
 cout<<'[';bool first=true;for(auto c:a){if(!first)cout<<',';first=false;cout<<c;}cout<<']';
}
void emit(int ord,ll d,array<P,8>const&N,vector<Pat>const&A,vector<P>const&F){
 cout<<"{\"kind\":\"fiber\",\"ord\":"<<ord<<",\"d\":["<<d<<"],\"N\":[";
 bool first=true;for(auto&q:N){if(!first)cout<<',';first=false;arr(q);}
 cout<<"],\"A\":[";first=true;for(auto&q:A){if(!first)cout<<',';first=false;cout<<"{\"ix\":";arr(q.ix);cout<<",\"w\":"<<q.w<<'}';}
 cout<<"],\"K\":[";first=true;for(auto&q:F){if(!first)cout<<',';first=false;arr(q);}cout<<"]}\n";
}
const set<P> qExc={{-4,-2,1,0},{-2,0,1,0},{-4,2,1,0},{-4,-4,1,0},{-8,-4,1,0},{-4,0,3,0},{-8,0,1,0},{-8,-6,1,0},{-4,-1,1,0},{-2,-2,1,0},{-4,4,1,0},{-2,1,2,0},{-4,2,3,0},{-12,-8,1,0},{-4,4,5,0},{-1,1,1,0},{-4,-6,1,0},{-8,-8,1,0},{-4,-2,3,0},{-4,2,5,0},{-6,-3,1,0},{-8,0,3,0},{-2,2,3,0},{-2,2,1,0},{-2,3,1,0},{-4,1,1,0},{-4,1,2,0},{-12,-6,1,0},{-2,-3,1,0},{-2,-1,2,0},{-8,-4,3,0},{-4,-1,2,0},{-12,-2,1,0},{-4,6,3,0},{-4,8,3,0},{-12,0,1,0},{-16,-4,1,0},{-16,-8,1,0},{-8,4,3,0},{-8,-10,1,0},{-4,6,1,0},{-2,3,3,0},{-4,0,5,0},{-4,-8,1,0},{-8,-6,3,0},{-6,-2,1,0},{-8,4,1,0},{-12,-10,1,0},{-6,-4,1,0},{-6,0,1,0},{-4,6,7,0},{-8,0,5,0},{-2,4,1,0},{-12,-4,3,0},{-12,-2,3,0},{-16,-10,1,0},{-8,2,5,0},{-4,4,7,0},{-4,-6,3,0},{-8,-3,1,0},{-4,8,1,0},{-4,-2,5,0},{-8,-2,5,0},{-2,3,4,0},{-1,-1,1,0},{-12,-12,1,0},{-1,2,1,0},{-8,-5,1,0},{-1,2,2,0},{-3,-1,1,0},{-16,-2,1,0},{-8,-1,1,0},{-8,6,3,0},{-16,-12,1,0},{-8,6,1,0},{-12,2,1,0},{-2,-4,1,0},{-16,-4,3,0},{-12,2,3,0},{-16,0,3,0},{-8,-8,3,0},{4,-6,1,0},{-16,-14,1,0},{-12,-8,3,0},{-8,2,7,0},{-6,-3,2,0},{-16,-10,3,0},{-6,-1,3,0},{-3,0,1,0},{-8,-1,2,0},{-4,8,9,0},{-2,5,5,0},{-2,5,1,0},{-16,-6,3,0},{-4,10,3,0},{-4,12,3,0},{-8,-3,2,0},{-8,6,7,0},{-2,4,3,0},{-4,-5,1,0},{-2,0,3,0},{-4,-3,2,0},{-4,0,7,0},{-4,-8,3,0},{-3,1,1,0},{-1,-3,1,0},{-5,1,1,0},{-5,-2,1,0},{-5,0,1,0},{-1,-2,1,0},{-5,-1,1,0},{-3,0,2,0},{-3,-3,1,0},{-5,-3,1,0},{-7,0,1,0},{1,-3,1,0},{-7,-3,1,0},{-5,2,1,0},{-3,-1,3,0},{-7,-2,1,0},{-3,-2,2,0},{-5,-1,3,0},{-7,-1,1,0},{-5,-2,2,0},{-3,-6,1,0},{-3,-4,1,0},{-9,-5,1,0},{-10,-4,1,0},{-9,-2,1,0},{-2,-5,1,0},{-7,-4,1,0},{-3,-5,1,0},{-9,-4,1,0},{-9,-1,1,0},{2,-4,1,0},{-1,-3,3,0},{-3,-5,3,0},{-1,-4,1,0},{-1,-5,2,0},{-5,0,2,0},{-7,1,2,0},{-8,-1,3,0},{-9,-2,2,0},{-6,1,3,0},{-6,1,4,0},{-5,2,2,0},{-9,-1,3,0},{-10,-5,1,0},{-9,-3,1,0},{-1,3,1,0},{-1,1,3,0},{-1,4,1,0},{-1,3,3,0},{-3,3,1,0},{-1,0,2,0},{-2,1,4,0},{-1,3,2,0},{-1,5,1,0},{-3,0,4,0},{-3,1,3,0},{-2,4,5,0},{-3,4,1,0},{-3,2,4,0},{-1,4,3,0},{-3,3,2,0},{-1,5,2,0},{-1,6,1,0},{-1,4,4,0},{-1,4,2,0},{-3,2,2,0},{-3,4,2,0},{-3,5,1,0},{-3,4,5,0},{-1,6,4,0},{-3,6,4,0},{-1,3,6,0},{-1,9,6,0},{-1,8,4,0},{-1,5,3,0},{-1,6,2,0},{-1,1,5,0},{-1,7,5,0},{-1,6,3,0},{-4,5,4,0},{-4,3,3,0},{-4,3,4,0},{-4,5,5,0},{-3,5,3,0},{-3,4,3,0},{-1,7,3,0},{-1,2,4,0},{-2,5,4,0},{-4,6,5,0},{-4,1,4,0},{-3,8,5,0},{-5,6,3,0},{-5,3,3,0},{-6,4,5,0},{-6,3,4,0},{-2,7,5,0},{-5,5,4,0},{-1,5,5,0},{-5,3,5,0},{-3,-1,5,0},{-4,7,6,0},{-1,7,2,0},{-3,2,3,0},{-1,10,6,0},{-6,5,5,0},{-1,8,5,0}};
ll sqrti(__int128 x){
 if(x<0)return -1;ll a=0,b=1;
 while((__int128)b*b<x)b*=2;
 while(b-a>1){ll c=a+(b-a)/2;if((__int128)c*c<x)a=c;else b=c;}
 if((__int128)a*a==x)return a;return (__int128)b*b==x?b:-1;
}
P primitive(P r){
 ll a=0;for(ll x:r)a=gcd(a,x);assert(a);
 for(int j=3;j>=0;j--)if(r[j]){if(r[j]<0)a=-a;break;}
 for(ll&x:r)x/=a;return r;
}
void addQ(vector<P>&L,P r){
 r=primitive(r);assert(r[2]>0&&!r[3]);
 __int128 delta=(__int128)r[1]*r[1]-4*(__int128)r[0]*r[2];
 if(delta<=0||sqrti(delta)>=0||qExc.count(r))return;
 if(find(L.begin(),L.end(),r)==L.end())L.push_back(r);
}
const set<pair<ll,ll>> exceptions={{2,1},{1,1},{4,1},{2,3},{6,1},{4,3},{2,5},{1,2},{3,1},{8,1},{1,3},{3,2},{8,3},{10,1},{6,5},{2,7},{4,5},{12,1},{10,3},{14,1},{5,1},{5,3},{5,2},{9,4},{1,4},{1,5},{3,4},{3,5}};
bool allowed(ll u,ll v,int ord){
 if(ord==1?!(u>v&&u<14*v):!(u<v&&43*u>v))return false;
 if(exceptions.count({u,v}))return false;
 return !((86*u>=85*v&&u<v)||(u>v&&100*u<=101*v)||(201*u>=401*v&&u<2*v)||(u>2*v&&123*u<=247*v));
}

int sgn(__int128 x){return (x>0)-(x<0);}
struct Root{P f;int branch;};
struct RLess{bool operator()(Root const&a,Root const&b)const{return a.f<b.f||(a.f==b.f&&a.branch<b.branch);}};
int atRoot(P q,Root R){
 assert(!q[3]);
 auto[c,b,a,_]=R.f;
 if(!a){
  ll u=-c,v=b;
  return sgn((__int128)q[0]*v*v+(__int128)q[1]*u*v+(__int128)q[2]*u*u);
 }
 __int128 L=(__int128)a*q[1]-(__int128)b*q[2], C=(__int128)a*q[0]-(__int128)c*q[2];
 __int128 X=2*a*C-b*L,Y=R.branch*L;
 if(!X||!Y||sgn(X)==sgn(Y))return sgn(X)+sgn(Y)>0?1:(X||Y)?-1:0;
 __int128 delta=(__int128)b*b-4*(__int128)a*c;
 return sgn(X)*sgn(X*X-Y*Y*delta);
}
bool allowedRoot(Root x,int ord){
 if(!x.f[2])return allowed(-x.f[0],x.f[1],ord);
 if(qExc.count(x.f))return false;
 auto s=[&](ll u,ll v){return atRoot({-u,v,0,0},x);};
 if(s(1,43)<=0||s(14,1)>=0)return false;
 if(ord==1?s(1,1)<=0:s(1,1)>=0)return false;
 return !( (s(85,86)>=0&&s(1,1)<0)||(s(1,1)>0&&s(101,100)<=0)
        || (s(401,201)>=0&&s(2,1)<0)||(s(2,1)>0&&s(247,123)<=0));
}
vector<Root> factorRoots(P f,int ord){
 f=primitive(f);
 vector<Root> out;
 auto rat=[&](ll n,ll d){
  if(d<0){n=-n;d=-d;}
  if(n<=0)return;
  ll g=gcd(n,d);Root x{{-n/g,d/g,0,0},0};
  if(allowedRoot(x,ord))out.push_back(x);
 };
 if(!f[2]){if(f[1])rat(-f[0],f[1]);return out;}
 ll D=f[1]*f[1]-4*f[0]*f[2];if(D<0)return out;
 ll h=sqrti(D);
 if(h>=0){rat(-f[1]+h,2*f[2]);if(h)rat(-f[1]-h,2*f[2]);}
 else for(int j:{-1,1}){Root x{f,j};if(allowedRoot(x,ord))out.push_back(x);}
 return out;
}
struct Var {int dir;P rhs;};      // rhs on the left: 4 U x + rhs(T) = 0
struct VDir{Q u;vector<Var>L;};
ll detn(ll M[4][4],int n){
 if(n==1)return M[0][0];
 if(n==2)return M[0][0]*M[1][1]-M[0][1]*M[1][0];
 ll s=0;
 for(int j=0;j<n;j++)if(M[0][j]){
  ll A[4][4]{};for(int k=1;k<n;k++)for(int l=0,w=0;l<n;l++)if(l!=j)A[k-1][w++]=M[k][l];
  s+=(j%2?-1:1)*M[0][j]*detn(A,n-1);
 }
 return s;
}
struct Cert {int r,d;array<int,4>J,D;array<ll,4> adj[4];};
Cert pivot(vector<VDir>const&V,array<int,4>B,int r){
 Cert C{};C.r=r;C.D=B;
 for(int mask=1;mask<16;mask++)if(__builtin_popcount((unsigned)mask)==r){
  for(int j=0,k=0;j<4;j++)if(mask>>j&1)C.J[k++]=j;
  ll M[4][4]{};for(int i=0;i<r;i++)for(int j=0;j<r;j++)M[i][j]=V[B[i]].u[C.J[j]];
  if(!(C.d=detn(M,r)))continue;
  // adjugate rows: coordinate k of x for Mx=y is sum_i adj[k][i] y_i / d.
  for(int i=0;i<r;i++)for(int j=0;j<r;j++){
   ll N[4][4]{};for(int a=0,k=0;a<r;a++)if(a!=i){for(int b=0,h=0;b<r;b++)if(b!=j)N[k][h++]=M[a][b];k++;}
   C.adj[j][i]=((i+j)%2?-1:1)*detn(N,r-1);
  }
  break;
 }
 return C;
}
array<ll,4> dependence(vector<VDir>const&V,Cert const&C,int j){
 array<ll,4>A{};auto&W=V[j].u;int r=C.r;
 // A*U_basis = d*U_j, by x^T=M^{-T}W^T.
 for(int i=0;i<r;i++){
  for(int j=0;j<r;j++)A[i]+=W[C.J[j]]*C.adj[j][i];
  if(!A[i])return {};
 }
 for(int j=0;j<4;j++){
  ll v=0;for(int i=0;i<r;i++)v+=A[i]*V[C.D[i]].u[j];
  if(v!=C.d*W[j])return {};
 }
 return A;
}
struct Ineq{P q;array<ll,2> a;};
vector<Ineq> gapsFrom(vector<VDir>const&V,Cert const&C,array<Var,5>const&T,array<int,8>const&labels,Q const&I,bool eliminate=true){
 int r=C.r;vector<int>F;for(int k=0;k<4;k++)if(find(C.J.begin(),C.J.begin()+r,k)==C.J.begin()+r)F.push_back(k);
 array<Ineq,8> palettes{};
 for(int j=0;j<8;j++)if(labels[j]<4)palettes[j].q=scale(old[labels[j]],4*C.d);
 for(int z=0;z<int(F.size());z++)palettes[I[F[z]]].a[z]=4*C.d;
 for(int j=0;j<r;j++){
  auto &X=palettes[I[C.J[j]]];
  for(int i=0;i<r;i++){
   X.q=linear(X.q,T[i].rhs,-C.adj[j][i]);
   for(int z=0;z<int(F.size());z++)X.a[z]-=4*C.adj[j][i]*V[C.D[i]].u[F[z]];
  }
 }
 vector<Ineq>g;Ineq prev{};
 for(auto x:palettes){
  Ineq q{linear(x.q,prev.q,-1),{x.a[0]-prev.a[0],x.a[1]-prev.a[1]}};
  if(C.d<0){q.q=scale(q.q,-1);for(ll&x:q.a)x=-x;}
  g.push_back(q);prev=x;
 }
 if(!eliminate)return g;
 for(int z=0;z<int(F.size());z++){
  vector<Ineq>h;
  for(auto v:g)if(!v.a[z])h.push_back(v);
  for(auto x:g)if(x.a[z]>0)for(auto y:g)if(y.a[z]<0){
   ll a=x.a[z],b=-y.a[z];
   Ineq q{linear(scale(x.q,b),y.q,a),{b*x.a[0]+a*y.a[0],b*x.a[1]+a*y.a[1]}};
   ll g=0;for(ll v:q.q)g=gcd(g,v);for(ll v:q.a)g=gcd(g,v);
   if(g>1){for(ll&v:q.q)v/=g;for(ll&v:q.a)v/=g;}
   h.push_back(q);
  }
  g.swap(h);
 }
 return g;
}

bool eq3(P q,Root x){
 if(!q[3])return atRoot(q,x)==0;
 auto[c,b,a,_]=x.f;
 if(!a){
  __int128 u=-c,v=b;
  return q[0]*v*v*v+q[1]*u*v*v+q[2]*u*u*v+q[3]*u*u*u==0;
 }
 // a^2 q(T) modulo aT^2+bT+c.
 return (__int128)(b*b-a*c)*q[3]-(__int128)a*b*q[2]+(__int128)a*a*q[1]==0
     && (__int128)b*c*q[3]-(__int128)a*c*q[2]+(__int128)a*a*q[0]==0;
}
bool supports(Pat q,array<P,8>const&N,ll d,Root x){
 auto[i,j,k,l]=q.ix;
 P f=linear(linear(N[i],N[l]),linear(N[j],N[k]),-1);f[0]-=2*d;f[1]-=2*d;
 if(atRoot(f,x)!=0)return false;
 P a=linear(N[i],N[l],-1),b=linear(N[j],N[k],-1);
 return eq3(linear(shifted(linear(a,b,-1)),b,-2),x);
}
bool radiusSupport(vector<Ineq>const&gaps,vector<Dir>const&L,array<Var,5>const&T,ll d,Root x){
 array<P,8>N{};P sum{};for(int j=0;j<8;j++){sum=linear(sum,gaps[j].q);N[j]=sum;}
 // Each of the five witnessed sum-profile types must have a matching
 // difference at the same ordered palette. The remaining support overcounts.
 for(auto t:T){
  bool ok=false;for(auto const&z:L[t.dir].L)for(Pat q:z.L)if(supports(q,N,d,x)){ok=true;break;}
  if(!ok)return false;
 }
 int n=0,c=0;
 for(auto const&b:L)for(auto const&a:b.L)for(Pat q:a.L)if(supports(q,N,d,x)){
  if(q.w==4)n++;else c++;
  if(wt(n,c)>=13)return true;
 }
 return false;
}

using W=array<ll,7>;
using Int=__int128;
using Uint=unsigned __int128;
using Big=array<uint64_t,4>;
Big square128(Uint a){
 uint64_t q[2]={uint64_t(a),uint64_t(a>>64)};Big out{};
 for(int i=0;i<2;i++){
  Uint carry=0;
  for(int j=0;j<2;j++){
   Uint s=Uint(q[i])*q[j]+out[i+j]+carry;out[i+j]=uint64_t(s);carry=s>>64;
  }
  assert(out[i+2]==0);out[i+2]=uint64_t(carry);
 }
 return out;
}
Big mulSmall(Big a,uint64_t b){
 Uint carry=0;for(int i=0;i<4;i++){Uint x=Uint(a[i])*b+carry;a[i]=uint64_t(x);carry=x>>64;}
 assert(!carry);return a;
}
int cmpBig(Big a,Big b){
 for(int j=3;j>=0;j--)if(a[j]!=b[j])return a[j]>b[j]?1:-1;return 0;
}
Uint mag(Int a){return a<0?Uint(-(a+1))+1:Uint(a);}
W ww(P q){W w{};copy_n(q.begin(),4,w.begin());return w;}
W linW(W a,W const&b,ll c=1){for(int j=0;j<7;j++)a[j]+=c*b[j];return a;}
W mulW(W const&a,W const&b){
 W w{};for(int i=0;i<7;i++)if(a[i])for(int j=0;j<7;j++)if(b[j]){assert(i+j<7);w[i+j]+=a[i]*b[j];}return w;
}
W scaleW(W a,ll d){for(ll&x:a)x*=d;return a;}
W shW(W a){assert(!a[6]);for(int j=6;j>0;j--)a[j]=a[j-1];a[0]=0;return a;}
int sgnZ(Int const&a){return (a>0)-(a<0);}
int atW(W const&q,Root x){
 int n=6;while(n>=0&&!q[n])n--;
 if(n<0)return 0;
 auto[c,b,a,_]=x.f;
 if(!a){
  Int u=-c,v=b,p=1,r=q[n];for(int i=n-1;i>=0;i--){p*=v;r=r*u+p*q[i];}
  return sgnZ(r);
 }
 array<Int,7>r;for(int i=0;i<7;i++)r[i]=q[i];
 for(int k=n;k>=2;k--){
  Int y=r[k];
  for(int i=0;i<k;i++)r[i]*=a;
  r[k-1]-=b*y;r[k-2]-=c*y;r[k]=0;
 }
 Int X=2*a*r[0]-b*r[1],Y=x.branch*r[1];
 int s=sgnZ(X),t=sgnZ(Y);if(!s||!t||s==t)return s+t>0?1:(s||t)?-1:0;
 return s*cmpBig(square128(mag(X)),mulSmall(square128(mag(Y)),b*b-4*a*c));
}
W deq(W a,W b,W c,W d){
 W f=linW(a,d,-1),g=linW(b,c,-1);
 return linW(shW(linW(f,g,-1)),g,-2);
}
bool radii3(Pat q,array<W,8>const&N,W const&d,Root x){
 auto[i,j,k,l]=q.ix;
 W S=linW(linW(N[i],N[l]),linW(N[j],N[k]),-1);
 S=linW(linW(S,d,-2),shW(d),-2);
 if(atW(S,x)!=0||atW(deq(N[i],N[j],N[k],N[l]),x)!=0)return false;
 W X=linW(linW(N[i],N[j],-1),d);
 return atW(linW(scaleW(mulW(d,N[i]),4),mulW(X,X),-1),x)>0;
}
bool witness3(vector<Ineq>const&G,vector<Dir>const&L,array<Var,5>const&T,ll d,Root x){
 array<P,8>N{};array<ll,8>V{};P v{};ll w=0;
 for(int i=0;i<8;i++){v=linear(v,G[i].q);w+=G[i].a[0];N[i]=v;V[i]=w;}
 struct Eq{W a,b;int s;};
 vector<Eq> R[4];bool autoq[4]={};int pin=-1;
 for(int g=0;g<4;g++){
  for(auto const&a:L[T[g].dir].L)for(auto q:a.L){
   auto[i,j,k,l]=q.ix;
   int u=V[i]-V[l],v=V[j]-V[k];
   W A={-2*v,u-v,0,0,0,0,0};
   W B=deq(ww(N[i]),ww(N[j]),ww(N[k]),ww(N[l]));
   int s=atW(A,x);
   if(!s){if(atW(B,x)==0)autoq[g]=true;}
   else R[g].push_back({A,B,s});
  }
  if(!autoq[g]){
   if(R[g].empty())return false;
   if(pin<0||R[g].size()<R[pin].size())pin=g;
  }
 }
 if(pin<0)return true;    // Overcount: all witness directions have a free profile.
 for(auto E:R[pin]){
  bool ok=true;
  for(int g=0;g<4;g++)if(!autoq[g]&&g!=pin){
   bool f=false;for(auto S:R[g])if(atW(linW(mulW(E.a,S.b),mulW(S.a,E.b),-1),x)==0){f=true;break;}
   if(!f){ok=false;break;}
  }
  if(!ok)continue;
  for(auto G0:G)if(atW(linW(mulW(E.a,ww(G0.q)),E.b,-G0.a[0]),x)!=E.s){ok=false;break;}
  if(!ok)continue;
  array<W,8>P0;for(int i=0;i<8;i++)P0[i]=linW(mulW(E.a,ww(N[i])),E.b,-V[i]);
  W D=scaleW(E.a,d);int n=0,c=0;
  for(auto const&z:L)for(auto const&a:z.L)for(auto q:a.L)if(radii3(q,P0,D,x)){
   if(q.w==4)n++;else c++;if(wt(n,c)>=13)return true;
  }
 }
 return false;
}


struct Report{ll circuits=0,tuples=0,nongeneric=0,nonaffine=0,ordered=0,winners=0;set<Root,RLess>roots;};
void run(int ord,Q const&fix,Report(&O)[3]){
 array<int,8>C{};Q I{};int z=0,k=0;
 for(int j=0;j<8;j++)if(z<4&&j==fix[z]){C[j]=z<2&&ord<0?1-z:z;z++;}
 else{I[k]=j;C[j]=4+k++;}
 vector<Dir>L;gen(L,C,I);
 vector<VDir>V;map<Q,int>G;
 for(int i=0;i<int(L.size());i++){
  auto k=L[i].L[0].k;Q u{};ll d=0;
  for(int j=0;j<4;j++){u[j]=at(k,I[j]);d=gcd(d,u[j]);}
  assert(d==2||d==4);for(int x:u)if(x){if(x<0)d=-d;break;}
  for(int&x:u)x/=d;
  P p{};for(int j=0;j<8;j++)if(C[j]<4)p=linear(p,old[C[j]],4*at(k,j)/d);
  auto [it,f]=G.emplace(u,V.size());if(f)V.push_back({u,{}});
  V[it->second].L.push_back({i,p});
 }
 vector<vector<char>>good(L.size(),vector<char>(L.size()));
 for(int i=0;i<int(L.size());i++)for(int j=0;j<i;j++)good[i][j]=good[j][i]=ok2(L[i],L[j]);
 const int n=V.size();
 for(int r:{2,3,4}){
  Report &out=O[r-2];
  auto circuit=[&](array<int,4>B,int z,Cert C0,array<ll,4>A){
   out.circuits++;
   array<Var,5>T{};
   auto rec=[&](auto&&rec,int u,P p)->void{
    if(u==r+1){
     out.tuples++;if(p==P{})return;
     out.nongeneric++;auto roots=factorRoots(p,ord);if(roots.empty())return;
     out.nonaffine++;
     auto gaps=gapsFrom(V,C0,T,C,I);
     for(Root x:roots)if(all_of(gaps.begin(),gaps.end(),[&](auto&q){return atRoot(q.q,x)>0;})){
      out.ordered++;
      if(r==3&&!witness3(gapsFrom(V,C0,T,C,I,false),L,T,4*abs(C0.d),x))continue;
      if(r==4&&!radiusSupport(gaps,L,T,4*abs(C0.d),x))continue;
      out.winners++;out.roots.insert(x);
     }
     return;
    }
    int j=u==r?z:B[u];ll s=u==r?-C0.d:A[u];
    for(auto v:V[j].L){
     bool ok=true;for(int w=0;w<u;w++)if(!good[T[w].dir][v.dir]){ok=false;break;}
     if(!ok)continue;
     T[u]=v;rec(rec,u+1,linear(p,v.rhs,s));
    }
   };
   rec(rec,0,P{});
  };
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   if(r==2){
    array<int,4>B{i,j,0,0};Cert c=pivot(V,B,2);assert(c.d);
    for(int z=j+1;z<n;z++){auto a=dependence(V,c,z);if(a[0])circuit(B,z,c,a);}
   }else if(r==3)for(int k=j+1;k<n;k++){
    array<int,4>B{i,j,k,0};Cert c=pivot(V,B,3);if(!c.d)continue;
    for(int z=k+1;z<n;z++){auto a=dependence(V,c,z);if(a[0])circuit(B,z,c,a);}
   }else for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
    array<int,4>B{i,j,k,l};Cert c=pivot(V,B,4);if(!c.d)continue;
    for(int z=l+1;z<n;z++){auto a=dependence(V,c,z);if(a[0])circuit(B,z,c,a);}
   }
  }
 }
}
int main(int argc,char**argv){
 ios::sync_with_stdio(false);
 for(int i=2;i*i<=p;i++)assert(p%i);
 inv[1]=1;for(int i=2;i<p;i++)inv[i]=m(-ll(p/i)*inv[p%i]);
 auto F=four();assert(F.size()==70);
 for(int ord:{1,-1}){
  if(argc>1&&ord!=atoi(argv[1]))continue;
  int l=argc>2?atoi(argv[2]):1,h=argc>3?atoi(argv[3]):70;
  Report O[3];
  for(int j=l;j<=h;j++){
   run(ord,F[j-1],O);
   if(j%5==0||j==h){cout<<"{\"ord\":"<<ord<<",\"j\":"<<j;
    for(int r:{2,3,4}){
     auto&q=O[r-2];cout<<",\"rank"<<r<<"\":["<<q.circuits<<','<<q.tuples<<','<<q.nongeneric<<','<<q.nonaffine<<','<<q.ordered<<','<<q.winners<<','<<q.roots.size()<<']';
    }
    cout<<"}\n"<<flush;
   }
  }
  for(int r:{2,3,4}){
   cout<<"{\"ord\":"<<ord<<",\"r\":"<<r<<",\"roots\":[";
   bool f=true;for(auto&z:O[r-2].roots){if(!f)cout<<',';f=false;cout<<'[';arr(z.f);cout<<','<<z.branch<<']';}
   cout<<"]}\n"<<flush;
  }
 }
}
