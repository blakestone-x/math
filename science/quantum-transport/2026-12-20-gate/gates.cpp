// Case A. Exclude all nonnegative-power equilibria outside two local charts.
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
 void print()const{printf(" [%.10g,%.10g]",l,h);}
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
const I wH=decimal(5.462084841e-5), d=decimal(2.73725848);
I wD;
const I h0(-.8498153848144271,-.8498153848144259), V=decimal(.9437215466);
I Q;
const I unit(0,1),positive(0,INFINITY);
using Box=array<I,5>;
Box project(I t){
 I h=h0+t,v=V+t;
 I D=d+offset(wD),Ed=symmetric((wD*wD)/2);
 I Id=wD*(F((D-h)/2)-F(D-v));
 I R=x+offset(wx+wH),J=F((R-h)/2);
 I X,Ex=symmetric((wx+wH)*wH/2);
 for(int rep=0;rep<2;rep++){
   X=(Q-(d-h)*Id-Ed-Ex)/(x-h);
   if((X+Id).h<0)throw empty_box{};
   Ex=symmetric((2*wH*J-X)*(wH+wx)/2);
 }
 I bX=restrict_to(J-X/wH,unit);
 I W=symmetric(wa);
 I Cy=F(y+offset(wy)-v);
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
  {x+(2*wx+wH)/4,wH/2,1,2},{x-(2*wx+wH)/4,wH/2,1,2},{d,0,2,3}};
R evaluate(Box z,Box tangent=Box{},bool second=false){
 R r{};
 I h=h0+z[4],v=V+z[4];
 assert(((z[1]-z[0])/(a-p)).absmax()<5);
 assert(((z[3]-z[2])/(y-x)).absmax()<25);
 for(auto [e,w,i,j]:contacts)
 for(int k=0;k<6;k++)for(int s:{-1,1}){
   if(i==2)w=wD;
   I E=e+s*decimal(xx[k])*w/2;
   I wt=w*decimal(ww[k])/2;
   I u=(E-p)/(a-p),q=(E-x)/(y-x);
   Box ds[4]={{1-u,u,0,0,0},{0,0,1-q,q,0},{0,0,0,0,-.5},{0,0,0,0,-1}};
   I L[4]={z[0]+u*(z[1]-z[0]),z[2]+q*(z[3]-z[2]),(E-h)/2,E-v};
   I f=F(L[i]),g=F(L[j]);
   I net=f-g;
   Box deriv;
   for(int l=0;l<5;++l)deriv[l]=-f*(1-f)*ds[i][l]+g*(1-g)*ds[j][l];
   I jdot;
   if(second){
    I vi,vj;
    for(int l=0;l<5;l++){
       vi=vi+ds[i][l]*tangent[l];vj=vj+ds[j][l]*tangent[l];
    }
    jdot=-vi*f*(1-f)+vj*g*(1-g);
    net=vi*vi*f*(1-f)*(1-2*f)-vj*vj*g*(1-g)*(1-2*g);
   }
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
       r.b[4]=r.b[4]+coeff*((E-h)*net-2*jdot);
       for(int n=0;n<5;++n)r.M[4][n]=r.M[4][n]+coeff*((E-h)*deriv[n]-(n==4?net:I(0)));
     }
   }
 }
 if(!second)r.b[4]=r.b[4]-Q;
 I pad=second?I(-1e-20,1e-20):I(-1e-23,1e-23);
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
Box contract(Box B,bool verify=false,bool fixed=false){
 Box m;
 for(int i=0;i<5;++i)m[i]=mid(B[i]);
 auto f=evaluate(m);
 auto J=evaluate(B).M;
 if(fixed){f.M[4]=J[4]=Box{0,0,0,0,1};f.b[4]=0;for(int i=0;i<4;i++)f.M[i][4]=0;}
 Mat A=pre(f.M);
 Box z=m;
 for(int i=0;i<5;i++){
   I norm;
   for(int k=0;k<5;k++)z[i]=z[i]-A[i][k]*f.b[k];
   for(int j=0;j<5;j++){
     I h=(i==j);
     for(int k=0;k<5;k++)h=h-A[i][k]*J[k][j];
     if(!fixed || j<4)norm=norm+h.absmax();
     z[i]=z[i]+h*(B[j]-m[j]);
   }
   if(fixed && i==4)continue;
   if(verify)assert(z[i].l>B[i].l && z[i].h<B[i].h && norm.h<1);
   z[i]=restrict_to(z[i],B[i]);
 }
 if(fixed)z[4]=B[4];
 return z;
}
void print(Box b){for(auto v:b)v.print();puts("");}
void stability(Box b,bool stable){
 auto J=evaluate(b).M;
 Mat G{};
 for(int i:{0,2}){
  I L=i?x:p,H=i?y:a;
  I T=(H-L)/(b[i+1]-b[i]);
  I v=-T*b[i+1];
  I variance=I(3.28986813369644,3.28986813369646)*T*T;
  G[i][i]=-T*v/(H-L);
  G[i][i+1]=T-G[i][i];
  G[i+1][i]=-T*(v*v+variance)/(H-L);
  G[i+1][i+1]=T*v-G[i+1][i];
 }
 array<int,4> perm={0,1,2,3};
 Box P{};
 do{
   int sign=1;
   for(int i=0;i<4;i++)for(int j=0;j<i;j++)if(perm[i]<perm[j])sign*=-1;
   Box q{};
   q[0]=sign;
   for(int i=0;i<4;++i){
    I a=G[i][perm[i]],c=-1e9*J[i][perm[i]];
    for(int j=i+1;j>0;--j)q[j]=c*q[j]+a*q[j-1];
    q[0]=q[0]*c;
   }
   for(int i=0;i<5;i++)P[i]=P[i]+q[i];
 }while(next_permutation(perm.begin(),perm.end()));
 print(P);
 I D=P[3]*P[2]*P[1]-P[4]*P[1]*P[1]-P[3]*P[3]*P[0];
 D.print();puts("");
 for(auto v:P)assert(v.l>0);
 if(stable)assert(D.l>70000);
 else assert(D.h< -200);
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
void concavity(Box b) {
 for(int i=0;i<4;i++)b[i]=b[i]+I(-.0002,.0002);
 print(b);
 b=contract(b,true,true);
 print(b);
 assert(b[1].l>b[0].h && b[3].l>b[2].h);
 auto J=evaluate(b).M;
 Box rhs;
 for(int i=0;i<4;i++)rhs[i]=-J[i][4];
 Box z=solve4(J,rhs);z[4]=1;
 print(z);
 for(auto q:z)assert(q.absmax()<4);
 auto hess=evaluate(b,z,true).b;
 Box z2=solve4(J,hess);
 I q=hess[4];
 for(int i=0;i<4;i++)q=q-J[4][i]*z2[i];
 q.print();puts("");
 assert(q.l> -1.25e-7 && q.h< -1.15e-7);
}
enum Study { finite_orbit, onset, critical };
void run(Study goal){
 Q=goal==finite_orbit?I(1.237668220e-6,1.237668224e-6):I(1.23832314131e-6,1.23832314133e-6);
 wD=goal==critical?I(2.3506731478e-6,2.3506731481e-6):decimal(2.35362e-6);
 // Global tails. Upper heat bound for t <= -10.
 I X=x+offset(wx+wH),E=d+offset(wD);
 I qmax=(X-h0+10)*wH*F((X-h0+10)/2)+(E-h0+10)*wD*F((E-h0+10)/2);
 assert(qmax.h<Q.l);
 // Positive total current for t >= 9.05 forces X-current positive.
 assert(((X-h0-I(905,905)/100)/2-(y+offset(wy)-V-I(905,905)/100)).l>0);
 for(int k=905;k<1250;++k){
    I t=I(k,k+1)/100;
    I Id=wD*(F((E-h0-t)/2)-F(E-V-t));
    assert(Id.h< -wa.h);
 }
 assert((X-h0-12.5).h<0);
 I dmax=(x-d)*wD*F((h0+12.5-E)/2)+((wx+wH)*wH+wD*wD)/2;
 assert(dmax.h<Q.l);
 int n=0,j=0;
 Box merge[2];
 bool found[]={false,false};
 for(int i=-10000;i<9050;++i)for(int z=0;z<((i>=-20 && i<10)?10:1);z++){
   try{
     auto b=project((i>=-20 && i<10)?I(10*i+z,10*i+z+1)/10000:I(i,i+1)/1000);n++;
     for(int k=0;k<3;k++)b=contract(b,false,true);
     for(int k=0;k<12;k++){
       if(goal==critical && b[4].absmax()<=.00090001)break;
       b=contract(b);
     }

     int which=mid(b[4])>-.005;
     for(int k=0;k<5;k++)merge[which][k]=found[which]?span(merge[which][k],b[k]):b[k];
     found[which]=true;
     ++j;
   }catch(empty_box&){}
 }
 printf("kept %d %d\n",n,j);
 assert(found[1]);
 if(goal==critical){
   assert(!found[0]);
   assert(merge[1][4].absmax()<=.00090001);
   concavity(merge[1]);
   return;
 }
 assert(found[0]);
 for(int k=0;k<2;k++){
   auto b=merge[k];
   for(auto& q:b)q=q+symmetric(goal==finite_orbit?2e-7:3e-6);
   print(b);
   b=contract(b,true);
   print(b);
   assert(b[1].l>b[0].h && b[3].l>b[2].h);
   auto P=evaluate(b).power;
   P.print();puts("");
   if(goal==finite_orbit){
     if(k){
       assert(b[4].l>.0846645 && b[4].h<.0846649);
       assert(P.l>1.625806e-7 && P.h<1.625809e-7);
     }else{
       assert(b[4].l>-.120339 && b[4].h<-.1203385);
       assert(P.l>1.966111e-7 && P.h<1.966114e-7);
     }
     stability(b,k);
   }else if(!k){
     assert(b[4].l>-.011076 && b[4].h<-.011074);
     assert(P.l>1.79729e-7 && P.h<1.79730e-7);
     stability(b,false);
   }else{
     assert(b[4].absmax()<1e-6 && P.l>0);
   }
 }
}
int main(){
 puts("finite-orbit heat");
 run(finite_orbit);
 puts("ordinary onset");
 run(onset);
 puts("critical onset");
 run(critical);
}
