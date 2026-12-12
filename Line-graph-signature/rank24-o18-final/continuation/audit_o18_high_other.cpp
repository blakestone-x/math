#ifdef NDEBUG
#error "keep assertions enabled"
#endif
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr int N=18,NE=27,M=14,NN=32,GOAL=11;
int PILOT=0;
constexpr B FULL=(B(1)<<NE)-1, LOW=63, MASKS=20058300;
constexpr B bit(int i){assert(0<=i&&i<64);return B(1)<<i;}
int take(B& x){assert(x);int a=countr_zero(x);x&=x-1;return a;}
B reverse27(B v){B t=0;for(int j=0;j<NE;j++){t=(t<<1)|(v&1);v>>=1;}assert(!v);return t;}
E edge(const string& s,int bound){
 auto p=s.find('-');assert(p>0&&p+1<s.size());
 size_t i=0,j=0;
 int a=stoi(s.substr(0,p),&i),b=stoi(s.substr(p+1),&j);
 assert(i==p&&j==s.size()-p-1&&0<=a&&a<bound&&0<=b&&b<bound&&a!=b);
 return {a,b};
}
const auto start=chrono::steady_clock::now();
void limit(B m){
 if(chrono::steady_clock::now()-start>=chrono::seconds(37)){
  cerr<<"audit incomplete at cube candidate "<<m<<'\n';exit(2);
 }
}
B words=0;
vector<B> leftMasks(bit(NE-6));
B erase_cube(B pos,B neg,B base){
 const B p=reverse27(pos),n=reverse27(neg),free=(FULL&~(p|n))>>6;
 array<B,7> signature{};
 for(B z=0;z<64;z++){
  B q=z|(p&~LOW);
  if((q&(p&LOW))==(p&LOW)&&!(q&(n&LOW)))signature[popcount(z)]|=bit(z);
 }
 B newly=0;
 auto rec=[&](auto&& self,B remain,B word,int k,B mask)->void{
  if(k==0){
   if(++words>350000000ULL){cerr<<"audit touch cap at "<<base<<'\n';exit(2);}
   if((words&65535)==0)limit(base);
   auto& w=leftMasks[word];
   newly+=popcount(w&mask);
   w&=~mask;
  }else while(popcount(remain)>=k){
   int j=bit_width(remain)-1;
   remain^=bit(j);
   self(self,remain,word|bit(j),k-1,mask);
  }
 };
 for(int l=0;l<7;l++)if(signature[l]){
  int k=M-l-popcount(p>>6);
  if(0<=k&&k<=popcount(free))rec(rec,free,p>>6,k,signature[l]);
 }
 return newly;
}
int main(int argc,char** argv){
 assert(argc==5);
 PILOT=stoi(argv[4]);assert(451<=PILOT&&PILOT<=454);
 ifstream s(argv[1]),archive(argv[2]);
 assert(s&&archive);
 const uint64_t quota=stoull(argv[3]);assert(0<quota&&quota<=260000);
 string k,t;
 int id,g,a_id;
 assert(s>>k>>id>>g&&k=="SEED"&&id==PILOT&&g==6);
 assert(archive>>k>>a_id&&k=="seed"&&a_id==id);
 array<E,NE> K{};
 array<int,N> deg{};
 for(int j=0;j<NE;j++){
  assert(s>>k&&archive>>t);
  const E e=edge(k,N);
  assert(e==edge(t,N)&&e.first<e.second&&(j==0||K[j-1]<e));
  K[j]=e;deg[e.first]++;deg[e.second]++;
 }
 assert(!(s>>k)&&all_of(deg.begin(),deg.end(),[](int d){return d==3;}));
 B total=0;
 for(B m=bit(M)-1;m<=FULL;){
  auto& w=leftMasks[m>>6];
  const B z=bit(m&LOW);
  assert(!(w&z));w|=z;
  assert(++total<=MASKS);
  if((total&65535)==0)limit(0);
  const B low=m&-m,next=m+low;m=next|(((m^next)>>2)/low);
 }
 assert(total==MASKS);
 B prev=0,count=0,covered=0;
 while(archive>>k){
  assert(k=="cube");
  B cand,p,n,claim;
  assert(archive>>cand>>p>>n>>claim);
  assert(cand>prev&&cand<=FULL&&popcount(cand)==M&&!(p&n)&&!(p&~cand)&&!(n&cand)&&claim>0);
  assert(++count<=quota);prev=cand;
  if((count&127)==0)limit(cand);
  B rev=reverse27(cand);
  assert(leftMasks[rev>>6]&bit(rev&LOW));
  array<int,NE> mid;mid.fill(-1);
  int w=N;
  for(int j=0;j<NE;j++)if(cand&bit(j))mid[j]=w++;
  assert(w==NN);
  array<E,GOAL> matched;
  B used=0;
  for(auto& e:matched){
   assert(archive>>k);e=edge(k,NN);
   B z=bit(e.first)|bit(e.second);
   assert(!(used&z));used|=z;
  }
  assert(popcount(used)==2*GOAL);
  array<B,NN> A{};
  auto put=[&](int a,int b){
   if((used&bit(a))&&(used&bit(b))){
    assert(!(A[a]&bit(b)));
    A[a]|=bit(b);A[b]|=bit(a);
   }
  };
  for(int j=0;j<NE;j++){
   auto [a,b]=K[j];
   if(mid[j]>=0&&(used&bit(mid[j]))){assert(p&bit(j));put(a,mid[j]);put(mid[j],b);}
   if(!(p&bit(j)))put(a,b);
  }
  for(auto [a,b]:matched){
   assert(A[a]&bit(b));
   if(a<N&&b<N){
    if(a>b)swap(a,b);
    auto it=find(K.begin(),K.end(),E{a,b});
    assert(it!=K.end()&&(n&bit(int(it-K.begin()))));
   }
  }
  int degree=0,components=0;
  for(B t0=used;t0;)degree+=popcount(A[take(t0)]);
  for(B pool=used;pool;){
   components++;
   B wave=bit(take(pool));
   while(wave){B fresh=A[take(wave)]&pool;pool^=fresh;wave|=fresh;}
  }
  assert(degree==2*(2*GOAL-components));
  assert(erase_cube(p,n,cand)==claim);
  assert(!(leftMasks[rev>>6]&bit(rev&LOW)));
  covered+=claim;assert(covered<=MASKS);
 }
 assert(archive.eof()&&count==quota&&covered==MASKS&&all_of(leftMasks.begin(),leftMasks.end(),[](B x){return !x;}));
 cout<<"independent reversed-mask union and endpoint forest audit: id="<<id<<" cubes="<<count
     <<" masks="<<covered<<" audit-word-touches="<<words<<'\n';
}
