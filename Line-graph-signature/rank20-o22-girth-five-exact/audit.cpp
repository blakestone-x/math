#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using B=uint64_t;
using namespace std;
constexpr B bit(int i){return B(1)<<i;}
int pop(B x){return popcount(x);}
int next(B& x){int i=countr_zero(x);x&=x-1;return i;}
pair<int,int> edge(const string& s){
 size_t p=s.find('-');assert(p>0&&p+1<s.size());
 int a=stoi(s.substr(0,p)),b=stoi(s.substr(p+1));assert(a>=0&&a<30&&b>=0&&b<30&&a!=b);
 return {a,b};
}
int main(int argc,char**argv){
 assert(argc==4);int id=stoi(argv[1]);uint64_t quota=stoull(argv[3]);
 ifstream f(argv[2]);string cmd;
 int z;assert(f>>cmd>>z&&cmd=="seed"&&z==id);
 array<pair<int,int>,33>K;
 for(auto& p:K){string u;assert(f>>u);p=edge(u);}
 B last=0;uint64_t certs=0,claimed=0;
 while(f>>cmd){
  assert(cmd=="cube");B chosen,p,n;uint64_t c;assert(f>>chosen>>p>>n>>c);
  assert((make_pair(pop(chosen>>6),chosen)>make_pair(pop(last>>6),last))&&chosen<(bit(33))&&pop(chosen)==8&&!(p&n)&&!(p&~chosen)&&!(n&chosen)&&c>0);
  last=chosen;claimed+=c;certs++;
  array<int,33> mid;mid.fill(-1);int m=22;
  for(int j=0;j<33;j++)if(chosen&bit(j))mid[j]=m++;
  assert(m==30);
  B used=0;array<pair<int,int>,9> matches;
  for(auto& z:matches){
   string s;assert(f>>s);z=edge(s);
   auto[a,b]=z;assert(!(used&(bit(a)|bit(b))));used|=bit(a)|bit(b);
  }
  array<B,30> graph{};
  auto add=[&](int a,int b){
   if((used&bit(a))&&(used&bit(b))) { assert(!(graph[a]&bit(b)));graph[a]|=bit(b);graph[b]|=bit(a); }
  };
  // Construct the supergraph induced on these endpoints by all allowed completions.
  // Every potentially unmarked direct seed link is present; every selected midpoint
  // belongs to a forced marked link. Unselected new midpoints cannot add induced edges.
  for(int j=0;j<33;j++){
   auto[a,b]=K[j];
   if(mid[j]>=0&&(used&bit(mid[j]))){assert(p&bit(j));add(a,mid[j]);add(mid[j],b);}
   if(!(p&bit(j)))add(a,b);
  }
  for(auto[a,b]:matches){
   assert(graph[a]&bit(b));
   if(a<22&&b<22){
    int key=-1;for(int j=0;j<33;j++)if(K[j]==pair{a,b}||K[j]==pair{b,a})key=j;
    assert(key>=0&&(n&bit(key))); // direct matching link cannot be subdivided
   }else assert(min(a,b)<22);
  }
  assert(pop(used)==18);
  int sum=0,components=0;
  for(B q=used;q;){int x=next(q);sum+=pop(graph[x]);}
  for(B unseen=used;unseen;){
   components++;B todo=bit(next(unseen));
   while(todo){int x=next(todo);B fresh=graph[x]&unseen;unseen^=fresh;todo|=fresh;}
  }
  assert(sum==2*(18-components));
 }
 assert(f.eof()&&certs==quota&&claimed==13884156);
 cout<<"Independent universal endpoint-forest audit, seed "<<id<<", "<<certs<<" cubes, "<<claimed<<" claimed distinct masks."<<endl;
}
