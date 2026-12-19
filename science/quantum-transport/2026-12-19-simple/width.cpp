// First-harmonic logit and temperature tests.
#include "interval.hpp"

C trigamma(C x){
    C ans;
    for(int j=0;j<12;j++){
       C w(x.a+j,x.b);
       ans=ans+square(rev(w));
    }
    C w=rev(C(x.a+12,x.b)),w2=square(w);
    C a=w2*0.5+w;
    C t=w;
    for(int j=0;j<7;j++){
       t=t*w2;
       a=a+t*B2[j];
    }
    return ans+a+C(sym(4e-18),sym(4e-18));
}
using Vec=array<I,5>;
Vec moments(I d,I r,I y){
    C z((1+d/pi)*.5,(y+r*d)/(2*pi));
    C h=trigamma(z)*inv(2*pi);
    Vec u;
    u[0]=h.a/d;
    u[1]=r*h.a+h.b;
    I a=2*r*d, b=(1+sq(r))*sq(d);
    u[2]=1+a*u[1]-b*u[0];
    u[3]=-y+a*u[2]-b*u[1];
    u[4]=sq(y)+sq(pi)/3+a*u[3]-b*u[2];
    return u;
}
// Hard lower endpoint. Replace u0 by a lower bound, as it multiplies a nonnegative square.
Vec nearZero(I d,I r,I y){
    C z((1+d/pi)*.5,(y+r*d)/(2*pi));
    C h=trigamma(z)*inv(2*pi);
    Vec u;
    u[0]=h.a/d.h;
    u[1]=r*h.a+h.b;
    I a=2*r*d, b=(1+sq(r))*sq(d);
    u[2]=1+a*u[1]-(1+sq(r))*d*h.a;
    u[3]=-y+a*u[2]-b*u[1];
    u[4]=sq(y)+sq(pi)/3+a*u[3]-b*u[2];
    return u;
}
// Large d. Argument z=1/d.
Vec far(I z,I r,I y){
    I G[12],L[12];
    L[0]=1;
    I t=1;
    for(int j=1;j<=5;j++){
        t=t*sq(pi);
        L[2*j]=((1<<(2*j))-2)*t*B2[j-1]*(j%2==1 ? 1:-1);
    }
    for(int m=0;m<=11;m++){
        G[m]=L[0];
        int c=1;
        for(int j=1;j<=m;j++){
            c=c*(m-j+1)/j;
            G[m]=G[m]*(-y)+c*L[j];
        }
    }
    Vec u;
    I D=inv(1+sq(r)),prev=0,coeff=1;
    I zp=1;
    for(int j=0;j<8;j++){
        for(int k=0;k<5;k++)u[k]=u[k]+coeff*zp*G[k+j];
        I next=(2*r*coeff-prev)*D;
        prev=coeff;coeff=next;
        zp=zp*z;
    }
    I fac=40320; // 8!
    for(int j=0;j<5;j++){
        I err=zp*(1+sq(r))*10*fac*(9+8*z*(9+j));
        u[j]=u[j]+sym(err.h);
        fac=fac*(9+j);
    }
    return u;
}
bool pos(const Vec &p,int depth){
    bool all=true;
    for(auto x:p)if(!(x.l>0))all=false;
    if(all)return true;
    if(depth==0 || p[0].l<=0 || p[4].l<=0)return false;
    Vec l,h;
    l[0]=p[0];h[4]=p[4];
    Vec b=p;
    for(int j=1;j<=4;++j){
       for(int i=0;i<=4-j;i++)b[i]=(b[i]+b[i+1])*.5;
       l[j]=b[0];h[4-j]=b[4-j];
    }
    return pos(l,depth-1)&&pos(h,depth-1);
}
// S=(u0+2x u1+x^2 u2)(u2+2x u3+x^2 u4)*ratio-(u1+2x u2+x^2 u3)^2
bool cert(const Vec &u,I ratio,I var=0){
    if(ratio.l<=0)return false;
    Vec p;
    for(int j=0;j<=2;j++)for(int k=0;k<=2;k++)
          p[j+k]=p[j+k]+(ratio*u[j]*u[k+2]-u[j+1]*u[k+1]-var*u[j]*u[k])*
          ((j==1?2:1)*(k==1?2:1));
    p[1]=p[1]/4;p[2]=p[2]/6;p[3]=p[3]/4;
    if(!pos(p,8))return false;
    p[1]=-p[1];p[3]=-p[3];
    return pos(p,8);
}
double mid(I x){return .5*(x.l+x.h);}
double width(I x){return x.h-x.l;}
int A,L;
I slope(I y){return I(1000)/(I(A)-L*y);}
long long total=0;
int maxdepth=0;
bool loop(I y,I r,I d,int mode,int depth){
    ++total;
    maxdepth=max(maxdepth,depth);
    Vec u;
    I s=slope(y),factor=1;
    if(mode==0)u=nearZero(d,r,y);
    if(mode==2)u=far(d,r,y);
    if(mode==1){
        double x=mid(y),a=mid(r),b=mid(d);
        u=moments(b,a,x);
        I m=0;
        for(double c:{r.l,r.h})for(double h:{d.l,d.h}){
            I z=(sq(I(b)-h)+sq(I(b)*a-I(h)*c))/(2*I(b)*h);
            m=unite(m,z);
        }
        I dev(0,radius(y-x));
        assert(dev.h<1);
        factor=(1+m+root(m*(2+m)))/(1-dev);
    }
    I z=(I(1)+I(2)/s+2*root(1+s)/s)/factor;
    if(z.l>1){
        I w=sq(I(z.l));
        I rho=sq((w-1)/(w+1));
        if(cert(u,rho))return true;
    }
    if(depth>55){
        fprintf(stderr,"fail mode %d y %.12g r %.12g d %.12g s=%.12g ratio=%.12g\n",mode,mid(y),mid(r),mid(d),s.h,z.l);
        for(auto t:u)fprintf(stderr," [%.12g,%.12g]",t.l,t.h);
        fprintf(stderr,"\n");
        return false;
    }
    double yw=width(y),rw=width(r),dw=mode==1 ? width(d)/mid(d)*sqrt(1+sq(r).h):0;
    if(mode==2){dw=width(d)*110;rw*=.5;}
    if(mode==0)rw*=.5;
    I y0=y,y1=y,r0=r,r1=r,d0=d,d1=d;
    if(yw>=rw&&yw>=dw)y0.h=y1.l=mid(y);
    else if(rw>=dw)r0.h=r1.l=mid(r);
    else d0.h=d1.l=mid(d);
    return loop(y0,r0,d0,mode,depth+1)&&loop(y1,r1,d1,mode,depth+1);
}


int sa,sb;
bool widthTest(I v,I d,int n){
    total++;
    maxdepth=max(maxdepth,n);
    double a=mid(v),b=mid(d);
    Vec u=moments(b,I(a)/b,0);
    I m=0;
    for(double c:{v.l,v.h})for(double h:{d.l,d.h}){
        I z=(sq(I(b)-h)+sq(I(a)-c))/(2*I(b)*h);
        m=unite(m,z);
    }
    I rms=1+m+root(m*(2+m));
    I test=I(sa)*d.h/(I(sb)+I(1000)*d.h);
    if(cert(u,1,test*sq(rms)))return true;
    if(n>46){
        fprintf(stderr,"failed at v=%.16g d=%.16g required %.16g\n",a,b,test.h);
        for(auto x:u)fprintf(stderr,"  %.12g..%.12g",x.l,x.h);
        fprintf(stderr,"\n");
        return false;
    }
    if(width(v)>=width(d))
        return widthTest(I(v.l,a),d,n+1)&&widthTest(I(a,v.h),d,n+1);
    return widthTest(v,I(d.l,b),n+1)&&widthTest(v,I(b,d.h),n+1);
}
int main(){
    assert(fegetround()==FE_TONEAREST);
    int widthRows[][4]={{125,500,4000,3240},{500,980,4000,3180},{980,2000,4000,3130},{2000,5000,3700,2750}};
    for(auto &row:widthRows){
    sa=row[2];sb=row[3];total=0;maxdepth=0;
    bool test=widthTest(I(0,64),I((I(row[0])/1000).l,(I(row[1])/1000).h),0);
    printf("width pass %d nodes %lld max depth %d\n",test,total,maxdepth);
    fflush(stdout);
    if(!test)return 1;
    }
    int trials[][4]={
     {203,110,580,242},
     {250,35,663,250},
     {225,70,622,245},
     {175,160,530,242}
    };
    for(auto &row:trials){
       I rs(0,(I(row[0])/100).h);
       I ys((I(-row[1])/100).l,0);
       A=row[2];
       L=row[3];
       total=0;maxdepth=0;
       bool ok=true;
       for(int sign:{1,-1}){
         for(int mode:{0,2,1}){
           ok=loop(ys,sign>0?rs:-rs,mode==0 ? I(0.,.001) : mode==1 ? I(.001,50):I(0.,(I(1)/50).h),mode,0);
           if(!ok)break;
         }
         if(!ok)break;
       }
       printf("%d %d %d %d pass %d nodes %lld max depth %d\n",row[0],row[1],row[2],row[3],ok,total,maxdepth);fflush(stdout);
       if(!ok)return 1;
    }
}
