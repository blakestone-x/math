#include <bits/stdc++.h>
using namespace std;
struct Tile{vector<pair<int,int>>a; uint64_t parity;vector<int>c;int d;bool pure;};
int h,p,t;vector<Tile>L,all;vector<pair<int,int>>P;vector<vector<int>>inc;long long nodes,inner;set<int>mods;vector<int>rem,val;uint64_t pt;int sg;
bool fit(int i){for(auto[j,x]:L[i].a)if(x>rem[j])return false;return true;}
void apply(int i,int sign){auto&t=L[i];for(auto[j,x]:t.a)rem[j]-=sign*x;for(int j=0;j<h;j++)val[j]+=sign*t.c[j];pt^=t.parity;sg+=sign*t.d;}
void filler(int j,int f){rem[j]-=4*f;val[P[j].first]+=5*f;val[P[j].second]+=5*f;sg+=23*f;}
struct Key{array<uint64_t,4>a{}; bool operator==(const Key&x)const{return a==x.a;}};
struct Hash{size_t operator()(const Key&x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(uint64_t y:x.a){y^=y>>30;y*=0xbf58476d1ce4e5b9ULL;y^=y>>27;y*=0x94d049bb133111ebULL;y^=y>>31;h^=y+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct Flat{
 vector<Key> tab;size_t count=0;Hash hash;
 void clear(){tab.assign(1024,{});count=0;}
 size_t size()const{return count;}
 bool add(Key x){if((count+1)*10>tab.size()*7){vector<Key>old;old.swap(tab);tab.assign(old.size()*2,{});for(auto&k:old)if(k.a[3])place(k);}size_t at=hash(x)&(tab.size()-1);while(tab[at].a[3]){if(tab[at]==x)return false;at=(at+1)&(tab.size()-1);}tab[at]=x;count++;return true;}
 void place(Key x){size_t at=hash(x)&(tab.size()-1);while(tab[at].a[3])at=(at+1)&(tab.size()-1);tab[at]=x;}
};Flat seen; using U=__uint128_t; vector<U> parityvec,fillvec;
vector<vector<vector<uint64_t>>> fitmask; vector<vector<uint64_t>> incmask, oddmask, non4mask, trimask; int words;vector<vector<int>> pairTri;
Key key(){Key s;int at=0;auto pack=[&](uint64_t x,int width){int w=at/64,b=at%64;s.a[w]|=x<<b;if(b+width>64)s.a[w+1]|=x>>(64-b);at+=width;};for(int x:rem)pack(x,6);for(int x:val)pack((x%6+6)%6,3);pack((sg%24+24)%24,5);pack(pt,t);assert(at<=255);s.a[3]|=1ULL<<63;return s;}
int highbit(U x){uint64_t hi=x>>64;return hi?127-__builtin_clzll(hi):63-__builtin_clzll((uint64_t)x);}
bool span_ok(const vector<uint64_t>&feasible){
 int n=0;for(auto x:feasible)n+=__builtin_popcountll(x);
 if(n>256)return true;
 U basis[128]={};auto add=[&](U x){while(x){int b=highbit(x);if(!basis[b]){basis[b]=x;break;}x^=basis[b];}};
 for(int w=0;w<words;w++){uint64_t x=feasible[w];while(x){int b=__builtin_ctzll(x);x&=x-1;add(parityvec[64*w+b]);}}
 for(int j=0;j<p;j++)if(rem[j]>=4)add(fillvec[j]);
 U tar=(U(pt)<<p);for(int j=0;j<p;j++)if(rem[j]%2)tar|=U(1)<<j;for(int j=0;j<h;j++)if((val[j]+h-1)%2)tar|=U(1)<<(p+t+j);
 while(tar){int b=highbit(tar);if(!basis[b])return false;tar^=basis[b];}return true;
}
void dfs();
int triBits(uint64_t x,int j){int mask=0;for(int k=0;k<(int)pairTri[j].size();k++)if(x>>pairTri[j][k]&1)mask|=1<<k;return mask;}
uint64_t xorperm(uint64_t x,int b){
 const uint64_t M[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int k=0;k<6;k++)if(b>>k&1){int a=1<<k;x=((x&M[k])<<a)|((x&~M[k])>>a);}return x;
}
void cover(int j,const vector<int>&cand,int lo,const vector<uint64_t>&dp,int stride){
 inner++;int tar=triBits(pt,j);if(!(dp[lo*stride+rem[j]]>>tar&1))return;
 if(rem[j]%4==0&&tar==0){int f=rem[j]/4;filler(j,f);dfs();filler(j,-f);}
 for(int k=lo;k<(int)cand.size();k++){int i=cand[k];if(!fit(i))continue;apply(i,1);cover(j,cand,k+L[i].pure,dp,stride);apply(i,-1);}
}

void dfs(){
 nodes++;
 Key s=key();if(!seen.add(s))return;
 int jbest=-1;vector<int>best;int score=INT_MAX;
 vector<uint64_t> feasible(words,~uint64_t(0));
 for(int j=0;j<p;j++)for(int w=0;w<words;w++)feasible[w]&=fitmask[j][rem[j]][w];
 for(int j=0;j<p;j++)if(rem[j]%4){
  bool can=false; auto &mask=(rem[j]%2)?oddmask[j]:non4mask[j];
  for(int w=0;w<words;w++)if(feasible[w]&mask[w]){can=true;break;}
  if(!can)return;
 }
 for(int j=0;j<t;j++)if(pt>>j&1){bool can=false;for(int w=0;w<words;w++)if(feasible[w]&trimask[j][w]){can=true;break;}if(!can)return;}
 if(!span_ok(feasible))return;
 for(int j=0;j<p;j++)if(rem[j]){
  int cost=0;for(int w=0;w<words;w++)cost+=__builtin_popcountll(feasible[w]&incmask[j][w]);
  if(!cost&&rem[j]%4)return;
  int rank=cost*100+rem[j]*2+(rem[j]%4==0);
  if(rank<score){score=rank;jbest=j;}
 }
 if(jbest>=0)for(int w=0;w<words;w++){uint64_t x=feasible[w]&incmask[jbest][w];while(x){int k=__builtin_ctzll(x);x&=x-1;best.push_back(64*w+k);}}
 if(jbest<0){if(pt)return;for(int i=0;i<h;i++)if((val[i]+h-1)%6)return;mods.insert((sg+p)%24);return;}
 int r=rem[jbest],stride=r+1,n=best.size();vector<uint64_t>dp((n+1)*stride,0);
 for(int c=0;c<=r;c+=4)dp[n*stride+c]=1;
 for(int k=n-1;k>=0;k--){int i=best[k],a=0,b=triBits(L[i].parity,jbest);for(auto[j,x]:L[i].a)if(j==jbest)a=x;assert(a>0);
  for(int c=0;c<=r;c++){uint64_t x=dp[(k+1)*stride+c];if(c>=a)x|=xorperm(dp[(k+L[i].pure)*stride+c-a],b);dp[k*stride+c]=x;}
 }
 cover(jbest,best,0,dp,stride);
}
int main(int argc,char**argv){int nt,ng;cin>>h>>nt>>ng;for(int a=0;a<h;a++)for(int b=a+1;b<h;b++)P.push_back({a,b});p=P.size();t=h*(h-1)*(h-2)/6;pairTri.assign(p,{});int tj=0;for(int a=0;a<h;a++)for(int b=a+1;b<h;b++)for(int c=b+1;c<h;c++){for(int j=0;j<p;j++){auto[x,y]=P[j];if((x==a||x==b||x==c)&&(y==a||y==b||y==c))pairTri[j].push_back(tj);}tj++;}
for(int i=0;i<nt;i++){Tile x;for(int j=0;j<p;j++){int v;cin>>v;if(v)x.a.push_back({j,v});}x.parity=0;for(int j=0;j<t;j++){int v;cin>>v;if(v)x.parity|=uint64_t(1)<<j;}for(int j=0;j<h;j++){int v;cin>>v;x.c.push_back(v);}cin>>x.d>>x.pure;all.push_back(x);}
int maxcase=argc>1?atoi(argv[1]):ng;
for(int i=0;i<ng&&i<maxcase;i++){rem.resize(p);for(int&x:rem){cin>>x;x=4+3*x;}L.clear();for(auto&x:all){bool ok=true;for(auto[j,v]:x.a)if(v>rem[j])ok=false;if(ok)L.push_back(x);}inc.assign(p,{});for(int j=0;j<(int)L.size();j++)for(auto[k,v]:L[j].a)inc[k].push_back(j);words=(L.size()+63)/64;fitmask.assign(p,{});incmask.assign(p,vector<uint64_t>(words,0));oddmask.assign(p,vector<uint64_t>(words,0));non4mask=oddmask;trimask.assign(t,vector<uint64_t>(words,0));for(int i=0;i<(int)L.size();i++)for(int j=0;j<t;j++)if(L[i].parity>>j&1)trimask[j][i/64]|=uint64_t(1)<<(i%64);
 for(int j=0;j<p;j++){fitmask[j].assign(rem[j]+1,vector<uint64_t>(words,0));for(int i=0;i<(int)L.size();i++){int a=0;for(auto[k,v]:L[i].a)if(k==j)a=v;if(a)incmask[j][i/64]|=uint64_t(1)<<(i%64);if(a%2)oddmask[j][i/64]|=uint64_t(1)<<(i%64);if(a%4)non4mask[j][i/64]|=uint64_t(1)<<(i%64);for(int c=a;c<=rem[j];c++)fitmask[j][c][i/64]|=uint64_t(1)<<(i%64);}}
 parityvec.assign(L.size(),0);for(int i=0;i<(int)L.size();i++){U x=U(L[i].parity)<<p;for(auto[j,a]:L[i].a)if(a%2)x|=U(1)<<j;for(int j=0;j<h;j++)if(L[i].c[j]%2)x|=U(1)<<(p+t+j);parityvec[i]=x;}fillvec.assign(p,0);for(int j=0;j<p;j++)fillvec[j]=(U(1)<<(p+t+P[j].first))|(U(1)<<(p+t+P[j].second));
 val.assign(h,0);pt=sg=0;nodes=inner=0;mods.clear();seen.clear();dfs();cout<<"case "<<i<<" tiles "<<L.size()<<" states "<<seen.size()<<" nodes "<<nodes<<" inner "<<inner<<" mods";for(int m:mods)cout<<" "<<m;cout<<endl;}
}
