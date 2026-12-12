// E132 symmetric four anchors: four-sum, rank-preserving quadratic branch.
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

P prim(P r){
 ll a=0;for(ll x:r)a=gcd(a,x);if(!a)return r;
 for(int j=3;j>=0;j--)if(r[j]){if(r[j]<0)a=-a;break;}
 for(ll&x:r)x/=a;return r;
}
bool irrationalQuadratic(P const&q){
 if(!q[2]||q[3])return false;
 ll d=q[1]*q[1]-4*q[0]*q[2];if(d<=0)return false;
 ll x=0,y=1;while(y*y<d)y*=2;
 while(y-x>1){ll z=x+(y-x)/2;if(z*z<d)x=z;else y=z;}
 return y*y!=d;
}
P quad(P r){
 r=prim(r);if(!r[3])return irrationalQuadratic(r)?r:P{};
 static map<P,P>C;
 auto [it,fr]=C.try_emplace(r,P{});if(!fr)return it->second;
 if(!r[0]){
  P q={r[1],r[2],r[3],0};
  if(irrationalQuadratic(q))it->second=prim(q);
  return it->second;
 }
 auto[d,c,b,e]=r;
 for(ll n:dd(d))for(ll v:dd(e))if(gcd(n,v)==1)for(ll u:{n,-n}){
   __int128 x=u,y=v;
   if(d*y*y*y+c*x*y*y+b*x*x*y+e*x*x*x)continue;
   assert(e%v==0);ll q2=e/v;assert((b+u*q2)%v==0);
   ll q1=(b+u*q2)/v;assert((c+u*q1)%v==0);
   ll q0=(c+u*q1)/v;assert(d==-u*q0);
   P q={q0,q1,q2,0};
   if(irrationalQuadratic(q))it->second=prim(q);
   return it->second;
 }
 return it->second;
}
bool root2(P const&a,int ord){
 return pos2(a,ord)&&pos2(scale(a,-1),ord);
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
    if(c.J[0]<h||jc<i||n<3||!ok3(a,L[jb],L[jc]))continue;
    array<int,3>B{i,jb,jc};auto P0=pencil(L,B,C,I);if(!P0.d)continue;
    O.planes++;
    Basis W;for(int j:B)insert(W,L[j].k);
    int nJ=0;Q J{};for(int j=0;j<7;j++)if(none_of(W.begin(),W.end(),[&](auto &w){return w.first==j;}))J[nJ++]=j;assert(nJ==4);
    E.clear();H3.clear();
    for(int j=i+1;j<nL;j++){
     auto &k=L[j].L[0].k;Q d{};
     for(int h=0;h<4;h++){
      ll z=k[J[h]];for(auto &w:W)z-=ll(k[w.first])*w.second[J[h]];d[h]=m(z);
     }
     int u=0;for(int v:d)if(v){u=inv[v];break;}if(!u)continue;
     for(int&v:d)v=m(ll(v)*u);
     auto [it,f]=H3.emplace(d,j<jc?-1:E.size());
     if(j<jc||it->second<0)continue;
     if(f)E.push_back({j,-1,0,0});
     auto &g=E[it->second];g.n+=L[j].n;g.c+=L[j].c;next[j]=g.head;g.head=j;
    }
    seed.clear();seed.push_back(i);for(int j:b.J)seed.push_back(j);for(int v:c.J)for(int j:M[v].J)seed.push_back(j);
    for(auto &e:E)if(e.first>jc&&wt(n+e.n,C0+e.c)>=13){
     O.spans++;auto &k=L[e.first].L[0].k;
     ll v=0;P R{};for(int j=0;j<8;j++){
      v+=at(k,j)*P0.V[j];
      R=linear(R,P0.Y[j],at(k,j));
     }
     if(!v)continue;O.rank4++;
     ll d=P0.d*v;
     array<P,8>N;bool good=true;
     for(int j=0;j<8;j++){
      N[j]=linear(scale(P0.Y[j],v),R,-P0.V[j]);
      P q=j?linear(N[j],N[j-1],-1):N[j];if(d<0)q=scale(q,-1);
      if(!pos2(q,ord)){good=false;break;}
     }
     if(!good)continue;O.order++;
     full=seed;for(int z=e.head;z>=0;z=next[z])full.push_back(z);
     F.clear();for(int j:full)for(auto &g:L[j].L)for(auto q:g.L)F.push_back(q);
     vector<pair<P,array<int,2>>> G;int n=0,c=0;
     for(auto &q:F){
      auto [a,b,c0,e]=q.ix;
      auto f0=linear(N[a],N[e],-1),f1=linear(N[b],N[c0],-1);
      P r=linear(shifted(linear(f0,f1,-1)),f1,-2);
      if(r==P{0,0,0,0}){if(q.w==4)n++;else c++;continue;}
      r=quad(r);if(!r[2]||!root2(r,ord))continue;
      auto it=find_if(G.begin(),G.end(),[&](auto const&a){return a.first==r;});
      if(it==G.end())it=G.insert(G.end(),{r,{0,0}});
      ++it->second[q.w==4?0:1];
     }
     vector<P>hit;
     for(auto &u:G)if(wt(n+u.second[0],c+u.second[1])>=13){O.hit++;O.G.insert(u.first);hit.push_back(u.first);}
     if(!hit.empty())emit(ord,d,N,F,hit);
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
