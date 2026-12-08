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
bool witness(int mask,int need) {
 int h=0;vector<int> terminal(P.size()), complete(P.size());
 for(size_t i=0;i<P.size();i++)if(w[i]){
   int d=w[i], z=mask>>first[i]&((1<<d)-1);
   h+=__builtin_popcount(unsigned((~(z|(z>>1)))&((1<<(d-1))-1)));
   terminal[i]= (z&1) | (((z>>(d-1))&1)<<1);
   complete[i]=(z==0);
 }
 if(h>=need)return true;
 for(const auto& q:options){
    int s=h, used=0;bool ok=true;int par[8];
    iota(par,par+N,0);
    auto rt=[&](int x){while(par[x]!=x)x=par[x];return x;};
    auto join=[&](int u,int v){u=rt(u);v=rt(v);if(u==v)return false;par[u]=v;return true;};
    for(int u=0;u<N;u++)if(q[u]>=0)used|=1<<u;
    if(h+__builtin_popcount(unsigned(used))<need)continue;
    vector<E> opt;
    for(size_t i=0;i<P.size();i++){
      auto [u,v]=P[i];int l=(q[u]==(int)i),r=(q[v]==(int)i);
      if(w[i]==0){
        if(l!=r){ok=false;break;}
        s+=l;
        if((used>>u&1)&&(used>>v&1)&&!join(u,v)){ok=false;break;}
      } else {
        if((l&&(terminal[i]&1)) || (r&&(terminal[i]&2))){ok=false;break;}
        s+=l+r;
        if(l&&r&&complete[i]){
          if(w[i]==1){if(!join(u,v)){ok=false;break;}}
          else opt.emplace_back(u,v);
        }
      }
    }
    if(!ok||s<need)continue;
    for(auto [u,v]:opt)if(!join(u,v))s--;
    if(s>=need)return true;
 }
 return false;
}
void dist(int k,int m){
 if(k==(int)P.size()){
   if(m)return;
   for(size_t i=1;i<P.size();i++)if(P[i]==P[i-1]&&(w[i]<w[i-1]||w[i]+w[i-1]==0))return;
   total++;
   int z=0;for(size_t i=0;i<P.size();i++){first[i]=z;z+=w[i];}
   // Test by increasing equation count; E-size >=6 is automatic.
   for(int e=0;e<6;e++){
     int B=1<<D, S=(1<<e)-1;
     for(int mask=S;mask<B;){
       tests++;
       if(!witness(mask,6-e)){
         if(fail<5){cout<<"example rank="<<rankc<<" O="<<N<<" seed";for(auto [u,v]:P)cout<<" "<<u<<"-"<<v;cout<<" lengths";for(auto a:w)cout<<" "<<a;cout<<" mask="<<mask<<"\n";}
         fail++;return;
       }
       if(!mask)break;
       int x=mask&-mask,y=mask+x;mask=(((mask&~y)/x)>>1)|y;
     }
   }
   return;
 }
 for(int c=0;c<=m;c++){w[k]=c;dist(k+1,m-c);}
}
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):4;
 for(rankc=14;rankc<=15;rankc++)for(N=2;N<=cap;N+=2){
   D=rankc-1-N/2;
   topologies.clear();vector<int> d(N,3);vector<E> e;gen(0,1,d,e);
   total=fail=tests=0;
   for(auto q:topologies){
      P.clear();for(auto a:q)P.emplace_back(a/N,a%N);
      incident.assign(N,{});vector<int> degrees(N);
      for(size_t k=0;k<P.size();k++){auto [u,v]=P[k];incident[u][degrees[u]++]=k;incident[v][degrees[v]++]=k;}
      options.clear();vector<int> x(N);
      function<void(int)> grow=[&](int i){
       if(i==N){options.push_back(x);return;}
       for(int j:incident[i]){x[i]=j;grow(i+1);}
       x[i]=-1;grow(i+1);
      };grow(0);
      w.resize(P.size());first.resize(P.size());dist(0,D);
   }
   cout<<"rank="<<rankc<<" O="<<N<<" topologies="<<topologies.size()<<" distributions="<<total<<" unresolved="<<fail<<" masks="<<tests<<endl;
 }
}
