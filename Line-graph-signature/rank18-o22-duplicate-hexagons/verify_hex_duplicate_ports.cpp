#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using B=uint32_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B&s){int i=countr_zero(s);s&=s-1;return i;}
int ports,relations;
B allPorts;
struct Graph{int n;vector<E> edges;};
struct Item{B flags;int size;};
using Profile=array<vector<Item>,64>;

Profile profile(const Graph&G){
 assert(G.n<=19);
 array<B,19>A{};
 array<int,6> nbr{};
 for(auto[u,v]:G.edges){
  assert(u!=v&&!(A[u]&bit(v)));
  A[u]|=bit(v);A[v]|=bit(u);
 }
 for(int i=0;i<ports;i++){
  assert(popcount(A[i])==1&&!(A[i]&allPorts));
  nbr[i]=countr_zero(A[i]);
 }
 array<unordered_map<B,int>,64> rows;
 vector<uint8_t> seen(bit(G.n));
 auto finish=[&](B ends){
  if(seen[ends])return;
  seen[ends]=1;
  array<int,19> cc{};
  cc.fill(-1);
  B left=ends;int ncc=0,twiceE=0;
  while(left){
   B todo=bit(take(left));
   while(todo){
    int u=take(todo);cc[u]=ncc;
    twiceE+=popcount(A[u]&ends);
    B reach=left&A[u];left^=reach;todo|=reach;
   }
   ++ncc;
  }
  int cnt=popcount(ends);
  if(twiceE!=2*(cnt-ncc))return;
  B loc=ends&allPorts,free=allPorts^loc;
  B connect=0;
  int k=0;
  for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,k++)
   if(cc[nbr[a]]>=0&&cc[nbr[a]]==cc[nbr[b]])connect|=bit(k);
  static auto maskPair=[] {
   array<B,64>T{};
   for(B x=0;x<=allPorts;x++){
    int j=0;
    for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,j++)
     if((x&bit(a))&&(x&bit(b)))T[x]|=bit(j);
   }
   return T;
  }();
  for(B ex=free;;ex=(ex-1)&free){
   B key=(loc<<relations)|(connect&maskPair[loc|ex]);
   int& z=rows[ex][key];z=max(z,cnt/2);
   if(!ex)break;
  }
 };
 auto dfs=[&](auto&&self,B free,B ends)->void{
  if(!free){finish(ends);return;}
  int a=take(free);
  self(self,free,ends);
  for(B q=A[a]&free;q;){int b=take(q);self(self,free^bit(b),ends|bit(a)|bit(b));}
 };
 dfs(dfs,bit(G.n)-1,0);
 Profile p;
 for(int ex=0;ex<=int(allPorts);ex++){
  for(auto [flags,size]:rows[ex])p[ex].push_back({flags,size});
  sort(p[ex].begin(),p[ex].end(),[](auto a,auto b){return a.size!=b.size?a.size>b.size:a.flags<b.flags;});
 }
 return p;
}

// Independent positive audit: loop over endpoint subsets; test a perfect
// matching by a separate memoized recurrence; check each extended induced graph
// from scratch by union-find, including the externally matched ports.
Profile directProfile(const Graph&G){
 array<B,19>A{};
 for(auto[a,b]:G.edges){A[a]|=bit(b);A[b]|=bit(a);}
 vector<int8_t> possible(bit(G.n),-1);possible[0]=1;
 auto pm=[&](auto&&self,B rem)->bool{
  if(possible[rem]>=0)return possible[rem];
  B before=rem;
  int a=take(rem);
  for(B q=rem&A[a];q;){
   int b=take(q);
   if(self(self,rem^bit(b))){possible[before]=1;return true;}
  }
  possible[before]=0;return false;
 };
 array<map<B,int>,64> rows;
 for(B ends=0;ends<bit(G.n);ends++){
  int sz=popcount(ends);
  if(sz%2||!pm(pm,ends))continue;
  B loc=ends&allPorts;
  for(B ex=0;ex<=allPorts;ex++)if(!(loc&ex)){
   B selected=ends|ex;
   array<int,19> p{};
   iota(p.begin(),p.end(),0);
   auto find=[&](int v){while(p[v]!=v)v=p[v];return v;};
   bool forest=true;
   for(auto[u,v]:G.edges)if((selected&bit(u))&&(selected&bit(v))){
    int x=find(u),y=find(v);
    if(x==y){forest=false;break;}
    p[x]=y;
   }
   if(!forest)continue;
   B relation=0;
   int k=0;
   for(int a=0;a<ports;a++)for(int b=a+1;b<ports;b++,k++)
    if((selected&bit(a))&&(selected&bit(b))&&find(a)==find(b))relation|=bit(k);
   auto& z=rows[ex][(loc<<relations)|relation];
   z=max(z,sz/2);
  }
 }
 Profile answer;
 for(int ex=0;ex<=int(allPorts);ex++)for(auto[f,k]:rows[ex])answer[ex].push_back({f,k});
 return answer;
}
void directGain(const Graph&H,const Graph&T){
 const auto old=directProfile(H);
 const auto replacement=directProfile(T);
 for(int ex=0;ex<=int(allPorts);ex++)for(auto x:replacement[ex]){
  bool pass=false;
  for(auto y:old[ex])
   if(y.size>x.size&&(y.flags&~x.flags)==0){pass=true;break;}
  assert(pass);
 }
}

struct Oracle{
 Profile old;
 array<unordered_map<B,int>,64> best;
 explicit Oracle(const Graph&G):old(profile(G)){}
 int maximum(int ex,B flags){
  auto it=best[ex].find(flags);
  if(it!=best[ex].end())return it->second;
  int answer=-1;
  for(auto i:old[ex])if(!(i.flags&~flags)){answer=i.size;break;}
  best[ex].emplace(flags,answer);
  return answer;
 }
};
struct SmallItem{B flags;int size;int ex;};
vector<SmallItem> ordered(const Profile&p){
 vector<SmallItem> out;
 for(int ex=0;ex<=int(allPorts);ex++)for(auto i:p[ex])out.push_back({i.flags,i.size,ex});
 sort(out.begin(),out.end(),[](auto a,auto b){
  if(a.size!=b.size)return a.size>b.size;
  const int na=popcount(B(a.ex)),nb=popcount(B(b.ex));
  if(na!=nb)return na>nb;
  return a.ex==b.ex?a.flags<b.flags:a.ex<b.ex;
 });
 return out;
}
bool gains(Oracle&H,const vector<SmallItem>& T){
 for(auto [flags,size,ex]:T)if(H.maximum(ex,flags)<=size)return false;
 return true;
}

Graph oldModule(){
 Graph g{12,{}};
 const int x=ports+6,y=x+1;
 for(int i=0;i<6;i++)g.edges.emplace_back(ports+i,ports+(i+1)%6);
 g.edges.emplace_back(ports+0,x);g.edges.emplace_back(ports+3,x);
 if(ports==5){
  for(int i=0;i<5;i++)g.edges.emplace_back(i,array<int,5>{ports+1,ports+2,ports+4,ports+5,x}[i]);
 }else{
  g.edges.emplace_back(ports+1,y);g.edges.emplace_back(ports+4,y);
  for(int i=0;i<4;i++)g.edges.emplace_back(i,array<int,4>{ports+2,ports+5,x,y}[i]);
 }
 return g;
}
Graph markedOld(const Graph& base,B marked){
 Graph g{base.n,{}};
 for(int i=0;i<int(base.edges.size());i++){
  auto [a,b]=base.edges[i];
  if(marked&bit(i)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}
vector<Graph> shapes(){
 vector<Graph> ans;
 const int a=ports,b=a+1,c=a+2;
 if(ports==5){
  for(int mid=0;mid<5;mid++){
   vector<int> rem;
   for(int i=0;i<5;i++)if(i!=mid)rem.push_back(i);
   for(int j=1;j<4;j++){
    auto u=rem;int la=u[0],lb=u[j];u.erase(u.begin()+j);u.erase(u.begin());
    ans.push_back({8,{{a,b},{b,c},{a,la},{a,lb},{b,mid},{c,u[0]},{c,u[1]}}});
   }
  }
 }else{
  for(int j=1;j<4;j++){
   vector<int> rem;
   for(int i=1;i<4;i++)if(i!=j)rem.push_back(i);
   ans.push_back({6,{{a,b},{a,0},{a,j},{b,rem[0]},{b,rem[1]}}});
  }
 }
 assert(ans.size()==size_t(ports==5?15:3));
 return ans;
}
struct Spec{int shape;array<int,7> lengths;};
struct Candidate{Spec s;vector<SmallItem> hits;};
Graph markedTree(const Graph&t,const Spec&s){
 Graph g{t.n,{}};
 for(int i=0;i<int(t.edges.size());i++){
  auto[a,b]=t.edges[i];
  for(int k=0;k<s.lengths[i];k++){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}
vector<Spec> specs(int nshape,int nw,int q){
 vector<Spec> out;
 for(int i=0;i<nshape;i++){
  Spec v{};v.shape=i;
  auto part=[&](auto&&self,int z,int rem)->void{
   if(z==nw-1){v.lengths[z]=rem;out.push_back(v);return;}
   for(int j=0;j<=rem;j++){v.lengths[z]=j;self(self,z+1,rem-j);}
  };
  part(part,0,q);
 }
 return out;
}
vector<B> pentagonConflicts(const Graph& g){
 vector<B> f(g.edges.size(),0);
 array<B,12>A{};
 int ix[12][12]{};
 int i=0;
 for(auto[a,b]:g.edges){A[a]|=bit(b);A[b]|=bit(a);ix[a][b]=ix[b][a]=i++;}
 array<int,5> path{};
 int pentagons=0;
 auto go=[&](auto&&self,int r,int v,int d,B used)->void{
  if(d==5){
   if(!(A[v]&bit(r))||path[1]>v)return;
   ++pentagons;
   array<int,5>I{},S{};
   for(int j=0;j<5;j++){
    int a=path[j],b=path[(j+1)%5],c=path[(j+4)%5];
    I[j]=ix[a][b];
    B p=A[a]&~(bit(b)|bit(c));assert(popcount(p)==1);
    S[j]=ix[a][countr_zero(p)];
   }
   auto conflict=[&](int a,int b){assert(a!=b);f[a]|=bit(b);f[b]|=bit(a);};
   for(int j=0;j<5;j++){
    for(int k=j+1;k<5;k++)conflict(I[j],I[k]);
    for(int k:{0,1,3})conflict(I[j],S[(j+k)%5]);
   }
   return;
  }
  for(B e=A[v]&~(used|(bit(r)-1));e;){
   int u=take(e);path[d]=u;self(self,r,u,d+1,used|bit(u));
  }
 };
 for(int r=0;r<g.n;r++){path[0]=r;go(go,r,r,1,bit(r));}
 int n=0;for(B x:f)n+=popcount(x);
 assert(n%2==0);
 assert(pentagons==(ports==5?2:4)&&n/2==(ports==5?39:57));
 return f;
}
int main(int argc,char**argv){
 assert(argc==2);
 ports=stoi(argv[1]);
 assert(ports==4||ports==5);
 relations=ports*(ports-1)/2;allPorts=bit(ports)-1;
 const Graph base=oldModule();
 const auto forbid=pentagonConflicts(base);
 auto tree=shapes();
 constexpr int maxQ=8;
 vector<vector<Spec>> plans(maxQ+1);
 vector<vector<Candidate>> pools(maxQ+1);
 for(int q=0;q<=maxQ;q++)plans[q]=specs(tree.size(),2*ports-3,q);
 int counts[7][3]{};
 int tested=0,audited=0;
 auto find=[&](int q,Oracle&O)->int{
  assert(q>=0&&q<=maxQ);
  auto& pool=pools[q];
  for(int i=0;i<int(pool.size());i++)if(gains(O,pool[i].hits))return i;
  while(pool.size()<plans[q].size()){
   const Spec&s=plans[q][pool.size()];
   pool.push_back({s,ordered(profile(markedTree(tree[s.shape],s)))});
   if(gains(O,pool.back().hits))return int(pool.size())-1;
  }
  return -1;
 };
 for(int w=0;w<=6;w++)for(B m=0;m<bit(base.edges.size());m++){
  if(popcount(m)!=w)continue;
  bool allowed=true;
  for(B a=m;a;){int i=take(a);if(a&forbid[i]){allowed=false;break;}}
  if(!allowed)continue;
  ++tested;
  const Graph H=markedOld(base,m);
  Oracle O(H);
  int q=w+(ports==4),pick=find(q,O),drop=2;
  if(pick<0){++q;pick=find(q,O);drop=1;}
  if(pick<0)drop=0;
  counts[w][drop]++;
  if(drop){
   const auto& sp=pools[q][pick].s;
   directGain(H,markedTree(tree[sp.shape],sp));++audited;
   cout<<"cert "<<ports<<" "<<m<<" drop "<<drop<<" shape "<<sp.shape<<" units";
   for(int i=0;i<2*ports-3;i++)cout<<" "<<sp.lengths[i];
   cout<<endl;
   cout<<"rule "<<ports<<" "<<m<<" "<<drop<<endl;
  }else cout<<"fail "<<ports<<" "<<m<<endl;
 }
 for(int w=0;w<=6;w++)cout<<"weight "<<w<<" fail "<<counts[w][0]<<" drop1 "<<counts[w][1]<<" drop2 "<<counts[w][2]<<endl;
 cout<<"ports "<<ports<<" allowed "<<tested<<" direct audits "<<audited<<" profiles";
 for(auto& P:pools)cout<<" "<<P.size();
 cout<<endl;
 assert(tested==(ports==5?121:84)&&audited==tested);
 const auto expected=ports==5?array<int,7>{1,13,39,42,21,5,0}:array<int,7>{1,14,34,24,9,2,0};
 for(int w=0;w<=6;w++)assert(counts[w][0]==0&&counts[w][1]==0&&counts[w][2]==expected[w]);
 const auto expectedProfiles=ports==5?array<int,9>{1,11,27,75,99,175,0,0,0}:array<int,9>{0,1,1,1,1,1,1,0,0};
 for(int q=0;q<=maxQ;q++)assert(pools[q].size()==size_t(expectedProfiles[q]));
}
