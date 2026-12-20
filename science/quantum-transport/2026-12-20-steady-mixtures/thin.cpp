// Thin direct band. Seven-band comparison against the convex hull of all equilibria.
// Uses the projection and parametric interval Newton test of the global gate proof.
#ifdef NDEBUG
#error "Assertions must be enabled"
#endif
#include <cassert>
#include <array>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <limits>
using namespace std;
static_assert(numeric_limits<double>::is_iec559);
double lo(double x){return nextafter(x,-INFINITY);}
double hi(double x){return nextafter(x,INFINITY);}
struct I {
 double l,h;
 I(double x=0):l(x),h(x){}
 I(double a,double b):l(a),h(b){}
 double absmax()const{return max(abs(l),abs(h));}
 void print()const{printf(" [%.14g,%.14g]",l,h);}
};
I decimal(double a){ return {lo(a),hi(a)}; }
I operator+(I a,I b){return {lo(a.l+b.l),hi(a.h+b.h)};}
I operator-(I a){return {-a.h,-a.l};}
I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){
 auto [m,M]=minmax({a.l*b.l,a.h*b.l,a.l*b.h,a.h*b.h});
 return {lo(m),hi(M)};
}
I operator/(I a,I b){assert(b.l>0);return a*I(lo(1/b.h),hi(1/b.l));}
struct empty_box{};
I restrict_to(I a,I b){
 double l=max(a.l,b.l),h=min(a.h,b.h);
 if(l>h)throw empty_box{};
 return {l,h};
}
I span(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I symmetric(I a){return {-a.absmax(),a.absmax()};}
I offset(I w){return symmetric(w/2);}
I logistic(double x){
 if(x<0)return 1-logistic(-x);
 if(x>40)return {0,5e-18};
 I z=I(x)/64;
 I y=1;
 for(int i=20;i;--i)y=1+z*y/i;
 y=y+I(0,1e-18);
 for(int i=0;i<6;++i)y=y*y;
 return 1/(1+y);
}
I F(I z){return {logistic(z.h).l,logistic(z.l).h};}
I zlog(double f){
 assert(f>1e-9 && f<.995);
 double t=log((1-f)/f);
 I b(t-1e-10,t+1e-10);
 assert(logistic(b.l).l>f && logistic(b.h).h<f);
 return b;
}
I L(I f){return {zlog(f.h).l,zlog(f.l).h};}
const I x=decimal(11.63716255), p=decimal(4.94734489), a=decimal(5.565449505), y=decimal(11.70074541);
const I wx=decimal(7.688517052e-7), wp=decimal(1.548423805e-9), wa=decimal(7.582219497e-9), wy=decimal(.004);

const I wH=decimal(5.462084841e-5), d=decimal(4.00878415), wD=decimal(4.5e-6);
const I h0=decimal(-.969815384814427),V=decimal(.8237215466);
const I kappa=I(23)/100;
const I voltage=V-h0;
const I unit(0,1),positive(0,INFINITY);
using Box=array<I,5>;
Box project(I t,I X){
 I h=h0+t,v=V+t;
 I R=x+offset(wx+wH),J=F((R-h)/2);
 I Ex=symmetric((2*wH*J-X)*(wH+wx)/2);
 I bX=restrict_to(J-X/wH,unit);
 I W=symmetric(wa);
 I Cy=F(y+offset(wy)-v);
 // Monotonicity gives e_Y <= wy^3 sup(Cy)/12.
 I capW=((y-x)*X+wy*wy*wy*Cy/12+symmetric(wa*wa/2)-Ex)/(y-a);
 W=restrict_to(W,{-wa.h,capW.h});
 I Zp,Za,Zx,Zy;
 for(int iter=0;iter<3;iter++){
   I by=restrict_to(Cy+(X-W)/wy,unit);
   bX=restrict_to(bX,{by.l,1});
   I Lx=L(bX),Ly=L(by);
   I beta=restrict_to((Ly-Lx)/(y+offset(wy)-R),positive);
   Zx=Lx-symmetric(beta*offset(wx+wH));
   Zy=Ly-symmetric(beta*offset(wy));
   I fy=F(Zy+beta*offset(wy));
   I Ey=wy*wy*wy/12*(Cy*(1-Cy)-beta*fy*(1-fy));
   I yy=F(y-v)+symmetric(wy*wy*Cy/24)+(X-W)/wy+symmetric(wy*wy*beta*beta*fy/24);
   Zy=restrict_to(Zy,L(yy));
   I Ea=symmetric(wa*wa/2);
   W=restrict_to(((y-x)*X+Ey+Ea-Ex)/(y-a),W);
   I U=-((a-p)*W+symmetric((wx*wx+wp*wp)/2)+Ea)/(x-p);
   I Bp=F(Zx+beta*(p+offset(wp)-x));
   I Bx=F(Zx+beta*offset(wx));
   I ax=restrict_to(Bx+U/wx,unit);
   I aa=restrict_to(F(a+offset(wa)-v)+W/wa,unit);
   I ap=restrict_to(Bp+(-W-U)/wp,unit);
   ap=restrict_to(ap,{aa.l,1});
   if(ap.h>.98){
     // Use x,a first if the estimated A occupation at p is too close to one.
     I Zax=L(ax),Zaa=L(aa);
     I alpha=(Zax-Zaa)/(x+offset(wx)-a-offset(wa));
     ap=restrict_to(ap,F(Zaa+alpha*(p+offset(wp)-a-offset(wa))));
   }
   I Lp=L(ap),La=L(aa);
   I alpha=restrict_to((La-Lp)/(a+offset(wa)-p-offset(wp)),positive);
   Zp=Lp-symmetric(alpha*offset(wp));
   Za=La-symmetric(alpha*offset(wa));
   restrict_to(ax,F(Za+alpha*(x+offset(wx)-a)));
 }
 return {Zp,Za,Zx,Zy,t};
}
using Mat=array<Box,5>;
struct R {
 Box b;
 Mat M;
 I power;
};
const double xx[]={0.12523340851146892,0.36783149899818019,0.58731795428661745,0.76990267419430469,0.90411725637047486,0.98156063424671925};
const double ww[]={0.24914704581340279,0.23349253653835481,0.20316742672306592,0.16007832854334623,0.10693932599531843,0.047175336386511827};
struct Band {I e,w;int i,j;};
const Band contacts[]={{x,wx,0,1},{p,wp,0,1},{a,wa,0,3},{y,wy,1,3},
  {x+(2*wx+wH)/4,wH/2,1,2},{x-(2*wx+wH)/4,wH/2,1,2},{d,wD,2,3}};
R evaluate(Box z){
 R r{};
 I h=h0+z[4],v=V+z[4];
 assert(((z[1]-z[0])/(a-p)).absmax()<5);
 assert(((z[3]-z[2])/(y-x)).absmax()<25);
 for(auto [e,w,i,j]:contacts)
 for(int k=0;k<6;k++)for(int s:{-1,1}){
   I E=e+s*decimal(xx[k])*w/2;
   I wt=w*decimal(ww[k])/2;
   I u=(E-p)/(a-p),q=(E-x)/(y-x);
   Box ds[4]={{1-u,u,0,0,0},{0,0,1-q,q,0},{0,0,0,0,-.5},{0,0,0,0,-1}};
   I L[4]={z[0]+u*(z[1]-z[0]),z[2]+q*(z[3]-z[2]),(E-h)/2,E-v};
   I f=F(L[i]),g=F(L[j]);
   I net=f-g;
   Box deriv;
   for(int l=0;l<5;++l)deriv[l]=-f*(1-f)*ds[i][l]+g*(1-g)*ds[j][l];
   for(int b:{i,j}){
     if(b==3)continue;
     I coeff=wt*(i==b?1:-1);
     if(b<2){
       for(int l=0;l<2;l++){
         int m=2*b+l;
         I row=coeff*(l?(E-(b?y:a)):I(1));
         r.b[m]=r.b[m]+row*net;
         for(int n=0;n<5;++n)r.M[m][n]=r.M[m][n]+row*deriv[n];
       }
     }else{
       r.power=r.power+coeff*net*(V-h0);
       r.b[4]=r.b[4]+coeff*(E-h)*net;
       for(int n=0;n<5;++n)r.M[4][n]=r.M[4][n]+coeff*((E-h)*deriv[n]-(n==4?net:I(0)));
     }
   }
 }

 I pad(-1e-23,1e-23);
 for(auto& x:r.b)x=x+pad;
 for(auto& row:r.M)for(auto& x:row)x=x+pad;
 r.power=r.power+pad;
 return r;
}
double mid(I a){return (a.l+a.h)*.5;}
Mat pre(Mat M){
 Mat A{};
 for(int i=0;i<5;i++)A[i][i]=1;
 for(int i=0;i<5;i++){
   double inv=1/mid(M[i][i]);
   assert(isfinite(inv));
   for(int k=0;k<5;k++){
     A[i][k]=mid(A[i][k])*inv;
     M[i][k]=mid(M[i][k])*inv;
   }
   for(int j=0;j<5;j++)if(j!=i){
     double c=mid(M[j][i]);
     for(int k=0;k<5;k++){
       A[j][k]=mid(A[j][k])-c*mid(A[i][k]);
       M[j][k]=mid(M[j][k])-c*mid(M[i][k]);
     }
   }
 }
 return A;
}
Box contract(Box B,bool verify){
 Box m;
 for(int i=0;i<5;++i)m[i]=mid(B[i]);
 auto f=evaluate(m);
 auto J=evaluate(B).M;
 f.M[4]=J[4]=Box{0,0,0,0,1};f.b[4]=0;for(int i=0;i<4;i++)f.M[i][4]=0;
 Mat A=pre(f.M);
 Box z=m;
 for(int i=0;i<4;i++){
   I norm;
   for(int k=0;k<5;k++)z[i]=z[i]-A[i][k]*f.b[k];
   for(int j=0;j<5;j++){
     I h=(i==j);
     for(int k=0;k<5;k++)h=h-A[i][k]*J[k][j];
     if(j<4)norm=norm+h.absmax();
     z[i]=z[i]+h*(B[j]-m[j]);
   }
   if(verify)assert(z[i].l>B[i].l && z[i].h<B[i].h && norm.h<1);
   z[i]=restrict_to(z[i],B[i]);
 }
 z[4]=B[4];
 return z;
}
Box solve4(Mat J,Box rhs){
 Mat M=J;M[4]=Box{0,0,0,0,1};for(int i=0;i<4;i++)M[i][4]=0;
 Mat K=pre(M);
 Box u{};
 I frob;
 for(int i=0;i<4;i++){
  I norm;
  for(int j=0;j<4;j++){
    I w=(i==j);
    for(int k=0;k<4;k++)w=w-K[i][k]*J[k][j];
    M[i][j]=w;
    norm=norm+w.absmax();
    u[i]=u[i]+K[i][j]*rhs[j];
  }
  frob=span(frob,norm);
 }
 assert(frob.h<.5);
 I radius;
 for(auto v:u)radius=span(radius,symmetric(2*v));
 Box z{},t{};
 for(int i=0;i<4;i++)z[i]=radius;
 for(int k=0;k<10;k++){
   for(int i=0;i<4;i++){
    t[i]=u[i];for(int j=0;j<4;j++)t[i]=t[i]+M[i][j]*z[j];
   }
   z=t;
 }
 return z;
}
struct Pair {I P,Q;};
Pair direct(I e,I w){
  Pair o{};
  for(int k=0;k<6;k++)for(int s:{-1,1}){
     I E=e+s*decimal(xx[k])*w/2;
     I wt=w*decimal(ww[k])/2;
     I g=wt*(F((E-h0)/2)-F(E-V));
     o.P=o.P+g*voltage;
     o.Q=o.Q+g*(E-h0);
  }
  I pad(-1e-23,1e-23);
  return {o.P+pad,o.Q+pad};
}
I score_derivative(Box b,Box u){
 I h=h0+b[4],v=V+b[4],res;
 for(auto [e,w,i,j]:contacts){
   if(i!=2&&j!=2)continue;
   for(int k=0;k<6;k++)for(int s:{-1,1}){
     I E=e+s*decimal(xx[k])*w/2;
     I wt=w*decimal(ww[k])/2;
     I q=(E-x)/(y-x);
     I f=F((E-h)/2),g=F(i==2?E-v:b[2]+q*(b[3]-b[2]));
     I zp=i==2?I(-1):u[2]+q*(u[3]-u[2]);
     I dj=f*(1-f)/2+g*(1-g)*zp;
     res=res+wt*((f-g)*kappa+(voltage-(E-h)*kappa)*dj);
   }
 }
 return res+I(-1e-23,1e-23);
}
int calls=0;
double peak=-1;
void bound(Box b,I target,int n){
 ++calls;
 assert(n<16);
 b=contract(b,true);
 assert(b[1].l>b[0].h && b[3].l>b[2].h);
 auto J=evaluate(b).M;
 Box rhs;
 for(int i=0;i<4;i++)rhs[i]=-J[i][4];
 Box u=solve4(J,rhs);u[4]=1;
 for(auto h:u)assert(h.absmax()<4);
 I sp=score_derivative(b,u);
 Box m=b;
 m[4]=mid(b[4]);
 for(int k=0;k<5;k++)m=contract(m,false);
 auto X=evaluate(m);
 I s=X.power-X.b[4]*kappa+sp*(b[4]-m[4]);
 if(s.h<target.l){
    peak=max(peak,s.h);return;
 }
 auto l=b,r=b;
 l[4].h=r[4].l=m[4].l;
 for(int i=0;i<4;i++){
    I q=b[i]+I(-1e-5,1e-5);
    l[i]=r[i]=q;
 }
 bound(l,target,n+1);bound(r,target,n+1);
}
int tests=0,escape=0;
void prune(I t,I X,int n){
  ++tests;
  try{
    project(t,X);
    if(n>15) {
      printf("surviving exterior"); t.print();X.print();puts("");
      assert(false);
    }
  }catch(empty_box&){return;}
  auto l=X,r=X;
  l.h=r.l=mid(X);
  prune(t,l,n+1);
  prune(t,r,n+1);
}
// First exclude r in [3,8]. Outside this interval use bare Carnot
// to show that only t in [-4,2] matters. Away from the central strip
// project the particle currents necessary for the score to reach target.
void exterior(I target){
 I ex=(wx+wH)*wH/2;
 assert(ex.h<1.6e-9);
 assert((voltage*ex*(1-2*kappa)/(2*voltage-3)).h<3e-9);
 I upper=I(8);assert((voltage/kappa).h<8);
 assert((voltage*ex*(1-2*kappa)/(upper-2*voltage)).h<3e-9);
 for(int k=3000;k<8000;k++){
   I r=I(k,k+1)/1000;
   I cap=wH*(F((r+offset(wH+wx))/2)-F(y-x+r+offset(wy)-voltage)+wa/wy);
   I z=r-x+d+offset(wD);
   I direct=wD*(voltage-z*kappa)*(F(z/2)-F(z-voltage));
   I middle=span(I(0),(voltage-r*kappa)*I(0,max(0.,cap.h))+ex*kappa);
   assert((direct+middle).h<target.l);
 }
 I delta=I(16)/100;
 assert((d-h0+offset(wD)+4).l>(voltage/kappa).h);
 assert((d-h0+offset(wD)-2).h<2*voltage.l);
 assert(target.l>decimal(3e-9).h);
 for(int k=-4000;k<2000;k++){
   if(k>=-160 && k<160)continue;
   I t=I(k,k+1)/1000;
   I z=d-h0-t+offset(wD);
   I direct=wD*(voltage-z*kappa)*(F(z/2)-F(z-voltage));
   if((direct+decimal(3e-9)).h<target.l)continue;
   ++escape;
   I r=x-h0-t;
   assert(r.l>8);
   I minX=-ex/(r-2*voltage);
   I X0=wH*F((r+offset(wx+wH))/2);
   I err=(2*X0-minX)*(wx+wH)/2;
   I maxX=(direct-target+err*kappa)/(r*kappa-voltage);
   if(minX.l<=maxX.h)prune(t,I(minX.l,maxX.h),0);
 }
 printf("exterior panels %d tests %d\n",escape,tests);
 I r=x-h0+offset(2*delta);
 assert((ex/(r-2*voltage)).h<decimal(1e-9).l);
 assert((wH*F((r+offset(wx+wH))/2)).h<decimal(120e-9).l);
}
int main(){
 auto old=direct(decimal(2.73725848),decimal(2.35362e-6));
 auto add=direct(d,wD);
 I P=I(196.56253614,196.56253619)/1000000000-old.P+add.P;
 I Q=I(1237.66822174,1237.66822179)/1000000000-old.Q+add.Q;
 I S=P-kappa*Q;
 I target=decimal(4.293664e-9);
 exterior(target);
 printf("cycle P, Q, P-kappa*Q"); P.print();Q.print();S.print();puts("");
 assert(P.l>decimal(4.652000130e-7).h && P.h<decimal(4.652000131e-7).l);
 assert(Q.l>decimal(2.0039392181e-6).h && Q.h<decimal(2.0039392183e-6).l);
 assert(S.l>decimal(4.2939928e-9).h);
 assert((S-target).l>(P*decimal(7.06e-7)).h);
 int keep=0,j=0,n=0;
 for(int i=-160;i<160;i++) {
   I t=I(i,i+1)/1000;
   Box hull;bool found=false;
   for(int k=-2;k<240;k++){
     I X=I(k,k+1)/2000000000;
     try {
       auto b=project(t,X);keep++;
       for(int z=0;z<3;z++)b=contract(b,false);
       for(int h=0;h<5;h++)hull[h]=found?span(hull[h],b[h]):b[h];
       found=true;j++;
     }catch(empty_box&){}
   }
   assert(found);n++;
   for(int k=0;k<4;k++)hull[k]=hull[k]+I(-1e-4,1e-4);
   bound(hull,target,0);
 }
 printf("largest central upper bound %.14g over %d tests\n",peak,calls);printf("surviving boxes after projection %d and contraction %d, panels %d\n",keep,j,n);
}
