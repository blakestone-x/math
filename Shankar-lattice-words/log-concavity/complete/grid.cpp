// Positive interval arithmetic on an integer grid.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <vector>
#include <cmath>
using namespace std;
using I=long long;
using J=__int128;
constexpr I B=10000000;
struct R{
    I l,h;
    R():l(0),h(0){}
    R(I a):l(a*B),h(a*B){}
    R(I a,I b):l(a),h(b){assert(0<=l && l<=h && h<=10000000LL*B);}
};
R operator+(R a,R b){return {a.l+b.l,a.h+b.h};}
R operator-(R a,R b){return {max(0LL,a.l-b.h),max(0LL,a.h-b.l)};}
R operator*(R a,R b){return {I(J(a.l)*b.l/B),I((J(a.h)*b.h+B-1)/B)};}
R operator/(R a,R b){
    assert(b.l>0);
    return {I(J(a.l)*B/b.h),I((J(a.h)*B+b.l-1)/b.l)};
}
R small(R a,R b){return {min(a.l,b.l),min(a.h,b.h)};}
R large(R a,R b){return {max(a.l,b.l),max(a.h,b.h)};}
R frac(I a,I b){return R(a)/R(b);}
R sq(R a){return a*a;}
I root(I a){
    I i=I(sqrt(double(a)*B));
    assert(J(i)*i<=J(a)*B && J(i+1)*(i+1)>J(a)*B);
    return i;
}
R rt(R a){return {root(a.l),root(a.h)+1};}
R expneg(R x){
    // lower via (1-x/m)^m, upper via (1+x/m)^(-m)
    R lo=1-x/4096,hi=R(1)/(1+x/4096);
    for(int i=0;i<12;++i){lo=sq(lo);hi=sq(hi);}
    return {lo.l,hi.h};
}
I bound(R p,R h,R z){
    R q=1-p, M=sq(h), N=p*q*M;
    R delta=small(q*z*h,frac(1,3)), U=1+delta,D=1-delta;
    R X=(1-N)/3+delta,Y=(1-N)/3-delta;
    R Z=1-q*M, A=1+p*M;
    auto moments=[&](R W,R r,R c,R g){
        return Z*g*W*c/sq(r)/(r-N);
    };
    R xu=moments(X,U,1-(1-N)/3,A+z*h);
    R xd=moments(X,D,D-X,A-z*h);
    R yu=moments(Y,U,U-Y,A+z*h);
    R yd=moments(Y,D,1-(1-N)/3,A-z*h);
    R su=xu+xd,sv=yu+yd;
    R a=2*z*Z*X/U/D,b=2*z*Z*Y/U/D;
    R lower=0;
    if(z.h<=B){
        assert(Y.l>0 && su.l*75>16*B && sv.l*75>16*B);
        R au=(frac(78,100)*rt(su)-a)/2;
        R bv=large(b,(frac(78,100)*rt(sv)+b)/2);
        lower=au*bv/(9*X*Y);
    }
    // One bound for both forward defects, at t-1 and t.
    R lambdaplus=((A+z*h)*X*(1-(1-N)/3)/U/(U-N)
                      +(A-z*h)*X*(D-X)/D/(D-N));
    R H=h/2+rt(M/4+2*lambdaplus/U);
    R loss=M+sq(z)+2*z*(U*H/Z+2*z*X/D);
    R beta=1-N;
    R mult=1+2+loss;
    R ratio=mult*M*loss;
    if(ratio.h<=beta.l){
        if(!lower.l)return 0;
        R c=(beta-ratio)*lower*expneg(sq(z)/(1-sq(z*h)));
        return -c.l;
    }
    assert(z.l>B/2);
    R prob=su/(su+sq(a));
    R W=1000,E=1000;
    if(Y.l>B/1000){
        R v2=sv+sq(b);
        R u2=small(xu,frac(49,100)*sq((A+z*h)/(2*z)));
        R V=small(rt(v2*small(prob,frac(1,2))),(rt(v2)+b)/2);
        R s=rt(v2*u2)/(9*X*Y);
        W=small(W,s);
        E=small(E,(M+sq(z))*s+2*z*(A+z*h)*V/(9*U*Y));
    }
    if(delta.l>B/100){
        R s=Z*(frac(14,100)*(A+z*h)+z*h*prob)/(9*delta*D*X);
        W=small(W,s);
        E=small(E,(M+sq(z))*s+2*sq(z)*Z*(A+z*h)*prob/(9*delta*D*U));
    }
    assert(W.h<100*B && E.h<100*B);
    R excess=small((ratio-beta)*W,(mult*M-beta/loss)*E);
    return (excess*frac(1004,1000)*expneg(frac(977,1000)*sq(z))).h;
}
int main(){
    I worst=-100*B;
    constexpr int P=30,H=16,C=200;
    for(int i=0;i<P;++i){
        I row=-100*B;
        for(int j=0;j<H;++j){
            R p(frac(i,P).l,frac(i+1,P).h);
            R h(frac(116*j,1000*H).l,frac(116*(j+1),1000*H).h);
            I w=(p*h/2).h,sum=0;
            for(int c=0;c<5*C;++c){
                R z(max(0LL,frac(c,C).l-w),frac(c+1,C).h+w);
                sum+=bound(p,h,z);
            }
            row=max(row,sum);
        }
        printf("%2d  %lld / %lld\n",i,row,C*B);
        worst=max(worst,row);
    }
    printf("worst %lld / %lld\n",worst,C*B);
    assert(worst*1000 < -7*C*B);
}
