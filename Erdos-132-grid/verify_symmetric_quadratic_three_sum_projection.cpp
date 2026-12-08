// E132 rank-preserving quadratic three-sum branch outside the affine index.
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

using G5=array<ll,5>;
P difference(P a,P b,P c,P d){
 auto f0=linear(a,d,-1),f1=linear(b,c,-1);
 return linear(shifted(linear(f0,f1,-1)),f1,-2);
}
G5 times1(P const&a,P const&b){
 assert(!a[2]&&!a[3]);
 G5 r{};for(int i=0;i<2;i++)for(int j=0;j<4;j++)r[i+j]+=a[i]*b[j];return r;
}
P palNum(P const&v,P const&a,ll V,P const&b){
 auto q=times1(a,v);assert(!q[4]);P S{};copy_n(q.begin(),4,S.begin());
 return linear(S,b,-V);
}
const set<pair<ll,ll>> exceptions={{2,1},{1,1},{4,1},{2,3},{6,1},{4,3},{2,5},{1,2},{3,1},{8,1},{1,3},{3,2},{8,3},{10,1},{6,5},{2,7},{4,5},{12,1},{10,3},{14,1},{5,1},{5,3},{5,2},{9,4},{1,4},{1,5},{3,4},{3,5}};
bool allowed(ll u,ll v,int ord){
 if(ord==1?!(u>v&&u<14*v):!(u<v&&43*u>v))return false;
 if(exceptions.count({u,v}))return false;
 return !((86*u>=85*v&&u<v)||(u>v&&100*u<=101*v)||(201*u>=401*v&&u<2*v)||(u>2*v&&123*u<=247*v));
}
vector<P> const& linearFactors(G5 r){
 static map<G5,vector<P>>C;
 int g=4;while(g>=0&&!r[g])g--;assert(g>=0);
 ll b=0;for(ll x:r)b=gcd(b,x);if(r[g]<0)b=-b;for(ll&x:r)x/=b;
 auto [it,fr]=C.try_emplace(r,vector<P>{});auto&L=it->second;
 if(!fr||g<1)return L;
 int z=0;while(!r[z])z++;if(z==g)return L;
 if(z){for(int j=z;j<=g;j++)r[j-z]=r[j];g-=z;for(int j=g+1;j<5;j++)r[j]=0;}
 assert(r[g]>0);
 if(g==1){if(r[0]<0)L.push_back({r[0],r[1],0,0});return L;}
 for(ll n:dd(r[0]))for(ll v:dd(r[g]))if(gcd(n,v)==1){
  __int128 val=r[g],q=1;
  for(int j=g-1;j>=0;j--){q*=v;val=val*n+r[j]*q;}
  if(!val)L.push_back({-n,v,0,0});
 }
 return L;
}
__int128 ev(P a,ll u,ll v){
 __int128 q=1,R=a[3];for(int j=2;j>=0;j--){q*=v;R=R*u+a[j]*q;}return R;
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
vector<P> const& quads(G5 r){
 static map<G5,vector<P>>Cache;
 int g=4;while(g>=0&&!r[g])g--;assert(g>=0);
 ll b=0;for(ll x:r)b=gcd(b,x);if(r[g]<0)b=-b;for(ll&x:r)x/=b;
 auto [it,fr]=Cache.try_emplace(r,vector<P>{});auto&L=it->second;
 if(!fr||g<2)return L;
 while(g>=3){
  if(!r[0]){for(int j=0;j<g;j++)r[j]=r[j+1];r[g--]=0;continue;}
  ll a=0,b=0;
  auto findRoot=[&]{
   for(ll n:dd(r[0]))for(ll v:dd(r[g]))if(gcd(n,v)==1)for(ll u:{n,-n}){
    __int128 val=r[g],q=1;for(int j=g-1;j>=0;j--){q*=v;val=val*u+r[j]*q;}
    if(!val){a=u;b=v;return;}
   }
  };
  findRoot();if(!b)break;
  G5 d{};for(int j=g-1;j>=0;j--){ll z=r[j+1]+a*d[j+1];assert(z%b==0);d[j]=z/b;}
  assert(r[0]==-a*d[0]);r=d;g--;
 }
 if(g==2){addQ(L,{r[0],r[1],r[2],0});return L;}
 if(g<4)return L;
 assert(r[0]&&r[4]>0);
 for(ll a:dd(r[4]))for(ll c0:dd(r[0]))for(ll c:{c0,-c0}){
  ll d=r[4]/a,f=r[0]/c,det=d*c-a*f;
  ll m2=r[2]-a*f-c*d;
  auto test=[&](ll b,ll e){
   if((__int128)b*d+(__int128)a*e==r[3]&&(__int128)b*f+(__int128)c*e==r[1]&&(__int128)b*e==m2){
    addQ(L,{c,b,a,0});addQ(L,{f,e,d,0});
   }
  };
  if(det){
   ll x=c*r[3]-a*r[1],y=d*r[1]-f*r[3];
   if(x%det==0&&y%det==0)test(x/det,y/det);
  }else{
   if(d*r[1]!=f*r[3]||a*r[1]!=c*r[3])continue;
   ll q=sqrti((__int128)r[3]*r[3]-4*(__int128)d*a*m2);if(q<0)continue;
   for(ll h:{r[3]+q,r[3]-q})if(h%(2*d)==0){
    ll b=h/(2*d),y=r[3]-d*b;if(y%a==0)test(b,y/a);
   }
  }
 }
 return L;
}
bool canRoot2(P f,int ord){return pos2(f,ord)&&pos2(scale(f,-1),ord);}
bool canPos3(P const&v,int ord){
 auto[a,b,c,d]=v;
 P z=ord==1?P{a+b+c+d,3*a+16*b+29*c+42*d,3*a+29*b+224*c+588*d,a+14*b+196*c+2744*d}:
 P{79507*a+1849*b+43*c+d,5547*a+1935*b+87*c+3*d,129*a+87*b+45*c+3*d,a+b+c+d};
 return *max_element(z.begin(),z.end())>0;
}

template<class A> void arr(A const&a){
 cout<<'[';bool first=true;for(auto c:a){if(!first)cout<<',';first=false;cout<<c;}cout<<']';
}
void emit(int ord,P d,array<P,8>const&N,vector<Pat>const&A,vector<P>const&F){
 cout<<"{\"kind\":\"fiber\",\"ord\":"<<ord<<",\"d\":";arr(d);cout<<",\"N\":[";
 bool first=true;for(auto&q:N){if(!first)cout<<',';first=false;arr(q);}
 cout<<"],\"A\":[";first=true;for(auto&q:A){if(!first)cout<<',';first=false;cout<<"{\"ix\":";arr(q.ix);cout<<",\"w\":"<<q.w<<'}';}
 cout<<"],\"K\":[";first=true;for(auto&q:F){if(!first)cout<<',';first=false;arr(q);}cout<<"]}\n";
}
void scan(int ord,Q const&fix,Out&O){
 array<int,8>C{};Q I{};int z=0,k=0;
 for(int j=0;j<8;j++)if(z<4&&j==fix[z]){C[j]=z<2&&ord<0?1-z:z;z++;}
 else{I[k]=j;C[j]=4+k++;}
 vector<Dir>L;gen(L,C,I);const int nL=L.size();
 unordered_map<K,int,Hash<K>> H1,H2;H1.reserve(nL);H2.reserve(nL);
 vector<R>M,U;M.reserve(nL);U.reserve(nL);
 struct Ray{int first,head,n,c;};
 vector<Ray>E;E.reserve(nL);
 vector<int>next(nL);
 unordered_map<Q,int,Hash<Q>>H3;H3.reserve(nL);
 vector<int>seed,full;
 vector<Pat>F;
 for(int i=0;i<nL;i++){
  const Dir&a=L[i];int pi=lead(a.k);M.clear();H1.clear();
  for(int j=0;j<nL;j++)if(j!=i){
   auto v=canonical(sub(L[j].k,a.k,L[j].k[pi]));
   auto [it,f]=H1.emplace(v,M.size());if(f)M.push_back({v,{}});
   auto &g=M[it->second];g.J.push_back(j);g.n+=L[j].n;g.c+=L[j].c;
  }
  int nM=M.size();
  for(int h=0;h<nM;h++){
   auto&b=M[h];int jb=b.J[0];if(jb<i||!ok2(a,L[jb]))continue;
   int pj=lead(b.k);U.clear();H2.clear();
   for(int j=0;j<nM;j++)if(j!=h){
    auto v=canonical(sub(M[j].k,b.k,M[j].k[pj]));
    auto [it,f]=H2.emplace(v,U.size());if(f)U.push_back({v,{}});
    auto &g=U[it->second];g.J.push_back(j);g.n+=M[j].n;g.c+=M[j].c;
   }
   for(auto&c:U){
    int jc=M[c.J[0]].J[0],n=a.n+b.n+c.n,C0=a.c+b.c+c.c;
    if(c.J[0]<h||jc<i||wt(n,C0)<13||!ok3(a,L[jb],L[jc]))continue;
    array<int,3>B{i,jb,jc};auto P0=pencil(L,B,C,I);if(!P0.d)continue;
    O.planes++;

    seed.clear();seed.push_back(i);for(int j:b.J)seed.push_back(j);for(int v:c.J)for(int j:M[v].J)seed.push_back(j);
    F.clear();for(int j:seed)for(auto&g:L[j].L)for(auto q:g.L)F.push_back(q);
    vector<P>A,D;A.reserve(F.size());D.reserve(F.size());
    for(auto&q:F){
     auto[i,j,k,l]=q.ix;
     A.push_back(difference({P0.V[i],0,0,0},{P0.V[j],0,0,0},{P0.V[k],0,0,0},{P0.V[l],0,0,0}));
     D.push_back(difference(P0.Y[i],P0.Y[j],P0.Y[k],P0.Y[l]));
    }
    for(int j=0;j<int(F.size());j++)if(A[j][0]||A[j][1]){
     O.spans++;
     int n=0,c=0;vector<pair<P,array<int,2>>>Q;
     for(int k=0;k<int(F.size());k++){
      auto P=times1(A[j],D[k]),R=times1(A[k],D[j]);for(int u=0;u<5;u++)P[u]-=R[u];
      if(P==G5{}){if(F[k].w==4)n++;else c++;continue;}
      for(auto u:quads(P))if(canRoot2(u,ord)){
       auto it=find_if(Q.begin(),Q.end(),[&](auto const&a){return a.first==u;});
       if(it==Q.end())it=Q.insert(Q.end(),{u,{0,0}});
       ++it->second[F[k].w==4?0:1];
      }
     }
     vector<P>hit;P den=scale(A[j],P0.d);
     array<P,8>N;for(int k=0;k<8;k++)N[k]=palNum(P0.Y[k],A[j],P0.V[k],D[j]);
     for(auto&u:Q)if(wt(n+u.second[0],c+u.second[1])>=13){
      O.rank4++;
      if(!den[1]){
       bool ok=true;
       for(int i=0;i<8;i++){
        P gap=i?linear(N[i],N[i-1],-1):N[i];if(den[0]<0)gap=scale(gap,-1);
        if(!canPos3(gap,ord)){ok=false;break;}
       }
       if(!ok)continue;
      }
      O.order++;
      O.hit++;O.G.insert(u.first);hit.push_back(u.first);
     }
     if(!hit.empty())emit(ord,den,N,F,hit);
    }
   }
  }
 }
}
int main(int argc,char**argv){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 assert(120*5*5*5*5*5<p);
 for(int i=2;i*i<=p;i++)assert(p%i);
 inv[1]=1;for(int i=2;i<p;i++)inv[i]=m(-ll(p/i)*inv[p%i]);
 auto X=four();assert(X.size()==70);
 for(int ord:{1,-1}){
  if(argc>1&&ord!=atoi(argv[1]))continue;
  Out O;int l=argc>2?atoi(argv[2]):1,r=argc>3?atoi(argv[3]):70;
  for(int j=l;j<=r;j++){
   scan(ord,X[j-1],O);
   if(j%5==0||j==r)cout<<"{\"kind\":\"progress\",\"ord\":"<<ord<<",\"j\":"<<j<<",\"planes\":"<<O.planes<<",\"spans\":"<<O.spans<<",\"rank4\":"<<O.rank4<<",\"order\":"<<O.order<<",\"hit\":"<<O.hit<<",\"guards\":"<<O.G.size()<<"}\n"<<flush;
  }
  cout<<"{\"kind\":\"final\",\"ord\":"<<ord<<",\"planes\":"<<O.planes<<",\"spans\":"<<O.spans<<",\"rank4\":"<<O.rank4<<",\"order\":"<<O.order<<",\"hit\":"<<O.hit<<",\"K\":[";
  bool first=true;for(auto &q:O.G){if(!first)cout<<',';first=false;arr(q);}
  cout<<"]}\n"<<flush;
 }
}
