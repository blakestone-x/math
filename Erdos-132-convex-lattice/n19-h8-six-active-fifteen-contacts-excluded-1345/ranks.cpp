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
I clip(I x,L l,L r){return {max(x.l,l),min(x.r,r)};}
struct V{I x,y;};
V operator*(V a,I b){return {a.x*b,a.y*b};}
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
I dot(V a,V b){return a.x*b.x+a.y*b.y;}
I norm(V a){return sq(a.x)+sq(a.y);}
V rot(V a){return {-a.y,a.x};}
// Names for the shared distances in charts 1 and 2.
enum {BP,FQ,FX,PY,QX,BY,db,dy,dp,fu,uq,ux,XY,dx,dq,uy,up,PF,NN,N=40};
static_assert(N<64);
struct Test{
 I M[N]{},m[N]{};
 unsigned long long graph[N]{};
 void edge(int i,int j){graph[j]|=1ull<<i;}
 void compare(int i,int j,I d){
  if(d.l>0)edge(j,i);
  if(d.r<0)edge(i,j);
 }
 int l[N]{};
 bool check(int n){
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   if(M[i]<M[j])edge(i,j);
   if(M[j]<M[i])edge(j,i);
  }
  for(int r=0;r<8;r++){
   bool changed=false;
   for(int j=0;j<n;j++){
    auto bits=graph[j];while(bits){
     int i=__builtin_ctzll(bits);bits&=bits-1;
     int w=1;
     if(M[i].r>=0)while(w<7 && (LL(M[i].r)<<(2*w))<M[j].l)w++;
     if(l[j]<l[i]+w){l[j]=l[i]+w;changed=true;if(l[j]>=7)return true;}
    }
   }
   if(!changed)return false;
  }
  return false;
 }
};
using Box=array<I,4>;
I ell(I t){return rt(1-sq(t)/4);}
struct Piece{V e,x;I m;};
Piece piece(I a,I ub,I D,int sg){
 I H=(a+ub)/(2*D),k=ell(a-ub)/D,r=(2*a-ub)/(4*(ell(a)+ell(a-ub)));
 V e={H,k*sg},f={k,-sg*H};
 return {e,e*(I(1)/2)+f*r,I(1)/4+sq(r)};
}
int chart1(Box box){
 auto [a,b,z,v]=box; I u=1;
 if(128*a<1||128*b<1)return 1;
 a=clip(a,S/128,S); b=clip(b,S/128,S);
 I p=a*b*u,D=rt(1+p);
 if(128*z<1||128*p<z||2*z<p)return 1;
 z=clip(z,S/128,S);
 I w=z,r=p/z;
 if(r.r<S/128||r.l>2*S)return 1;
 r=clip(r,S/128,2*S);
 auto [f,Y,my]=piece(b,u*a,D,1);
 V Q=V{D,0}-f*b; I rh=(a-u*b)/2,tx=(2*a-u*b)/(4*(ell(a)+ell(a-u*b)));
 I mx=I(1)/4+sq(tx);
 V e=Q*rh+rot(Q)*ell(a-u*b),X=Q*(-u*b*mx/2)+rot(Q)*((ell(a)+a*tx)/2);
 V Z=f-X*u;
 auto [E,W,mw]=piece(w,r,D,-1);
 Test T; I *m=T.M,*n=T.m;
 // Unscaled squared distances. In array labels d=V, w=z=FU.
 n[BP]=sq(a);n[FQ]=sq(b);n[QX]=sq(u*b)*mx;n[BY]=sq(u*a)*my;
 n[FX]=sq(b)*norm(Z);n[PY]=sq(a)*norm(e-Y*u);
 n[db]=sq(r)*mw;n[dy]=norm(W*r-Y*(u*a));n[dp]=norm(W*r-e*a);
 n[fu]=sq(w);n[uq]=norm(E*w-f*b);n[ux]=norm(E*w-Z*b);
 // Deficits divided by ab.
 n[XY]=u*(1-2*dot(Z,Y));
 n[PF]=0;
 n[dx]=u-2*r/a*dot(W,Z);n[dq]=u-2*r/a*dot(W,f);
 n[uy]=u-2*w*u/b*dot(E,Y);n[up]=u+n[PF]-2*w/b*dot(E,e);
 I cap=1-a*b*n[XY];
 auto bad=[&](I v){return cap<v||16384*v<1;};
 auto far=[](int a){return a>=XY;};
 for(int i=0;i<PF;i++){
  m[i]=far(i)?1-a*b*n[i]:n[i];
  if(bad(m[i])||(far(i)&&n[i]<n[XY]))return 1;
  for(int k=0;k<i;k++)if(far(i)&&far(k))T.compare(i,k,n[k]-n[i]);
 }
 if(T.check(PF))return 2;
 // The unused PF slot starts the extra table for C.
 {
  if(128*v<1)return 2;v=clip(v,S/128,S);
  V F{D,0},U=F-E*w,L=W*r-U;
  V C=U+L*(1-sq(v)/2)+rot(L)*(v*ell(v));
  int i=PF;
  for(auto len:{sq(v),norm(C),norm(C-Q),norm(C-F),norm(C-F+Z*b),norm(C-Y*a)}){
   m[i]=len;
   if(bad(m[i]))return 2;
   i++;
  }
  if(T.check(i))return 2;
 }
 return 0;
}
int chart2(Box box){
 auto [a,b,w,z]=box;I u=1;
 if(128*a<1||128*b<1)return 1;
 a=clip(a,S/128,S); b=clip(b,S/128,S);
 I p=a*b*u,D=rt(1+p);
 if(128*w<1||128*z<1||w*z<p)return 1;
 z=clip(z,S/128,S);
 w=clip(w,S/128,S);I r=p/z;
 if(r.r<S/128||r.l>S)return 1;
 if(r.l>w.r)return 1;r=clip(r,S/128,w.r);
 auto [f,Y,my]=piece(b,u*a,D,1);
 V Q=V{D,0}-f*b; I rh=(a-u*b)/2,tx=(2*a-u*b)/(4*(ell(a)+ell(a-u*b)));
 I mx=I(1)/4+sq(tx);
 V e=Q*rh+rot(Q)*ell(a-u*b),X=Q*(-u*b*mx/2)+rot(Q)*((ell(a)+a*tx)/2);
 V Z=f-X*u;
 
 Test T; I *m=T.M,*n=T.m;
 // First the marked trapezoid wing.
 n[BP]=sq(a);n[FQ]=sq(b);n[QX]=sq(u*b)*mx;n[BY]=sq(u*a)*my;
 n[FX]=sq(b)*norm(Z);n[PY]=sq(a)*norm(e-Y*u);
 I cap=1-a*b*(1-2*dot(Z,Y));
 auto bad=[&](I v){return cap<v||16384*v<1;};
 int i=db;
 for(int h=0;h<i;h++){m[h]=n[h];if(bad(m[h]))return 1;}m[i++]=cap;
 if(T.check(i))return 2;
 I t=p/w;if(t.l>z.r)return 1;t=clip(t,0,z.r);
 auto [E,W,mw]=piece(w,t,D,-1);
 V F{D,0},H=F-E*w,P=e*a,X1=F-Z*b,Y1=Y*a;
 V c=H*((z-r)/2)-rot(H)*ell(z-r);
 V C=c*z;I q=(2*z-r)/(4*(ell(z)+ell(z-r)));
 V Z0=c*(I(1)/2)+rot(c)*(-q);V Z1=H+Z0*r;
 for(auto len:{sq(w),sq(z),sq(r)*(I(1)/4+sq(q)),norm(P-C),norm(F-Z1),norm(Q-H),norm(Q-Z1),norm(X1-H),norm(X1-Z1),norm(Y1-C)}){
   m[i]=len;if(bad(m[i]))return 2;i++;
 }
 V L0=E-Z0*clip(r/w,0,S);
 I nfc=2*(w/r)*dot(c,E)-2;
 int j0=i;
 for(auto val:{1-2*dot(Z,Y),1-2*(w/b)*dot(E,e),1-2*(w/b)*dot(L0,e),
    nfc,1+nfc-2*(z/a)*dot(e,c),1+nfc-2*(z/a)*dot(Z,c),
    1-2*(w/b)*dot(E,Y),1-2*(w/b)*dot(L0,Y)}){
  n[i]=val;m[i]=1-p*val;if(bad(m[i])||val<n[j0])return 2;
  for(int k=j0;k<i;k++)T.compare(i,k,n[k]-val);
  i++;
 }
 assert(i<=N);
  if(T.check(i))return 2;
 return 0;
}
int chart3(Box box){
 auto [p,b,w,z]=box; I D=rt(1+p);if(z<w)return 1;
 if(128*b<1||128*w<1||128*z<1)return 1;
 b=clip(b,S/128,S);w=clip(w,S/128,S);z=clip(z,S/128,S);
 I r=p/b,t=p/w,v=p/z;
 for(auto g:{r,t,v})if(g.l>2*S||g.r<S/128)return 1;
 r=clip(r,S/128,2*S);t=clip(t,S/128,2*S);v=clip(v,S/128,2*S);
 auto [E,W,mw]=piece(w,t,D,-1);
 auto [e,X0,mx]=piece(b,r,D,1);
 I q=(2*z-v)/(4*(ell(z)+ell(z-v)));
 I y=t*rt(mw),c=v*rt(I(1)/4+sq(q));
 if(I(1)<y||I(1)<c)return 1;
 y=clip(y,0,S);c=clip(c,0,S);
 I fh=z*ell(w)+w*ell(z),bc=y*ell(c)+c*ell(y);
 if(I(1)<fh||I(1)<bc)return 1;
 // Unit chord UV is now horizontal.
 V U{0,0},V0{1,0},W0{y/2,ell(y)},C0{-c/2,ell(c)},F0{w/2,ell(w)},H0{z/2,-ell(z)};
 V B=V0-W0*y,C=V0+C0*c,F=F0*w,H=H0*z;
 V J0=(F-B)*(I(1)/D);
 e=J0*e.x+rot(J0)*e.y;X0=J0*X0.x+rot(J0)*X0.y;
 V P=B+e*b,X=F-X0*r;
 Test T; I *m=T.M,*n=T.m;
 int i=0;auto bad=[&](I x){return I(1)<x||16384*x<1;};
 for(auto len:{sq(b),sq(w),sq(z),sq(fh),sq(bc),sq(y),sq(r)*mx,sq(c),norm(P-V0),norm(X-U),norm(X-H),norm(P-C)}){
   m[i]=len;if(bad(m[i]))return 1;i++;
 }
 I nbh=2*(y/v)*(ell(y)*ell(z)-y*z/4),ncf=2*(c/t)*(ell(c)*ell(w)-c*w/4);
 int j0=i;
 for(auto val:{nbh,ncf,1-2*(w/r)*dot(F0,e),1-2*(y/b)*dot(X0,W0),
     1+ncf-2*(I(1)/b)*dot(X0,C-B),1+nbh+2*(I(1)/r)*dot(e,H-F)}){
  n[i]=val;m[i]=1-p*val;if(bad(m[i])||val.r<=0)return 1;
  for(int k=j0;k<i;k++)T.compare(i,k,n[k]-val);
  i++;
 }
 I l=m[i-1];
 if(T.check(i))return 2;
 I a=clip(rt(l),S/128,S);I g=p/a;
 if(g.l>3*S)return 1;g=clip(g,0,3*S);
 V dh=(P-H)*(I(1)/a);
 if(dh.x.l>S||dh.y.l>S||dh.x.r< -S||dh.y.r< -S)return 1;
 dh={clip(dh.x,-S,S),clip(dh.y,-S,S)};
 V Q=H+dh*((a-g)/2)+rot(dh)*ell(a-g);
 I k=norm(Q-C);
 for(auto len:{k,norm(Q-B),norm(Q-V0),norm(Q-F),norm(Q-U),norm(Q-X)}){
  m[i]=len;if(bad(m[i]))return 1;i++;
 }
 I c0=clip(rt(k),S/128,S), h=p/c0;
 if(h.l>2*S||h.r<S/128)return 1;
 h=clip(h,S/128,2*S);
 I j1=(2*c0-h)/(4*(ell(c0)+ell(c0-h)));
 V Y=(C+Q)*(I(1)/2)-rot(C-Q)*(ell(c0)/c0);
 if(Y.x.l>S||Y.y.l>S||Y.x.r< -S||Y.y.r< -S)return 1;
 Y={clip(Y.x,-S,S),clip(Y.y,-S,S)};
 for(auto len:{sq(h)*(I(1)/4+sq(j1)),norm(Y-B),norm(Y-P),norm(Y-X),norm(Y-U),norm(Y-F),norm(Y-V0)}){
  m[i]=len;if(bad(m[i]))return 1;i++;
 }
 assert(i<=N);if(T.check(i))return 2;
 return 0;
}
long long ct[3]{};
void run(Box box,int j,int depth){
 int r=(j==1 ? chart1(box) : j==2 ? chart2(box) : chart3(box));
 if(r||depth==0){ct[r]++;return;}
 const int dims=(j==1&&depth>8)?3:4;
 for(int mask=0;mask<(1<<dims);mask++){
  auto b=box;
  for(int k=0;k<dims;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("chart, open, bounds, other, leaves");
 for(int j:{1,2,3}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S)},j,j==1?16:j==2?7:15);
  printf("%d %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[0]+ct[1]+ct[2]);
  fflush(stdout);assert(ct[0]==0);
 }
}

