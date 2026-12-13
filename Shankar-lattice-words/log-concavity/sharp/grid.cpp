// Outward integer intervals for the sharp-exponent proof.
// Adapted from ../normalized/grid.cpp.  Arithmetic subtraction means
// positive part.  Integrals at the end have a signed integer scale.
#ifdef NDEBUG
#error Keep assertions enabled
#endif
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <limits>
#include <cmath>
using namespace std;
using I=long long;
using J=__int128;
constexpr I B=10000000;
I narrow(J x) {
    assert(x >= numeric_limits<I>::min() && x <= numeric_limits<I>::max());
    return static_cast<I>(x);
}
struct R{
    I l,h;
    R():l(0),h(0){}
    R(I a):l(a*B),h(a*B){}
    R(I a,I b):l(a),h(b){assert(0<=l && l<=h && h<=10000000LL*B);}
};
R operator+(R a,R b){return {a.l+b.l,a.h+b.h};}
R operator-(R a,R b){return {max(0LL,a.l-b.h),max(0LL,a.h-b.l)};}
R operator*(R a,R b){return {narrow(J(a.l)*b.l/B),narrow((J(a.h)*b.h+B-1)/B)};}
R operator/(R a,R b){
    assert(b.l>0);
    return {narrow(J(a.l)*B/b.h),narrow((J(a.h)*B+b.l-1)/b.l)};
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
// U,D here are R,T in the paper.  The switch allows a diagnostic
// comparison in one box with the older positive-moment lower bound.
I bound(R p,R h,R z,bool thin=true){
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
        return (( (frac(354,100)+M+sq(z))*W + err )*upper).h;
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
        R second=sq(rt(xu-a*h-sq(a)/2)-a/rt(2));
        low=thin ? large(au*bv,(second+2*z*au/D)*Y/(U-X)) : au*bv;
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
    R cost=frac(152,100)+A*M*sq(sq(z))/(sq(C)-sq(w))+loss*2*p*M/(1-sq(w));
    R err=rm*(bd+cross)+loss*2*z*M*X*V/U/(1-w);
    R debit=err+(cost-gain)*hi;
    R credit=(gain-cost)*low;
    if(credit.l>debit.h){
        assert(z.h<=B);
        return -((credit-debit)*factor*expneg(sq(z)/(1-sq(w)))).l;
    }
    return ((debit-credit)*factor*upper).h;
}
constexpr int P=90, H=48, C=250;
I calls=0;
I mesh(R p,R h,bool thin=true){
    I w=(p*h/2).h,sum=0;
    for(int c=0;c<5*C;++c){
        R z(max(0LL,frac(c,C).l-w),frac(c+1,C).h+w);
        sum+=bound(p,h,z,thin);
        if(thin)++calls;
    }
    return sum;
}
// Cover the integral on [0,5] by summing possible centers.  Cells
// whose inclusion is uncertain are far enough out to have a nonnegative
// upper bound.  The central cell, when present, has half its usual mass.
I centers(R p,R h){
    R width=p*h;
    I best=-100*B;
    assert(width.l>B/40 && width.h<12*B/100);
    for(int parity=0;parity<2;++parity){
        I total=0;
        for(int d=parity;;d+=2){
            R z=frac(d,2)*width;
            if(z.l>506*B/100)break;
            z.h=min(z.h,506*B/100);
            I a=bound(p,h,z);
            ++calls;
            total+=d ? 2*a : a;
        }
        // C*B is the common output denominator.  Signed division
        // truncates toward zero, so an added unit works for both signs.
        I scaled=narrow(J(total)*(total>=0?width.h:width.l)*C/(2*B)+1);
        best=max(best,scaled);
    }
    return best;
}
int main(){
    I worst=-100*B;
    for(int i=0;i<P;++i){
        I row=-100*B;
        for(int j=0;j<H;++j){
            R p(frac(i,P).l,frac(i+1,P).h);
            R h(frac(1155*j,10000*H).l,frac(1155*(j+1),10000*H).h);
            if(i==0 && j==H-1){
                I old=mesh(p,h,false);
                assert(old>0);
                printf("Diagnostic without thinning, box (0,47) %lld / %lld\n",old,C*B);
            }
            I value=(i<P/3 || j<36) ? mesh(p,h) : centers(p,h);
            row=max(row,value);
        }
        assert(row*10000 < -15*C*B);
        printf("%2d  %lld / %lld\n",i,row,C*B);
        worst=max(worst,row);
    }
    printf("worst %lld / %lld\n",worst,C*B);
    printf("boxes %lld, excluding diagnostic\n",calls);
}
