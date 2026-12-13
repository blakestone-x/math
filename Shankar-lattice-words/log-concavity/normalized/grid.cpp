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
    assert(x.h<=4096*B);
    // lower via (1-x/m)^m, upper via (1+x/m)^(-m)
    R lo=1-x/4096,hi=R(1)/(1+x/4096);
    for(int i=0;i<12;++i){lo=sq(lo);hi=sq(hi);}
    return {lo.l,hi.h};
}
// Exact normalization in the statement. Enclose the step-function
// integrand from above at every parameter triple in a box.
I bound(R p,R h,R z){
    R q=1-p, M=sq(h), N=p*q*M, w=z*h;
    R delta=small(q*w,frac(1,3)), U=1+delta,D=1-delta;
    R X=(1-N)/3+delta,Y=(1-N)/3-delta;
    R Z=1-q*M,C=1+p*M;
    auto variance=[&](R c,R r,R g){return g*c*(r-c)/sq(r)/(r-N);};
    R upper=frac(1004,1000)*expneg(frac(977,1000)*sq(z));
    // The alternative upper bound is used only near Y=0.
    if(Y.l<B/25){
        assert(z.l>2*B && delta.l>B/4);
        R su=Z*(variance(X,U,C+w)+variance(X,D,C-w));
        R a=2*z*Z*X/U/D;
        R c=su/(su+sq(a));
        R W=Z*(frac(14,100)*(C+w)+w*c)/(9*delta*D*X);
        R err=2*sq(z)*Z*(C+w)*c/(9*delta*D*U);
        return (( (frac(304,100)+M+sq(z))*W + err )*upper).h;
    }
    assert(w.h<6*B/10);
    R xu=variance(X,U,1+w), xd=variance(X,D,1-w);
    R yu=variance(Y,U,1+w), yd=variance(Y,D,1-w);
    R su=xu+xd,sv=yu+yd;
    R a=2*z*X/U/D,b=2*z*Y/U/D;
    R low=0;
    if(z.h<=B){
        assert(su.l*75>16*B && sv.l*75>16*B);
        R au=(frac(78,100)*rt(su)-a)/2;
        R bv=large(b,(frac(78,100)*rt(sv)+b)/2);
        low=au*bv;
    }
    R v2=sv+sq(b);
    R hi=rt(xu*v2);
    R V=small((rt(v2)+b)/2,rt(v2*small(frac(1,2),su/(su+sq(a)))));
    R H=small((rt(v2)+b)/2,rt(v2*frac(63,100)*h/rt(su)));
    R J=small(rt(xu/2),rt(xu*frac(63,100)*h/rt(sv)));
    R bd=h*sq(z)*(sq(X)*H+sq(Y)*J)/(U*D*(1-sq(w)));
    R P=sq(p)*((xu+yu)/sq(1+w)+(xd+yd)/sq(1-w))+sq(q)*(su+sv);
    R Q=4*p*q*X*Y*(R(1)/sq(U)/(U-N)+R(1)/sq(D)/(D-N));
    R cross=M*((P-Q)+2*sq(4*sq(q)*sq(z)*h/U/D))/4;
    R A=R(1)/(1+q*M)/C;
    R rm=A*sq(C)/(sq(C)-sq(w));
    R loss=sq(z)*(A+rm/sq(C));
    R factor=(1-sq(q*M))*(sq(C)-sq(w))/(9*X*Y);
    R gain=2*(1+p*q*M)*A;
    R cost=frac(102,100)+A*M*sq(sq(z))/(sq(C)-sq(w))+loss*2*p*M/(1-sq(w));
    R err=rm*(bd+cross)+loss*2*z*M*X*V/U/(1-w);
    R debit=err+(cost-gain)*hi;
    R credit=(gain-cost)*low;
    if(credit.l>debit.h){
        assert(z.h<=B);
        return -((credit-debit)*factor*expneg(sq(z)/(1-sq(w)))).l;
    }
    return ((debit-credit)*factor*upper).h;
}
int main(){
    I worst=-100*B;
    constexpr int P=60,H=24,C=250;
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
        if(i<40)assert(row*1000 < -7*C*B);
    }
    printf("worst %lld / %lld\n",worst,C*B);
    assert(worst*1000 < -4*C*B);
}
