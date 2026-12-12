#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <fstream>
#include <sstream>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using E=pair<int,int>;
int N, rankc, D, goal=7;
bool shortonly=false;
int A[12][12];
vector<E> P;
vector<array<int,3>> incident;
vector<int> w, first;
vector<vector<int>> options;
set<vector<int>> topologies;
long long total, fail, tests;

using Mat = array<array<int,12>,12>;
template<class Callback> void bfsOrders(const Mat& M, Callback callback){
 vector<int> perm(N),seen(N);
 function<void(int,int)> step=[&](int i,int next){
   if(i==N){callback(perm);return;}
   if(i==next)return; // disconnected
   int u=perm[i]; int list[3],k=0;
   for(int v=0;v<N;v++)if(M[u][v]&&!seen[v])list[k++]=v;
   do{
     for(int p=0;p<k;p++){perm[next+p]=list[p];seen[list[p]]=1;}
     step(i+1,next+k);
     for(int p=0;p<k;p++)seen[list[p]]=0;
   }while(next_permutation(list,list+k));
 };
 for(int u=0;u<N;u++){perm[0]=u;seen[u]=1;step(0,1);seen[u]=0;}
}
string encode(const Mat& M,const vector<int>& p){
  string s;
  for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)s.push_back(char('0'+M[p[u]][p[v]]));
  return s;
}
vector<int> canonBFS(const vector<E>& e){
  Mat M={};
  for(auto [u,v]:e)M[u][v]++,M[v][u]++;
  string best;
  bfsOrders(M,[&](const vector<int>& p){auto s=encode(M,p);if(best.empty()||s<best)best=move(s);});
  vector<int> out;
  int k=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)for(int j=0,jmax=best[k++]-'0';j<jmax;j++)out.push_back(u*N+v);
  return out;
}
void gen(int i, int j, vector<int>& d, vector<E>& e){
 if(i==N-1){
  if(d[i])return;
  for(size_t k=0;k<e.size();k++){int m=1;while(true){int old=m;for(size_t l=0;l<e.size();l++)if(l!=k){auto [u,v]=e[l];if((m>>u&1)||(m>>v&1))m|=(1<<u)|(1<<v);}if(old==m)break;}if(m!=(1<<N)-1)return;}
  topologies.insert(canonBFS(e));return;
 }
 if(j==N){if(d[i]==0)gen(i+1,i+2,d,e);return;}
 int low=0;
 for(int v=i+1;v<j;v++){
  bool same=true;
  for(int k=0;k<i;k++)if(A[k][v]!=A[k][j]){same=false;break;}
  if(same)low=max(low,A[i][v]);
 }
 int lim=min(d[i],d[j]);for(int k=low;k<=lim;k++){A[i][j]=k;d[i]-=k;d[j]-=k;for(int l=0;l<k;l++)e.emplace_back(i,j);gen(i,j+1,d,e);for(int l=0;l<k;l++)e.pop_back();d[i]+=k;d[j]+=k;}
 A[i][j]=0;
}

#include <chrono>
using Msk=uint32_t;
vector<vector<int>> automorphisms, bundles;
vector<int> bId, forcePos;
bool structural=false;
int minimumSuffix[19];
long long audited=0;
vector<pair<int,int>> baselineMasks;
vector<int> allowedPorts[12];
int chosen[12], complete[18], wlen[18], terminals[18];
bool checkTree(int used){
 int par[12];iota(par,par+N,0);
 auto rt=[&](int i){while(par[i]!=i)i=par[i];return i;};
 for(int i=0;i<(int)P.size();i++){
  auto [u,v]=P[i];
  if(!(used>>u&1)||!(used>>v&1))continue;
  if(wlen[i]==0||(complete[i]&&chosen[u]==i&&chosen[v]==i)){
   int a=rt(u),b=rt(v);if(a==b)return false;par[a]=b;
  }
 }
 return true;
}
bool selectMore(int free,int used,int r){
 if(r==0)return checkTree(used);
 if(__builtin_popcount(unsigned(free))<r)return false;
 int u=__builtin_ctz(unsigned(free));free^=1<<u;
 for(int i:allowedPorts[u]){
  auto [a,b]=P[i];int v=a^b^u;
  chosen[u]=i;
  if(wlen[i]){
   if(selectMore(free,used|(1<<u),r-1))return true;
  }else if(free>>v&1){
   chosen[v]=i;
   if(selectMore(free^(1<<v),used|(1<<u)|(1<<v),r-1))return true;
  }
 }
 return selectMore(free,used,r);
}

using Bits=uint32_t;
struct State { Bits used=0; int n=0; array<Bits,8> comps={}; };
struct Link { int u,v; Bits pos,sur; bool triangle; int score; };
vector<Link> L;
Bits adj[24];
int order[40];
long long greedyOK=0, exactOK=0, failures=0;
bool extend(const State& s, State& t, const Link& l) {
 if(s.used&l.pos)return false;
 if(l.triangle&&(adj[l.u]&adj[l.v]&s.used))return false;
 Bits hit=s.used&l.sur, merged=l.pos;
 t.used=s.used|l.pos;t.n=0;
 for(int i=0;i<s.n;i++){
   Bits z=s.comps[i]&hit;
   if(z&(z-1))return false;
   if(z)merged|=s.comps[i];
   else t.comps[t.n++]=s.comps[i];
 }
 t.comps[t.n++]=merged;
 return true;
}
bool dfs(int i,int h,const State&s,Bits possible){
 if(h==goal)return true;
 if(__builtin_popcount(possible&~s.used)<2*(goal-h))return false;
 for(int j=i;j<(int)L.size();j++){
   State t;if(extend(s,t,L[j])&&dfs(j+1,h+1,t,possible))return true;
 }
 return false;
}
uint32_t shift(uint32_t& s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
void auditForest(Bits used,int n){
 assert(__builtin_popcount(used)==2*goal);
 Bits left=used;int comp=0,links=0;
 for(int u=0;u<n;u++)if(used>>u&1)links+=__builtin_popcount(used&adj[u]);
 while(left){
  comp++;
  int u=__builtin_ctz(left);Bits reach=1u<<u;
  while(true){
   Bits next=reach;
   for(int v=0;v<n;v++)if(reach>>v&1)next|=adj[v]&used;
   if(reach==next)break;
   reach=next;
  }
  left&=~reach;
 }
 assert(links==2*(2*goal-comp));
}
bool witness(int,int){
 int n=N;
 fill(adj,adj+N+D,0);
 vector<E> es;
 auto link=[&](int u,int v){es.emplace_back(u,v);adj[u]|=1u<<v;adj[v]|=1u<<u;};
 for(int j=0;j<(int)P.size();j++){
   auto [u,v]=P[j];
   for(int k=0;k<w[j];k++){link(u,n);u=n++;}
   link(u,v);
 }
 assert(n==N+D);
 L.clear();
 for(auto [u,v]:es){
   Bits bb=(1u<<u)|(1u<<v);
   L.push_back({u,v,bb,(adj[u]|adj[v])&~bb,!!(adj[u]&adj[v]),__builtin_popcount(adj[u])+__builtin_popcount(adj[v])});
 }
 stable_sort(L.begin(),L.end(),[](auto a,auto b){return a.score<b.score;});
 iota(order,order+L.size(),0);
 uint32_t rnd=0x73512490;
 for(int r=0;r<10;r++){
  State s,t;int h=0;
  for(int k=0;k<(int)L.size();k++)if(extend(s,t,L[order[k]])){
     s=t;if(++h==goal){if(total%4093==1){auditForest(s.used,n);audited++;}greedyOK++;return true;}
  }
  for(int i=int(L.size())-1;i>0;i--)swap(order[i],order[shift(rnd)%(i+1)]);
 }
 if(dfs(0,0,State{},(1u<<n)-1)){exactOK++;return true;}
 failures++;return false;
}
bool canonical(){
 for(const auto& p:automorphisms){
   for(int b=0;b<(int)bundles.size();b++){
    bool change=false, less=false;
    for(int j=0;j<(int)bundles[b].size();j++){
      int a=w[bundles[b][j]],z=w[bundles[p[b]][j]];
      if(a!=z){change=true;less=a<z;break;}
    }
    if(change){if(!less)return false;break;}
   }
 }
 return true;
}
void dist(int k,int m){
 if(m<minimumSuffix[k])return;
 if(k==(int)P.size()){
   if(m)return;
   if(!canonical())return;
   total++;
   if((total&16383)==0)cerr<<"progress "<<total<<" unresolved "<<fail<<" masks "<<tests<<"\n";
   int z=0;for(int i=0;i<(int)P.size();i++){first[i]=z;z+=w[i];wlen[i]=w[i];}
   for(auto [mask,e]:vector<pair<int,int>>{{0,0}}){
       tests++;
       if(!witness(mask,6-e)){
         if(rankc==15||fail<6){cout<<"FAIL rank="<<rankc<<" O="<<N<<" seed";for(auto [u,v]:P)cout<<" "<<u<<"-"<<v;cout<<" lengths";for(auto a:w)cout<<" "<<a;cout<<" mask="<<mask<<endl;}
         fail++;return;
       }
   }
   return;
 }
 int a=max(forcePos[k],(k>0&&P[k]==P[k-1])?max(1,w[k-1]):0);
 int upper=m;
 if(shortonly)upper=min(upper,(k>0&&P[k]==P[k-1]&&w[k-1]==0)?2:1);
 for(int c=a;c<=upper;c++){w[k]=c;dist(k+1,m-c);}
}
void setup(){
 incident.assign(N,{});vector<int> degrees(N);
 bundles.clear();bId.resize(P.size());
 int lut[12][12];for(auto &r:lut)fill(begin(r),end(r),-1);
 for(int k=0;k<(int)P.size();k++){
   auto [u,v]=P[k];incident[u][degrees[u]++]=k;incident[v][degrees[v]++]=k;
   if(k==0||P[k]!=P[k-1])bundles.push_back({});
   bundles.back().push_back(k);bId[k]=bundles.size()-1;lut[u][v]=lut[v][u]=bId[k];
 }
 automorphisms.clear();
 Mat M={};for(auto [u,v]:P)M[u][v]++,M[v][u]++;
 vector<int> identity(N);iota(identity.begin(),identity.end(),0);
 const string target=encode(M,identity);
 bfsOrders(M,[&](const vector<int>& p){
   if(encode(M,p)!=target)return;
   vector<int> b;
   for(auto &s:bundles){
     auto [u,v]=P[s[0]];
     int a=lut[p[u]][p[v]];
     assert(a>=0&&bundles[a].size()==s.size());
     b.push_back(a);
   }
   automorphisms.push_back(b);
 });
 assert(!automorphisms.empty());
 forcePos.assign(P.size(),0);
 if(structural)for(int i=0;i<(int)P.size();i++){
   bool bad=false;
   for(int j=0;j<(int)P.size();j++)if(i!=j){
     int m=1;
     while(true){
       const int old=m;
       for(int k=0;k<(int)P.size();k++)if(k!=i&&k!=j){auto [u,v]=P[k];if((m>>u&1)||(m>>v&1))m|=(1<<u)|(1<<v);}
       if(old==m)break;
     }
     if(m!=(1<<N)-1){bad=true;break;}
   }
   forcePos[i]=!bad;
 }
 minimumSuffix[P.size()]=0;
 for(int j=int(P.size())-1;j>=0;j--)minimumSuffix[j]=minimumSuffix[j+1]+forcePos[j];
 w.resize(P.size());first.resize(P.size());
}

// A seed which attains the free-edge lower bound is a two-edge sum of
// smaller equality seeds at completion edges which are free in their sides.
bool isFree(const vector<E>& es,int n,int i){
 for(int j=0;j<(int)es.size();j++)if(i!=j){
   int m=1;
   while(true){
     int k=m;
     for(int f=0;f<(int)es.size();f++)if(f!=i&&f!=j){
       auto [u,v]=es[f];if((m>>u&1)||(m>>v&1))m|=(1<<u)|(1<<v);
     }
     if(k==m)break;
   }
   if(m!=(1<<n)-1)return false;
 }
 return true;
}
void genMinimumFree(const int maxN){
 array<set<vector<int>>,13> tab;
 tab[2].insert(vector<int>{1,1,1});
 auto list=[](const vector<int>& s,int n){
   vector<E> a;
   for(int x:s)a.emplace_back(x/n,x%n);
   return a;
 };
 for(N=4;N<=maxN;N+=2)for(int l=2;l<=N/2;l+=2){
    int r=N-l;
    for(const auto& sl:tab[l])for(const auto& sr:tab[r]){
      auto a=list(sl,l),b=list(sr,r);
      for(int i=0;i<(int)a.size();i++)if(isFree(a,l,i))
      for(int j=0;j<(int)b.size();j++)if(isFree(b,r,j))
      for(int t=0;t<2;t++){
         vector<E> e;
         for(int f=0;f<(int)a.size();f++)if(f!=i)e.push_back(a[f]);
         for(int f=0;f<(int)b.size();f++)if(f!=j)e.emplace_back(b[f].first+l,b[f].second+l);
         auto [u,v]=a[i];auto [x,y]=b[j];if(t)swap(x,y);
         e.emplace_back(u,x+l);e.emplace_back(v,y+l);
         tab[N].insert(canonBFS(e));
      }
    }
 }
 N=maxN;topologies=tab[N];
}
int main(int argc,char**argv){
 N=argc>1?atoi(argv[1]):10;
 rankc=argc>2?atoi(argv[2]):14;
 const int choose=argc>3?atoi(argv[3]):-1;
 const int clo=choose<0?0:choose;
 const int chi=argc>4?atoi(argv[4]):(choose<0?10000:choose);
 const bool listonly=choose==-2;
 structural=argc>5&&atoi(argv[5]);
 assert(N>=2&&N<=12&&N%2==0);
 D=rankc-1-N/2;
 shortonly=(rankc==16);
 if(argc>7)goal=atoi(argv[7]);
 if(argc>6){
   ifstream in(argv[6]);
   string line;
   while(getline(in,line)){
     if(line.rfind("seed ",0)!=0)continue;
     size_t p=line.find(" : ");assert(p!=string::npos);istringstream data(line.substr(p+3));
     vector<int> es;string ed;
     while(data>>ed){size_t k=ed.find('-');assert(k!=string::npos);es.push_back(stoi(ed.substr(0,k))*N+stoi(ed.substr(k+1)));}
     assert(es.size()==3*N/2);
     topologies.insert(es);
   }
   assert(!topologies.empty());
 }else if(structural&&N==12&&rankc==15)genMinimumFree(N); else {vector<int> d(N,3);vector<E> e;gen(0,1,d,e);}
 cout<<"catalog "<<N<<" size "<<topologies.size()<<endl;
 for(int mask=0;mask<(1<<D);mask++){
   int r=__builtin_popcount(unsigned(mask));
   if(r<6)baselineMasks.emplace_back(mask,r);
 }
 stable_sort(baselineMasks.begin(),baselineMasks.end(),[](auto a,auto b){return a.second<b.second;});
 int id=0;
 for(auto q:topologies){
   if(id<clo||id>chi){id++;continue;}
   P.clear();for(auto a:q)P.emplace_back(a/N,a%N);
   setup();
   cout<<"seed "<<id<<" aut "<<automorphisms.size()<<" forced "<<accumulate(forcePos.begin(),forcePos.end(),0)<<" :";for(auto [u,v]:P)cout<<" "<<u<<"-"<<v;cout<<endl;
   if(listonly){id++;continue;}
   total=fail=tests=greedyOK=exactOK=failures=audited=0;
   dist(0,D);
   cout<<"done "<<rankc<<" "<<N<<" "<<id<<" "<<total<<" "<<fail<<" "<<tests<<" greedy "<<greedyOK<<" exact "<<exactOK<<" audit "<<audited<<endl;
   id++;
 }
}
