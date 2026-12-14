#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <cstdint>
#ifdef NDEBUG
#error enable assertions
#endif
using namespace std;
using Z=int64_t;
constexpr Z S=1LL<<23;
struct I {Z l,h;};
I one{S,S};
I operator+(I a,I b){return {a.l+b.l,a.h+b.h};}
I operator-(I a,I b){return {a.l-b.h,a.h-b.l};}
I operator*(I a,I b){assert(a.l>=0&&b.l>=0);return {a.l*b.l/S,(a.h*b.h+S-1)/S};}
I half(I a){assert(a.l>=0);return {a.l/2,(a.h+1)/2};}
I sq(I a){if(a.h<=0)a={-a.h,-a.l};else if(a.l<0)a={0,max(a.h,-a.l)};return a*a;}
Z rt(Z x){if(x<=0)return 0;assert(x<=S);Z y=sqrt(double(x*S));while(y*y>x*S)y--;while((y+1)*(y+1)<=x*S)y++;return y;}
I root(I a){return {rt(a.l),rt(a.h)+1};}
bool join(I &a,I b){a={max(a.l,b.l),min(a.h,b.h)};return a.l<=a.h;}
using Box=array<I,9>;
int n,J;
int Q[9][9];
long count0,total,leave,open0,depth;
bool narrow(Box& L){
  for(int rep=0;rep<3;rep++){
    for(int i=1;i<=J;i++)if(!join(L[i],{L[i-1].l,S}))return false;
    for(int i=n;i>=1;i--)if(!join(L[i],{0,L[i+1].h}))return false;
    if(!join(L[2],{0,(3733*L[1].h+999)/1000})||!join(L[1],{1000*L[2].l/3733,S}))return false;
    I X[9],Y[9]; 
    for(int i=1;i<J;i++){
      I a=L[Q[0][i]],b=L[Q[i][J]];
      X[i]=half(one+a-b);
      I y=half(a+b)-half(half(one+sq(a-b)));
      if(y.h<0)return false;
      Y[i]=root(y);
    }
    for(int i=1;i<J;i++)for(int j=i+1;j<J;j++){
      I d=sq(X[i]-X[j])+sq(Y[i]-Y[j]);
      if(!join(L[Q[i][j]],d))return false;
    }
  }
  return true;
}
void run(Box L,int dep=0){
 total++;depth=max(depth,long(dep));
 if(!narrow(L)){leave++;return;}
 int j=1;Z w=0;
 for(int i=1;i<=n;i++)if(L[i].h-L[i].l>w)w=L[i].h-L[i].l,j=i;
 if(w<=1||dep>100){
   ++open0;
   if(open0<=5){
     for(int i=0;i<J;i++){for(int j=i+1;j<=J;j++)printf("%d",Q[i][j]);printf(" ");}puts("");
     for(int i=1;i<=n;i++)printf(" [%ld,%ld]",L[i].l,L[i].h);
     puts("");fflush(stdout);
   }
   return;
 }
 Z m=(L[j].l+L[j].h)/2;
 Box B=L;B[j].l=m;L[j].h=m;run(L,dep+1);run(B,dep+1);
}
int sel[9]{};
void sets(int pos,int prev,int width,int idx){
 if(pos==width){
   for(int i=1;i<=n;i++)Q[idx][idx?J-i:i]=Q[idx?J-i:i][idx]=i<=width?sel[i-1]:J;
   if(!idx){
     for(int d=2;d<=width;d++)sets(0,0,n-d,J);
   }else{
     count0++;Box L{};
     for(int j=1;j<=n;j++)L[j]={S/625,S};
     L[1].h=(S+8)/9;L[J]=one;
     run(L);
   }
   return;
 }
 for(int i=prev+1;i<=n;i++){
   if(pos&&i<=(idx?Q[n-pos][n]:Q[1][1+pos]))continue;
   int save=sel[pos];
   sel[pos]=i;sets(pos+1,i,width,idx);
   sel[pos]=save;
 }
}
void make(int i,int c){
 if(i==n){for(int d=2;d<=n-2;d++)sets(0,0,n-d,0);return;}
 for(int r=max(c,i+1);r<=J;r++){
   for(int j=i+1;j<=n;j++)Q[i][j]=Q[j][i]=j-i+(j>=r);
   make(i+1,r);
 }
}
int main(){
 for(n=6;n<=7;n++){
 J=n+1;count0=total=leave=depth=open0=0;

 Q[0][J]=Q[J][0]=J;
 make(1,2);
 printf("j %d words %ld nodes %ld leaves %ld open %ld max-depth %ld\n",J,count0,total,leave,open0,depth);
 assert(open0==0 && leave*2==total+count0);
 }
}
