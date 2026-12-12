// Exact polynomial radius projection for nonsymmetric five-color AP3 anchor lines.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using ll=long long;
using P=array<int,4>;
using U=array<int,3>;
using I=array<int,4>;
using Row=array<P,4>;
template<int n> struct Hash{size_t operator()(array<int,n>const&a)const{size_t h=0x517cc1b727220a95ull;for(int x:a)h=(h^uint32_t(x))*0x100000001b3ull;return h;}};
P plus0(P x,P const&y,int s=1){for(int i=0;i<4;i++)x[i]+=s*y[i];return x;}
P scale(P x,int a){for(int&v:x)v*=a;return x;}
P mul(P a,P b){
 P c{};for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j]){assert(i+j<4);c[i+j]+=a[i]*b[j];}return c;
}
P primitive(P x){
 int d=0;for(int v:x)d=gcd(d,v);assert(d);
 for(int j=3;j>=0;j--)if(x[j]){if(x[j]<0)d=-d;break;}
 for(int&v:x)v/=d;return x;
}
P sq(P x){return mul(x,x);}
int at2(P p,int t2){assert(!p[2]&&!p[3]);return 2*p[0]+t2*p[1];}
I ranks(array<ll,4> v){
 auto u=v;sort(u.begin(),u.end());auto end=unique(u.begin(),u.end());
 I R{};for(int i=0;i<4;i++)R[i]=lower_bound(u.begin(),end,v[i])-u.begin();return R;
}
vector<I> patterns(array<P,4> const&A,int t2){
 I c{};for(int j=0;j<4;j++)c[j]=4*at2(A[j],t2);
 vector<int>M;for(int i=0;i<4;i++)for(int j=0;j<i;j++)M.push_back((c[i]+c[j])/2);
 sort(M.begin(),M.end());assert(unique(M.begin(),M.end())==M.end());
 vector<int>X=M;X.push_back(M[0]-8);X.push_back(M.back()+8);
 for(int j=1;j<6;j++)X.push_back((M[j-1]+M[j])/2);
 vector<I>R;for(int x:X){array<ll,4>v{};for(int j=0;j<4;j++)v[j]=ll(x-c[j])*(x-c[j]);R.push_back(ranks(v));}
 return R;
}
template<class F> void choose(int k,F call){
 array<int,8>L{};
 auto rec=[&](auto&&self,int j,int x)->void{
  if(j==k){call(L);return;}
  for(int y=x;y<=8-(k-j);y++){L[j]=y;self(self,j+1,y+1);}
 };
 rec(rec,0,0);
}
struct AGroup{U u;unordered_map<P,vector<int>,Hash<4>> rows;};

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

struct Root{P f;int eps;bool operator<(Root const&r)const{return f<r.f||(f==r.f&&eps<r.eps);}};
int sgn(__int128 x){return (x>0)-(x<0);}
int signAt(array<ll,7>const&q,Root r){
 const ll a=r.f[2],b=r.f[1],c=r.f[0];
 int n=6;while(n>=0&&!q[n])n--;if(n<0)return 0;
 if(!a){__int128 x=-c,y=b,v=q[n],p=1;for(int j=n-1;j>=0;j--){p*=y;v=v*x+q[j]*p;}return sgn(v);}
 array<__int128,7>w{};for(int i=0;i<=n;i++)w[i]=q[i];
 for(int k=n;k>=2;k--){__int128 v=w[k];for(int j=0;j<k;j++)w[j]*=a;w[k-1]-=b*v;w[k-2]-=c*v;w[k]=0;}
 __int128 X=2*a*w[0]-b*w[1],Y=r.eps*w[1];int u=sgn(X),v=sgn(Y);
 if(!u||!v||u==v)return sgn(u+v);
 return u*cmpBig(square128(mag(X)),mulSmall(square128(mag(Y)),b*b-4*a*c));
}
int signAt(P p,Root r){array<ll,7>q{};copy_n(p.begin(),4,q.begin());return signAt(q,r);}
bool chamber(Root r,char f,int t){
 if(signAt(P{0,1},r)<=0)return false;
 const int s=signAt(P{-1,1},r);if(!s)return false;
 if(t==1)return s<0;
 if(s<0)return false;
 if(f=='B')return true;
 int w=signAt(P{-2,1},r);return t==3?w<0:w>0;
}
const vector<int>&divs(int n){
 static map<int,vector<int>>M;n=abs(n);
 auto[it,d]=M.try_emplace(n,vector<int>{});if(d)for(int j=1;j*j<=n;j++)if(n%j==0){it->second.push_back(j);if(j*j!=n)it->second.push_back(n/j);}
 return it->second;
}
ll exactSqrt(ll n){
 if(n<0)return -1;ll b=1;while(b*b<n)b*=2;
 ll a=0;while(b-a>1){ll c=a+(b-a)/2;if(c*c<n)a=c;else b=c;}
 return a*a==n?a:b*b==n?b:-1;
}
vector<Root> const& factors(P p){
 static map<P,vector<Root>>M;p=primitive(p);
 int g=3;while(!p[g])g--;
 auto[it,fr]=M.try_emplace(p,vector<Root>{});auto&L=it->second;
 if(!fr)return L;
 auto linear=[&](ll n,ll d){
  if(n<=0)return;ll z=gcd(n,d);Root w{{int(-n/z),int(d/z),0,0},0};
  if(find_if(L.begin(),L.end(),[&](Root r){return r.f==w.f&&r.eps==w.eps;})==L.end())L.push_back(w);
 };
 auto quad=[&](P q){
  q=primitive(q);assert(q[2]>0&&!q[3]);
  ll D=ll(q[1])*q[1]-4ll*q[0]*q[2];if(D<0)return;
  ll s=exactSqrt(D);
  if(s>=0){linear(-q[1]+s,2*q[2]);if(s)linear(-q[1]-s,2*q[2]);}
  else{L.push_back({q,-1});L.push_back({q,1});}
 };
 while(g>0&&!p[0]){for(int i=0;i<g;i++)p[i]=p[i+1];p[g--]=0;}
 if(g==0)return L;
 if(g==1){linear(-p[0],p[1]);return L;}
 if(g==2){quad(p);return L;}
 for(int n:divs(p[0]))for(int d:divs(p[3]))if(gcd(n,d)==1)for(int u:{n,-n}){
  __int128 x=u,y=d;if(p[0]*y*y*y+p[1]*x*y*y+p[2]*x*x*y+p[3]*x*x*x)continue;
  assert(p[3]%d==0);int c=p[3]/d;assert((p[2]+u*c)%d==0);int b=(p[2]+u*c)/d;
  assert((p[1]+u*b)%d==0);int a=(p[1]+u*b)/d;assert(p[0]==-u*a);
  linear(u,d);quad({a,b,c,0});return L;
 }
 return L;
}
bool positiveAP(int ix,array<P,8>const&N,int d,P step,Root r){
 int i=ix/64,j=ix/8%8;P D=scale(sq(step),d),X=plus0(plus0(N[i],N[j],-1),D);
 array<ll,7>H{};for(int i0=0;i0<3;i0++)for(int j0=0;j0<3;j0++)H[i0+j0]+=4ll*D[i0]*N[i][j0]-ll(X[i0])*X[j0];
 return signAt(H,r)>0;
}

struct Out{array<ll,4> seen{},ordered{},capacity{};array<set<Root>,4>roots;};
int key3(int a,int b,int c){return 64*a+8*b+c;}
int det(U a,U b,U c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}

struct Cert{int r,d;U j;U idx;int adj[3][3];};
int smallDet(int a[3][3],int n){
 if(!n)return 1;
 if(n==1)return a[0][0];
 if(n==2)return a[0][0]*a[1][1]-a[0][1]*a[1][0];
 return det({a[0][0],a[0][1],a[0][2]},{a[1][0],a[1][1],a[1][2]},{a[2][0],a[2][1],a[2][2]});
}
Cert cert(vector<AGroup>const&G,U J,int r){
 Cert c{};c.idx=J;c.r=r;
 for(int mask=1;mask<8;mask++)if(__builtin_popcount((unsigned)mask)==r){
  int s=0;for(int i=0;i<3;i++)if(mask>>i&1)c.j[s++]=i;
  int a[3][3]{};for(int i=0;i<r;i++)for(int j=0;j<r;j++)a[i][j]=G[J[i]].u[c.j[j]];
  if(!(c.d=smallDet(a,r)))continue;
  for(int i=0;i<r;i++)for(int j=0;j<r;j++){
   int b[3][3]{};for(int k=0,f=0;k<r;k++)if(k!=i){for(int l=0,h=0;l<r;l++)if(l!=j)b[f][h++]=a[k][l];f++;}
   c.adj[j][i]=((i+j)%2?-1:1)*smallDet(b,r-1);
  }
  break;
 }
 return c;
}
U dep(vector<AGroup>const&G,Cert const&C,int i){
 U w=G[i].u,z{};
 for(int j=0;j<C.r;j++){
  for(int k=0;k<C.r;k++)z[j]+=w[C.j[k]]*C.adj[k][j];
  if(!z[j])return {};
 }
 for(int k=0;k<3;k++){
  int s=0;for(int j=0;j<C.r;j++)s+=z[j]*G[C.idx[j]].u[k];
  if(s!=C.d*w[k])return {};
 }
 return z;
}
struct Q{P Y;array<int,2> V;};
array<Q,8> pal(vector<AGroup>const&G,Cert const&C,array<P,4>const&b,array<Row,8>const&fixed){
 array<Q,3>Y{};array<Q,8>N{};
 const int d=2*C.d,sg=d<0?-1:1;
 vector<int>F;
 for(int j=0;j<3;j++)if(find(C.j.begin(),C.j.begin()+C.r,j)==C.j.begin()+C.r)F.push_back(j);
 for(int k=0;k<int(F.size());k++)Y[F[k]].V[k]=abs(d);
 for(int i=0;i<C.r;i++)for(int j=0;j<C.r;j++){
  auto &q=Y[C.j[i]];q.Y=plus0(q.Y,b[j],-C.adj[i][j]*sg);
  for(int k=0;k<int(F.size());k++)q.V[k]-=2*C.adj[i][j]*G[C.idx[j]].u[F[k]]*sg;
 }
 for(int i=0;i<8;i++)if(fixed[i][3]!=P{})N[i].Y=scale(fixed[i][3],abs(d));
 else for(int j=0;j<3;j++)if(fixed[i][j][0])N[i]=Y[j];
 return N;
}
bool ordered(array<Q,8> const&N,int frees,Root x){
 vector<Q>L;Q prev{};for(Q a:N){
  Q q{plus0(a.Y,prev.Y,-1),{a.V[0]-prev.V[0],a.V[1]-prev.V[1]}};
  L.push_back(q);prev=a;
 }
 for(int f=0;f<frees;f++){
  vector<Q>M;
  for(auto a:L)if(!a.V[f])M.push_back(a);
  for(auto a:L)if(a.V[f]>0)for(auto b:L)if(b.V[f]<0){
   int u=-b.V[f],v=a.V[f];
   Q q{plus0(scale(a.Y,u),b.Y,v),{u*a.V[0]+v*b.V[0],u*a.V[1]+v*b.V[1]}};
   int h=0;for(int x:q.Y)h=gcd(h,x);for(int x:q.V)h=gcd(h,x);
   if(h>1){for(int&x:q.Y)x/=h;for(int&x:q.V)x/=h;}M.push_back(q);
  }
  L.swap(M);
 }
 for(auto a:L)if(signAt(a.Y,x)<=0)return false;
 return true;
}
bool cap(array<vector<Row>,512>const&D,array<Q,8>const&N,int d,P ap,Root x,array<vector<int>const*,4>const&T,U loc){
 array<P,8>V{};for(int i=0;i<8;i++)V[i]=N[i].Y;
 const P delta=scale(sq(ap),d);
 auto active=[&](int e){
  const int a=e/64,b=e/8%8,c=e%8;
  P S=plus0(plus0(plus0(V[a],V[b],-2),V[c]),delta,-2);
  if(signAt(S,x)!=0||!positiveAP(e,V,d,ap,x))return false;
  for(auto&W:D[e]){
   P q=scale(W[3],d);
   // Substitute the same fixed Cramer unknown palette values.
   for(int j=0;j<3;j++)q=plus0(q,mul(W[j],V[loc[j]]));
   if(signAt(q,x)==0)return true;
  }
  return false;
 };
 for(auto v:T){bool yes=false;for(int e:*v)if(active(e)){yes=true;break;}if(!yes)return false;}
 int n=0;for(int e=0;e<512;e++)if(!D[e].empty()&&active(e)&&++n>=7)return true;
 return false;
}


using W=array<ll,7>;
W ww(P p){W q{};copy_n(p.begin(),4,q.begin());return q;}
W addW(W a,W const&b,ll c=1){for(int i=0;i<7;i++)a[i]+=c*b[i];return a;}
W timesW(W a,W b){
 W c{};for(int i=0;i<7;i++)if(a[i])for(int j=0;j<7;j++)if(b[j]){assert(i+j<7);c[i+j]+=a[i]*b[j];}
 return c;
}
W scalW(W a,ll d){for(ll&x:a)x*=d;return a;}
struct Eq{W a,b;};
Eq sumEquation(int e,array<Q,8>const&N,int d,P ap){
 const int i=e/64,j=e/8%8,k=e%8;
 return {W{N[i].V[0]-2*N[j].V[0]+N[k].V[0]},
         ww(plus0(plus0(plus0(N[i].Y,N[j].Y,-2),N[k].Y),sq(ap),-2*d))};
}
Eq diffEquation(Row const&W0,array<Q,8>const&N,int d,U loc){
 P a{},b=scale(W0[3],d);
 for(int j=0;j<3;j++){a=plus0(a,W0[j],N[loc[j]].V[0]);b=plus0(b,mul(W0[j],N[loc[j]].Y));}
 return {ww(a),ww(b)};
}
bool eqAt(Eq eq,Eq pin,Root x){
 return signAt(addW(timesW(pin.a,eq.b),timesW(eq.a,pin.b),-1),x)==0;
}
bool zeroAt(Eq z,Root t){return signAt(z.a,t)==0&&signAt(z.b,t)==0;}
bool lineCap(array<vector<Row>,512>const&D,array<Q,8>const&N,int d,P ap,Root x,array<vector<int>const*,4>const&T,U loc){
 vector<Eq> pins;int group=-1;
 for(int g=0;g<3;g++){
  vector<Eq> B;bool automatic=false;
  for(int e:*T[g])for(auto&row:D[e]){
   Eq q=diffEquation(row,N,d,loc);
   if(signAt(q.a,x)!=0)B.push_back(q);
   else if(signAt(q.b,x)==0)automatic=true;
  }
  if(!automatic){
   if(B.empty())return false;
   if(group<0||B.size()<pins.size()){pins.swap(B);group=g;}
  }
 }
 if(group<0){
  int n=0;
  for(int e=0;e<512;e++)if(!D[e].empty()){
   auto s=sumEquation(e,N,d,ap);bool full=zeroAt(s,x),active=false;
   for(auto&W0:D[e]){
    Eq q=diffEquation(W0,N,d,loc);
    if(full&&zeroAt(q,x))active=true;
    else if(signAt(s.a,x)!=0)pins.push_back(s);
    else if(full&&signAt(q.a,x)!=0)pins.push_back(q);
   }
   if(active&&++n>=7)return true;
  }
 }
 for(Eq pin:pins){
  const int s=signAt(pin.a,x);assert(s);
  array<W,8>Z{};bool ok=true;W prev{};
  for(int j=0;j<8;j++){
   Z[j]=addW(timesW(pin.a,ww(N[j].Y)),pin.b,-N[j].V[0]);
   if(signAt(addW(Z[j],prev,-1),x)!=s){ok=false;break;}prev=Z[j];
  }
  if(!ok)continue;
  W D0=scalW(pin.a,d),Dap=timesW(D0,ww(sq(ap)));
  auto active=[&](int e){
   if(!eqAt(sumEquation(e,N,d,ap),pin,x))return false;
   int i=e/64,j=e/8%8;
   W X=addW(addW(Z[i],Z[j],-1),Dap);
   if(signAt(addW(scalW(timesW(Dap,Z[i]),4),timesW(X,X),-1),x)<=0)return false;
   for(auto &row:D[e])if(eqAt(diffEquation(row,N,d,loc),pin,x))return true;
   return false;
  };
  for(int g=0;g<3;g++){
   bool has=false;for(int e:*T[g])if(active(e)){has=true;break;}
   if(!has){ok=false;break;}
  }
  if(!ok)continue;
  int n=0;for(int e=0;e<512;e++)if(!D[e].empty()&&active(e)&&++n>=7)return true;
 }
 return false;
}

void scan(char f,int t2,array<int,8>const&fixed,Out&O){
 const int sample2=t2;
 array<P,4> A=f=='A'?array<P,4>{{P{},P{1},P{2},P{2,1}}}:array<P,4>{{P{},P{1},P{1,1},P{2,2}}};
 array<P,5> R=f=='A'?array<P,5>{{P{1},P{2},P{0,1},P{1,1},P{2,1}}}:array<P,5>{{P{1},P{0,1},P{1,1},P{1,2},P{2,2}}};
 sort(R.begin(),R.end(),[&](P a,P b){return at2(a,t2)<at2(b,t2);});
 array<Row,8>P0{};int ss=0,u=0;
 for(int i=0;i<8;i++)if(ss<5&&i==fixed[ss])P0[i][3]=sq(R[ss++]);else P0[i][u++][0]=1;
 const U tr[]={{0,1,2},{1,0,2},{2,0,1},{2,1,0},{0,0,1},{1,0,1},{1,0,0}};
 vector<AGroup>G;map<U,int>M;vector<pair<int,P>> oldOnly;
 P ap=f=='A'?P{1}:P{1,1};
 for(auto m:tr)choose(*max_element(m.begin(),m.end())+1,[&](auto q){
  int a=q[m[0]],b=q[m[1]],c=q[m[2]];
  Row W{};for(int j=0;j<4;j++)W[j]=plus0(plus0(P0[a][j],P0[b][j],-2),P0[c][j]);
  W[3]=plus0(W[3],sq(ap),-2);
  U v{};int d=0;for(int j=0;j<3;j++){v[j]=W[j][0];d=gcd(d,v[j]);}
  if(!d){
   assert(P0[a][3]!=P{}&&P0[b][3]!=P{}&&P0[c][3]!=P{});
   if(W[3]==P{}){
    P D=sq(ap),X=plus0(plus0(P0[a][3],P0[b][3],-1),D);
    array<ll,5>H{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)H[i+j]+=4ll*D[i]*P0[a][3][j]-ll(X[i])*X[j];
    for(auto h:H)assert(!h);
   }else oldOnly.push_back({key3(a,b,c),W[3]});
   return;
  }
  for(int w:v)if(w){if(w<0)d=-d;break;}
  for(int &w:v)w/=d;
  assert(d==1||d==2||d==-1||d==-2);P h=scale(W[3],2/d);
  auto[it,g]=M.emplace(v,G.size());if(g)G.push_back({v,{}});
  G[it->second].rows[h].push_back(key3(a,b,c));
 });
 array<vector<Row>,512> D;
 for(I m:patterns(A,t2))choose(*max_element(m.begin(),m.end())+1,[&](auto w){
  I ix{};for(int j=0;j<4;j++)ix[j]=w[m[j]];
  int k=f=='A'?3:2,key=f=='A'?key3(ix[0],ix[1],ix[2]):key3(ix[0],ix[2],ix[3]);
  P a=A[k];Row W{};
  for(int j=0;j<4;j++)W[j]=plus0(plus0(mul(plus0(a,P{1},-1),P0[ix[0]][j]),mul(a,P0[ix[1]][j]),-1),P0[ix[k]][j]);
  W[3]=plus0(W[3],plus0(a,sq(a),-1));D[key].push_back(W);
 });

 array<P,8>oldN{};U loc{};for(int i=0;i<8;i++){
  oldN[i]=P0[i][3];for(int j=0;j<3;j++)if(P0[i][j][0])loc[j]=i;
 }
 for(auto [ix,p]:oldOnly)for(Root x:factors(p))if(chamber(x,f,sample2)){
  O.seen[0]++;if(positiveAP(ix,oldN,1,ap,x))O.roots[0].insert(x);
 }
 int n=G.size();
 auto circuit=[&](Cert c,U v,int last){
  array<P,4>B;array<vector<int>const*,4>T{};
  auto rec=[&](auto&&self,int i,P residual)->void{
   if(i==c.r+1){
    if(residual==P{})return;
    for(Root x:factors(residual))if(chamber(x,f,sample2)){
     O.seen[c.r]++;
     auto N=pal(G,c,B,P0);if(!ordered(N,3-c.r,x))continue;O.ordered[c.r]++;
     if(c.r==2&&!lineCap(D,N,2*abs(c.d),ap,x,T,loc))continue;
     if(c.r==3&&!cap(D,N,2*abs(c.d),ap,x,T,loc))continue;
     O.capacity[c.r]++;O.roots[c.r].insert(x);
    }
    return;
   }
   int j=i==c.r?last:c.idx[i],u=i==c.r?-c.d:v[i];
   for(auto const&[p,t]:G[j].rows){B[i]=p;T[i]=&t;self(self,i+1,plus0(residual,p,u));}
  };
  rec(rec,0,P{});
 };
 for(int i=0;i<n;i++){
  Cert c=cert(G,{i,0,0},1);assert(c.d);
  circuit(c,{c.d,0,0},i);
 }
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
  Cert c=cert(G,{i,j,0},2);assert(c.d);
  for(int k=j+1;k<n;k++){auto a=dep(G,c,k);if(a[0])circuit(c,a,k);}
  for(int k=j+1;k<n;k++){
   Cert c=cert(G,{i,j,k},3);if(!c.d)continue;
   for(int l=k+1;l<n;l++){auto a=dep(G,c,l);if(a[0])circuit(c,a,l);}
  }
 }
}
int main(){
 for(auto [f,t]:vector<pair<char,int>>{{'A',1},{'A',3},{'A',6},{'B',1},{'B',4}}){
  Out O;choose(5,[&](auto a){scan(f,t,a,O);});
  for(int r=0;r<=3;r++){
   cout<<"{\"family\":\""<<f<<"\",\"sample2\":"<<t<<",\"rank\":"<<r<<",\"seen\":"<<O.seen[r]<<",\"ordered\":"<<O.ordered[r]<<",\"capacity\":"<<O.capacity[r]<<",\"guards\":[";
   bool first=true;for(auto x:O.roots[r]){if(!first)cout<<',';first=false;auto p=x.f;cout<<'['<<p[0]<<','<<p[1]<<','<<p[2]<<','<<x.eps<<']';}cout<<"]}\n"<<flush;
  }
 }
}
