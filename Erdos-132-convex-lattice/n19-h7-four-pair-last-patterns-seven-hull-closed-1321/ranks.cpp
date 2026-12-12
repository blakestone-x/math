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
bool operator<(I x,I y){return x.r<y.l;}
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
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

using Box=array<I,4>;
bool dead(I x){return x.l>=S||x.r<S/16384;}
// Compare m as squared distances; for common positive mode also compare n.
struct Rank{
 I m[40],n[40];int mode[40]{},l=0;
 bool bad=false;
 void put(I a,I b=0,int c=0){
    if(dead(a))bad=true;
    m[l]=a;n[l]=b;mode[l]=c;l++;
 }
 bool reject(){
    if(bad)return true;
    int lev[40]={};
    for(int iter=0;iter<7;iter++){
       bool change=false;
       for(int i=0;i<l;i++)for(int j=0;j<l;j++){
          if(lev[i]<lev[j] && LL(m[i].r)*4>=m[j].l)continue;
          if(m[i]<m[j]||(mode[i]&&mode[i]==mode[j]&&n[i]<n[j])){
             int d=1;
             while(d<7&&(LL(m[i].r)<<(2*d))<m[j].l)d++;
             if(lev[i]+d<=lev[j])continue;
             lev[j]=lev[i]+d;
             if(lev[j]>=7)return true;
             change=true;
          }
       }
       if(!change)break;
    }
    return false;
 }
};
int test(Box box,int chart,int kind){
 // Raw lengths (a,b,g,c)=h*(i R0,j S0,l R0,r S0); u=p/(gc).
 auto [x,y,z,h]=box;
 I u=chart%3?y:x*y;
 I i=chart%3==0?x:chart%3==1?1:x*y;
 I j=chart%3==0?y:chart%3==1?x*y:1;
 I l=chart%3==1?x:I(1),r=chart%3==2?x:I(1);
 I R0=chart<3?I(1):z,S0=chart<3?z:I(1);
 I a=i*R0*h,b=j*S0*h,g=l*R0*h,c=r*S0*h,p=a*b,D=rt(1+p);
 if(min({a.r,b.r,g.r,c.r})<S/128)return 1;
 I d=u*c,k=u*g;
 auto L=[](I a){return rt(1-sq(a)/4);};
 I tx=(2*a-b)/(4*(L(a-b)+L(a))),ty=(2*b-a)/(4*(L(a-b)+L(b)));
 V f{D,0},e{(a+b)/(2*D),L(a-b)/D},v{(g+d)/(2*D),-L(g-d)/D};
 V X=e*(I(1)/2)-rot(e)*tx, Y=e*(I(1)/2)-rot(e)*ty;
 V U=f-v*g,s=U*((c-k)/2)-rot(U)*L(c-k);
 I m=dot(v,s);
 if(m.r<=u.l)return 1;
 Rank q;
 auto near=[&](I a,int id){
   q.put((id==1?sq(R0):sq(S0))*sq(h)*a,a,id);
 };
 auto far=[&](I a){
   if(a.r<=0)q.bad=true;
   q.put(1-z*sq(h)*a,-a,3);
 };
 near(sq(i),1);near(sq(l),1);near(sq(i)*norm(Y),1);
 near(norm(e*i-v*l),1);near(norm(Y*i-v*l),1);
 near(sq(j),2);near(sq(r),2);near(sq(j)*norm(X),2);
 near(norm(e*j-s*r),2);near(norm(X*j-s*r),2);
 I delta=2*l*r*(m-u);
 far(delta);
 far(i*j*(1-2*dot(X,Y)));
 far(i*j-2*l*j*dot(v,e));
 far(i*j-2*l*j*dot(v,X));
 far(delta+i*j-2*r*i*dot(s,e));
 far(delta+i*j-2*r*i*dot(s,Y));
 if(q.reject())return 2;
 V O; //The third junction.
 if(kind){
   I tw=(2*g-d)/(4*(L(g-d)+L(g)));
   V W=(v*(I(1)/2)+rot(v)*tw)*(u*r);
   O=f-W*(h*S0);
   near(norm(W),2);near(norm(W-e*j),2);near(norm(W-s*r),2);near(norm(W-X*j),2);
   far(i*j-2*i*dot(e,W));
   far(i*j-2*i*dot(Y,W));
 }else{
   I t=(2*c-k)/(4*(L(c-k)+L(c)));
   V Z=v*l-(s*(I(1)/2)-rot(s)*t)*(u*l);
   O=Z*(h*R0);
   near(norm(Z),1);near(norm(Z-e*i),1);near(norm(Z-v*l),1);near(norm(Z-Y*i),1);
   far(i*j-2*j*dot(e,Z));far(i*j-2*j*dot(X,Z));
 }
 if(q.reject())return 3;
 V P=e*a,F=f,Q=f-e*b,T=f-s*c,C=v*g,Xp=f-X*b,Yp=Y*a;
 I D2=q.m[14]; //Squared PS.
 if(D2.l<S/16384)return 0;
 I t=(D2+(kind?-p:p))/(2*D2);
 I rad=(kind?I(1):1+p)/D2-sq(t);
 if(rad.r<0)return 1;
 V A=P+(T-P)*t-rot(T-P)*rt(rad);
 for(V w:{V{0,0},F,Q,C,Xp,Yp,O})q.put(norm(A-w));
 if(q.reject())return 4;
 return 0;
}
long long ct[5]{};
void run(Box b,int j,int k,int depth){
 int a=test(b,j,k);
 if(a||!depth){ct[a]++;return;}
 for(int m=0;m<16;m++){
   auto c=b;for(int w=0;w<4;w++){L mid=(b[w].l+b[w].r)/2;if(m>>w&1)c[w].l=mid;else c[w].r=mid;}
   run(c,j,k,depth-1);
 }
}
int main(){
 puts("case chart open bounds core junction apex total");
 long long total=0;
 for(int k=0;k<2;k++)for(int j=0;j<6;j++){
 fill(begin(ct),end(ct),0);
 run({I(0,S),I(0,S),I(0,S),I(0,S)},j,k,11);
 long long count=ct[0]+ct[1]+ct[2]+ct[3]+ct[4];
 printf("%d %d %lld %lld %lld %lld %lld %lld\n",k,j,ct[0],ct[1],ct[2],ct[3],ct[4],count);fflush(stdout);
 assert(!ct[0]);total+=count;
 }
 printf("total leaves %lld\n",total);
}

