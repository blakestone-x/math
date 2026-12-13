// Independent one-sided fixed-point verifier on a different mesh.
#include <cassert>
#include <cstdio>
#include <cmath>
#include <algorithm>
using std::min;
using std::max;
using I = long long;
using W = __int128;
const I S = 100000000000LL;
const I infinity = 1000000LL*S;
I narrow(W x) { assert(x>=0 && x<=infinity); return I(x); }
I pos(I x) { return max(0LL,x); }
I m(I x,I y){return narrow(W(x)*y/S);}
I M(I x,I y){return narrow((W(x)*y+S-1)/S);}
I d(I x,I y){assert(y>0);return narrow(W(x)*S/y);}
I D(I x,I y){assert(y>0);return narrow((W(x)*S+y-1)/y);}
I rt(I x){
    I a=std::sqrt((long double)x*S);
    while(W(a)*a>W(x)*S)--a;
    while(W(a+1)*(a+1)<=W(x)*S)++a;
    assert(a>=0 && W(a)*a<=W(x)*S && W(a+1)*(a+1)>W(x)*S);
    return a;
}
I RT(I x){return rt(x)+1;}
I gaussian(I x,bool upper){
    assert(0<=x && x<65536*S);
    I val=upper?D(S,S+x/65536):S-(x+65535)/65536;
    for(int i=0;i<16;i++)val=upper?M(val,val):m(val,val);
    return val;
}
I area(I p,I P,I h,I H,I z,I Z){
    // Lowercase lower endpoints and uppercase upper endpoints.
    I q=S-P,Q=S-p,h2=m(h,h),H2=M(H,H);
    I n=m(m(q,p),h2),N=M(M(Q,P),H2);
    I dz=m(z,h),DZ=M(Z,H),de=min(m(q,dz),S/3),DE=min(M(Q,DZ),(S+2)/3);
    I u=S+de,U=S+DE,v=S-DE,V=S-de;
    I x=(S-N)/3+de,X=(S-n+2)/3+DE;
    I y=pos((S-N)/3-DE),Y=pos((S-n+2)/3-de);
    I a=S+m(p,h2),A=S+M(P,H2),b=S-M(Q,H2),B=S-m(q,h2);
    I xp=m(x,pos(u-X)),XP=M(X,U-x),xv=m(x,pos(v-X)),XV=M(X,V-x);
    I yp=m(y,pos(u-Y)),YP=M(Y,U-y),yv=m(y,pos(v-Y)),YV=M(Y,V-y);
    auto variance_lo=[&](I c,I r,I w) {
        return d(m(m(b,w),c),M(M(r,r),r-n));
    };
    auto variance_hi=[&](I c,I r,I w) {
        return D(M(M(B,w),c),m(m(r,r),r-N));
    };
    // Upper inverse-height and moment bounds.
    I XU=variance_hi(XP,u,A+DZ);
    I SU=XU+variance_hi(XV,v,A-dz);
    I SV=variance_hi(YP,u,A+DZ)+variance_hi(YV,v,A-dz);
    I L=D(M(A+DZ,XP),m(u,u-N))+D(M(A-dz,XV),m(v,v-N));
    I J=(H+1)/2+RT((H2+3)/4+D(2*L,u));
    I T=H2+M(Z,Z);
    I G=T+M(2*Z,D(M(U,J),b)+D(M(2*Z,X),v));
    I t=M(3*S+G,H2),Pmax=M(t,G),beta=S-N;
    if(Pmax<=beta){
        if(Z>S)return 0;
        I su=variance_lo(xp,U,a+dz)+variance_lo(xv,V,a-DZ);
        I sv=variance_lo(yp,U,a+dz)+variance_lo(yv,V,a-DZ);
        assert(75*su>=16*S && 75*sv>=16*S && y>0);
        I au=D(M(M(2*Z,B),X),m(u,v));
        I bl=d(m(m(2*z,b),y),M(U,V));
        I first=pos(m(78*S/100,rt(su))-au)/2;
        I second=max(bl,(bl+m(78*S/100,rt(sv)))/2);
        I gain=d(m(first,second),M(9*X,Y));
        I ex=D(M(Z,Z),S-M(DZ,DZ));
        return -m(m(beta-Pmax,gain),gaussian(ex,false));
    }
    assert(z>0);
    I al=d(m(m(2*z,b),x),M(U,V));
    I c=D(SU,SU+m(al,al));
    I wt=infinity,E=infinity;
    if(y>S/1000) {
        I bu=D(M(M(2*Z,B),Y),m(u,v));
        I f=SV+M(bu,bu);
        I r=D(A+DZ,2*z);
        I g=min(XU,M(49*S/100,M(r,r)));
        I vv=min(RT(M(f,min(c,S/2))),(RT(f)+bu+1)/2);
        I ww=D(RT(M(f,g)),m(9*x,y));
        wt=min(wt,ww);
        E=min(E,M(T,ww)+D(M(M(2*Z,A+DZ),vv),m(9*u,y)));
    }
    if(de>S/100){
        I ww=D(M(B,M(14*S/100,A+DZ)+M(DZ,c)),m(m(9*de,v),x));
        wt=min(wt,ww);
        E=min(E,M(T,ww)+D(M(M(M(2*Z,Z),B),M(A+DZ,c)),m(m(9*de,v),u)));
    }
    assert(wt<infinity && E<infinity);
    I upper=min(M(Pmax-beta,wt),M(pos(t-d(beta,G)),E));
    return M(M(upper,1004*S/1000),gaussian(m(977*S/1000,m(z,z)),true));
}
int main(){
    constexpr I NP=48,NH=20,NZ=250;
    I worst=-NZ*S;
    int index_p=-1,index_h=-1;
    for(I i=0;i<NP;i++)for(I j=0;j<NH;j++){
        I p=S*i/NP,P=(S*(i+1)+NP-1)/NP;
        I h=(116*S/1000)*j/NH,H=(116*S/1000)*(j+1)/NH;
        I w=(M(P,H)+1)/2;
        I total=0;
        for(I l=0;l<5*NZ;l++)
            total+=area(p,P,h,H,pos(l*S/NZ-w),(l+1)*S/NZ+w);
        if(total>worst){worst=total;index_p=i;index_h=j;}
    }
    std::printf("%lld rectangles, %lld cells per rectangle.\n",NP*NH,5*NZ);
    std::printf("Worst half-grid integral <= %lld/%lld at (%d,%d).\n",worst,S*NZ,index_p,index_h);
    assert(1000*worst < -7*NZ*S);
}

