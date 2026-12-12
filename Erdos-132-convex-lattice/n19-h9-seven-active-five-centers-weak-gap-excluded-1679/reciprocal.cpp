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
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}

using Box=array<I,3>;
I l(I a){return rt(1-sq(a)/4);}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
L ct[4];
I half(S/2,S/2);
constexpr L T=S/16384;
constexpr int depth=13; L extra{};
bool bad(I*low,int n,L tiny){
 L upper=S*121/1764+1;
 for(int i=0;i<n;i++){
   low[i].l=max(low[i].l,tiny);low[i].r=min(low[i].r,S);
   if(low[i].l>low[i].r)return true;
   upper=min(upper,low[i].r);
 }
 for(int i=0;i<6;i++){
   L val=min(upper*4,S);
   for(int j=0;j<n;j++)if(low[j].l>upper)val=min(val,low[j].r);
   upper=val;
 }
 if(upper*4<S)return true;
 for(int j=0;j<n;j++)if(low[j].l>upper)return true;
 return false;
}
int test(Box b,int dep){
 I x=b[0],y=b[1],w=b[2];
 if(x<w||x<y)return 1;
 x.l=max({x.l,w.l,y.l});w.r=min(w.r,x.r);y.r=min(y.r,x.r);
 I ux=l(x),uy=l(y),uw=l(w);
 I a=x*uy+y*ux;if(1<a)return 1;
 I p=2*y*w*(uy*uw+y*w/4);
 if(2*x<p||4*p.l>S)return 1;
 I t0=p/(2*x),h=t0*x/2+sq(ux);
 if(h<t0)return 1;
 I z=t0*rt(I(2)/(h+rt(sq(h)-sq(t0))));
 if(z.r<S/128||z.l>min(y.r,w.r))return 1;
 z.l=max(z.l,S/128);z.r=min({z.r,y.r,w.r});
 I uz=l(z);
 I k=z*uw+w*uz;if(1<k)return 1;
 V X{0,0},Y{1,0},B={1-sq(x)*half,x*ux},P={1-sq(y)*half,-y*uy},F={sq(z)*half,-z*uz},Q={sq(w)*half,w*uw};
 V A[6]={B,P,F,Q,X,Y};
 I u[48]={sq(x),sq(y),sq(w),sq(z),sq(a),sq(k),norm(B-Q),norm(P-F)};
 L tiny=max(T,sq((rt(3+4*p)-rt(3))*half).l);
 if(bad(u,8,tiny))return 2;
 if(dep<7)return 0;
 bool have=false;
 for(int j=0;j<4;j++){
  V O=A[4+j/2],C=A[j],R=C-O;
  auto go=[&](auto&& rec,I r,int d)->bool{
   extra++;
   V W=O+R*(sq(r)*half)+rot(R)*((j%2?1:-1)*r*l(r));
   int n=8;
   for(int i=0;i<6;i++)if(i!=j)u[n++]=i==4+j/2?sq(r):norm(W-A[i]);
   if(bad(u,n,tiny))return false;
   if(d>=dep+1){

     auto center=[&](auto&&self,I t,int k)->bool {
       V E=C+(W-C)*(sq(t)*half)+rot(C-W)*((j%2?-1:1)*t*l(t));
       int a=(j==0||j==3)?0:2,b0=a==0?3:1;
       if(dot(rot(A[a]-A[b0]),E-A[b0])<0)return false;
       int nn=n;
       for(int i=0;i<6;i++){
         I q=i==j?sq(t):norm(E-A[i]);
         if(i<4&&i!=a&&i!=b0&&q.l<=S&&q.r>=S)q=sq(t);
         u[nn++]=q;
       }
       if(bad(u,nn,tiny))return false;
       if(k>=dep+1){
         int fails=0;
         for(int q=0;q<4;q++)if(q!=j){
           auto check=[&](auto&&ct,I g,int d2)->bool{
              V org=A[4+q/2],rr=A[q]-org;
              V T=org+rr*(sq(g)*half)+rot(rr)*((q%2?1:-1)*g*l(g));
              int m=nn;
              for(int i=0;i<6;i++)if(i!=q)u[m++]=i==4+q/2?sq(g):norm(T-A[i]);
              u[m++]=norm(T-W);
              I val=norm(T-E);if(val.l<=S&&val.r>=S)val=sq(t);
              u[m++]=val;
              if(bad(u,m,tiny))return false;
              if(d2>=dep+1)return true;
              L h=(g.l+g.r)/2;
              return ct(ct,I(g.l,h),d2+1)||ct(ct,I(h,g.r),d2+1);
           };
           if(!check(check,I(S/128,S),0)&&++fails>=3)return false;
         }
         if(dep<9)return true;
         I D=rt(1+p);
         auto partner=[&](auto&&self,I t1,int n1)->bool{
           V R=E+V{1-sq(t1)*half,t1*l(t1)}*D;
           if(dot(rot(A[(a+2)%4]-A[(b0+2)%4]),R-A[(b0+2)%4])<0)return false;
           int m=nn;
           for(int i=0;i<6;i++){
             I val=norm(R-A[i]);
             if((i==a||i==b0) && val.l<=S && val.r>=S)val=sq(t);
             u[m++]=val;
           }
           u[m++]=norm(R-W);
           if(bad(u,m,tiny))return false;
           if(n1>=dep+3){
             if(dep<12)return true;
             for(int oo:{a,b0,4}){
               V pivot=oo==4?E:A[oo];
               auto other=[&](auto&&self,I t2,int k2)->bool{
                 V K=pivot+V{1-sq(t2)*half,t2*l(t2)}*D;
                 if(dot(rot(A[(a+2)%4]-A[(b0+2)%4]),K-A[(b0+2)%4])<0)return false;
                 int c=m;
                 for(int i=0;i<6;i++)if(i!=oo || oo==4){
                  I val=norm(K-A[i]);
                  if((i==a||i==b0)&&val.l<=S&&val.r>=S)val=sq(t);
                  u[c++]=val;
                 }
                 if(oo!=4){I val=norm(K-E);if(val.l<=S&&val.r>=S)val=sq(t);u[c++]=val;}
                 u[c++]=norm(K-R);u[c++]=norm(K-W);
                 if(bad(u,c,tiny))return false;
                 if(k2>=dep+3)return true;
                 L mid=(t2.l+t2.r)/2;
                 return self(self,I(t2.l,mid),k2+1)||self(self,I(mid,t2.r),k2+1);
               };
               if(other(other,{-2*S,2*S},0))return true;
             }
             return false;
           }
           L mid=(t1.l+t1.r)/2;
           return self(self,I(t1.l,mid),n1+1)||self(self,I(mid,t1.r),n1+1);
         };
         return partner(partner,{-2*S,2*S},0);
       }
       L m=(t.l+t.r)/2;return self(self,I(t.l,m),k+1)||self(self,I(m,t.r),k+1);
     };
     if(center(center,I(S/128,S),0))have=true;
     return have;
   }
   L m=(r.l+r.r)/2;
   return rec(rec,I(r.l,m),d+1)||rec(rec,I(m,r.r),d+1);
  };
  if(go(go,I(S/128,S),0))break;
 }
 if(!have)return 3;

 return 0;
}
void go(Box b,int dep){
 int r=test(b,dep);
 if(r||dep>=depth){ct[r]++;return;}
 for(int i=0;i<8;i++){
   auto t=b;
   for(int j=0;j<3;j++){
     L x=(t[j].l+t[j].r)/2;
     if(i>>j&1)t[j].l=x;else t[j].r=x;
   }
   go(t,dep+1);
 }
}
int main(){
 I a(S/128,S);go({a,a,a},0);
 printf("reciprocal primary leaves %ld, open %ld, bounds %ld, base %ld, extensions %ld, first-chord boxes %ld\n",
        ct[0]+ct[1]+ct[2]+ct[3],ct[0],ct[1],ct[2],ct[3],extra);
 fflush(stdout);assert(!ct[0]);
}
