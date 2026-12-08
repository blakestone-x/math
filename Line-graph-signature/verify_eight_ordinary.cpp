#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using E=pair<int,int>;
int N, rankc, D;
vector<E> P;
vector<array<int,3>> incident;
vector<int> w, first;
vector<vector<int>> options;
set<vector<int>> topologies;
long long total, fail, tests;
void gen(int i, int j, vector<int>& d, vector<E>& e){
 if(i==N-1){
  if(d[i])return;
  for(size_t k=0;k<e.size();k++){int m=1;while(true){int old=m;for(size_t l=0;l<e.size();l++)if(l!=k){auto [u,v]=e[l];if((m>>u&1)||(m>>v&1))m|=(1<<u)|(1<<v);}if(old==m)break;}if(m!=(1<<N)-1)return;}
  vector<int> p(N);iota(p.begin(),p.end(),0);vector<int> cur(N*N);
  for(auto [u,v]:e)cur[N*u+v]++,cur[N*v+u]++;
  do{bool smaller=false;int idx=0;for(int u=0;u<N&&!smaller;u++)for(int v=u+1;v<N;v++){int x=cur[p[u]*N+p[v]],y=cur[u*N+v];if(x<y){smaller=true;break;}if(x>y){u=N;break;}idx++;}if(smaller)return;}while(next_permutation(p.begin(),p.end()));
  vector<int> q;for(auto [u,v]:e)q.push_back(u*N+v);topologies.insert(q);return;
 }
 if(j==N){if(d[i]==0)gen(i+1,i+2,d,e);return;}
 int lim=min(d[i],d[j]);for(int k=0;k<=lim;k++){d[i]-=k;d[j]-=k;for(int l=0;l<k;l++)e.emplace_back(i,j);gen(i,j+1,d,e);for(int l=0;l<k;l++)e.pop_back();d[i]+=k;d[j]+=k;}
}

#include <chrono>
using Msk=uint32_t;
vector<vector<int>> automorphisms, bundles;
vector<int> bId;
vector<pair<int,int>> baselineMasks;
vector<int> allowedPorts[8];
int chosen[8], complete[12], wlen[12], terminals[12];
bool checkTree(int used){
 int par[8];iota(par,par+N,0);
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
bool witness(int mask,int need){
 int base=0;
 for(int i=0;i<(int)P.size();i++)if(wlen[i]){
  int d=wlen[i], bits=(mask>>first[i])&((1<<d)-1);
  base+=__builtin_popcount(unsigned((~(bits|(bits>>1)))&((1<<(d-1))-1)));
  terminals[i]=(bits&1)|(((bits>>(d-1))&1)<<1);
  complete[i]=!bits;
 }
 int r=need-base;if(r<=0)return true;
 int avail=0;
 for(int u=0;u<N;u++){
  auto &port=allowedPorts[u];port.clear();
  for(int i:incident[u])if(wlen[i]&&!(terminals[i]&(P[i].first==u?1:2)))port.push_back(i);
  for(int i:incident[u])if(!wlen[i])port.push_back(i);
  if(!port.empty())avail|=1<<u;
 }
 if(r==1)return !!avail;
 return selectMore(avail,0,r);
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
 if(k==(int)P.size()){
   if(m)return;
   if(!canonical())return;
   total++;
   if((total&16383)==0)cerr<<"progress "<<total<<" unresolved "<<fail<<" masks "<<tests<<"\n";
   int z=0;for(int i=0;i<(int)P.size();i++){first[i]=z;z+=w[i];wlen[i]=w[i];}
   for(auto [mask,e]:baselineMasks){
       tests++;
       if(!witness(mask,6-e)){
         if(fail<6){cout<<"FAIL rank="<<rankc<<" O="<<N<<" seed";for(auto [u,v]:P)cout<<" "<<u<<"-"<<v;cout<<" lengths";for(auto a:w)cout<<" "<<a;cout<<" mask="<<mask<<endl;}
         fail++;return;
       }
   }
   return;
 }
 int a=(k>0&&P[k]==P[k-1])?max(1,w[k-1]):0;
 for(int c=a;c<=m;c++){w[k]=c;dist(k+1,m-c);}
}
void setup(){
 incident.assign(N,{});vector<int> degrees(N);
 bundles.clear();bId.resize(P.size());
 int lut[8][8];for(auto &r:lut)fill(begin(r),end(r),-1);
 for(int k=0;k<(int)P.size();k++){
   auto [u,v]=P[k];incident[u][degrees[u]++]=k;incident[v][degrees[v]++]=k;
   if(k==0||P[k]!=P[k-1])bundles.push_back({});
   bundles.back().push_back(k);bId[k]=bundles.size()-1;lut[u][v]=lut[v][u]=bId[k];
 }
 automorphisms.clear();vector<int> p(N);iota(p.begin(),p.end(),0);
 do{
   vector<int> b;bool ok=true;
   for(auto &s:bundles){
     auto [u,v]=P[s[0]];
     int a=lut[p[u]][p[v]];
     if(a<0||bundles[a].size()!=s.size()){ok=false;break;}
     b.push_back(a);
   }
   if(ok)automorphisms.push_back(b);
 }while(next_permutation(p.begin(),p.end()));
 w.resize(P.size());first.resize(P.size());
}
int main(int argc,char**argv){
 N=argc>1?atoi(argv[1]):8;
 rankc=argc>2?atoi(argv[2]):14;
 const int choose=argc>3?atoi(argv[3]):-1;
 assert(N>=2&&N<=8&&N%2==0);
 D=rankc-1-N/2;
 vector<int> d(N,3);vector<E> e;gen(0,1,d,e);
 cout<<"catalog "<<N<<" size "<<topologies.size()<<endl;
 for(int mask=0;mask<(1<<D);mask++){
   int r=__builtin_popcount(unsigned(mask));
   if(r<6)baselineMasks.emplace_back(mask,r);
 }
 stable_sort(baselineMasks.begin(),baselineMasks.end(),[](auto a,auto b){return a.second<b.second;});
 int id=0;
 long long checked=0, rejected=0, masks=0;
 for(auto q:topologies){
   if(choose>=0&&id!=choose){id++;continue;}
   P.clear();for(auto a:q)P.emplace_back(a/N,a%N);
   setup();
   cout<<"seed "<<id<<" aut "<<automorphisms.size()<<" :";for(auto [u,v]:P)cout<<" "<<u<<"-"<<v;cout<<endl;
   total=fail=tests=0;
   dist(0,D);
   cout<<"done "<<rankc<<" "<<N<<" "<<id<<" "<<total<<" "<<fail<<" "<<tests<<endl;
   checked+=total; rejected+=fail; masks+=tests;
   id++;
 }
 cout<<"summary "<<rankc<<" "<<N<<" "<<checked<<" "<<rejected<<" "<<masks<<endl;
 if(choose<0 && N==8 && (rankc==14 || rankc==15)){
   const long long expectedOrbits=rankc==14?202581:434922;
   const long long expectedMasks=rankc==14?77385942:277480236;
   if(topologies.size()!=16 || checked!=expectedOrbits || masks!=expectedMasks)return 2;
 }
 return rejected?1:0;
}
