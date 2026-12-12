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

constexpr int maxSeeds=128;
constexpr uint64_t markBudget=30000000,exactBudget=2000000;
const auto startClock=chrono::steady_clock::now();
uint64_t everyPentagonMask=0,eligible=0,greedySuccess=0,greedyTries=0;
uint64_t fallback=0,exactSuccess=0,exactNodes=0,greedySteps=0,audited=0;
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

struct Link { int a,b,seed; B nodes; };
struct Forest { B used=0; array<B,8> part{};int k=0; };
vector<Link> L;
B adj[n+marks];
bool extend(const Forest& before,Forest& after,const Link& e) {
 if(before.used&e.nodes)return false;
 const B a=adj[e.a]&before.used,b=adj[e.b]&before.used;
 after.used=before.used|e.nodes;
 after.k=0;
 B merged=e.nodes;
 for(int k=0;k<before.k;k++) {
  B p=before.part[k],v=p&a,w=p&b;
  if(v&&w)return false;
  B z=v|w;
  if(z&(z-1))return false;
  if(z)merged|=p;
  else after.part[after.k++]=p;
 }
 after.part[after.k++]=merged;
 return true;
}

using W=uint64_t;
bool exact(int start,int need,const Forest& F,W previous,W& answer){
 if(exactNodes==exactBudget){cerr<<"exact-search node budget reached"<<endl;exit(2);}
 ++exactNodes;
 if(!need){answer=previous;return true;}
 if(start+need>int(L.size()))return false;
 for(int j=start;j+need<=int(L.size());j++){
  Forest G;
  if(extend(F,G,L[j])&&exact(j+1,need-1,G,previous|bit(j),answer))return true;
 }
 return false;
}
void audit(const vector<E>& K,B mark,W chosen){
 assert(popcount(chosen)==8);
 array<B,n+marks> reconstructed{};
 auto join=[&](int a,int b){reconstructed[a]|=bit(b);reconstructed[b]|=bit(a);};
 for(int j=0;j<m;j++){
  auto [a,b]=K[j];
  if(mark&bit(j)){
   const int u=n+popcount(mark&(bit(j)-1));
   join(a,u);join(u,b);
  }else join(a,b);
 }
 B used=0;
 for(B a=chosen;a;){
  const auto l=L.at(take(a));
  assert(l.a!=l.b&&l.nodes==(bit(l.a)|bit(l.b)));
  assert(reconstructed[l.a]&bit(l.b));
  assert(!(used&l.nodes));used|=l.nodes;
 }
 assert(popcount(used)==16);
 int twiceEdges=0,components=0;
 for(B p=used;p;)twiceEdges+=popcount(reconstructed[take(p)]&used);
 B unseen=used;
 while(unseen){
  ++components;
  B to=bit(take(unseen));
  while(to){B reach=reconstructed[take(to)]&unseen;to|=reach;unseen^=reach;}
 }
 assert(twiceEdges==2*(16-components));
 ++audited;
}
uint32_t rnd(uint32_t& s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
bool witness(const vector<E>& K,B mark){
 L.clear();fill(begin(adj),end(adj),0);
 auto add=[&](int a,int b,int e){
  L.push_back({a,b,e,bit(a)|bit(b)});
  adj[a]|=bit(b);adj[b]|=bit(a);
 };
 int u=n;
 for(int i=0;i<m;i++){
  auto [a,b]=K[i];
  if(mark&bit(i)){add(a,u,i);add(u++,b,i);}
  else add(a,b,i);
 }
 assert(u==n+marks&&L.size()==m+marks);
 int perm[40];iota(perm,perm+L.size(),0);
 auto direct=[&](int i){return L[i].a<n&&L[i].b<n;};
 auto directFirst=[&](){
  stable_sort(perm,perm+L.size(),[&](int a,int b){return direct(a)>direct(b);});
 };
 directFirst();
 uint32_t salt=0xf81af2b7u^uint32_t(mark)^uint32_t(mark>>32)*0x9e3779b9u;
 if(!salt)salt=1;
 for(int r=0;r<16;r++){
  ++greedyTries;
  W chosen=0;
  Forest F;
  int h=0;
  for(int j=0;j<int(L.size());j++){
   ++greedySteps;
   int z=perm[j];
   Forest G;
   if(!extend(F,G,L[z]))continue;
   F=G;chosen|=bit(z);
   if(++h==8){
    ++greedySuccess;audit(K,mark,chosen);return true;
   }
  }
  for(int i=int(L.size())-1;i>0;i--)swap(perm[i],perm[rnd(salt)%(i+1)]);
  if(r%4<=1)directFirst();
 }
 ++fallback;
 W chosen=0;
 if(!exact(0,8,Forest{},0,chosen))return false;
 ++exactSuccess;audit(K,mark,chosen);return true;
}
bool coveredByHexagon(const vector<Hex>& H,B mark){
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
bool visit(int sid,const vector<E>& K,const vector<Hex>& H,B a,B c,int remaining){
 if(remaining){
  while(popcount(a)>=remaining){
   int i=take(a);
   if(!visit(sid,K,H,a&~conflicts[i],c|bit(i),remaining-1))return false;
  }
  return true;
 }
 if(everyPentagonMask==markBudget){
  cerr<<"overall pentagon-mask budget reached"<<endl;exit(2);
 }
 if((everyPentagonMask&65535)==0&&chrono::steady_clock::now()-startClock>=chrono::seconds(40)){
  cerr<<"internal wall deadline reached"<<endl;exit(2);
 }
 ++everyPentagonMask;
 if(coveredByHexagon(H,c))return true;
 ++eligible;
 if(witness(K,c))return true;
 cout<<"NO8 seed "<<sid<<" mask "<<c;
 for(auto [u,v]:K)cout<<" "<<u<<"-"<<v;
 cout<<endl;
 return false;
}
int main(int argc,char**argv){
 assert(argc==3||argc==5);
 assert(readRules(argv[1])==171);
 const int start=argc==5?stoi(argv[3]):0,stop=argc==5?stoi(argv[4]):128;
 assert(0<=start&&start<stop&&stop<=8192&&stop-start<=maxSeeds);
 ifstream file(argv[2]);assert(file);
 choose[0][0]=1;
 for(int i=1;i<=m;i++){
  choose[i][0]=1;
  for(int k=1;k<=marks;k++)choose[i][k]=choose[i-1][k-1]+choose[i-1][k];
 }
 int id=0,checked=0,p=-1;
 for(string line;getline(file,line)&&id<stop;){
  if(line.rfind("seed ",0)!=0)continue;
  istringstream row(line);
  string word;int sid=-1;
  uint64_t expect=0,residual=0;
  row>>word>>sid;assert(row&&word=="seed"&&sid==id++);
  if(sid<start)continue;
  row>>word>>p;assert(row&&word=="pentagons");
  row>>word>>expect;assert(row&&word=="masks");
  row>>word>>residual;assert(row&&word=="residual");
  row>>word;assert(row&&word==":");
  vector<E>K;array<B,n>A{};
  for(string e;row>>e;){
   auto q=e.find('-');assert(q!=string::npos);
   int u=stoi(e.substr(0,q)),v=stoi(e.substr(q+1));
   assert(0<=u&&u<v&&v<n&&!(A[u]&bit(v)));
   A[u]|=bit(v);A[v]|=bit(u);K.emplace_back(u,v);
  }
  assert(K.size()==m);
  for(B a:A)assert(popcount(a)==3);
  auto [g,c]=classify(K);
  assert(g==5&&c==4&&!directTheta(K));
  assert(pentagons(K,2)==p);
  memo.clear();
  assert(countMarks(bit(m)-1,marks)==expect);
  auto H=hexagons(K);
  uint64_t oldP=everyPentagonMask,oldE=eligible;
  if(!visit(sid,K,H,bit(m)-1,0,marks))return 1;
  assert(everyPentagonMask-oldP==expect&&eligible-oldE==residual);
  ++checked;
 }
 assert(checked==stop-start&&greedySuccess+exactSuccess==eligible&&eligible==audited&&fallback==exactSuccess);
 if(start==0&&stop==128){
  assert(everyPentagonMask==3301283&&eligible==357332&&audited==357332);
  assert(greedySuccess==357332&&greedyTries==357465&&greedySteps==7965506);
  assert(fallback==0&&exactSuccess==0&&exactNodes==0);
 }
 cout<<"theta-free witness range "<<start<<".."<<stop<<" seeds "<<checked
     <<" pentagon-surviving "<<everyPentagonMask<<" all-transfer-filtered "<<everyPentagonMask-eligible
     <<" direct-witnesses "<<eligible<<" audited "<<audited<<endl;
 cout<<"greedy "<<greedySuccess<<" trials "<<greedyTries<<" steps "<<greedySteps<<" fallback "<<fallback
     <<" exact "<<exactSuccess<<" exact nodes "<<exactNodes<<endl;
}
