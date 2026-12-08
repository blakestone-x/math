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
constexpr int ports=6, relations=15;
constexpr B allPorts=bit(ports)-1;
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
   for(B x=0;x<64;x++){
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
 for(int ex=0;ex<64;ex++){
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
  for(B ex=0;ex<64;ex++)if(!(loc&ex)){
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
 for(int ex=0;ex<64;ex++)for(auto[f,k]:rows[ex])answer[ex].push_back({f,k});
 return answer;
}
void directGain(const Graph&H,const Graph&T){
 const auto old=directProfile(H);
 const auto replacement=directProfile(T);
 for(int ex=0;ex<64;ex++)for(auto x:replacement[ex]){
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
 for(int ex=0;ex<64;ex++)for(auto i:p[ex])out.push_back({i.flags,i.size,ex});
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
struct Tree{int type;vector<E> links;};
vector<Tree> shapes(){
 vector<Tree> ans;set<pair<int,array<int,6>>> keys;
 array<int,6> p{0,1,2,3,4,5};
 do{
  auto v=p;
  if(v[0]>v[1])swap(v[0],v[1]);
  if(v[4]>v[5])swap(v[4],v[5]);
  auto rev=v;reverse(rev.begin(),rev.end());
  swap(rev[0],rev[1]);swap(rev[4],rev[5]);
  if(rev<v)v=rev;
  if(keys.emplace(0,v).second)
   ans.push_back({0,{{6,7},{7,8},{8,9},{6,v[0]},{6,v[1]},{7,v[2]},{8,v[3]},{9,v[4]},{9,v[5]}}});
  auto w=p;array<E,3> pairs{};
  for(int j=0;j<3;j++)pairs[j]=minmax(w[2*j],w[2*j+1]);
  sort(pairs.begin(),pairs.end());
  for(int j=0;j<3;j++){w[2*j]=pairs[j].first;w[2*j+1]=pairs[j].second;}
  if(keys.emplace(1,w).second)
   ans.push_back({1,{{6,7},{6,8},{6,9},{7,w[0]},{7,w[1]},{8,w[2]},{8,w[3]},{9,w[4]},{9,w[5]}}});
 }while(next_permutation(p.begin(),p.end()));
 assert(ans.size()==105);
 assert(count_if(ans.begin(),ans.end(),[](auto&x){return x.type==0;})==90);
 return ans;
}
struct Spec{int shape;array<int,9> lengths;};
struct Candidate{Spec s;vector<SmallItem> hits;};
Graph markedOld(B pattern){
 Graph g{12,{}};
 for(int i=0;i<12;i++){
  int a=i<6?6+i:i-6,b=i<6?6+(i+1)%6:i;
  if(pattern&bit(i)){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}
Graph markedTree(const Tree&t,const Spec&s){
 Graph g{10,{}};
 for(int i=0;i<9;i++){
  auto[a,b]=t.links[i];
  for(int k=0;k<s.lengths[i];k++){g.edges.emplace_back(a,g.n);a=g.n++;}
  g.edges.emplace_back(a,b);
 }
 return g;
}
vector<Spec> specs(int nshape,int q){
 vector<Spec> out;
 for(int i=0;i<nshape;i++){
  Spec v{};v.shape=i;
  auto part=[&](auto&&self,int z,int rem)->void{
   if(z==8){v.lengths[z]=rem;out.push_back(v);return;}
   for(int j=0;j<=rem;j++){v.lengths[z]=j;self(self,z+1,rem-j);}
  };
  part(part,0,q);
 }
 return out;
}
set<B> orbit(B m){
 set<B> answer;
 for(int off=0;off<6;off++)for(int s:{1,-1}){
  B q=0;
  for(int i=0;i<6;i++){
   int a=(off+6+s*i)%6,b=(off+6+s*((i+1)%6))%6;
   int e=(a+1)%6==b?a:b;
   if(m&bit(i))q|=bit(e);
   if(m&bit(i+6))q|=bit(a+6);
  }
  answer.insert(q);
 }
 return answer;
}
int main(int argc,char**argv){
 int maxWeight=argc>1?stoi(argv[1]):3;
 int maxQ=argc>2?stoi(argv[2]):2;
 assert(argc<=3&&0<=maxWeight&&maxWeight<=4&&0<=maxQ&&maxQ<=3);
 auto tree=shapes();
 vector<vector<Spec>> plans(maxQ+1);
 vector<vector<Candidate>> pools(maxQ+1);
 for(int q=0;q<=maxQ;q++)plans[q]=specs(tree.size(),q);
 int achieved[5][6][3]{};
 array<int,4096> rule{};
 array<uint8_t,4096> seen{};
 auto find=[&](int q,Oracle&O)->int{
  if(q<0||q>maxQ)return -1;
  auto& pool=pools[q];
  for(int i=0;i<int(pool.size());i++)if(gains(O,pool[i].hits))return i;
  while(pool.size()<plans[q].size()){
   const Spec&s=plans[q][pool.size()];
   pool.push_back({s,ordered(profile(markedTree(tree[s.shape],s)))});
   if(gains(O,pool.back().hits))return int(pool.size())-1;
  }
  return -1;
 };
 int patterns=0,orbits=0,audits=0;
 vector<B> accepted;
 for(int w=0;w<=maxWeight;w++)for(B m=0;m<4096;m++){
  if(seen[m]||popcount(m)!=w)continue;
  const auto images=orbit(m);
  Oracle O(markedOld(m));
  int q=w-1,pick=find(q,O),drop=2;
  if(pick<0){q=w;pick=find(q,O);drop=1;}
  if(pick<0)drop=0;
  for(B im:images){assert(!seen[im]);seen[im]=1;rule[im]=drop;}
  achieved[w][popcount(m>>6)][drop]+=int(images.size());
  patterns+=images.size();orbits++;
  if(drop){
   const auto& sp=pools[q][pick].s;
   directGain(markedOld(m),markedTree(tree[sp.shape],sp));++audits;
   if(drop==2)accepted.push_back(m);
   cout<<"cert "<<m<<" drop "<<drop<<" shape "<<sp.shape<<" units";
   for(int a:sp.lengths)cout<<" "<<a;
   cout<<" orbit "<<images.size()<<endl;
  }
 }
 for(int w=0;w<=maxWeight;w++)for(int sp=0;sp<=w;sp++)
  cout<<"total "<<w<<" spokes "<<sp<<" none "<<achieved[w][sp][0]
      <<" drop1 "<<achieved[w][sp][1]<<" drop2 "<<achieved[w][sp][2]<<endl;
 cout<<"patterns "<<patterns<<" orbits "<<orbits<<" direct-audits "<<audits<<" profiles";
 for(auto&p:pools)cout<<" "<<p.size();
 cout<<endl;
 if(maxWeight==3&&maxQ==2){
  assert(patterns==299&&orbits==36&&audits==18);
  assert(pools[0].size()==105&&pools[1].size()==945&&pools[2].size()==4725);
  assert((accepted==vector<B>{3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577}));
  assert(count(rule.begin(),rule.end(),2)==171&&count(rule.begin(),rule.end(),1)==0);
  assert(achieved[2][0][2]==9&&achieved[2][1][2]==12);
  assert(achieved[3][0][2]==18&&achieved[3][1][2]==78&&achieved[3][2][2]==54);
 }
 for(B m=0;m<4096;m++)if(rule[m])cout<<"rule "<<m<<" "<<rule[m]<<'\n';
}
