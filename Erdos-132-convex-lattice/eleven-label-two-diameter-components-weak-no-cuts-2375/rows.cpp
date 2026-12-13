// Population-free path rows, adapted from public 2346 and 2372.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>
#ifdef NDEBUG
#error Enable assertions
#endif
using namespace std;
using M=uint64_t;
constexpr int W=64;
int idx[64],g1,g2,t,start,na,singles,pos[64],selected[64],ns[64],Hi[64],Lo[64],J[64]; M lf[64],rt[64];
M bit(int i){assert(i>=0&&i<W);return M(1)<<i;}
M active,ord[64],D[64],U[64],flank[64],high[64],fl[64],ct[64];
int succ(int i,int k=1){return (i+k+na)%na;}
M gap(int i){return bit(i)|bit(succ(i));}
void edge(M*row,int a,int b){row[a]|=bit(b);row[b]|=bit(a);}
// Modes 0,1: full, select side 0,1. Modes 2,3: select both,
// omit the crossed leg leaving row 0,1 respectively.
void build(int u,int v){
 g1=u;g2=v;na=t+3;active=bit(na)-1;
 for(int i=0;i<na;i++)D[i]=U[i]=ord[i]=0,selected[i]=0;
 array<int,2> pair[32]={{start,1-start}};
 for(int i=1;i<t;i++){pair[i]=pair[i-1];pair[i][(i-1+start)%2]=i+1;}
 pair[t]={t+1,t+2};
 pair[t+1]={1-start,start};
 int n=0;
 for(int j=0;j<2;j++)for(int i=0;i<=t;i++)if(!i||pair[i][j]!=pair[i-1][j])pos[pair[i][j]]=n++;
 assert(n==na);for(int i=0;i<na;i++)idx[pos[i]]=i;
 for(int i=0;i<=t+1;i++)for(int& x:pair[i])x=pos[x];
 for(int i=0;i<=t;i++)edge(D,pair[i][0],pair[i][1]);
 for(int i=0;i<t-2;i++)edge(U,pos[i],pos[i+3]);
 int jcnt=0;
 for(int i=t-1;i<=t;i++){
  int mode=i==t-1?u:v;
  for(int j=0;j<2;j++){
   int g=pair[i][j],h=pair[i][1-j];
   assert(succ(g)==pair[i+1][j]&&succ(h)==pair[i+1][1-j]);
   if(mode!=2+j)edge(U,g,pair[i+1][1-j]);
   if(mode>=2||mode==j)selected[g]=1,jcnt++;
   ord[g]=gap(h)|(mode>=2?gap(g):0);
  }
 }
 singles=na+jcnt;
 for(int i=0;i<na;i++){
  int p=succ(i,-1),q=succ(i);
  if(!ord[i]){ord[i]=D[i]&D[q];assert(__builtin_popcountll(ord[i])==1);}
  assert(!(D[i]&U[i]));
  M hs=D[i]|U[i];
  int l=0,r=0;
  for(int j=1;j<na;j++)if(hs&bit(succ(i,j))){if(!l)l=j;r=j;}
  assert(l>1&&r<na-1&&r-l+1==__builtin_popcountll(hs));
  flank[i]=bit(succ(i,l-1))|bit(succ(i,r+1));
  lf[i]=U[i]&D[p];rt[i]=U[i]&D[q];assert(__builtin_popcountll(lf[i])<=1&&__builtin_popcountll(rt[i])<=1&& (lf[i]|rt[i])==U[i] && !(lf[i]&rt[i]));
 }
}
struct Proof{M A,B; int a;};
Proof records[64][3];int nr[64];
bool ok(int x,int y){
 for(int j=0;j<nr[x];j++){
   auto [A,B,a]=records[x][j];
   if((y==succ(a)||(A&~high[y]))&&(y==succ(a,-1)||(B&~high[y])))return false;
 }
 return true;
}
struct Counts{
 long long num=0,raw=0,win=0;
 int maxcost=0;
} C;
void check(){
 int n=na;
 for(int i=0;i<na;i++)high[i]=D[i]|U[i],fl[i]=flank[i];
 for(int i=0;i<na;i++){
  Lo[i]=n;
  int p=succ(i,-1),q=succ(i);
  for(int k=0;k<ns[i];k++){
   high[n]=bit(i);high[i]|=bit(n);
   fl[n]=bit(p)|bit(q);
   ct[n]=(selected[p]?0:ord[p])|(selected[i]?0:ord[i]);
   n++;
  }
  Hi[i]=n;
  if(selected[i]){
   J[i]=n;high[n]=gap(i);high[i]|=bit(n);high[q]|=bit(n);
   fl[n]=bit(p)|bit(succ(i,2));
   ct[n]=ord[i];n++;
  }
 }
 C.num++;assert(n<=W);
 fill(nr,nr+64,0);
 int row[64];
 // Unit rows in order from the successor ray to the predecessor ray.
 for(int i=0;i<na;i++){
  int p=succ(i,-1),s=0;
  if(lf[i])row[s++]=__builtin_ctzll(lf[i]);
  if(selected[p])row[s++]=J[p];
  for(int x=Lo[i];x<Hi[i];x++)row[s++]=x;
  if(selected[i])row[s++]=J[i];
  if(rt[i])row[s++]=__builtin_ctzll(rt[i]);
  M prev=0,next=high[i]&~D[i];
  assert(s==__builtin_popcountll(next));
  for(int k=0;k<s;k++){
   int x=row[k];next^=bit(x);
   assert(nr[x]<3);records[x][nr[x]++]={prev,next,i};
   prev|=bit(x);
  }
 }
 // Count all allowed pairs. Apply the fifth-step deletion separately.
 vector<pair<int,int>> aa;

 for(int x=0;x<n;x++)for(M z=fl[x]&((x<na)?bit(x)-1:active);z;z&=z-1){
  int y=__builtin_ctzll(z);
  if(x<na&&!(fl[y]&bit(x)))continue;
  if(!ok(x,y)||!ok(y,x))continue;
  if(x<na&&idx[x]<=t&&idx[y]<=t&&abs(idx[x]-idx[y])==5&&t>=7){
   continue;
  }
  aa.push_back({x,y});
 }
 for(int x=na;x<n;x++)for(int y=x+1;y<n;y++){
  if((ct[x]&high[y])&&(ct[y]&high[x])&&ok(x,y)&&ok(y,x))aa.push_back({x,y});
 }
 const int cost=aa.size();
 C.maxcost=max(C.maxcost,cost);

 if(t<=6) {assert(cost<=23);return;}
 if(t>=9) {
    int extra=cost-(n-(t-5));
    assert(extra<=2);
    C.win=max(C.win,1LL*extra);
    return;
 }
 int exc=cost-max(n,23);
 if(exc<=0)return;
 C.raw++;
 C.win=max(C.win,1LL*exc);
 M opp[64]={};
 for(auto [x,y]:aa){opp[x]|=bit(y);opp[y]|=bit(x);}
 int count[3]={};
 for(int j=2;j<=t-2;j++){
    int i=pos[j];
    M needed=bit(pos[j-2])|bit(pos[j+2]);
    for(int x=Lo[i];x<Hi[i];x++){
       if((opp[x]&needed)!=needed)continue;
       count[j%2]++;
       if(max(j,t-j)>=5)count[2]++;
    }
 }
 for(int c:count)assert(c>=exc);
}
void rec(int j){
 if(j==na){check();return;}
 bool skip=t>=9 && 3<=idx[j] && idx[j]<=t-3;
 for(int i=0;i<=(skip?0:2);i++){
  ns[j]=i;
  rec(j+1);
 }
}
int main(){
 for(t=4;t<=20;t++){
    C=Counts{};
    for(start=0;start<2;start++)for(int u=0;u<4;u++)for(int v=0;v<4;v++){
       build(u,v);rec(0);
    }
    printf("%d %lld %d %lld %lld\n",t,C.num,C.maxcost,C.raw,C.win);
    fflush(stdout);
 }
}
