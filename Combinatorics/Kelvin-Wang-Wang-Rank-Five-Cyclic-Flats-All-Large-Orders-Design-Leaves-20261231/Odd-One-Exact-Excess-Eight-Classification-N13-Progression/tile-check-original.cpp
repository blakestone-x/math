#include <bits/stdc++.h>
using namespace std;
struct Tile{vector<pair<int,int>>a; uint64_t parity;vector<int>c;int d;bool pure;};
int h,p,t;vector<Tile>L,all;vector<pair<int,int>>P;vector<vector<int>>inc;long long nodes,inner;set<int>mods;vector<int>rem,val;uint64_t pt;int sg;
bool fit(int i){for(auto[j,x]:L[i].a)if(x>rem[j])return false;return true;}
void apply(int i,int sign){auto&t=L[i];for(auto[j,x]:t.a)rem[j]-=sign*x;for(int j=0;j<h;j++)val[j]+=sign*t.c[j];pt^=t.parity;sg+=sign*t.d;}
void filler(int j,int f){rem[j]-=4*f;val[P[j].first]+=5*f;val[P[j].second]+=5*f;sg+=23*f;}
unordered_set<string> seen;
vector<vector<vector<uint64_t>>> fitmask; vector<vector<uint64_t>> incmask, oddmask, non4mask, trimask; int words;
string key(){string s;for(int x:rem)s.push_back(char(x));for(int x:val)s.push_back(char((x%6+6)%6));s.push_back(char((sg%24+24)%24));for(int j=0;j<8;j++)s.push_back(char(pt>>(8*j)));return s;}
void dfs();
void cover(int j,const vector<int>&cand,int lo){
 inner++;
 if(rem[j]%4==0){int f=rem[j]/4;filler(j,f);dfs();filler(j,-f);}
 for(int k=lo;k<(int)cand.size();k++){int i=cand[k];if(!fit(i))continue;apply(i,1);cover(j,cand,k+L[i].pure);apply(i,-1);}
}
void dfs(){
 nodes++;
 string s=key();if(!seen.insert(s).second)return;
 int jbest=-1;vector<int>best;int score=INT_MAX;
 vector<uint64_t> feasible(words,~uint64_t(0));
 for(int j=0;j<p;j++)for(int w=0;w<words;w++)feasible[w]&=fitmask[j][rem[j]][w];
 for(int j=0;j<p;j++)if(rem[j]%4){
  bool can=false; auto &mask=(rem[j]%2)?oddmask[j]:non4mask[j];
  for(int w=0;w<words;w++)if(feasible[w]&mask[w]){can=true;break;}
  if(!can)return;
 }
 for(int j=0;j<t;j++)if(pt>>j&1){bool can=false;for(int w=0;w<words;w++)if(feasible[w]&trimask[j][w]){can=true;break;}if(!can)return;}
 for(int j=0;j<p;j++)if(rem[j]){
  int cost=0;for(int w=0;w<words;w++)cost+=__builtin_popcountll(feasible[w]&incmask[j][w]);
  if(!cost&&rem[j]%4)return;
  int rank=cost*100+rem[j]*2+(rem[j]%4==0);
  if(rank<score){score=rank;jbest=j;}
 }
 if(jbest>=0)for(int w=0;w<words;w++){uint64_t x=feasible[w]&incmask[jbest][w];while(x){int k=__builtin_ctzll(x);x&=x-1;best.push_back(64*w+k);}}
 if(jbest<0){if(pt)return;for(int i=0;i<h;i++)if((val[i]+h-1)%6)return;mods.insert((sg+p)%24);return;}
 cover(jbest,best,0);
}
int main(int argc,char**argv){int nt,ng;cin>>h>>nt>>ng;for(int a=0;a<h;a++)for(int b=a+1;b<h;b++)P.push_back({a,b});p=P.size();t=h*(h-1)*(h-2)/6;
for(int i=0;i<nt;i++){Tile x;for(int j=0;j<p;j++){int v;cin>>v;if(v)x.a.push_back({j,v});}x.parity=0;for(int j=0;j<t;j++){int v;cin>>v;if(v)x.parity|=uint64_t(1)<<j;}for(int j=0;j<h;j++){int v;cin>>v;x.c.push_back(v);}cin>>x.d>>x.pure;all.push_back(x);}
int maxcase=argc>1?atoi(argv[1]):ng;
for(int i=0;i<ng&&i<maxcase;i++){rem.resize(p);for(int&x:rem){cin>>x;x=4+3*x;}L.clear();for(auto&x:all){bool ok=true;for(auto[j,v]:x.a)if(v>rem[j])ok=false;if(ok)L.push_back(x);}inc.assign(p,{});for(int j=0;j<(int)L.size();j++)for(auto[k,v]:L[j].a)inc[k].push_back(j);words=(L.size()+63)/64;fitmask.assign(p,{});incmask.assign(p,vector<uint64_t>(words,0));oddmask.assign(p,vector<uint64_t>(words,0));non4mask=oddmask;trimask.assign(t,vector<uint64_t>(words,0));for(int i=0;i<(int)L.size();i++)for(int j=0;j<t;j++)if(L[i].parity>>j&1)trimask[j][i/64]|=uint64_t(1)<<(i%64);
 for(int j=0;j<p;j++){fitmask[j].assign(rem[j]+1,vector<uint64_t>(words,0));for(int i=0;i<(int)L.size();i++){int a=0;for(auto[k,v]:L[i].a)if(k==j)a=v;if(a)incmask[j][i/64]|=uint64_t(1)<<(i%64);if(a%2)oddmask[j][i/64]|=uint64_t(1)<<(i%64);if(a%4)non4mask[j][i/64]|=uint64_t(1)<<(i%64);for(int c=a;c<=rem[j];c++)fitmask[j][c][i/64]|=uint64_t(1)<<(i%64);}}
 val.assign(h,0);pt=sg=0;nodes=inner=0;mods.clear();seen.clear();dfs();cout<<"case "<<i<<" tiles "<<L.size()<<" states "<<seen.size()<<" nodes "<<nodes<<" inner "<<inner<<" mods";for(int m:mods)cout<<" "<<m;cout<<endl;}
}
