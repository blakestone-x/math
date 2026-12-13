
// 2346: finite row count.  Original 21 sites, compressed open arcs.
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
constexpr int W=21;
int idx[24],g1,g2,t,start,na,singles,pos[24],selected[24],ns[24],Hi[24],Lo[24],J[24],lf[24],rt[24];
M bit(int i){assert(i>=0&&i<W);return M(1)<<i;}
M active,ord[24],D[24],U[24],flank[24],high[24],fl[24],ct[24];
int succ(int i,int k=1){return (i+k+na)%na;}
M gap(int i){return bit(i)|bit(succ(i));}
void edge(M*row,int a,int b){row[a]|=bit(b);row[b]|=bit(a);}
// Modes 0,1: full, select side 0,1. Modes 2,3: select both,
// omit the crossed leg leaving row 0,1 respectively.
void build(int u,int v){
 g1=u;g2=v;na=t+3;active=bit(na)-1;
 for(int i=0;i<na;i++)D[i]=U[i]=ord[i]=0,selected[i]=0;
 array<int,2> pair[20]={{start,1-start}};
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
 singles=W-na-jcnt;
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
Proof records[24][3];int nr[24];
bool ok(int x,int y){
 for(int j=0;j<nr[x];j++){
   auto [A,B,a]=records[x][j];
   if((y==succ(a)||(A&~high[y]))&&(y==succ(a,-1)||(B&~high[y])))return false;
 }
 return true;
}
struct Counts{
 long long num=0,raw=0,win=0,erase=0,subsets=0,single=0,partial=0;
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
 fill(nr,nr+24,0);
 int row[24];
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
 // Count all allowed pairs. Apply the fifth-step deletion separately.
 vector<pair<int,int>> aa;
 int fifth=0;
 for(int x=0;x<n;x++)for(M z=fl[x]&((x<na)?bit(x)-1:active);z;z&=z-1){
  int y=__builtin_ctz(z);
  if(x<na&&!(fl[y]&bit(x)))continue;
  if(!ok(x,y)||!ok(y,x))continue;
  if(x<na&&idx[x]<=t&&idx[y]<=t&&abs(idx[x]-idx[y])==5&&t>=7){
   ++fifth;continue;
  }
  aa.push_back({x,y});
 }
 for(int x=na;x<n;x++)for(int y=x+1;y<n;y++){
  if((ct[x]&high[y])&&(ct[y]&high[x])&&ok(x,y)&&ok(y,x))aa.push_back({x,y});
 }
 const int cost=aa.size();
 C.maxcost=max(C.maxcost,cost);
 if(cost+fifth>=22)++C.raw;
 if(cost<22)return;
 ++C.win;
 assert(t>=5&&t<=9&&cost<=23&&g1>=2&&g2>=2);
 if(cost==23)++C.erase;
 for(int omit=(cost==22?-1:0);omit<(cost==22?0:cost);omit++){
  ++C.subsets;
  int hits[24]{},legs=0;
  // An active cross pair must be a missing leg. The two omitted
  // marks of a mode pair are at a common edge endpoint iff g1!=g2.
  const int first=pos[t+1+1-(g1-2)],last=pos[t+1+(g2-2)];
  const int a=pos[t-((t%2)^(g1-2)^start)],b=pos[(3-g2)^1^start];
  for(int j=0;j<cost;j++)if(j!=omit){
   auto [x,y]=aa[j];
   if(x>=na&&y<na)++hits[x];
   if(x<na&&max(idx[x],idx[y])>t){
    assert((bit(x)|bit(y))==(bit(first)|bit(a))||
           (bit(x)|bit(y))==(bit(last)|bit(b)));
    ++legs;
   }
  }
  int par=0;
  for(int i=0;i<na;i++)if(2<=idx[i]&&idx[i]<=t-2){
   assert(gap(succ(i,-1))&bit(i));
   assert((bit(succ(i,-1))|bit(succ(i)))==
          (bit(pos[idx[i]-2])|bit(pos[idx[i]+2])));
   for(int x=Lo[i];x<Hi[i];x++)if(hits[x]==2)par|=1<<(idx[i]%2);
  }
  assert(par!=0);
  if(par!=3){assert(t<=6);++C.single;}
  if(t==5)assert(g1==g2);
  if(legs!=2){
   assert(legs==1&&g1!=g2&&first==last&&cost==23&&t>=7&&t<=8);
   ++C.partial;
  }
 }
}

void alloc(int i,int count,bool can){
 if(i==na){
  if(!count||can)check();
  return;
 }
 for(int k=0;k<=min(2,count);k++){
  ns[i]=k;alloc(i+1,count-k,can||k==2);
 }
}
int main(){
 puts("t allocations raw>=22 kept>=22 kept_max cost23 subsets22 single_parity one_leg");
 for(t=4;t<=11;t++){
  C=Counts{};
  for(start=0;start<2;start++)for(int u=0;u<4;u++)for(int v=0;v<4;v++){
   build(u,v);alloc(0,singles,false);
  }
  printf("%d %lld %lld %lld %d %lld %lld %lld %lld\n",t,C.num,C.raw,
         C.win,C.maxcost,C.erase,C.subsets,C.single,C.partial);
 }
}
