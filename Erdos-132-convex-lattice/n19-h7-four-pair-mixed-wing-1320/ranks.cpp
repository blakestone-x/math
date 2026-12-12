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
enum {BP,FQ,FX,PY,QX,BY,XY,PF,db,dy,dp,fu,fw,uq,ux,wq,wx,uw,dx,dq,uy,up,pw,yw,NN,N=NN};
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
int test(Box box,int j){
 auto [a,b,u,z]=box;
 if(128*a<1||128*b<1)return 1;
 a=clip(a,S/128,S); b=clip(b,S/128,S);
 I p=a*b*u,D=rt(1+p);
 if(128*z<1||128*p<z||z<p)return 1;
 z=clip(z,S/128,S);
 I r=j?z:p/z,w=j?p/z:z;
 if(j?r.r<w.l:w.r<r.l)return 1;
 if(r.r<S/128||w.r<S/128)return 1;
 r=clip(r,S/128,z.r);w=clip(w,S/128,z.r);

 auto [f,Y,my]=piece(b,u*a,D,1);
 V Q=V{D,0}-f*b; I rh=(a-u*b)/2,tx=(2*a-u*b)/(4*(ell(a)+ell(a-u*b)));
 I mx=I(1)/4+sq(tx);
 V e=Q*rh+rot(Q)*ell(a-u*b),X=Q*(-u*b*mx/2)+rot(Q)*((ell(a)+a*tx)/2);
 V Z=f-X*u;
 auto [E,W,mw]=piece(r,w,D,-1);
 Test T; I *m=T.M,*n=T.m;
 // Unscaled squared distances.
 n[BP]=sq(a);n[FQ]=sq(b);n[QX]=sq(u*b)*mx;n[BY]=sq(u*a)*my;
 n[FX]=sq(b)*norm(Z);n[PY]=sq(a)*norm(e-Y*u);
 n[db]=sq(r);n[dy]=norm(E*r-Y*(u*a));n[dp]=norm(E*r-e*a);
 n[fu]=sq(w);n[fw]=sq(w)*mw;n[uq]=norm(E*w-f*b);n[ux]=norm(E*w-Z*b);n[wq]=norm(W*w-f*b);n[wx]=norm(W*w-Z*b);n[uw]=sq(w)*mw;
 // Deficits divided by ab.
 n[XY]=u*(1-2*dot(Z,Y));
 n[PF]=2*dot(e,f)-2*u;
 n[dx]=u-2*r/a*dot(E,Z);n[dq]=u-2*r/a*dot(E,f);
 n[uy]=u-2*w*u/b*dot(E,Y);n[up]=u+n[PF]-2*w/b*dot(E,e);
 n[pw]=u+n[PF]-2*w/b*dot(W,e);n[yw]=u-2*w*u/b*dot(W,Y);
 I cap=1-a*b*n[XY];
 auto bad=[&](I v){return cap<v||16384*v<1;};
 auto far=[](int a){return a==XY||a==PF||a>=dx;};
 for(int i=0;i<NN;i++){
  m[i]=far(i)?1-a*b*n[i]:n[i];
  if(bad(m[i])||(far(i)&&n[i]<n[XY]))return 1;
  for(int k=0;k<i;k++)if(far(i)&&far(k))T.compare(i,k,n[k]-n[i]);
 }
 if(T.check(NN))return 2;
 return 0;
}
long long ct[3]{};
void run(Box box,int j,int depth){
 int r=test(box,j);
 if(r||depth==0){ct[r]++;return;}
 for(int mask=0;mask<16;mask++){
  auto b=box;
  for(int k=0;k<4;k++){
   L mid=(b[k].l+b[k].r)/2;
   if(mask>>k&1)b[k].l=mid;else b[k].r=mid;
  }
  run(b,j,depth-1);
 }
}
int main(){
 puts("chart, open, bounds, ranks, leaves");
 for(int j:{0,1}){
  fill(begin(ct),end(ct),0);
  run({I(0,S),I(0,S),I(0,S),I(0,S)},j,9);
  printf("%d %lld %lld %lld %lld\n",j,ct[0],ct[1],ct[2],ct[0]+ct[1]+ct[2]);
  assert(!ct[0]);
 }
}
