#include <complex>
#include <cmath>
#include <vector>
using z=std::complex<double>;
struct Mat { z a[4][4]; };
struct Vec { z u[4]; };
extern "C" void forward(int N,int D,const double*x,const double*aa,const double*bb,const Vec*U,const Mat*base,Mat*M,Vec*yy,double*T) {
 for(int n=0;n<N;n++){
   Mat *out=M+(D+1)*n;
   *out=*base;
   for(int d=0;d<D;d++) {
     auto u=U[d].u;
     auto y=yy[n*D+d].u;
     const double h=x[n]-aa[d],b=bb[d];
     z c(0,-2*b); c/=z(h,b);
     for(int j=0;j<4;j++){
       z t=0.;
       for(int i=0;i<4;i++) t+=std::conj(u[i])*out[d].a[i][j];
       y[j]=t;
     }
     for(int i=0;i<4;i++){
       z t=c*u[i];
       for(int j=0;j<4;j++)out[d+1].a[i][j]=out[d].a[i][j]+t*y[j];
     }
   }
   for(int i=0;i<4;i++)for(int j=0;j<4;j++) T[n*16+i*4+j]=std::norm(out[D].a[i][j]);
 }
}
extern "C" void backward(int N,int D,const double*x,const double*aa,const double*bb,const Vec*U,const Mat*M,const Vec*yy,const double*L0,double*da,double*db,Vec*du,Mat*dM) {
 for(int n=0;n<N;n++){
   const Mat *out=M+(D+1)*n;
   Mat L;
   for(int i=0;i<4;i++)for(int j=0;j<4;j++)L.a[i][j]=2*L0[16*n+4*i+j]*out[D].a[i][j];
   for(int d=D-1;d>=0;d--) {
     auto u=U[d].u;
     auto y=yy[n*D+d].u;
     const double h=x[n]-aa[d],b=bb[d];
     z iq=1./z(h,b), c=z(0,-2*b)*iq;
     z v[4],t=0.;
     for(int j=0;j<4;j++){
       v[j]=0.;
       for(int i=0;i<4;i++)v[j]+=std::conj(u[i])*L.a[i][j];
       t+=std::conj(v[j])*y[j];
     }
     da[d]+=(t*c*iq).real();
     db[d]+=(t*z(0,-2*h)*iq*iq).real();
     for(int i=0;i<4;i++) {
       z p=0.,q=0.;
       for(int j=0;j<4;j++) {
         p+=L.a[i][j]*std::conj(y[j]);
         q+=out[d].a[i][j]*std::conj(v[j]);
       }
       du[d].u[i]+=std::conj(c)*p+c*q;
       z g=std::conj(c)*u[i];
       for(int j=0;j<4;j++) L.a[i][j]+=g*v[j];
     }
   }
   for(int i=0;i<4;i++)for(int j=0;j<4;j++)dM->a[i][j]+=L.a[i][j];
 }
}
