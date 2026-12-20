// Direct and probe comparison against the convex hull of all equilibria.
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
 void print()const{printf(" [%.16g,%.16g]",l,h);}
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
struct coarse_box{};
I zlog(double f){
 if(!(f>1e-10 && f<.995))throw coarse_box{};
 double t=log((1-f)/f);
 I b(t-1e-10,t+1e-10);
 assert(logistic(b.l).l>f && logistic(b.h).h<f);
 return b;
}
I L(I f){return {zlog(f.h).l,zlog(f.l).h};}
const I x=decimal(11.5790355);
const I p=decimal(4.94734489);
const I a=decimal(5.6047358);
const I y=decimal(11.6537908);
const I wx=decimal(7.84798e-08);
const I wp=decimal(3.96341e-11);
const I wa=decimal(2.07391e-10);
const I wH=decimal(1.13318e-06);
const I wy=decimal(0.000760571);
const I h0=decimal(-0.78);
const I V=decimal(-1.33);
const I d=decimal(-3.29435295),wD=decimal(5.392920131e-08);
const I voltage=V-h0;
const I unit(0,1),positive(0,INFINITY);
using Box=array<I,6>;
Box project(I t,I c,I X){
 I h=h0+t,v=V+c;
 I R=x+offset(wx+wH),J=F((R-h)/2);
 I Ex=symmetric((2*wH*J-X)*(wH+wx)/2);
 I bX=restrict_to(J-X/wH,unit);
 I W=symmetric(wa);
 I Cy=F(y+offset(wy)-v);
 I Zp,Za,Zx,Zy;
 I capW=((y-x)*X+wy*wy*wy*Cy/12+symmetric(wa*wa/2)-Ex)/(y-a);
 W=restrict_to(W,{-wa.h,capW.h});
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
   aa=restrict_to(aa,{ax.l,1});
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
 return {Zp,Za,Zx,Zy,t,c};
}
using Mat=array<Box,6>;
struct R {
 Box b;
 Mat M;
 I power;
};
const double xx[]={0.076526521133497338,0.22778585114164507,0.37370608871541955,0.51086700195082713,0.63605368072651502,0.7463319064601508,0.83911697182221878,0.91223442825132595,0.96397192727791381,0.99312859918509488};
const double ww[]={0.15275338713072584,0.14917298647260374,0.14209610931838204,0.13168863844917664,0.11819453196151841,0.10193011981724044,0.083276741576704755,0.062672048334109068,0.040601429800386939,0.017614007139152118};
struct Band {I e,w;int i,j;};
const Band contacts[]={{x,wx,0,1},{p,wp,0,1},{a,wa,0,3},{y,wy,1,3},
  {x+(2*wx+wH)/4,wH/2,1,2},{x-(2*wx+wH)/4,wH/2,1,2},{decimal(-3.29435295),decimal(5.392920131e-08),2,3},{decimal(-8.77380515),decimal(1.52478079e-08),2,3}};
R evaluate(Box z,bool output=false){
 R r{};
 I h=h0+z[4],v=V+z[5];
 assert(((z[1]-z[0])/(a-p)).absmax()<8);
 assert((((z[3]-z[2])/(y-x))*wy*3).absmax()<1.56);
 for(auto [e,w,i,j]:contacts)
 for(int k=0;k<10;k++)for(int s:{-1,1}){
   if(i==2&&!output)continue;
   I E=e+s*decimal(xx[k])*w/2;
   I wt=w*decimal(ww[k])/2;
   I u=(E-p)/(a-p),q=(E-x)/(y-x);
   Box ds[4]={{1-u,u,0,0,0},{0,0,1-q,q,0},{0,0,0,0,-.5},{0,0,0,0,0,-1}};
   I L[4]={z[0]+u*(z[1]-z[0]),z[2]+q*(z[3]-z[2]),(E-h)/2,E-v};
   I f=F(L[i]),g=F(L[j]);
   I net=f-g;
   Box deriv;
   for(int l=0;l<6;++l)deriv[l]=-f*(1-f)*ds[i][l]+g*(1-g)*ds[j][l];
   for(int b:{i,j}){
     if(b==3)continue;
     I coeff=wt*(i==b?1:-1);
     if(b<2){
       for(int l=0;l<2;l++){
         int m=2*b+l;
         I row=coeff*(l?(E-(b?y:a)):I(1));
         r.b[m]=r.b[m]+row*net;
         for(int n=0;n<6;++n)r.M[m][n]=r.M[m][n]+row*deriv[n];
       }
     }else{
       r.power=r.power+coeff*net*(v-h);
       r.b[4]=r.b[4]+coeff*(E-h)*net;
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
 for(int i=0;i<4;i++)A[i][i]=1;
 for(int i=0;i<4;i++){
   double inv=1/mid(M[i][i]);
   assert(isfinite(inv));
   for(int k=0;k<4;k++){
     A[i][k]=mid(A[i][k])*inv;
     M[i][k]=mid(M[i][k])*inv;
   }
   for(int j=0;j<4;j++)if(j!=i){
     double c=mid(M[j][i]);
     for(int k=0;k<4;k++){
       A[j][k]=mid(A[j][k])-c*mid(A[i][k]);
       M[j][k]=mid(M[j][k])-c*mid(M[i][k]);
     }
   }
 }
 return A;
}
Box contract(Box B,bool verify){
 Box m;
 for(int i=0;i<6;++i)m[i]=mid(B[i]);
 auto f=evaluate(m);
 auto J=evaluate(B).M;

 Mat A=pre(f.M);
 Box z=m;
 for(int i=0;i<4;i++){
   I norm;
   for(int k=0;k<4;k++)z[i]=z[i]-A[i][k]*f.b[k];
   for(int j=0;j<6;j++){
     I h=(i==j);
     for(int k=0;k<4;k++)h=h-A[i][k]*J[k][j];
     if(j<4)norm=norm+h.absmax();
     z[i]=z[i]+h*(B[j]-m[j]);
   }
   if(verify)assert(z[i].l>B[i].l && z[i].h<B[i].h && norm.h<1);
   z[i]=restrict_to(z[i],B[i]);
 }
 z[4]=B[4]; z[5]=B[5];
 return z;
}
Box solve4(Mat J,Box rhs){
 Mat M=J;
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
  for(int k=0;k<10;k++)for(int s:{-1,1}){
     I E=e+s*decimal(xx[k])*w/2;
     I wt=w*decimal(ww[k])/2;
     I g=wt*(F((E-h0)/2)-F(E-V));
     o.P=o.P+g*voltage;
     o.Q=o.Q+g*(E-h0);
  }
  I pad(-1e-23,1e-23);
  return {o.P+pad,o.Q+pad};
}
const I ex=(wx+wH)*wH/2;
const I scale=I(8)/100;
int extCount=0;
int totalproj=0;
bool possible(I t,I c,I X,int depth=0){
 ++totalproj;
 try{
   project(t,c,X);
 }catch(empty_box&){return false;}
 catch(coarse_box&){}
 if(depth>=11)return true;
 return possible(t,c,I(X.l,mid(X)),depth+1) || possible(t,c,I(mid(X),X.h),depth+1);
}
// Upper bound only. The contributions themselves may be negative.
I bare_upper(I r,I V0,int sign){
 I H=F((r+offset(wx+wH))/2);
 I cap(0,(wH*decimal(.3)).h);
 I q=-sign*(r-2*V0);
 if(q.l>0)cap.h=min(cap.h,(sign*V0*ex/q).h);
 I eps=(wx*wx+wp*wp+wa*wa)/(2*(x-p));
 I eta=(a-p)/(x-p);
 I Ca=F(a+offset(wa)-x+r-V0);
 I Cy=F(y+offset(wy)-x+r-V0);
 if(sign<0){
   // Complementary occupations at negative current.
   I W=(wp*(1-H)+eps)/(1-eta);
   I co(0,min(.25,(1-Cy).h));
   I X=((y-a)*W+wy*wy*wy/12*co+wa*wa/2+2*ex*(1-H))/(y-x);
   cap.h=min(cap.h,(-V0*X).h);
 }else{
   I W=(1-Ca+eps/wp)/(1/wa+(1-eta)/wp);
   I den=y-wy/2-x-(wx+wH)/2;
   I beta=(y+wy/2-x+r-V0-(r-(wx+wH)/2)/2)/den;
   I X=wH*H;
   if(beta.h<0)X.h=min(X.h,wa.h);
   else{
     beta.l=0;
     for(int k=0;k<3;k++){
        I by=H;
        I t=1-wy*beta;
        if(t.l>0)by.h=min(by.h,((Cy+(I(0,X.h)+wa)/wy)/t).h);
        by.l=0;
        I rhs=((y-a)*W+wy*wy*wy/12*beta*by+wa*wa/2+2*ex*H)/(y-x);
        X.h=min(X.h,max(wa.h,rhs.h));
     }
   }
   cap.h=min(cap.h,(V0*I(0,X.h)).h);
 }
 return cap;
}
I direct_bound(I h,I V0,bool refine){
 I o;
 for(auto [e,w,i,j]:contacts)if(i==2){
   I z=e-h,R=z+offset(w);
   if(!refine)o=o+w*V0*(F(R/2)-F(R-V0));
   else{
     I m=mid(z),v=mid(V0);
     I c=w*v*(F(m/2)-F(m-v));
     I error=symmetric(5*w*w*w*v/(16*24));
     I f=F(R/2),g=F(R-V0);
     I dh=w*V0*(g*(1-g)-f*(1-f)/2);
     I dv=w*(f-g-V0*g*(1-g));
     o=o+c+error+dh*(z-m)+dv*(V0-v);
   }
 }
 return o;
}
// z and W are reflected together if the voltage is negative.
void exterior(I z,I W,int sign,I goal,int n=0){
 ++extCount;
 assert(n<=40);


 I h=d-sign*z;
 I V0=sign*W;
 I t=h-h0,u=h+V0-V;
 if(t.absmax()<scale.l && u.absmax()<scale.l)return;
 I r=x-h;
 I cap=bare_upper(r,V0,sign);
 if((direct_bound(h,V0,false)+cap).h<goal.l)return;
 I dir=direct_bound(h,V0,true);
 if((dir+cap).h<goal.l)return;
 if(sign<0 && n>=17 && W.l>0 && (r-2*V0).l>0){
   I X(- (ex/(r-2*V0)).h,min((wH*F((r+offset(wx+wH))/2)).h,((dir-goal)/W).h));
   if(X.l>X.h || !possible(t,u,X))return;
 }
 if(z.h-z.l>W.h-W.l){
    exterior(I(z.l,mid(z)),W,sign,goal,n+1);
    exterior(I(mid(z),z.h),W,sign,goal,n+1);
 }else{
    exterior(z,I(W.l,mid(W)),sign,goal,n+1);
    exterior(z,I(mid(W),W.h),sign,goal,n+1);
 }
}
// Total derivative along the implicitly defined steady solution.
I derivative(Box b,Box u,int l){
 I h=h0+b[4],v=V+b[5],res;
 for(auto [e,w,i,j]:contacts){
   if(i!=2&&j!=2)continue;
   for(int k=0;k<10;k++)for(int s:{-1,1}){
     I E=e+s*decimal(xx[k])*w/2;
     I wt=w*decimal(ww[k])/2;
     I q=(E-x)/(y-x);
     I f=F((E-h)/2),g=F(i==2?E-v:b[2]+q*(b[3]-b[2]));
     I zp=i==2?I(l==5?-1:0):u[2]+q*(u[3]-u[2]);
     I dj=(l==4?f*(1-f)/2:I(0))+g*(1-g)*zp;
     res=res+wt*((l==4?I(-1):I(1))*(f-g)+(v-h)*dj);
   }
 }
 return res+I(-1e-23,1e-23);
}
int calls=0,keep=0,survive=0;
double peak=-1;
// Enclose the equilibrium power by independent lead derivatives.
void bound(Box b,I goal,int n){
 ++calls;
 assert(n<40);
 b=contract(b,true);
 assert(b[1].l>b[0].h && b[3].l>b[2].h);
 auto J=evaluate(b).M;
 Box m=b;
 I error;
 for(int l=4;l<6;l++){
   Box rhs;
   for(int i=0;i<4;i++)rhs[i]=-J[i][l];
   Box u=solve4(J,rhs);
   for(auto q:u)assert(q.absmax()<10);
   m[l]=mid(b[l]);
   error=error+derivative(b,u,l)*(b[l]-m[l]);
 }
 for(int k=0;k<4;k++)m=contract(m,false);
 auto X=evaluate(m,true);
 I score=X.power+error;
 if(score.h<goal.l){
    peak=max(peak,score.h);return;
 }
 int j=(b[4].h-b[4].l>b[5].h-b[5].l)?4:5;
 auto l=b,r=b;
 l[j].h=r[j].l=m[j].l;
 for(int i=0;i<4;i++){
    I q=b[i]+I(-1e-5,1e-5);
    l[i]=r[i]=q;
 }
 bound(l,goal,n+1);bound(r,goal,n+1);
}
// Central square in the two lead potentials.
void interior(I goal) {
 I r=x-h0+offset(2*scale),V0=voltage+offset(4*scale);
 assert((V0).h<0);
 assert((V0*ex/(r-2*V0)).absmax()<decimal(1e-9).l);
 assert((ex/(r-2*V0)).h<decimal(1e-9).l);
 assert((wH*F((r+offset(wx+wH))/2)).h<decimal(3e-9).l);
 int panes=0;
 for(int i=-20;i<20;i++){

   for(int j=-20;j<20;j++){
     I t=I(i,i+1)/250,c=I(j,j+1)/250;
     I v=voltage+c-t;
     I test=direct_bound(h0+t,v,true)+decimal(1e-9);
     if(test.h<goal.l)continue;
     I X(-decimal(1e-9).h,min(decimal(3e-9).h,((test-decimal(1e-9)-goal)/(-v)).h));
     if(X.l>X.h||!possible(t,c,X))continue;
     Box hull;bool found=false;
     for(int k=-50;k<150;k++){
       I X=I(k,k+1)/50000000000.;
       try {
         auto b=project(t,c,X);keep++;
         for(int z=0;z<3;z++)b=contract(b,false);
         for(int h=0;h<6;h++)hull[h]=found?span(hull[h],b[h]):b[h];
         found=true;survive++;
       }catch(empty_box&){}
     }
     assert(found);panes++;
     for(int k=0;k<4;k++)hull[k]=hull[k]+I(-1e-3,1e-3);
     bound(hull,goal,0);
   }

 }
 printf("central passes %d %d %d, total tests %d, peak %.16g\n",panes,keep,survive,calls,peak);
}
#ifndef NO_DRIVER
int main(){
 I X=I(2.26371,2.26373)/1000000000;
 I P=voltage*X;
 for(auto [e,w,i,j]:contacts)if(i==2)P=P+direct(e,w).P;
 I target=decimal(1.80271626e-09);
 assert(P.l>decimal(1.8218768e-9).h && P.h<decimal(1.821888e-9).l);
 assert((P-target).l>(P*decimal(0.01)).h);
 printf("cycle P, threshold");P.print();target.print();puts("");fflush(stdout);
 for(int m:{1,-1})exterior(I(-48,48),I(0,16),m,target);
 printf("exterior tests %d (%d projections)\n",extCount,totalproj);fflush(stdout);
 interior(target);
}

#endif
