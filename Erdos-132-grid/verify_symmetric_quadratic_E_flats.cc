#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
I D;
I absI(I a){return a<0?-a:a;}
I gcdI(I a,I b){a=absI(a);b=absI(b);while(b){I t=a%b;a=b;b=t;}return a;}
int sn(I k){return (k>0)-(k<0);}
string str(I x){if(!x)return "0";bool neg=x<0;x=absI(x);string r;while(x){r.push_back(char('0'+x%10));x/=10;}if(neg)r.push_back('-');reverse(r.begin(),r.end());return r;}
struct K {
 I x=0,y=0;
 bool operator==(K const&o)const{return x==o.x&&y==o.y;}
 bool operator<(K const&o)const{return x<o.x||(x==o.x&&y<o.y);}
 explicit operator bool()const{return x||y;}
 K operator+(K b)const{return {x+b.x,y+b.y};}
 K operator-(K b)const{return {x-b.x,y-b.y};}
 K operator-()const{return {-x,-y};}
 K operator*(K b)const{return {x*b.x+D*y*b.y,x*b.y+y*b.x};}
 K operator/(I k)const{return {x/k,y/k};}
 K cc()const{return {x,-y};}
 int sign()const{
  if(!y||sn(x)==sn(y))return sn(x);
  if(!x)return sn(y);
  int z=sn(x*x-D*y*y);if(!z)throw runtime_error("square field discriminant");
  return sn(x)*z;
 }
};
const K Z{0,0},O{1,0},T{2,0};
using R=array<K,5>;
using Rows=vector<R>;
int piv(R const&r){for(int j=0;j<5;++j)if(r[j])return j;return 5;}
I content(R const&r){I c=0;for(K k:r)c=gcdI(gcdI(c,k.x),k.y);return c;}
R scale(R const&r,K c){R z;for(int j=0;j<5;++j)z[j]=r[j]*c;return z;}
R norm(R r,bool ineq=false){
 int j=piv(r);if(j==5)return r;K k=r[j],q=k.cc();
 if(k.y){if(ineq?q.sign()<0:(k*q).x<0)q=-q;r=scale(r,q);}
 else if(!ineq&&k.x<0)r=scale(r,-O);
 I n=content(r);if(n>1)for(K &c:r)c=c/n;return r;
}
R mix(R const&a,K b,R const&c,K d){R z;for(int j=0;j<5;++j)z[j]=a[j]*b+c[j]*d;return z;}
bool push(Rows &B,R w){
 for(auto const&r:B){int p=piv(r);if(w[p])w=norm(mix(w,r[p],r,-w[p]));}
 int j=piv(w);if(j==5)return true;if(j==4)return false;w=norm(w);
 for(auto &r:B)if(r[j])r=norm(mix(r,w[j],w,-r[j]));
 auto k=find_if(B.begin(),B.end(),[&](R const&v){return piv(v)>j;});B.insert(k,w);
 return true;
}
R reduce(Rows const&B,R w){
 for(auto const&r:B){int j=piv(r);if(w[j])w=norm(mix(w,r[j],r,-w[j]),true);}
 return w;
}
bool feasible(Rows const&B,array<R,8> const&R0){
 vector<R> rows;for(auto const&r:R0)rows.push_back(reduce(B,r));
 for(int j=0;j<4;++j){
  vector<R> pos,neg;
  set<R> F;
  for(auto const&r:rows){if(r[j].sign()==1)pos.push_back(r);else if(r[j].sign()==-1)neg.push_back(r);else F.insert(r);}
  for(auto const&a:pos)for(auto const&b:neg)F.insert(norm(mix(a,-b[j],b,a[j]),true));
  rows.assign(F.begin(),F.end());
 }
 for(auto const&r:rows)if(r[4].sign()<=0)return false;return true;
}
int pop(int x){return __builtin_popcount((unsigned)x);}
vector<array<int,4>> tuples;
struct Pat{Rows B;array<int,4> ix;int w;};
void pr(Rows const&B,vector<int> const&A,vector<Pat> const&P,int mask){
 cout<<"F "<<mask<<" "<<B.size();
 for(auto const&r:B)for(auto const&k:r)cout<<" "<<str(k.x)<<" "<<str(k.y);
 cout<<" "<<A.size();
 for(int j:A)for(int i:P[j].ix)cout<<" "<<i;
 cout<<"\n";
}
void fiber(K A,K B0,int n,long long a,long long b,long long c,int e){
 array<K,4> old{A*A,B0*B0,(A+B0)*(A+B0),(T*A+B0)*(T*A+B0)};
 sort(old.begin(),old.end(),[](K a,K b){return (a-b).sign()<0;});
 cout<<"S "<<n<<" "<<a<<" "<<b<<" "<<c<<" "<<e<<"\n";
 long long flat=0,nodes=0,pat=0;
 for(int mask=0;mask<256;++mask)if(pop(mask)==4){
  array<R,8> P{},ir{};int j=0,v=0;
  for(int i=0;i<8;i++){if(mask>>i&1)P[i][4]=old[j++];else P[i][v++]=O;ir[i]=i?mix(P[i],O,P[i-1],-O):P[i];}
  map<Rows,bool> fc;
  auto ok=[&](Rows const&B){auto q=fc.find(B);if(q!=fc.end())return q->second;bool s=feasible(B,ir);fc.emplace(B,s);return s;};
  vector<Pat> pats;
  for(auto const&ix:tuples){
   R p=P[ix[0]],q=P[ix[1]],r=P[ix[2]],s=P[ix[3]],u=mix(mix(p,O,s,O),O,mix(q,O,r,O),-O);
   u[4]=u[4]-T*A*(A+B0);
   R v=mix(mix(p,O,s,-O),B0,mix(q,O,r,-O),-(T*A+B0));
   Rows B;if(!push(B,u)||!push(B,v)||!ok(B))continue;
   // Height screening safely left to exact replay on critical flats.
   pats.push_back({B,ix,ix[0]==ix[3]?2:4});
  }
  pat+=pats.size();vector<int> todo;for(int j=0;j<(int)pats.size();j++)todo.push_back(j);
  set<Rows> seen;
  auto visit=[&](auto &visit,Rows const&B,vector<int> const&Q)->void{
   if(!seen.insert(B).second)return;nodes++;
   vector<int>A,P;set<Rows>C;int ma=0,mp=0;
   for(int j:Q){
    Rows R=B;bool good=true;
    for(auto const&u:pats[j].B)if(!push(R,u)){good=false;break;}
    if(!good||!ok(R))continue;
    mp+=pats[j].w;P.push_back(j);
    if(R.size()==B.size()){A.push_back(j);ma+=pats[j].w;}else C.insert(R);
   }
   if(ma>=13){++flat;pr(B,A,pats,mask);}
   if(mp>=13)for(auto const&R:C)visit(visit,R,P);
  };
  visit(visit,{},todo);
 }
 cout<<"E "<<n<<" "<<nodes<<" "<<pat<<" "<<flat<<"\n";
}
int main(int argc,char** argv){
 vector<array<int,4>> ps{{1,0,0,1},{2,1,0,1},{2,1,0,0},{3,1,0,2},{3,2,0,1},{3,2,1,0}};
 for(auto const&p:ps)for(int m=0;m<256;++m)if(pop(m)==1+*max_element(p.begin(),p.end())){
  vector<int>s;for(int i=0;i<8;++i)if(m>>i&1)s.push_back(i);
  tuples.push_back({s[p[0]],s[p[1]],s[p[2]],s[p[3]]});
 }
 if(argc>=2 && string(argv[1])=="--explicit"){
  long long a,b,c,e;int n=0;
  while(cin>>a>>b>>c>>e){
   K A,B;
   if(a==0){if(b<=0||c>=0||e!=0)return 2;D=2;A={b,0};B={-c,0};}
   else{D=I(b)*b-4*I(a)*c;if(a<=0||D<=0||(e!=1&&e!=-1))return 3;A={I(2)*a,0};B={-b,e};}
   if(B.sign()<=0||(B-A).sign()==0)return 4;
   fiber(A,B,n++,a,b,c,e);
  }
  return !n;
 }
 long long a,b,c;int ord=0,lo=argc>=2?atoi(argv[1]):0,hi=argc>=3?atoi(argv[2]):212;
 while(cin>>a>>b>>c){
   D=I(b)*b-4*I(a)*c;if(D<=0)continue;
   for(int e:{-1,1}){
    K A{I(2)*a,0},B{-b,e};
    auto lt=[&](I x,I y){return (B*K{y,0}-A*K{x,0}).sign();};
    if(lt(1,43)<=0||lt(14,1)>=0)continue;
    if((lt(85,86)>=0&&lt(1,1)<0)||(lt(1,1)>0&&lt(101,100)<=0))continue;
    if((lt(401,201)>=0&&lt(2,1)<0)||(lt(2,1)>0&&lt(247,123)<=0))continue;
    int n=ord++;if(lo<=n&&n<hi)fiber(A,B,n,a,b,c,e);
   }
 }
 if(ord!=212)return 1;
}
