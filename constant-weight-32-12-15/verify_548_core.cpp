// C++17 exact maximum-code verifier for deletion radius 3.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <chrono>
#include <algorithm>
using U=uint64_t;
using Word=uint32_t;
using namespace std;
struct Bits {
 array<U,4> b{};
 bool any() const {return b[0]||b[1]||b[2]||b[3];}
 Bits operator|(const Bits &a)const {return{{b[0]|a.b[0],b[1]|a.b[1],b[2]|a.b[2],b[3]|a.b[3]}};}
 Bits operator&(const Bits &a)const {return{{b[0]&a.b[0],b[1]&a.b[1],b[2]&a.b[2],b[3]&a.b[3]}};}
 Bits operator-(const Bits &a)const {return{{b[0]&~a.b[0],b[1]&~a.b[1],b[2]&~a.b[2],b[3]&~a.b[3]}};}
 bool operator==(const Bits &a) const{return b==a.b;}
 void set(int i){b[i>>6]|=1ULL<<(i&63);}
 void clear(int i){b[i>>6]&=~(1ULL<<(i&63));}
 int count()const {return __builtin_popcountll(b[0])+__builtin_popcountll(b[1])+__builtin_popcountll(b[2])+__builtin_popcountll(b[3]);}
 int first()const {for(int j=0;j<4;j++)if(b[j])return j*64+__builtin_ctzll(b[j]);return -1;}
 template<class F> void each(const F& f)const {for(int j=0;j<4;j++)for(U x=b[j];x;x&=x-1)f(64*j+__builtin_ctzll(x));}
};
struct BH {size_t operator()(const Bits &a)const{U x=a.b[0];for(int i=1;i<4;i++)x=(x^(x>>17))*0x291089cd8711d8a1ULL+a.b[i];return x^(x>>29);}};
bool close(Word x,Word y){return __builtin_popcount(x^y)<12;}
const int n=551; 
vector<Word>C,W,Z;
vector<array<int,3>> blk;
vector<int>single[n],pairw[n][n];
unordered_map<int,vector<int>> tripw;
int key(int a,int b,int c){return (a*n+b)*n+c;}
Bits allz, az[224],cz[224];
vector<Bits> loss;
unordered_map<Bits,uint8_t,BH> memo;
long long calls=0,leaves=0,subsets=0,really=0,withmax=0;
int mis(Bits S){
 if(!S.any())return 0;
 int forced=0;
 // A leaf can always be selected, including the isolated case. Apply cheaply before memoization.
 int md=-1,v=-1;
 while(true){
  int leaf=-1;md=-1;
  for(int j=0;j<4&&leaf<0;j++)for(U x=S.b[j];x;x&=x-1){
   int i=64*j+__builtin_ctzll(x),d=(az[i]&S).count();
   if(d<=1){leaf=i;break;}
   if(d>md){md=d;v=i;}
  }
  if(leaf<0)break;
  S=S-cz[leaf];forced++;
  if(!S.any())return forced;
 }
 auto it=memo.find(S);
 if(it!=memo.end())return forced+it->second;
 calls++;
 int dominated=-1;
 // Closed-neighborhood dominance. Does not rely on a fixed maximum-independent-set witness.
 for(int j=0;j<4&&dominated<0;j++)for(U x=S.b[j];x;x&=x-1){
  int i=64*j+__builtin_ctzll(x);Bits ni=cz[i]&S,ns=az[i]&S;
  ns.each([&](int h){if(dominated<0&&!(ni-cz[h]).any())dominated=h;});
  if(dominated>=0)break;
 }
 int result;
 if(dominated>=0){Bits T=S;T.clear(dominated);result=mis(T);}
 else {
  Bits f{},comp{};f.set(v);
  while(f.any()){comp=comp|f;Bits q{};f.each([&](int x){q=q|az[x];});f=(q&S)-comp;}
  if(!(S-comp).any()){
   Bits T=S;T.clear(v);result=max(mis(T),1+mis(S-cz[v]));
  } else result=mis(comp)+mis(S-comp);
 }
 if(memo.size()<3000000)memo.emplace(S,result);
 return forced+result;
}
// Simple greedy clique partition. Ascending current minimum-degree vertices gives a tighter cover on this graph.
int cover(Bits S,int cutoff){
 int k=0;
 while(S.any()){
  if(++k==cutoff)return k;
  int v=-1,d=1000;
  S.each([&](int i){int di=(az[i]&S).count();if(di<d){v=i;d=di;}});
  S.clear(v);Bits P=az[v]&S;
  while(P.any()){
   int w=-1,m=-1;
   P.each([&](int i){int di=(az[i]&P).count();if(di>m){w=i;m=di;}});
   S.clear(w);P=P&az[w];
  }
 }
 return k;
}
int iter=0;
uint64_t complete;
int local[64],activeN;
uint64_t compat[64];
unsigned touch[64];
int K;
void report(Bits freez,uint64_t in){
 vector<Word> out;
 // Reconstruct using each chosen word's known blockers.
 bool deleted[n]={};
 for(U e=in;e;e&=e-1){int p=local[__builtin_ctzll(e)];out.push_back(W[p]);for(int x:blk[p])if(x>=0)deleted[x]=true;}
 for(int i=0;i<n;i++)if(!deleted[i])out.push_back(C[i]);
 while(freez.any()){int i=freez.first();Bits T=freez;T.clear(i);if(mis(T)<mis(freez)){out.push_back(Z[i]);freez=freez-cz[i];}else freez=T;}
 for(size_t i=0;i<out.size();i++){assert(__builtin_popcount(out[i])==15);for(size_t j=0;j<i;j++)assert(!close(out[i],out[j]));}
 cout<<"WIN "<<out.size();
 for(Word x:out)cout<<" "<<x;
 cout<<endl;exit(0);
}
void recurse(U avail, Bits lossNow, U chosen,int num,unsigned used){
 if(num>=K+1&&used==((1U<<K)-1)){
  subsets++;
  int need=96+K-num;
  Bits S=allz-lossNow;
  if(S.count()>=need&&cover(S,need)>=need){
   really++;
   if(mis(S)>=need)report(S,chosen);
  }
 }
 if(num+__builtin_popcountll(avail)<K+1)return;
 // Count all eligible S; the search never ignores a subtree solely due to its current score.
 while(avail){
  int i=__builtin_ctzll(avail);avail&=avail-1;
  recurse(avail&compat[i],lossNow|loss[local[i]],chosen|(1ULL<<i),num+1,used|touch[i]);
 }
}
void run(int a,int b=-1,int c=-1){
 vector<int>* groups[7];int l=0,ids[3]={a,b,c};
 groups[l++]=&single[a];
 if(b>=0){groups[l++]=&single[b];groups[l++]=&pairw[a][b];}
 if(c>=0){
  groups[l++]=&single[c];groups[l++]=&pairw[a][c];groups[l++]=&pairw[b][c];
  auto i=tripw.find(key(a,b,c));if(i!=tripw.end())groups[l++]=&i->second;
 }
 int count=0;for(int i=0;i<l;i++)count+=groups[i]->size();
 if(count<K+1)return;
 assert(count<64);
 int ct=0;
 for(int i=0;i<l;i++)for(int j:*groups[i])local[ct++]=j;
 activeN=ct;complete=(1ULL<<ct)-1;
 for(int i=0;i<ct;i++){
  touch[i]=0;
  for(int d=0;d<K;d++)for(int p:blk[local[i]])if(p==ids[d])touch[i]|=1U<<d;
  compat[i]=0;
 }
 for(int i=0;i<ct;i++)for(int j=i+1;j<ct;j++)if(!close(W[local[i]],W[local[j]])){compat[i]|=1ULL<<j;}
 iter++;
 recurse(complete,{},0,0,0);
}
int main(int argc,char**argv){
 int m;cin>>m;assert(m==n);C.resize(m);for(auto& x:C)cin>>x;
 int nn;cin>>nn; 
 for(int i=0;i<nn;i++){
  Word x;cin>>x;assert(__builtin_popcount(x)==15);
  array<int,3> block{-1,-1,-1};int ct=0;
  for(int j=0;j<n;j++)if(close(x,C[j])){assert(ct<3);block[ct++]=j;}
  if(ct==0){Z.push_back(x);continue;}
  if(ct==1&&C[block[0]]==x)continue;
  int p=W.size();W.push_back(x);blk.push_back(block);
  if(ct==1)single[block[0]].push_back(p);
  if(ct==2)pairw[block[0]][block[1]].push_back(p);
  if(ct==3)tripw[key(block[0],block[1],block[2])].push_back(p);
 }
 assert(Z.size()==224);
 int edgy=0;
 for(int i=0;i<224;i++){allz.set(i);for(int j=0;j<i;j++)if(close(Z[i],Z[j])){edgy++;az[i].set(j);az[j].set(i);}}
 for(int i=0;i<224;i++){cz[i]=az[i];cz[i].set(i);}
 for(auto x:W){Bits B;for(int i=0;i<224;i++)if(close(x,Z[i]))B.set(i);loss.push_back(B);}
 assert(edgy==573&&mis(allz)==95);
 int mode=argc>1?atoi(argv[1]):3;
 for(K=1;K<=mode;K++){
  iter=0;subsets=0;really=0;
  for(int i=0;i<n;i++){
   if(K==1)run(i);
   else for(int j=i+1;j<n;j++){
    if(K==2)run(i,j);
    else for(int k=j+1;k<n;k++)run(i,j,k);
   }
   if(K==3&&i%30==0)cerr<<"progress outer "<<i<<": checked "<<subsets<<" exact "<<really<<" memo "<<memo.size()<<" states "<<calls<<endl;
  }
  cout<<"radius "<<K<<" groups checked "<<iter<<" subsets checked "<<subsets<<" exact tests "<<really<<" memo size "<<memo.size()<<endl;
 }
 cout<<"No improvement over 646 with fewer than "<<mode+1<<" core deletions."<<endl;
}
