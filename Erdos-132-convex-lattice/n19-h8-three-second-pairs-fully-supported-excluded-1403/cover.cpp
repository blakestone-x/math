#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
// All interval endpoint integers are in units of 2^(-34).
using L=int64_t;using LL=__int128;
constexpr L S=1LL<<34;
L bound(LL v){assert(v>-(LL(1)<<61)&&v<(LL(1)<<61));return L(v);}
L floorp(LL v){return bound(v>>34);}
L ceilp(LL v){return bound(-((-v)>>34));}
struct I {
 L l,r;
 I(int n=0):l(S*n),r(S*n){}
 I(L x,L y):l(x),r(y){assert(x<=y);}
};
I operator+(I x,I y){return {bound(x.l+y.l),bound(x.r+y.r)};}
I operator-(I x,I y){return {bound(x.l-y.r),bound(x.r-y.l)};}
I operator-(I x){return {-x.r,-x.l};}
I operator*(I x,I y){
 LL a=LL(x.l)*y.l,b=LL(x.r)*y.l,c=LL(x.l)*y.r,d=LL(x.r)*y.r;
 return {floorp(min({a,b,c,d})),ceilp(max({a,b,c,d}))};
}
I operator/(I x,I y){assert(y.l>0);return x*I(bound(LL(S)*S/y.r),bound(1+LL(S)*S/y.l));}
I sq(I x){I y=x*x;return {max(L(0),y.l),y.r};}
L root(L x){
 if(x<=0)return 0;
 LL a=LL(x)*S;L v=sqrt(double(a));
 assert(v>0&&v<(LL(1)<<58));
 while(LL(v)*v>a)v--;
 while(LL(v+1)*(v+1)<=a)v++;
 return v;
}
I rt(I x){return {root(x.l),root(x.r)+1};}
struct V{I x,y;};
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

struct Reject{int why;};
I cut(I v,L a=0,L b=S){
 if(v.l>b||v.r<a) throw Reject{0};
 return {max(v.l,a),min(v.r,b)};
}
I cross(V a,V b){return a.x*b.y-a.y*b.x;}
constexpr L low=S/128,low2=S/16384;
int chart;
using Box=array<I,3>;
long long counts[4];

int test(Box box){
 // Cyclic center order A B P F G U; B is the origin.
 auto [D,a,v]=box;
 I x=chart==1?v:1,u=chart==2?v:1,g=1,f=chart==0?v:1;
 I p=sq(D)-1, mlo=sq((D-1)), mhi=sq((D-1)*I(116)/100);
 if(a.l>=u.r||(f.l>=g.r&&chart==0))return 0;
 auto point=[&](I t){
   I X=cut((sq(t)-p-1+sq(x))/(2*x),-S,S);
   I Y=rt(cut(sq(t)-sq(X)));
   return V{X,Y};
 };
 V B{0,0},P{x,0},A=point(a),U=point(u);
 auto mirror=[&](V v){return V{x-v.x,v.y};};
 V G=mirror(point(g)),F;
 if(chart==0)F=mirror(point(f));
 else{
   I tr=cut((p+sq(a))/(2*a),0,2*S);
   I ht=rt(cut(sq(D)-sq(tr),0,2*S));
   V unit{cut(A.x/a,-S,S),cut(A.y/a)};
   F=unit*tr-rot(unit)*ht;
   f=rt(cut(norm(F-P),low2));
 }
 V s[12]={A,B,P,F,G,U};
 I w[60];int n=0;
 auto lowdist=[&](I z){w[n++]=cut(z,max(mlo.l,low2));};
 lowdist(I(mlo.l,mhi.r)); lowdist(sq(a));lowdist(sq(f));
 if(chart==1)lowdist(sq(x));
 if(chart==2)lowdist(sq(u));
 if(chart==0) lowdist(norm(A-F));
 lowdist(norm(A-G));lowdist(norm(F-U));
 lowdist(chart==2?norm(U-G):sq(p/x));
 lowdist(norm(F-G));lowdist(norm(A-U));
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++)
   if(cross(s[j]-s[i],s[k]-s[i]).r<=0)return 1;
 for(int r=0;r<6;r++){
    int h=(r+1)%6;
    V e=s[h]-s[r];
    I t=r==0?a:r==1?x:r==2?f:rt(cut(norm(e),low2));
    V unit{cut(e.x/t,-S,S),cut(e.y/t,-S,S)};
    V Z=s[r]+e*(I(1)/2)+rot(unit)*rt(1-sq(t)/4);
    s[6+r]=Z;
    for(int k=0;k<6+r;k++)if(k!=r&&k!=h)lowdist(norm(Z-s[k]));
 }
 assert(n==48);
 sort(w,w+n,[](I a,I b){return a.r<b.r;});
 int z=0;L prev=S+1;

 // z descending disjoint intervals: the last can use at most low rank 8-z.
 I qv[60];copy(w,w+n,qv);sort(qv,qv+n,[](I a,I b){return a.l>b.l;});
 for(int k=0;k<n;k++)if(qv[k].r<prev){
   prev=qv[k].l;if(++z>7||qv[k].l>mhi.r*(1LL<<(2*(7-z))))return 2;
 }
 // q ascending disjoint intervals: the last uses at least low rank q.
 int q=0;L stop=-1;
 for(int k=0;k<n;k++)if(w[k].l>stop){stop=w[k].r;if(++q>7||w[k].r*(1LL<<(2*(8-q)))<S)return 2; }
 return 3;
}
void go(Box b,int depth){
 int k;
 try{k=test(b);}catch(Reject q){k=q.why;}
 if(k!=3){counts[k]++;return;}
 if(!depth){
    counts[3]++;
    return;
 }
 int i=depth%3;
 L m=(b[i].l+b[i].r)/2;
 Box t=b;t[i].r=m;b[i].l=m;
 go(t,depth-1);go(b,depth-1);
}
int main(){
 for(chart=0;chart<3;chart++){
  for(auto &k:counts)k=0;
  go({I(S,S+(2*S+6)/7),I(low,S),I(low,S)},36);
  printf("chart %d: %lld %lld %lld %lld\n",chart,counts[0],counts[1],counts[2],counts[3]);
  fflush(stdout);assert(!counts[3]);
 }
}
