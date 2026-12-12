#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <map>
#include <tuple>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int x){return B(1)<<x;}
int take(B& x){int i=countr_zero(x);x&=x-1;return i;}
constexpr int N=22,M=33,K=6,SEEDS=270896,PILOT=16;
constexpr B vertices=bit(N)-1;
constexpr uint64_t fixedWeightMasks=54264,rawAuditCap=PILOT*fixedWeightMasks;
const auto start=chrono::steady_clock::now();
using Graph=array<B,N>;
struct Ring{vector<int> in,out;bool chordless=false,clean=false;};
uint64_t literalAudits=0,squareSurv=0,pentaSurv=0,digest=0xcbf29ce484222325ULL;
void deadline(){if(chrono::steady_clock::now()-start>=chrono::seconds(40)){cerr<<"wall cap; incomplete"<<endl;exit(2);}}
void fold(uint64_t a){for(int k=0;k<8;k++){digest^=a&255;digest*=0x100000001b3ULL;a>>=8;}}
vector<Ring> rings(const Graph& A,const array<array<int,N>,N>& I,int L){
 vector<Ring> out;
 array<int,N> P{};
 auto go=[&](auto&&self,int root,int u,int d,B seen)->void{
  if(d==L){
   if(!(A[u]&bit(root))||P[1]>=u)return;
   Ring r;
   r.chordless=true;
   B outside=0;
   for(int i=0;i<L;i++){
    int a=P[i],b=P[(i+1)%L],c=P[(i+L-1)%L];
    r.in.push_back(I[a][b]);
    B s=A[a]&~(bit(b)|bit(c));
    assert(popcount(s)==1);
    int v=countr_zero(s);
    if(s&seen)r.chordless=false;
    if(!(outside&s))outside|=s;
    r.out.push_back(I[a][v]);
   }
   if(r.chordless&&popcount(outside)==L){
    B left=vertices^seen,reach=bit(countr_zero(left)),q=reach;
    while(q){B n=A[take(q)]&left&~reach;reach|=n;q|=n;}
    r.clean=reach==left;
   }
   out.push_back(r);return;
  }
  for(B z=A[u]&~(seen|(bit(root)-1));z;){
   const int v=take(z);P[d]=v;self(self,root,v,d+1,seen|bit(v));
  }
 };
 for(int root=0;root<N;root++){P[0]=root;go(go,root,root,1,bit(root));}
 return out;
}

vector<Ring> literalRings(const vector<E>& edges,int length){
 array<vector<pair<int,int>>,N> neighbors;
 for(int i=0;i<M;i++){
  auto [u,v]=edges[i];
  neighbors[u].push_back({v,i});
  neighbors[v].push_back({u,i});
 }
 vector<Ring> result;
 for(int first=0;first<M;first++){
  const auto [u,v]=edges[first];
  vector<int> path{u},pathEdges;
  auto go=[&](auto&&self,int cur,int remain)->void{
   if(!remain){
    if(cur!=v)return;
    Ring out;out.in=pathEdges;out.in.push_back(first);out.chordless=true;
    array<bool,N> external{};
    bool distinct=true;
    for(int p=0;p<length;p++){
     const int x=path[p],a=path[(p+1)%length],b=path[(p+length-1)%length];
     for(auto[y,id]:neighbors[x])if(y!=a&&y!=b){
      out.out.push_back(id);
      if(find(path.begin(),path.end(),y)!=path.end())out.chordless=false;
      if(external[y])distinct=false;
      external[y]=true;
     }
    }
    assert(out.in.size()==size_t(length)&&out.out.size()==size_t(length));
    if(out.chordless&&distinct){
     array<bool,N> seen{};
     for(int x:path)seen[x]=true;
     int root=0;while(seen[root])++root;
     vector<int> queue{root};seen[root]=true;
     for(size_t i=0;i<queue.size();i++)for(auto[y,j]:neighbors[queue[i]])if(!seen[y]){
      seen[y]=true;queue.push_back(y);
     }
     out.clean=int(queue.size())==N-length;
    }
    result.push_back(out);return;
   }
   if(cur==v)return;
   for(auto[next,id]:neighbors[cur])if(id>first&&find(path.begin(),path.end(),next)==path.end()){
    path.push_back(next);pathEdges.push_back(id);
    self(self,next,remain-1);path.pop_back();pathEdges.pop_back();
   }
  };
  go(go,u,length-1);
 }
 return result;
}
void compareRings(const vector<Ring>& a,const vector<Ring>& b){
 auto signatures=[](const vector<Ring>& V){
  vector<tuple<B,B,bool,bool>> r;
  for(const auto& c:V){
   B inside=0,outside=0;for(int x:c.in)inside|=bit(x);for(int x:c.out)outside|=bit(x);
   r.emplace_back(inside,outside,c.chordless,c.clean);
  }
  sort(r.begin(),r.end());
  return r;
 };
 assert(signatures(a)==signatures(b));
}
B edgeset(const vector<int>& E0){B b=0;for(int e:E0)b|=bit(e);return b;}
bool conflictAccepts(B mark,B allowed,const array<B,M>& graph){
 if(mark&~allowed)return false;
 for(B x=mark;x;)if(graph[take(x)]&mark)return false;
 return true;
}
pair<uint64_t,uint64_t> auditMasks(B available,B allowed,const array<B,M>& sqgraph,const array<B,M>& pegraph,
                                    const vector<Ring>& Q,const vector<Ring>& P){
 vector<B> inside,opposite,pent,incidence;
 for(const auto& q:Q){
  assert(q.clean&&q.chordless);
  inside.push_back(edgeset(q.in));
  opposite.push_back(bit(q.out[0])|bit(q.out[2]));
  opposite.push_back(bit(q.out[1])|bit(q.out[3]));
 }
 for(const auto& p:P)if(p.clean){
  assert(p.chordless);
  pent.push_back(edgeset(p.in));
  for(int i=0;i<5;i++)for(int j:{0,1,3})incidence.push_back(bit(p.in[i])|bit(p.out[(i+j)%5]));
 }
 vector<int> positions;
 for(B a=available;a;)positions.push_back(take(a));
 assert(positions.size()==21);
 uint64_t sq=0,pe=0;
 for(B six=63;six<bit(21);){
  if(literalAudits>=rawAuditCap){cerr<<"literal mask cap; incomplete"<<endl;exit(2);}
  if(++literalAudits%65536==1)deadline();
  B m=0;
  for(B a=six;a;)m|=bit(positions[take(a)]);
  bool s=true,p=false;
  for(B a:inside)if(m&a){s=false;break;}
  if(s)for(B a:opposite)if((m&a)==a){s=false;break;}
  assert(s==conflictAccepts(m,allowed,sqgraph));
  if(s){
   ++sq;p=true;
   for(B a:pent)if(popcount(m&a)>1){p=false;break;}
   if(p)for(B a:incidence)if((m&a)==a){p=false;break;}
   pe+=p;
  }
  assert(p==conflictAccepts(m,allowed,pegraph));
  fold(m);fold(2*int(s)+int(p));
  const B low=six&(-six),ripple=six+low;
  six=ripple|(((six^ripple)>>2)/low);
 }
 squareSurv+=sq;pentaSurv+=pe;
 return {sq,pe};
}
struct Fixture {int ordinal=-1;uint64_t sq=0,pe=0;};
int main(int argc,char**argv){
 assert(argc==2);
 ifstream file(argv[1]);assert(file);
 map<int,Fixture> expected;
 for(string line;getline(file,line);)if(line.rfind("symbolic pilot ",0)==0){
  string w;int i=-1,q=-1;Fixture t;
  istringstream row(line);row>>w;assert(w=="symbolic");row>>w>>i;assert(w=="pilot");
  row>>w>>t.ordinal;assert(w=="ordinal");row>>w>>q;assert(w=="squares"&&q==1);
  row>>w>>t.sq;assert(w=="square");row>>w>>t.pe;assert(w=="penta"&&row&&t.pe<=t.sq);
  assert(i==int((2*expected.size()+1)*SEEDS/(2*PILOT))&&expected.emplace(i,t).second);
 }
 assert(expected.size()==PILOT);
 file.clear();file.seekg(0);assert(file);
 uint64_t nQ=0,nP=0,nClean=0,activeSq=0,activePe=0;
 int checked=0;
 for(string line;getline(file,line);)if(line.rfind("type ",0)==0){
  if(checked>=PILOT){cerr<<"fixture cap; incomplete"<<endl;exit(2);}
  const auto colon=line.find(':');assert(colon!=string::npos);
  string w;int idx=-1,gid=-1;B T=0,available=0;
  istringstream pre(line.substr(0,colon));
  pre>>w>>idx;assert(w=="type"&&idx==(2*checked+1)*SEEDS/(2*PILOT));
  pre>>w>>gid;assert(w=="core"&&0<=gid&&gid<5646);
  pre>>w>>T;assert(w=="centers"&&popcount(T)==2&&T<bit(18));
  pre>>w>>available;assert(w=="eligible"&&popcount(available)==21&&available<bit(M)&&pre);
  vector<E> edges;
  Graph G{};
  array<array<int,N>,N>I{};
  istringstream row(line.substr(colon+1));
  for(string e;row>>e;){
   const auto d=e.find('-');assert(d!=string::npos);
   const int u=stoi(e.substr(0,d)),v=stoi(e.substr(d+1));
   assert(0<=u&&u<v&&v<N&&!(G[u]&bit(v)));
   G[u]|=bit(v);G[v]|=bit(u);
   I[u][v]=I[v][u]=edges.size();edges.emplace_back(u,v);
  }
  assert(edges.size()==M&&is_sorted(edges.begin(),edges.end()));
  for(auto a:G)assert(popcount(a)==3);
  int ntri=0;B sterile=0,center=0;
  for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(G[a]&bit(b))
   for(int c=b+1;c<N;c++)if((G[a]&bit(c))&&(G[b]&bit(c))){
    const B q=bit(a)|bit(b)|bit(c);
    assert(!(q&sterile));sterile|=q;center|=bit(a);++ntri;
   }
  assert(ntri==2&&center==T);
  B direct=0;
  for(int j=0;j<M;j++){auto[a,b]=edges[j];if(!(sterile&(bit(a)|bit(b))))direct|=bit(j);}
  assert(direct==available);
  const auto q=rings(G,I,4),p=rings(G,I,5),ql=literalRings(edges,4),pl=literalRings(edges,5);
  compareRings(q,ql);compareRings(p,pl);
  assert(q.size()==1);
  nQ+=q.size();nP+=p.size();
  B allowed=available;
  array<B,M> conflict{};
  auto add=[&](int a,int b){assert(a!=b);conflict[a]|=bit(b);conflict[b]|=bit(a);};
  for(const auto& r:q){
   assert(r.clean&&r.chordless);
   for(int m:r.in)allowed&=~bit(m);
   for(int j:{0,1})add(r.out[j],r.out[j+2]);
  }
  const auto sqgraph=conflict;
  for(const auto& r:p)if(r.clean){
   ++nClean;
   for(int j=0;j<5;j++){
    for(int z=j+1;z<5;z++)add(r.in[j],r.in[z]);
    for(int off:{0,1,3})add(r.in[j],r.out[(j+off)%5]);
   }
  }
  const auto t=expected.at(idx);
  fold(idx);
  const auto [sq,pe]=auditMasks(available,allowed,sqgraph,conflict,ql,pl);
  assert(sq==t.sq&&pe==t.pe);
  activeSq+=sq!=0;activePe+=pe!=0;
  ++checked;
  cout<<"literal stratum "<<idx<<" global "<<t.ordinal<<" core "<<gid
      <<" raw "<<fixedWeightMasks<<" post-square "<<sq<<" post-pentagon "<<pe<<'\n';
 }
 assert(checked==PILOT&&literalAudits==rawAuditCap);
 assert(squareSurv==167167&&activeSq==16&&pentaSurv==48743&&activePe==15);
 assert(nQ==16&&nP==40&&nClean==23&&digest==0xf411c4266796b233ULL);
 cout<<"audited fixtures "<<checked<<" raw decisions "<<literalAudits<<" post-square "<<squareSurv
     <<" active square "<<activeSq<<" post-pentagon "<<pentaSurv<<" active pentagon "<<activePe<<'\n';
 cout<<"squares "<<nQ<<" pentagons "<<nP<<" clean pentagons "<<nClean<<" audit fold "<<hex<<digest<<dec<<'\n';
}
