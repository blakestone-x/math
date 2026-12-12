#include <algorithm>
#include <cmath>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <cstdlib>
using namespace std;
using L=int64_t;using LL=__int128;
constexpr L S=1LL<<36;
L bound(LL v){assert(v>-(LL(1)<<61)&&v<(LL(1)<<61));return L(v);}
L floorp(LL v){return bound(v>>36);}
L ceilp(LL v){return bound(-((-v)>>36));}
struct I {
 L l,r;
 I(int n=0):l(S*n),r(S*n){}
 I(L x,L y):l(x),r(y){assert(x<=y);}
};
I operator+(I x,I y){return {bound(LL(x.l)+y.l),bound(LL(x.r)+y.r)};}
I operator-(I x,I y){return {bound(LL(x.l)-y.r),bound(LL(x.r)-y.l)};}
I operator-(I x){return {-x.r,-x.l};}
I operator*(I x,I y){
 LL a=LL(x.l)*y.l,b=LL(x.l)*y.r,c=LL(x.r)*y.l,d=LL(x.r)*y.r;
 return {floorp(min({a,b,c,d})),ceilp(max({a,b,c,d}))};
}
I operator/(I x,I y){
 assert(y.l>0);return x*I(bound(LL(S)*S/y.r),bound((LL(S)*S+y.l-1)/y.l));
}
I sq(I x){I r=x*x;return I(max(L(0),r.l),r.r);}
L root(LL x){
 assert(x>=0);
 L r=sqrt((long double)x);
 while(LL(r)*r>x)--r;
 while(LL(r+1)*(r+1)<=x)++r;
 return r;
}
struct bad{};
I rt(I x){
 if(x.r<0)throw bad{};
 return I(root(LL(max(L(0),x.l))*S),root(LL(x.r)*S)+1);
}
bool lt(I x,I y){return x.r<y.l;}
bool ne(I x,I y){return lt(x,y)||lt(y,x);}
struct V{I x,y;};
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
V operator*(I x,V a){return {x*a.x,x*a.y};}
V J(V a){return {-a.y,a.x};}
I norm(V a){return sq(a.x)+sq(a.y);}
I half=I(S/2,S/2);
int check(V *p,I D,I h){
 I r[32];int t=0;
 I m=rt(sq(D)-sq(half*h))-rt(1-sq(half*h));
 I m2=sq(m);r[t++]=m2;
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
    I z=norm(p[i]-p[j]);
    if(lt(z,m2)||lt(sq(D),z))return 1;
    if(!lt(z,1))continue;
    r[t++]=z;
 }
 sort(r,r+t,[](I a,I b){return a.r<b.r;});
 L b=-1;int n=0;for(int i=0;i<t;i++)if(r[i].l>b){b=r[i].r;n++;}
 return n>=8?2:0;
}
I cut(I x){if(x.l>2*S||x.r< -2*S)throw bad{};return I(max(x.l,-2*S),min(x.r,2*S));}
V cut(V x){return {cut(x.x),cut(x.y)};}
V cap(V a,V b,I D,int s){
 V u=b-a;I t=norm(u),p=sq(D)-1; t.l=max(t.l,S/16384);
 if(t.r<t.l)throw bad{};
 I x=(t+p)*half; I y=rt(sq(D)*t-sq(x));
 return cut(a+(x/t)*u+(s*y/t)*J(u));
}
int P35(I D,I h){
 I h2=sq(h),d2=sq(D),p=d2-1;
 I x=half*(h2-p), y=rt(h2-sq(x));
 V b[8]={{0,0},{},{x,y},{1,0},{},{},{half,half*rt(3)},{}};
 b[1]=half*b[2]-(rt(d2-sq(half*h))/h)*J(b[2]);
 b[1]=cut(b[1]);
 V u=b[3]-b[2];
 b[4]=b[2]+(half*h2/d2)*u+(h*rt(d2-sq(half*h))/d2)*J(u);
 I g=norm(b[1]-b[3]);
 if(lt(1,g)||lt(1,norm(b[4]-b[0]))||ne(1,norm(b[4]-b[1])))return 1;
 for(int i:{1,2,4})if(lt(1,norm(b[6]-b[i])))return 1;
 for(int s:{-1,1})for(int t:{-1,1})try{
    b[5]=cap(b[6],b[4],D,s); b[7]=cap(b[6],b[1],D,t);
    if(ne(h2,g)&&ne(h2,norm(b[5]-b[7])))continue;
    bool away=false;
    for(int i=0;i<5;i++)for(int j:{5,7})if(lt(1,norm(b[i]-b[j])))away=true;
    if(away)continue;
    if(!check(b,D,h))return 0;
 }catch(bad&){}
 return 2;
}

int P44(I D){
 I a=half*(D+1),b=half*(D-1),d2=sq(D),t=rt(d2-sq(a));
 I r=rt(d2-1),h=rt(D*(D-1));
 V v[4]={{-half,t},{half*D,0},{-half*D,0},{half,t}};
 for(int sign:{-1,1}){
    I c=(a+sign*t*r)/d2,s=(sign*a*r-t)/d2;
    if(ne(sq(2*b*c)+sq(a*s-t*c),1))continue;
    V w[8];V k={b*c+t*s,0};
    for(int i=0;i<4;i++){
        w[i]=c*v[i]-s*J(v[i]);
        w[i+4]=k+c*v[i]+s*J(v[i]);
    }
    if(!check(w,D,h))return 0;
 }
 return 2;
}
L count0[3];
void rec(I D,I h,int dep,int tag){
 int a=1;try{a=tag==35?P35(D,h):P44(D);}catch(bad&){}
 count0[a]++;
 if(a)return;
 assert(dep<58);
 if(tag==44||3*(D.r-D.l)>h.r-h.l){
    L m=(D.r+D.l)/2;assert(D.l<m&&m<D.r);
    rec(I(D.l,m),h,dep+1,tag);rec(I(m,D.r),h,dep+1,tag);
 }else{
    L m=(h.r+h.l)/2;assert(h.l<m&&m<h.r);
    rec(D,I(h.l,m),dep+1,tag);rec(D,I(m,h.r),dep+1,tag);
 }
}
int main(){
 for(int tag:{35,44}){
    fill(count0,count0+3,L(0));
    rec(I(S+S/160,S+S*145/1000),I(S/128,S),0,tag);
    assert(count0[0]+1==count0[1]+count0[2]);
    printf("P%d splits %ld initial-fail %ld all-signs-excluded %ld\n",tag,count0[0],count0[1],count0[2]);
 }
}
