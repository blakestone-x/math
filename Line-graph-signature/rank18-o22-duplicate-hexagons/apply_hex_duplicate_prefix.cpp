#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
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
constexpr int limit=512;
B g[n]{};
int degs[n]{};

struct Code {
 array<uint64_t,4> z{};
 bool operator==(const Code&) const=default;
 void set(int i) { z[i/64]|=uint64_t(1)<<(i%64); }
};
struct Hash {
 size_t operator()(const Code& c) const {
  uint64_t h=0x4aea92420ebf1b37ULL;
  for(auto z:c.z) {
   h^=z+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);
   h=(h^(h>>27))*0x94d049bb133111ebULL;
  }
  return h;
 }
};
int slot[n][n],order[n],pos[n];
unordered_set<Code,Hash> seen;
vector<vector<E>> seeds;
void addBfsRelabellings(int i,int next,B known) {
 if(i==n) {
  Code c;
  for(int a=0;a<n;a++) {
   B nv=g[a]&~(bit(a+1)-1);
   while(nv) c.set(slot[pos[a]][pos[take(nv)]]);
  }
  seen.insert(c);
  return;
 }
 assert(i<next);
 array<int,3> fresh{};
 int k=0;
 for(B z=g[order[i]]&~known;z;) fresh[k++]=take(z);
 B nk=known|g[order[i]];
 do {
  for(int j=0;j<k;j++) pos[fresh[j]]=next+j,order[next+j]=fresh[j];
  addBfsRelabellings(i+1,next+k,nk);
 } while(next_permutation(fresh.begin(),fresh.begin()+k));
}
void record() {
 Code c;
 vector<E> es;
 for(int i=0;i<n;i++){
  B m=g[i]&~(bit(i+1)-1);
  while(m){int j=take(m);es.emplace_back(i,j);c.set(slot[i][j]);}
 }
 assert(es.size()==size_t(3*n/2));
 if(seen.contains(c))return;
 seeds.push_back(es);

 // Each ordered pentagon r-x-a-b-y-r fixes positions 0,1,4,6,2.
 for(int r=0;r<n;r++)for(B nx=g[r];nx;){
  int x=take(nx);
  for(B na=g[x]&~bit(r);na;){
   int a=take(na);
   for(B nb=g[a]&~(bit(r)|bit(x));nb;){
    int b=take(nb);
    for(B ny=g[b]&g[r]&~(bit(x)|bit(a));ny;){
     int y=take(ny);
     if(y==b)continue;
     int z=countr_zero(g[r]&~(bit(x)|bit(y)));
     int a2=countr_zero(g[x]&~(bit(r)|bit(a)));
     int b2=countr_zero(g[y]&~(bit(r)|bit(b)));
     B zs=g[z]&~bit(r);
     int z0=take(zs),z1=take(zs);
     for(int d=0;d<2;d++){
      const int p[10]={r,x,y,z,a,a2,b,b2,z0,z1};
      B known=0;
      for(int j=0;j<10;j++){order[j]=p[j];pos[p[j]]=j;known|=bit(p[j]);}
      assert(popcount(known)==10);
      addBfsRelabellings(4,10,known);
      swap(z0,z1);
     }
    }
   }
  }
 }

 assert(seen.contains(c));
}
void link(int u,int v){ g[u]^=bit(v);g[v]^=bit(u);degs[u]++;degs[v]++; }
void unlink(int u,int v){g[u]^=bit(v);g[v]^=bit(u);degs[u]--;degs[v]--;}
void generate(int u,int v0,int seenN) {
 if(seeds.size()==limit)return;
 if(u==n){assert(seenN==n);record();return;}
 if(u==seenN)return;
 if(degs[u]==3){generate(u+1,u+2,seenN);return;}
 B prohibited=bit(u),front=prohibited;
 for(int d=0;d<3;d++){
  B next=0;
  for(B q=front;q;)next|=g[take(q)];
  front=next&~prohibited;
  prohibited|=front;
 }
 for(int v=v0;v<=seenN&&v<n;v++)if(degs[v]<3&&!(prohibited&bit(v))){
  link(u,v);generate(u,v+1,seenN+(v==seenN));unlink(u,v);
 }
}
void generateSeeds() {
 int s=0;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)slot[u][v]=slot[v][u]=s++;
 for(int u=1;u<=3;u++) {
  link(0,u);link(u,2*u+2);link(u,2*u+3);
 }
 link(4,6);
 generate(4,5,10);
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



struct Hex{int ports;vector<int> links;};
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
   array<int,6> exterior{};
   vector<int> duplicates;
   for(int i=0;i<6;i++){
    B x=adj[path[i]]&~used;
    assert(popcount(x)==1);
    exterior[i]=countr_zero(x);
   }
   for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(exterior[i]==exterior[j]){
    assert(j-i==3);duplicates.push_back(i);
   }
   assert(duplicates.size()<=2);
   const int p=6-int(duplicates.size());
   array<int,6> v{},out{};
   const int a=duplicates.empty()?0:duplicates[0];
   for(int sign:{1,-1}){
    for(int i=0;i<6;i++){
     int j=(a+6+sign*i)%6;
     v[i]=path[j];out[i]=exterior[j];
    }
    if(p>4||out[1]==out[4])break;
   }
   if(p<=5)assert(out[0]==out[3]);
   if(p==4)assert(out[1]==out[4]&&out[0]!=out[1]);
   Hex h{p,{}};
   auto edge=[&](int a,int b){
    assert(adj[a]&bit(b));
    h.links.push_back(index.at(a).at(b));
   };
   for(int i=0;i<6;i++)edge(v[i],v[(i+1)%6]);
   if(p==6){
    for(int i=0;i<6;i++)edge(v[i],out[i]);
   }else{
    int x=out[0];edge(v[0],x);edge(v[3],x);
    B outside=0;
    auto port=[&](int u,int neighbor){
     assert(!(outside&bit(neighbor)));
     outside|=bit(neighbor);
     edge(u,neighbor);
    };
    if(p==5){
     for(int i:{1,2,4,5})port(v[i],out[i]);
     B b=adj[x]&~used;
     assert(popcount(b)==1);port(x,countr_zero(b));
    }else{
     int y=out[1];edge(v[1],y);edge(v[4],y);
     port(v[2],out[2]);port(v[5],out[5]);
     B bx=adj[x]&~used,by=adj[y]&~used;
     assert(popcount(bx)==1&&popcount(by)==1);
     port(x,countr_zero(bx));port(y,countr_zero(by));
    }
    assert(!(outside&(used|bit(x)|(p==4?bit(out[1]):0))));
   }
   assert(h.links.size()==size_t(18-p));
   output.push_back(move(h));return;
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

array<array<int,16384>,7> newRule,takeSpokeSubsets;
array<int,7> newRules{};
void readDuplicate(const string& file,int expected){
 ifstream in(file);assert(in);
 for(string line;getline(in,line);)if(line.rfind("rule ",0)==0){
  istringstream row(line.substr(5));int p=0,mask=0,drop=0;row>>p>>mask>>drop;
  assert(row&&p==expected&&0<=mask&&mask<(1<<(18-p))&&(drop==1||drop==2)&&!newRule[p][mask]);
  newRule[p][mask]=drop;++newRules[p];
 }
 const int nInside=18-2*expected;
 for(int q=0;q<(1<<(18-expected));q++){
  const int inMask=q&((1<<nInside)-1),spoke=q>>nInside;
  for(int sub=spoke;;sub=(sub-1)&spoke){
   auto& r=takeSpokeSubsets[expected][q];
   r=max(r,newRule[expected][inMask|(sub<<nInside)]);
   if(!sub)break;
  }
 }
}
array<uint64_t,6> result{};
void enumerate(const vector<Hex>& H,B allowed,B selected,int count,array<uint64_t,6>& row){
 if(count){
  while(popcount(allowed)>=count){
   int i=take(allowed);
   enumerate(H,allowed&~conflicts[i],selected|bit(i),count-1,row);
  }
  return;
 }
 ++row[0];
 bool clean=false;
 for(const auto& h:H)if(h.ports==6){
  unsigned local=0;
  for(int j=0;j<int(h.links.size());j++)local|=((selected>>h.links[j])&1)<<j;
  if(extended[local]){clean=true;break;}
 }
 if(clean){++row[1];return;}
 int p5=0,p4=0;
 for(const auto& h:H)if(h.ports<6){
  unsigned local=0;
  for(int j=0;j<int(h.links.size());j++)local|=((selected>>h.links[j])&1)<<j;
  auto& a=h.ports==5?p5:p4;
  a=max(a,takeSpokeSubsets[h.ports][local]);
 }
 if(p5||p4){
  if(p5)++row[2];else ++row[3];
  if(max(p5,p4)==2)++row[5];
 }else ++row[4];
}
int main(int argc,char**argv){
 assert(argc==4);
 assert(readRules(argv[1])==171);
 readDuplicate(argv[2],5);readDuplicate(argv[3],4);
 generateSeeds();
 assert(seeds.size()==limit&&seen.size()==524849);
 seen.clear();seen.rehash(0);
 choose[0][0]=1;
 for(int s=1;s<=m;s++){
  choose[s][0]=1;
  for(int k=1;k<=marks;k++)choose[s][k]=choose[s-1][k-1]+choose[s-1][k];
 }
 array<int,7> allH{},seedH{};
 int closed=0;
 array<int,5> cut{};
 for(const auto& K:seeds){
  auto [g,c]=classify(K);
  assert(g==5);
  ++cut[c];
  if(c<4)continue;
  auto H=hexagons(K);
  array<int,7> has{};
  for(const auto &h:H){++allH[h.ports];has[h.ports]=1;}
  for(int p=4;p<=6;p++)seedH[p]+=has[p];
  pentagons(K,2);
  memo.clear();
  const uint64_t expect=countMarks(bit(m)-1,marks);
  array<uint64_t,6> row{};
  enumerate(H,bit(m)-1,0,marks,row);
  assert(row[0]==expect&&row[0]==row[1]+row[2]+row[3]+row[4]);
  if(!row[4])closed++;
  for(int i=0;i<6;i++)result[i]+=row[i];
 }
 assert((cut==array<int,5>{0,1,10,47,454}));
 assert(allH[4]+allH[5]+allH[6]==3819&&allH[6]==1479&&seedH[6]==424);
 assert((allH==array<int,7>{0,0,0,0,728,1612,1479}));
 assert((seedH==array<int,7>{0,0,0,0,330,454,424}));
 assert(newRules[4]==84&&newRules[5]==121);
 assert((result==array<uint64_t,6>{4276893,3511611,765282,0,0,765282}));
 assert(closed==454);
 for(int p=4;p<=6;p++)cout<<"ports "<<p<<" cycles "<<allH[p]<<" seeds "<<seedH[p]<<" rules "<<newRules[p]<<endl;
 cout<<"after pentagons "<<result[0]<<" clean-hex removed "<<result[1]<<" new-five "<<result[2]
     <<" extra-four "<<result[3]<<" remaining "<<result[4]<<" added-rankdrop2 "<<result[5]<<" filtered seeds "<<closed<<endl;
}
