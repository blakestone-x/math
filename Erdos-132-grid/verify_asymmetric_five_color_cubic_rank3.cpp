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
struct Out{ll visited=0,rich=0,hit=0;set<P>guards;};
int key3(int a,int b,int c){return 64*a+8*b+c;}
int det(U a,U b,U c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
void scan(char f,int t2,array<int,8>const&fixed,Out&O){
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
   bitset<512>free;map<P,bitset<512>>support;
   for(int e=0;e<512;e++)if(T.test(e))for(auto&W:D[e]){
    P q=scale(W[3],d);for(int j=0;j<3;j++)q=plus0(q,mul(W[j],Y[j]));
    if(q==P{})free.set(e);
    else if(q[3])support[primitive(q)].set(e);
   }
   for(auto &[p,t0]:support)if((free|t0).count()>=7){O.hit++;O.guards.insert(p);}
  }
 }
}
int main(){
 const ll expected[5][2]={{8038896,204842},{8120371,206693},{8284205,132431},{7957862,198621},{7957862,201149}};
 int j=0;
 for(auto [f,t]:vector<pair<char,int>>{{'A',1},{'A',3},{'A',6},{'B',1},{'B',4}}){
  Out O;choose(5,[&](auto a){scan(f,t,a,O);});
  assert(O.visited==expected[j][0]&&O.rich==expected[j][1]&&!O.hit&&O.guards.empty());j++;
  cout<<"{\"family\":\""<<f<<"\",\"sample2\":"<<t<<",\"visited\":"<<O.visited<<",\"rich\":"<<O.rich<<",\"hits\":"<<O.hit<<",\"guards\":[";
  bool first=true;for(auto p:O.guards){if(!first)cout<<',';first=false;cout<<'['<<p[0]<<','<<p[1]<<','<<p[2]<<','<<p[3]<<']';}cout<<"]}\n"<<flush;
 }
}
