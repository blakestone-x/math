#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int n=22,M=33;
constexpr U bit(int v){return U(1)<<v;}
constexpr U full=bit(n)-1;
int take(U& x){auto y=countr_zero(x);x&=x-1;return y;}
struct G{array<pair<int,int>,M> es;array<U,n> N={};};
vector<G> load(string name){
 ifstream in(name);assert(in);vector<G> gs;
 for(string line;getline(in,line);)if(line.starts_with("seed ")){
  istringstream f(line);string t;int id,g,c;G a;
  assert(f>>t>>id>>t>>g>>t>>c>>t&&id==int(gs.size())&&g==6&&c==4&&t==":");
  for(auto &[x,y]:a.es){
   assert(f>>t);auto sep=t.find('-');assert(sep!=string::npos);
   x=stoi(t.substr(0,sep));y=stoi(t.substr(sep+1));
   assert(x>=0&&x<y&&y<n&&!(a.N[x]&bit(y)));a.N[x]|=bit(y);a.N[y]|=bit(x);
  }
  assert(!(f>>t)&&is_sorted(a.es.begin(),a.es.end()));
  for(auto q:a.N)assert(popcount(q)==3);
  gs.push_back(a);
 }
 assert(gs.size()==385);return gs;
}
constexpr int qn=19;
constexpr U qfull=bit(qn)-1;
using QGraph=array<U,qn>;
struct Q{QGraph N={};array<int,n> where{};};
Q quotient(const G&g,array<int,3> X){
 Q H;H.where.fill(-1);
 for(int j=0;j<3;j++){
  auto [a,b]=g.es[X[j]];
  assert(H.where[a]<0&&H.where[b]<0);
  H.where[a]=H.where[b]=j;
 }
 int sz=3;
 for(int i=0;i<n;i++)if(H.where[i]<0)H.where[i]=sz++;
 assert(sz==qn);
 int links=0;
 for(auto[a,b]:g.es){
  a=H.where[a];b=H.where[b];
  if(a==b)continue;
  assert(!(H.N[a]&bit(b)));
  H.N[a]|=bit(b);H.N[b]|=bit(a);links++;
 }
 assert(links==30);
 for(int i=0;i<qn;i++)assert(popcount(H.N[i])==(i<3?4:3));
 return H;
}
bool triangle(const Q&H){
 for(int i=0;i<qn;i++)for(U q=H.N[i]&~(bit(i+1)-1);q;){
  int j=take(q);
  if(H.N[i]&H.N[j])return true;
 }
 return false;
}
bool byLeafPeel(const Q&H,U mask){
 while(mask){
  bool deleted=false;
  for(U q=mask;q;){
   int i=take(q);
   if(popcount(H.N[i]&mask)<=1){mask^=bit(i);deleted=true;}
  }
  if(!deleted)return false;
 }
 return true;
}
int internal(const Q&H,U u){
 int sum=0;for(U q=u;q;){int i=take(q);sum+=popcount(H.N[i]&u);}return sum/2;
}
U findForest(const Q&H,uint64_t& trials){
 auto okay=[&](U S){
  int d=popcount(S&7);
  assert(popcount(S)==5&&(d==2||d==3));
  ++trials;
  if(internal(H,S)>d-2)return false;
  return byLeafPeel(H,qfull^S);
 };
 for(int i=3;i<qn;i++)for(int j=i+1;j<qn;j++){
  U S=7|bit(i)|bit(j);
  if(okay(S))return S;
 }
 for(int k=0;k<3;k++){
  U t=7^bit(k);
  for(int i=3;i<qn;i++)for(int j=i+1;j<qn;j++)for(int l=j+1;l<qn;l++){
   U S=t|bit(i)|bit(j)|bit(l);
   if(okay(S))return S;
  }
 }
 return 0;
}
bool auditTriangle(const G&g,array<int,3> X){
 U ends=0;
 for(int e:X){auto[a,b]=g.es[e];ends|=bit(a)|bit(b);}
 assert(popcount(ends)==6);
 for(U q=ends;q;){int i=take(q);if(popcount(g.N[i]&ends)!=2)return false;}
 return true;
}
bool audit(const G&g,array<int,3> X,U S){
 assert(popcount(S)==5&&!(S&~qfull));
 U A=0,covered=0;
 for(int j=0;j<3;j++){
  auto [a,b]=g.es[X[j]];
  U ends=bit(a)|bit(b);
  assert(!(covered&ends));covered|=ends;
  if(!(S&bit(j)))A|=ends;
 }
 int row=3;
 for(int i=0;i<n;i++)if(!(covered&bit(i))){
  if(!(S&bit(row)))A|=bit(i);
  row++;
 }
 assert(row==qn&&popcount(A)==14+3-popcount(S&7));
 int m=0,c=0;
 for(auto[a,b]:g.es){auto z=bit(a)|bit(b);m+=(A&z)==z;}
 for(U q=A;q;){
  ++c;U todo=q&-q;q^=todo;
  while(todo){int x=take(todo);U p=q&g.N[x];todo|=p;q^=p;}
 }
 return m==popcount(A)-c;
}
int main(int argc,char**argv){
 assert(argc==4);auto v=load(argv[1]);int lo=stoi(argv[2]),hi=stoi(argv[3]);assert(10<=lo&&lo<hi&&hi<=385&&hi-lo<=25);
 uint64_t grand[4]={},tests=0;
 for(int id=lo;id<hi;id++){
  const auto&g=v[id]; uint64_t count[4]={},trials=0;
  array<U,M> es;
  for(int i=0;i<M;i++){auto[a,b]=g.es[i];es[i]=bit(a)|bit(b);}
  for(int i=0;i<M;i++)for(int j=i+1;j<M;j++)if(!(es[i]&es[j]))
   for(int k=j+1;k<M;k++)if(!((es[i]|es[j])&es[k])){
    count[0]++;
    auto h=quotient(g,{i,j,k});
    if(triangle(h)){assert(auditTriangle(g,{i,j,k}));count[1]++;cout<<id<<" "<<i<<" "<<j<<" "<<k<<" tri\n";continue;}
    U S=findForest(h,trials);
    if(S){assert(audit(g,{i,j,k},S));count[2]++;}
    else{count[3]++;cerr<<"unresolved "<<id<<" "<<i<<" "<<j<<" "<<k<<"\n";}
    cout<<id<<" "<<i<<" "<<j<<" "<<k<<" "<<S<<"\n";
   }
  assert(count[0]==count[1]+count[2]+count[3]);
  uint64_t independent=0;
  for(int k=0;k<M;k++){
   vector<int> prev;
   for(int i=0;i<k;i++)if(!(es[i]&es[k]))prev.push_back(i);
   for(int p:prev)for(int j:prev)if(p<j&&!(es[p]&es[j]))independent++;
  }
  assert(independent==count[0]);
  for(int j=0;j<4;j++)grand[j]+=count[j];
  tests+=trials;
  cout<<"seed-count "<<id<<" "<<count[0]<<" "<<count[1]<<" "<<count[2]<<" "<<count[3]<<" trials "<<trials<<"\n";
 }
 cout<<"total "<<grand[0]<<" "<<grand[1]<<" "<<grand[2]<<" "<<grand[3]<<" trials "<<tests<<"\n";
 return grand[3]?1:0;
}
