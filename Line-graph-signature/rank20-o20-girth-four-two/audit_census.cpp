#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_map>
using namespace std;
using B=uint32_t;using Poly=array<uint64_t,10>;
constexpr B bit(int i){return B(1)<<i;}
int pop(B q){return popcount(q);}
int take(B& q){int j=countr_zero(q);q&=q-1;return j;}
struct Counter{
 array<B,30> g{};
 unordered_map<B,Poly> memo;
 static Poly product(const Poly& a,const Poly& b){
  Poly out{};
  for(int i=0;i<10;i++)if(a[i])for(int j=0;i+j<10;j++)out[i+j]+=a[i]*b[j];
  return out;
 }
 Poly count(B m){
  if(!m)return {1};
  if(auto it=memo.find(m);it!=memo.end())return it->second;
  B component=bit(countr_zero(m)),todo=component;
  while(todo){int j=take(todo);B group=g[j]&m&~component;component|=group;todo|=group;}
  Poly a{};
  if(component!=m)a=product(count(component),count(m^component));
  else{
   // Branch on the lowest numbered nontrivial component vertex, not the main verifier's choice.
   int j=countr_zero(m);B rest=m^bit(j);
   const Poly yes=count(rest&~g[j]);
   a=count(rest);
   for(int k=1;k<10;k++)a[k]+=yes[k-1];
  }
  memo.emplace(m,a);
  return a;
 }
};
int main(int argc,char** argv){
 assert(argc==2);
 ifstream in(argv[1]);uint64_t all=0,low=0,two=0,high=0;int previous=-1,rows=0,active=0;
 int id,squares,clean;uint64_t q;B m;
 while(in>>id>>squares>>clean>>q>>m){
  assert(id>previous&&squares>0&&m<bit(30));previous=id;rows++;
  Counter c;
  for(int j=0;j<30;j++)assert(in>>c.g[j]&&c.g[j]<bit(30)&&!(c.g[j]&bit(j)));
  for(int j=0;j<30;j++)for(B z=c.g[j];z;){int k=take(z);assert(c.g[k]&bit(j));}
  for(int j=0;j<30;j++){string e;assert(in>>e);}
  assert(c.count(m)[9]==q);
  all+=q;active+=q>0;
  if(clean>=3)high+=q;else if(clean==2)two+=q;else low+=q;
 }
 assert(in.eof()&&rows==73049&&active==37860&&all==704233332&&high==26587541&&two==116817787&&low==560828004);
 cout<<"Independent component-polynomial census audit: "<<rows<<" seed rows, "<<active<<" active, "<<all<<" retained. By clean pentagons: >=3 "<<high<<", =2 "<<two<<", <=1 "<<low<<"."<<endl;
}
