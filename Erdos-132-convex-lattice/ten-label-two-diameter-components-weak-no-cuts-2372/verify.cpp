// All compressed t=4 rows from 2346. No population filter.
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
using M=uint32_t;
constexpr int W=25;
int t,start,na,pos[25],selected[25],ns[25],Hi[25],Lo[25],J[25];
M lf[25],rt[25];
M bit(int i){assert(i>=0&&i<W);return M(1)<<i;}
M active,ord[25],D[25],U[25],flank[25],high[25],fl[25],ct[25];
int succ(int i,int k=1){return (i+k+na)%na;}
M gap(int i){return bit(i)|bit(succ(i));}
void edge(M*row,int a,int b){row[a]|=bit(b);row[b]|=bit(a);}
// Modes 0,1: full, select side 0,1. Modes 2,3: select both,
// omit the crossed leg leaving row 0,1 respectively.
void build(int u,int v){
 na=t+3;active=bit(na)-1;
 for(int i=0;i<na;i++)D[i]=U[i]=ord[i]=0,selected[i]=0;
 array<int,2> pair[20]={{start,1-start}};
 for(int i=1;i<t;i++){pair[i]=pair[i-1];pair[i][(i-1+start)%2]=i+1;}
 pair[t]={t+1,t+2};
 pair[t+1]={1-start,start};
 int n=0;
 for(int j=0;j<2;j++)for(int i=0;i<=t;i++)if(!i||pair[i][j]!=pair[i-1][j])pos[pair[i][j]]=n++;
 assert(n==na);
 for(int i=0;i<=t+1;i++)for(int& x:pair[i])x=pos[x];
 for(int i=0;i<=t;i++)edge(D,pair[i][0],pair[i][1]);
 for(int i=0;i<t-2;i++)edge(U,pos[i],pos[i+3]);

 for(int i=t-1;i<=t;i++){
  int mode=i==t-1?u:v;
  for(int j=0;j<2;j++){
   int g=pair[i][j],h=pair[i][1-j];
   assert(succ(g)==pair[i+1][j]&&succ(h)==pair[i+1][1-j]);
   if(mode!=2+j)edge(U,g,pair[i+1][1-j]);
   if(mode>=2||mode==j)selected[g]=1;
   ord[g]=gap(h)|(mode>=2?gap(g):0);
  }
 }

 for(int i=0;i<na;i++){
  int p=succ(i,-1),q=succ(i);
  if(!ord[i]){ord[i]=D[i]&D[q];assert(__builtin_popcount(ord[i])==1);}
  assert(!(D[i]&U[i]));
  M hs=D[i]|U[i];
  int l=0,r=0;
  for(int j=1;j<na;j++)if(hs&bit(succ(i,j))){if(!l)l=j;r=j;}
  assert(l>1&&r<na-1&&r-l+1==__builtin_popcount(hs));
  flank[i]=bit(succ(i,l-1))|bit(succ(i,r+1));
  lf[i]=U[i]&D[p];rt[i]=U[i]&D[q];assert(__builtin_popcount(lf[i])<=1&&__builtin_popcount(rt[i])<=1&& (lf[i]|rt[i])==U[i] && !(lf[i]&rt[i]));
 }
}
struct Proof{M A,B; int a;};
Proof records[25][3];int nr[25];
bool ok(int x,int y){
 for(int j=0;j<nr[x];j++){
   auto [A,B,a]=records[x][j];
   if((y==succ(a)||(A&~high[y]))&&(y==succ(a,-1)||(B&~high[y])))return false;
 }
 return true;
}
struct Counts{
 long long num=0,raw=0;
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
 fill(nr,nr+25,0);
 int row[25];
 // Unit rows in order from the successor ray to the predecessor ray.
 for(int i=0;i<na;i++){
  int p=succ(i,-1),s=0;
  if(lf[i])row[s++]=__builtin_ctz(lf[i]);
  if(selected[p])row[s++]=J[p];
  for(int x=Lo[i];x<Hi[i];x++)row[s++]=x;
  if(selected[i])row[s++]=J[i];
  if(rt[i])row[s++]=__builtin_ctz(rt[i]);
  M prev=0,next=high[i]&~D[i];
  assert(s==__builtin_popcount(next));
  for(int k=0;k<s;k++){
   int x=row[k];next^=bit(x);
   assert(nr[x]<3);records[x][nr[x]++]={prev,next,i};
   prev|=bit(x);
  }
 }
 // Count all allowed pairs.
 vector<pair<int,int>> aa;

 for(int x=0;x<n;x++)for(M z=fl[x]&((x<na)?bit(x)-1:active);z;z&=z-1){
  int y=__builtin_ctz(z);
  if(x<na&&!(fl[y]&bit(x)))continue;
  if(!ok(x,y)||!ok(y,x))continue;

  aa.push_back({x,y});
 }
 for(int x=na;x<n;x++)for(int y=x+1;y<n;y++){
  if((ct[x]&high[y])&&(ct[y]&high[x])&&ok(x,y)&&ok(y,x))aa.push_back({x,y});
 }
 const int cost=aa.size();
 C.maxcost=max(C.maxcost,cost);

 if(cost>=22)++C.raw;
}
int main(){
 t=4;
 for(start=0;start<2;start++)for(int u=0;u<4;u++)for(int v=0;v<4;v++){
   C=Counts{};
   build(u,v);
   for(int id=0;id<2187;id++){
    int k=id;
    for(int j=0;j<7;j++){ns[j]=k%3;k/=3;}
    check();
   }
   constexpr int cap[4][4]={{14,14,16,16},{14,14,16,16},{16,16,19,18},{16,16,18,19}};
   assert(C.num==2187&&C.raw==0&&C.maxcost==cap[u][v]);
   printf("%d %d %d %lld %d %lld\n",start,u,v,C.num,C.maxcost,C.raw);
 }
}
