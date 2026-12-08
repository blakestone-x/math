#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i) { return B(1)<<i; }
int take(B& x) { int i=countr_zero(x); x&=x-1; return i; }

constexpr int n=22,marks=6,m=3*n/2;

constexpr int maxSeeds=12;
constexpr uint64_t markBudget=7000000;
const auto startClock=chrono::steady_clock::now();
uint64_t consumed=0;
bool directTheta(const vector<E>& K){
 B g[n]{};for(auto[a,b]:K){g[a]|=bit(b);g[b]|=bit(a);}
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
  for(B mid=g[u]&g[v];mid;){
   int x=take(mid);
   B left=g[u]&~(bit(v)|bit(x)),right=g[v]&~(bit(u)|bit(x));
   for(B al=left;al;){
    int a=take(al);
    for(B bl=g[a]&right&~bit(a);bl;){
     int b=take(bl);
     for(B cl=left&~(bit(a)|bit(b));cl;){
      int c=take(cl);
      if(g[c]&right&~(bit(a)|bit(b)|bit(c)))return true;
     }
    }
   }
  }
 }
 return false;
}
B conflicts[m];
uint64_t memoHits=0,calls=0;
unordered_map<uint64_t,uint64_t> memo;
int choose[m+1][marks+1];
uint64_t countMarks(B a,int needed){
 if(!needed)return 1;
 int s=popcount(a);
 if(s<needed)return 0;
 ++calls;
 uint64_t key=(uint64_t(a)<<3)|needed;
 if(auto it=memo.find(key);it!=memo.end()){++memoHits;return it->second;}
 int pivot=-1,degree=0;
 for(B q=a;q;){
  int p=take(q),d=popcount(conflicts[p]&a);
  if(d>degree){degree=d;pivot=p;}
 }
 if(!degree)return choose[s][needed];
 a^=bit(pivot);
 uint64_t v=countMarks(a,needed)+countMarks(a&~conflicts[pivot],needed-1);
 memo.emplace(key,v);
 return v;
}
void pairConflict(int a,int b){
 assert(a!=b);
 conflicts[a]|=bit(b);
 conflicts[b]|=bit(a);
}
int pentagons(const vector<E>& K,int rule){
 int ix[n][n]{};
 B A[n]{};
 for(int i=0;i<m;i++){
  auto [a,b]=K[i];
  A[a]|=bit(b);A[b]|=bit(a);ix[a][b]=ix[b][a]=i;
 }
 fill(begin(conflicts),end(conflicts),0);
 int penta=0;
 for(int r=0;r<n;r++){
  B above=~(bit(r+1)-1);
  for(B X=A[r]&above;X;){
   int x=take(X);
   for(B A1=A[x]&above;A1;){
    int a=take(A1);
    for(B B1=A[a]&above&~bit(x);B1;){
     int b=take(B1);
     for(B Y=A[b]&A[r]&~(bit(x+1)-1);Y;){
      int y=take(Y);
      assert(y!=a&&y!=b);
      const int v[5]={r,x,a,b,y};
      int in[5],spoke[5];
      B outside=0;
      for(int j=0;j<5;j++){
       const int w=v[j],next=v[(j+1)%5],prev=v[(j+4)%5];
       in[j]=ix[w][next];
       B z=A[w]&~(bit(next)|bit(prev));
       assert(popcount(z)==1);
       int u=take(z);
       assert(!(outside&bit(u)));
       outside|=bit(u);
       spoke[j]=ix[w][u];
      }
      for(int j=0;j<5;j++){
       for(int k=j+1;k<5;k++)pairConflict(in[j],in[k]);
       if(rule==2)for(int off:{0,1,3})pairConflict(in[j],spoke[(j+off)%5]);
      }
      penta++;
     }
    }
   }
  }
 }
 return penta;
}
struct CutInfo{ int girth,minCut; };
CutInfo classify(const vector<E>& edges){
 B adj[n]{};
 for(auto [a,b]:edges){adj[a]|=bit(b);adj[b]|=bit(a);}
 auto toggle=[&](int i){auto [a,b]=edges[i];adj[a]^=bit(b);adj[b]^=bit(a);};
 auto reach=[&](int v)->B{
  B seen=bit(v),todo=seen;
  while(todo){B t=adj[take(todo)]&~seen;seen|=t;todo|=t;}
  return seen;
 };
 int girth=n+1,minCut=4;
 constexpr int m=3*n/2;
 for(int i=0;i<m;i++){
  auto[a,b]=edges[i];
  toggle(i);
  B done=bit(a),todo=done;
  int dist=0;
  for(;todo&&!(done&bit(b));dist++){
   B next=0;
   for(B q=todo;q;)next|=adj[take(q)];
   todo=next&~done;
   done|=todo;
  }
  if(done&bit(b))girth=min(girth,dist+1);else minCut=1;
  toggle(i);
 }
 if(minCut==1)return {girth,minCut};
 for(int i=0;i<m;i++){
  toggle(i);
  for(int j=i+1;j<m;j++){
   toggle(j);
   if(reach(0)!=bit(n)-1){minCut=2;return {girth,minCut};}
   toggle(j);
  }
  toggle(i);
 }
 for(int i=0;i<m;i++){
  toggle(i);
  for(int j=i+1;j<m;j++){
   toggle(j);
   for(int k=j+1;k<m;k++){
    toggle(k);
    B part=reach(0);
    if(part!=bit(n)-1&&popcount(part)>1&&popcount(part)<n-1){
     minCut=3;return {girth,minCut};
    }
    toggle(k);
   }
   toggle(j);
  }
  toggle(i);
 }
 return {girth,minCut};
}


struct Hex{array<int,6> in,spokes;};
vector<Hex> hexagons(const vector<E>& K){
 array<B,n> adj{};
 array<array<int,n>,n> index{};
 for(int i=0;i<m;i++){
  auto[a,b]=K[i];adj[a]|=bit(b);adj[b]|=bit(a);
  index[a][b]=index[b][a]=i;
 }
 array<int,6> path{};
 vector<Hex> output;
 auto dfs=[&](auto&& self,int root,int tail,int d,B used)->void{
  if(d==6){
   if(!(adj[tail]&bit(root))||path[1]>tail)return;
   B outside=0;
   Hex h{};
   for(int i=0;i<6;i++){
    int u=path[i];
    B x=adj[u]&~used;
    assert(popcount(x)==1);
    assert(!(outside&x));
    outside|=x;
    h.in[i]=index[u][path[(i+1)%6]];
    h.spokes[i]=index.at(u).at(countr_zero(x));
   }
   output.push_back(h);return;
  }
  for(B q=adj[tail]&~(used|(bit(root)-1));q;){
   int v=take(q);path[d]=v;
   self(self,root,v,d+1,used|bit(v));
  }
 };
 for(int root=0;root<n;root++){path[0]=root;dfs(dfs,root,root,1,bit(root));}
 return output;
}
array<int,4096> rule,extended;
int readRules(const string& file){
 int rules=0;
 ifstream in(file);assert(in);
 for(string line;getline(in,line);)if(line.rfind("rule ",0)==0){
  istringstream row(line.substr(5));int mask=0,drop=0;row>>mask>>drop;
  assert(row&&0<mask&&mask<4096&&(drop==1||drop==2)&&!rule[mask]);
  rule[mask]=drop;++rules;
 }
 for(int q=0;q<4096;q++){
  int inner=q&63,spoke=q>>6;
  for(int sub=spoke;;sub=(sub-1)&spoke){
   extended[q]=max(extended[q],rule[inner|(sub<<6)]);
   if(!sub)break;
  }
 }
 return rules;
}


void auditDisjoint(const vector<E>& K,int count){
 array<B,n>A{};
 for(auto [a,b]:K){A[a]|=bit(b);A[b]|=bit(a);}
 B all=0;int p=0;
 auto go=[&](auto&&self,int root,int last,int first,int depth,B path)->void{
  if(depth==5){
   if(first<last&&(A[last]&bit(root))){
    assert(!(all&path));all|=path;++p;
   }
   return;
  }
  for(B q=A[last]&~(path|(bit(root)-1));q;){
   int u=take(q);
   self(self,root,u,depth==1?u:first,depth+1,path|bit(u));
  }
 };
 for(int root=0;root<n;root++)go(go,root,root,-1,1,bit(root));
 assert(p==count&&popcount(all)==5*count);
}

// Independent theta(2,3,4) check: enumerate actual two-, three-, and
// four-edge paths between each possible branch pair and test interior masks.
// This neither uses the census cycle pools nor compares five/six-cycles.
bool directTheta234(const vector<E>& K){
 array<B,n>A{};
 for(auto [u,v]:K){A[u]|=bit(v);A[v]|=bit(u);}
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){
  const B shortMiddle=A[u]&A[v];
  if(!shortMiddle)continue;
  auto pathMasks=[&](int length){
   vector<B> result;
   auto dfs=[&](auto&&self,int at,int rem,B inside)->void{
    if(rem==1){if(A[at]&bit(v))result.push_back(inside);return;}
    for(B q=A[at]&~(inside|bit(u)|bit(v));q;){
     int x=take(q);self(self,x,rem-1,inside|bit(x));
    }
   };
   dfs(dfs,u,length,0);
   return result;
  };
  const auto three=pathMasks(3),four=pathMasks(4);
  for(B a:three)for(B b:four)
   if(!(a&b)&&(shortMiddle&~(a|b)))return true;
 }
 return false;
}
bool coveredByCleanHexagon(const vector<Hex>& H,B mark){
 for(const auto&h:H){
  int k=0;
  for(int i=0;i<6;i++){
   if(mark&bit(h.in[i]))k|=1<<i;
   if(mark&bit(h.spokes[i]))k|=1<<(i+6);
  }
  if(extended[k])return true;
 }
 return false;
}
uint64_t countResidual(const vector<Hex>& H,B a,B chosen,int required){
 if(required){
  uint64_t n=0;
  while(popcount(a)>=required){
   int i=take(a);
   n+=countResidual(H,a&~conflicts[i],chosen|bit(i),required-1);
  }
  return n;
 }
 if(consumed==markBudget){cerr<<"preflight mark budget reached"<<endl;exit(2);}
 if((consumed&65535)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(20)){
  cerr<<"preflight internal deadline reached"<<endl;exit(2);
 }
 ++consumed;
 return !coveredByCleanHexagon(H,chosen);
}
int main(int argc,char**argv){
 assert(argc==3);
 assert(readRules(argv[1])==171);
 ifstream f(argv[2]);assert(f);
 choose[0][0]=1;
 for(int i=1;i<=m;i++){
  choose[i][0]=1;
  for(int k=1;k<=marks;k++)choose[i][k]=choose[i-1][k-1]+choose[i-1][k];
 }
 int processed=0,nHex=0,noHex=0;
 uint64_t pentaMarks=0,postHex=0,rLo=UINT64_MAX,rHi=0;
 for(string line;processed<maxSeeds&&getline(f,line);){
  if(line.rfind("seed ",0)!=0)continue;
  istringstream row(line);
  string word;int sid=-1,p=-1;
  uint64_t penta=0;
  row>>word>>sid;assert(row&&word=="seed"&&sid==processed);
  row>>word>>p;assert(row&&word=="pentagons"&&1<=p&&p<=4);
  row>>word>>penta;assert(row&&word=="masks");
  row>>word;assert(row&&word==":");
  vector<E>K;array<B,n>A{};
  for(string e;row>>e;){
   const auto dash=e.find('-');assert(dash!=string::npos);
   int u=stoi(e.substr(0,dash)),v=stoi(e.substr(dash+1));
   assert(0<=u&&u<v&&v<n&&!(A[u]&bit(v)));
   A[u]|=bit(v);A[v]|=bit(u);K.emplace_back(u,v);
  }
  assert(K.size()==m);
  for(B x:A)assert(popcount(x)==3);
  const auto [g,c]=classify(K);
  assert(g==5&&c==4&&!directTheta(K));
  auditDisjoint(K,p);
  assert(!directTheta234(K));
  assert(pentagons(K,2)==p);
  memo.clear();
  assert(countMarks(bit(m)-1,marks)==penta);
  const auto H=hexagons(K);
  nHex+=H.size();noHex+=H.empty();
  const uint64_t old=consumed,r=countResidual(H,bit(m)-1,0,marks);
  assert(consumed-old==penta&&r<=penta);
  static constexpr array<int,12> exactHex{13,15,15,15,11,13,13,12,10,14,11,13};
  static constexpr array<uint64_t,12> exactResidual{7734,6121,11154,11284,9796,13830,13715,8858,11321,12911,10116,14706};
  assert(H.size()==size_t(exactHex[sid])&&r==exactResidual[sid]);
  pentaMarks+=penta;postHex+=r;rLo=min(rLo,r);rHi=max(rHi,r);
  cout<<"seed "<<sid<<" pentagons "<<p<<" masks "<<penta<<" residual "<<r<<" :";
  for(auto [u,v]:K)cout<<" "<<u<<"-"<<v;
  cout<<'\n';
  cerr<<"preflight "<<sid<<" clean-hexagons "<<H.size()<<" post-pentagon "<<penta<<" residual "<<r<<'\n';
  ++processed;
 }
 assert(processed==maxSeeds&&pentaMarks==consumed);
 assert(nHex==155&&noHex==0&&pentaMarks==5759502&&postHex==131546&&rLo==6121&&rHi==14706);
 cout<<"preflight seeds "<<processed<<" clean-hexagons "<<nHex<<" seeds-without-clean-hexagons "<<noHex
     <<" pentagon-surviving "<<pentaMarks<<" clean-hexagon-filtered "<<pentaMarks-postHex
     <<" post-hexagon "<<postHex<<" min "<<rLo<<" max "<<rHi<<endl;
}
