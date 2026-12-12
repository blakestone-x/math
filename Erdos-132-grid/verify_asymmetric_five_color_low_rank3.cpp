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

struct Out{ll visited=0,rich=0,hit=0,order=0,height=0;set<Root>guards;};
int key3(int a,int b,int c){return 64*a+8*b+c;}
int det(U a,U b,U c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
void scan(char f,int t2,array<int,8>const&fixed,Out&O){
 const int sample2=t2;
 array<P,4> A=f=='A'?array<P,4>{{P{},P{1},P{2},P{2,1}}}:array<P,4>{{P{},P{1},P{1,1},P{2,2}}};
 array<P,5> R=f=='A'?array<P,5>{{P{1},P{2},P{0,1},P{1,1},P{2,1}}}:array<P,5>{{P{1},P{0,1},P{1,1},P{1,2},P{2,2}}};
 sort(R.begin(),R.end(),[&](P a,P b){return at2(a,t2)<at2(b,t2);});
 array<Row,8>P0{};int ss=0,u=0;
 for(int i=0;i<8;i++)if(ss<5&&i==fixed[ss])P0[i][3]=sq(R[ss++]);else P0[i][u++][0]=1;
 const U tr[]={{0,1,2},{1,0,2},{2,0,1},{2,1,0},{0,0,1},{1,0,1},{1,0,0}};
 vector<AGroup>G;map<U,int>M;
 P ap=f=='A'?P{1}:P{1,1};
 for(auto m:tr)choose(*max_element(m.begin(),m.end())+1,[&](auto q){
  int a=q[m[0]],b=q[m[1]],c=q[m[2]];
  Row W{};for(int j=0;j<4;j++)W[j]=plus0(plus0(P0[a][j],P0[b][j],-2),P0[c][j]);
  W[3]=plus0(W[3],sq(ap),-2);
  U v{};int d=0;for(int j=0;j<3;j++){v[j]=W[j][0];d=gcd(d,v[j]);}
  if(!d){
   assert(P0[a][3]!=P{}&&P0[b][3]!=P{}&&P0[c][3]!=P{});
   if(W[3]==P{}){
    // The few old-only symbolic triples are on the line. In all of
    // them x times 2d is linear and the height identity is coefficientwise.
    P D=sq(ap),X=plus0(plus0(P0[a][3],P0[b][3],-1),D);
    array<ll,5>H{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)H[i+j]+=4ll*D[i]*P0[a][3][j]-ll(X[i])*X[j];
    for(auto h:H)assert(!h);
   }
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
 unordered_set<array<int,10>,Hash<10>> seenRich;
 const int n=G.size();
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
  const U a=G[i].u,b=G[j].u,c=G[k].u;
  const int d=2*det(a,b,c);if(!d)continue;
  // Cofactors, indexed by unknown variable and row RHS.
  int V[3][3]={{b[1]*c[2]-b[2]*c[1], a[2]*c[1]-a[1]*c[2],a[1]*b[2]-a[2]*b[1]},
               {b[2]*c[0]-b[0]*c[2], a[0]*c[2]-a[2]*c[0],a[2]*b[0]-a[0]*b[2]},
               {b[0]*c[1]-b[1]*c[0], a[1]*c[0]-a[0]*c[1],a[0]*b[1]-a[1]*b[0]}};
  for(auto &[p1,t1]:G[i].rows)for(auto &[p2,t2]:G[j].rows)for(auto &[p3,t3]:G[k].rows){
   O.visited++;array<P,3>Y{};
   for(int r=0;r<3;r++)Y[r]=plus0(plus0(scale(p1,-V[r][0]),p2,-V[r][1]),p3,-V[r][2]);
   // Identically zero/colliding colors cannot give an ordered palette.
   if(Y[0]==P{}||Y[1]==P{}||Y[2]==P{}||Y[0]==Y[1]||Y[0]==Y[2]||Y[1]==Y[2])continue;
   bool ok=true;for(P r:R)for(auto y:Y)if(y==scale(sq(r),d))ok=false;
   if(!ok)continue;
   bitset<512> T;
   for(auto &g:G){
    P z=plus0(plus0(scale(Y[0],-2*g.u[0]),Y[1],-2*g.u[1]),Y[2],-2*g.u[2]);
    if(z[0]%d||z[1]%d||z[2]%d)continue;
    for(int&w:z)w/=d;auto h=g.rows.find(z);if(h==g.rows.end())continue;
    for(int a:h->second)T.set(a);
   }
   if(T.count()<7)continue;
   array<int,10>S{};S[0]=d;int h=1;for(auto y:Y)for(int j=0;j<3;j++)S[h++]=y[j];
   int g=0;for(int x:S)g=gcd(g,x);if(d<0)g=-g;for(int&x:S)x/=g;
   if(!seenRich.insert(S).second)continue;O.rich++;
   bitset<512>free;map<Root,bitset<512>>support;
   for(int e=0;e<512;e++)if(T.test(e))for(auto&W:D[e]){
    P q=scale(W[3],d);for(int j=0;j<3;j++)q=plus0(q,mul(W[j],Y[j]));
    if(q==P{})free.set(e);
    else for(auto r:factors(q))if(chamber(r,f,sample2))support[r].set(e);
   }
   for(auto &[r,t0]:support)if((free|t0).count()>=7){
    O.hit++;
    array<P,8>N{};bool ok=true;P prev{};
    for(int j=0;j<8;j++){
     if(P0[j][3]!=P{})N[j]=scale(P0[j][3],d);else for(int k=0;k<3;k++)if(P0[j][k][0])N[j]=Y[k];
     if(signAt(plus0(N[j],prev,-1),r)!=sgn(d)){ok=false;break;}prev=N[j];
    }
    if(!ok)continue;O.order++;
    auto U=free|t0;int count=0;
    for(int j=0;j<512;j++)if(U.test(j)&&positiveAP(j,N,d,ap,r)&&++count>=7)break;
    if(count<7)continue;O.height++;O.guards.insert(r);
   }
  }
 }
}
int main(){
 const ll E[5][3]={{8038896,204842,40},{8120371,206693,0},{8284205,132431,0},{7957862,198621,0},{7957862,201149,0}};
 int j=0;
 for(auto [f,t]:vector<pair<char,int>>{{'A',1},{'A',3},{'A',6},{'B',1},{'B',4}}){
  Out O;choose(5,[&](auto a){scan(f,t,a,O);});
  assert(O.visited==E[j][0]&&O.rich==E[j][1]&&O.hit==E[j][2]&&!O.order&&!O.height&&O.guards.empty());j++;
  cout<<"{\"family\":\""<<f<<"\",\"sample2\":"<<t<<",\"visited\":"<<O.visited<<",\"rich\":"<<O.rich<<",\"hits\":"<<O.hit<<",\"order\":"<<O.order<<",\"height\":"<<O.height<<",\"guards\":[";
  bool first=true;for(auto r:O.guards){if(!first)cout<<',';first=false;auto p=r.f;cout<<'['<<p[0]<<','<<p[1]<<','<<p[2]<<','<<r.eps<<']';}cout<<"]}\n"<<flush;
 }
}
