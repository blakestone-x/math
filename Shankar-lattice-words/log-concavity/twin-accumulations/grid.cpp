// Integer outward intervals for checkpoint 20.
// Adapted from ../second-accumulation/grid.cpp.  Arithmetic subtraction means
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
// Exponential change of measure. Bounds for the atom at zero,
// strict positive probability, and scaled second positive moment.
// Outside the stated domains leave the corresponding input unchanged.
void tilted(R a,R s,R h,R& zero,R& prob,R& second){
    R c=a/(s+a*h/3), L=c*h;
    R den=rt(s)*(1-L/2);
    if(den.l==0)return;
    R tail=expneg(a*c/2);
    R fac=frac(63,100);
    if((s*(1-L)).l>=4*sq(h).h)fac=frac(45,100);
    if((s*(1-L)).l>=16*sq(h).h)fac=frac(405,1000);
    zero=small(zero,fac*tail*h/den);
    if(c.l>B/2){
        prob=small(prob,fac*tail/c/rt(s));
        second=small(second,2*fac*tail/den/(c*sq(c)));
    }
}

// The positive and negative parts of the scaled third cumulant are kp,km.
// Four tilts, the first used only for the atom at zero.
void cum(R a,R s,R km,R kp,R h,R& zero,R& prob,R& first,R& second){
    for(int i=0;i<=3;++i){
       R c=(a+rt(sq(a)+4*i*s))/(2*s);
       R x=c*h;
       if(x.h>B)continue;
       R var0=s+kp*x;
       R v=var0-(km*x+s*sq(x)/(4*(1-x/3)));
       if(v.l<16*sq(h).h || v.l<B/20) continue;
       R g=frac(405,1000)/rt(v);
       R D=2*a+sq(c)*h*km/3;
       R E=c*(s+kp*x/3+s*sq(x)/(12*(1-x/5)));
       R u=c*(D-E)/2;
       if(u.l==0) continue;
       R w=g*expneg(u);
       if(!i)zero=small(zero,w*h);
       if(c.l<B/2 || !i)continue;
       prob=small(prob,w/c/(1+x/2));
       first=small(first,w/sq(c));
       second=small(second,2*w/(c*sq(c)));
    }
}

// Even truncation gives a lower bound, odd an upper bound.
// The intermediate exact values in the recurrence are nonnegative.
R gaussian(R x,int order){
    assert(x.h<=24*B/10 && order>=2);
    R norm=1;
    for(int i=order;i>1;--i)norm=1-norm*sq(x)*(2*i-3)/(2*i*(2*i-1));
    return 1+norm*sq(x)/2;
}

// U,D here are R,T in the manuscript. Diagnostic bits select
// Gaussian bounds (1), cumulant tilts (2), sign restriction (4),
// leave-one-out normal comparison (8).
I bound(R p,R h,R z,int variant=15){
    R q=1-p, M=sq(h), N=p*q*M, w=z*h;
    R delta=small(q*w,frac(1,3)), U=1+delta,D=1-delta;
    R X=(1-N)/3+delta,Y=(1-N)/3-delta;
    R Z=1-q*M,C=1+p*M;
    auto variance=[&](R c,R r,R g){return g*c*(r-c)/sq(r)/(r-N);};
    R upper=frac(1004,1000)*expneg(frac(977,1000)*sq(z));
    // The same one-sided estimate covers a nearly empty color.
    if(Y.l<B/25){
        assert(z.l>B && delta.l>B/10);
        R su=Z*(variance(X,U,C+w)+variance(X,D,C-w));
        R a=2*z*Z*X/U/D;
        R c=su/(su+sq(a));
        R W=Z*(frac(14,100)*(C+w)+w*c)/(9*delta*D*X);
        R err=2*sq(z)*Z*(C+w)*c/(9*delta*D*U);
        return (( (frac(480,100)+M+sq(z))*W + err )*upper).h;
    }
    assert(w.h<6*B/10);
    R xu=variance(X,U,1+w), xd=variance(X,D,1-w);
    R yu=variance(Y,U,1+w), yd=variance(Y,D,1-w);
    R su=xu+xd,sv=yu+yd;
    R a=2*z*X/U/D,b=2*z*Y/U/D;

    R sup,sun,svp,svn;
    auto skewness=[&](R k,R ru,R rd,R& a,R& b){
        R x=ru/U/(U-2*N), y=rd/D/(D-2*N);
        R pos=x*((U-2*k)*(U-2*p)+(2*k-U)*(2*p-U))+y*((2*k-D)*(D-2*p)+(D-2*k)*(2*p-D));
        R neg=y*((D-2*k)*(D-2*p)+(2*k-D)*(2*p-D))+x*((2*k-U)*(U-2*p)+(U-2*k)*(2*p-U));
        a=pos-neg;b=neg-pos;
    };
    skewness(X,xu,xd,sup,sun);
    skewness(Y,yu,yd,svp,svn);
    R low=0, bonus=0, drift=0, deletion=0, rebate=0, add=0;
    R stay(1);
    R v2=sv+sq(b);
    R hi=rt(xu*v2);
    R V=small((rt(v2)+b)/2,rt(v2*small(frac(1,2),su/(su+sq(a)))));
    R H=small((rt(v2)+b)/2,rt(v2*frac(63,100)*h/rt(su)));
    R J=small(rt(xu/2),rt(xu*frac(63,100)*h/rt(sv)));
    {
        R zu(1),zv(1),pr=frac(1,2),x2=xu;
        tilted(a,su,h,zu,pr,x2);
        R unused1(1),unused2(1);
        tilted(b,sv,h,zv,unused1,unused2);
        R tau=rt(R(1)/2/large(p,q));
        H=small(H,small(rt(v2*zu),zu*(2*z*Y/(U-X)/(D-X)+tau/2)));
        J=small(J,small(rt(x2*zv),zv*tau/2));
        hi=small(hi,rt(x2*v2));
        R us=(rt(su+sq(a))-a)/2;
        // Independent tilt choices for three positive moments.
        for (int j=0;j<=2;++j){
            R r=(a+rt(sq(a)+4*su*(j+1)))/2/su;
            R c=r/(1+r*h/3);
            R v=1-c*h/2;
            R diff=a*c-(j+1)/(1+r*h/3);
            if(v.l>0 && diff.l>0 && c.l>B/2){
              R fac=((su*(1-c*h)).l>=4*M.h) ? frac(45,100) : frac(63,100);
              if((su*(1-c*h)).l>=16*M.h)fac=frac(405,1000);
              R bound0=fac*expneg(diff/2)/rt(su)/c;
              if(j==0)pr=small(pr,bound0);
              if(j==1)us=small(us,bound0/v/c);
              if(j==2)x2=small(x2,2*bound0/v/sq(c));
            }
        }


        if(variant&2){
            cum(a,su,sun,sup,h,zu,pr,us,x2);
            R unused3(1);
            cum(b,sv,svn,svp,h,zv,unused1,unused2,unused3);
        }
        if((variant&1) && su.l>=25*M.h){
            R u0=a/rt(su);
            if(u0.l<24*B/10){
                R x(u0.l,u0.l);
                R err=frac(16,100)*M/su+frac(12,100)*large(sun,sup)*h/(su*rt(su));
                R u1=(frac(79789,100000)*gaussian(x,9)+err-x)*rt(su)/2;
                us=small(us,u1);
            }
           R x=(a+h/2)/rt(su);
           if(x.h<=24*B/10){
              R y(x.l,x.l);
              R z2=sq(y)/2;
              R w=1;
              for(int i=13;i>0;--i)w=1-z2*w*(2*i-1)/(i*(2*i+1));
              R prob=frac(1,2)-frac(39894,100000)*w*y;
              R err=frac(8,100)*M/su+frac(8,100)*large(sun,sup)*h/(su*rt(su));
              pr=small(pr,prob+err);
           }
        }
        us=small(us,rt(x2*pr)); stay=small(1,pr+zu);

        if(z.h<=B*200/100 && su.l*75>16*B && sv.l*75>16*B){
            auto absolute=[&](R s,R a,R skp,R skn){
                R x=a/rt(s);
                R base=frac(785,1000)*rt(s);
                if((variant&1) && s.l>=25*M.h && x.h<2*B){
                    R skew=large(skp,skn);
                    R approx=frac(7978,10000)*gaussian(x,6)
                             -frac(16,100)*M/s-frac(12,100)*skew*h/(s*rt(s));
                    return large(base,approx*rt(s));
                }
                if(x.h<=15*B/10)return base+frac(305,1000)*sq(x-frac(24,1000))*rt(s);
                return base;
            };
            R au=(absolute(su,a,sup,sun)-a)/2;
            R bv=large(b,(absolute(sv,b,svp,svn)+b)/2);
            R second=sq(rt(xu-a*h-sq(a)/2)-a/rt(2));
            // The leave-one-out improvement is always used.
            second=large(second,(rt(sq(a)+4*su)-a)*au/2);
            // Leave-one-out Bernoulli normal comparison, lower second moment.
            if ((variant&8) && (su-M/4).l>=25*M.h) {
                R v=su-M/4;
                R x=(a+h*sun/(2*su))/rt(su);
                if(x.h<2*B){
                  R arg(x.h,x.h);
                  R z2=sq(arg)/2;
                  R w=1;
                  for(int i=12;i>0;--i)w=1-z2*w*(2*i-1)/(i*(2*i+1));
                  R prob=frac(1,2)-frac(39895,100000)*w*arg;
                  R err=frac(8,100)*M/v+frac(8,100)*(large(sun,sup)+M/4)*h/(v*rt(v))+M/(16*v);
                  second=large(second,su*(prob-err)-a*us);
                }
            }
            // Conditional lower slope times a variance bound.
            R gain=Y/(2*Y+N)*Y/(U-X)*large(second*(1-pr),sq(au));
            low=large(au*bv+gain,(second+2*z*au/D)*Y/(U-X));

            if(su.l>=25*M.h && sv.l>=25*M.h) {
                auto tail=[&](R s,R a,R u,R v,bool positive,int level){
                    R L=frac(2*level-1,2)*h;
                    R x=(L+(positive? R(0) : a))/rt(s);
                    R y=(positive ? a-L : R(0))/rt(s);
                    if(positive)x=(L-a)/rt(s);
                    if(x.h>=2*B)return R(0);
                    auto normal=[&](R x,int n){
                        R w=1;
                        for(int i=n;i>0;--i)w=1-sq(x)*w*(2*i-1)/(2*i*(2*i+1));
                        return x*w;
                    };
                    R arg(x.h,x.h);
                    R t=min(y.l,2*B)==y.l ? R(y.l,y.l):R(2);
                    R prob=(frac(1,2)-frac(39895,100000)*normal(arg,12))
                                +frac(39894,100000)*normal(t,13);
                    R err=frac(8,100)*M/s+frac(8,100)*large(u,v)*h/(s*rt(s));
                    return prob-err;
                };
                R u1=tail(su,a,sup,sun,false,1),u2=tail(su,a,sup,sun,false,2);
                R v1=tail(sv,b,svp,svn,true,1),v3=tail(sv,b,svp,svn,true,2);
                bonus=X*Y/(U*D)*(u1*v1+u2*v3);
                drift=2*z*Y/(D*(1+w))*(au-h*pr)*v3;
                // Lower atom bounds and gain on deletion at a zero comparison.
                auto edge=[&](R x,R y,R D1,R D2,R s,R m,R kp,R kn,bool neg){
                    R arg=m/rt(s);
                    if(arg.h>=2*B || D1.l<16*M.h || D2.l<16*M.h)return R(0);
                    R mass=frac(39894,100000)*expneg(sq(arg)/2)/rt(s);
                    R err=frac(12,100)*M/s/rt(s)+frac(13,100)*h*large(kp,kn)/sq(s);
                    R c=frac(16,10);
                    R trunc=frac(405,1000)*((3*D1+M)*D1/rt(D2)+(3*D2+M)*D2/rt(D1))/sq(sq(c));
                    auto tail=[&](R x){return ((15*x+25*M)*x+sq(M))*x;};
                    trunc=small(trunc,frac(405,1000)*(tail(D1)/rt(D2)+tail(D2)/rt(D1))/sq(c*sq(c)));
                    R atom=mass-err-trunc;
                    auto variance=[&](R t,R k){
                        R z=y*(t-x-y)/(t-x-N);
                        R e=large(t-2*p,2*p-t);
                        return z*(k/sq(t)-c*(e*h/t+N*c/(t-x))/(t-x));
                    };
                    R var=variance(U,1+w)+variance(D,1-w);
                    R norm=frac(7978,10000)*(rt(var)-h/2);
                    if(var.l>0)norm=large(norm,frac(7978,10000)*(rt(var)-M/rt(var)/4));
                    R mean=2*z*y/(U-x)/(D-x);
                    R gain=(x/D-c*q*h)*(1-x/U-c*q*h);
                    R ma=mean*(1-x/D-c*q*h);
                    R mb=mean*(1-x/D+c*q*h);
                    R res=neg ? ((norm-mb)/2) : large(ma,(norm+ma)/2);
                    R cap=frac(405,1000)*frac(405,1000)/rt(D1*D2);
                    R spread=(sq(atom/cap)-M)/12;
                    rebate=rebate+(1-sq(delta))/(1-sq(w))*spread*atom*res;
                    R m1=neg ? 1-w : 1+w;
                    R m2=neg ? 1+w : 1-w;
                    R v1=neg ? D : U;
                    R v2=neg ? U : D;
                    R prod=(x/v1-c*p*h/m1)*(1-x/v2-c*p*h/m2);
                    add=add+prod*atom*res;
                    return gain*atom*res;
                };
                deletion=edge(X,Y,xu,xd,su,a,sup,sun,false);
                deletion=deletion+edge(Y,X,yu,yd,sv,b,svp,svn,true);

            }
        }
        R adj=tau/2;
        if(p.l>0){
            R mn=2*z*Y*(p-X)/p/(U-X)/(D-X);
            adj=(rt(sq(mn)+sq(tau))-mn)/2;
            J=small(J,zv*adj);
        }
        R whi=(x2+2*z*(us/D+q*h*rt(x2*xd)/(D-X)))*Y/(U-X)+adj*us;
        hi=small(hi,whi);
        R hnew=zu*adj + 2*z*(zu/D+q*h*rt(zu*xd)/(D-X))*Y/(U-X);
        H=small(H,hnew);

        R e=(us+2*z*(pr/D+q*h*rt(pr*xd)/(D-X)))*Y/(U-X);
        V=small(V,small(rt(v2*pr),e+adj*pr));
    }
    R bd=h*sq(z)*(sq(X)*H+sq(Y)*J)/(U*D*(1-sq(w)));
    R P=sq(p)*((xu+yu)/sq(1+w)+(xd+yd)/sq(1-w))+sq(q)*(su+sv);
    R Q=4*p*q*X*Y*(R(1)/sq(U)/(U-N)+R(1)/sq(D)/(D-N));
    R cross=M*((P-Q)+2*sq(4*sq(q)*sq(z)*h/U/D))/4;
    // Discard the contribution from negatively oriented pairs.
    R k=X+Y, vu=variance(k,U,1+w), vd=variance(k,D,1-w);
    R n2=vu+vd+sq(2*z*k/U/D);
    R A1=sq(q+p/(1+w))*vu+sq(q+p/(1-w))*vd;
    R A2=(2*((P-Q)+2*sq(4*sq(q)*sq(z)*h/U/D)))-A1;
    R coef=large(q-p/(1-sq(w)),p/(1-sq(w))-q);
    R V0=sq(coef)*8*X*Y/k/(k-N)*(k/U/D-h*rt(n2)/2);
    // Recover the square from the zero orientations.
    R newdiscount=sq(rt(A1+V0)-rt(A2-V0));
    cross=cross-M*newdiscount/16;

    // Keep the first and second moments of the mixed-pair count.
    if(z.h<=2*B) {
        R av=2*X*Y/k/(k-N);
        R up=k/U/D;
        R L=av*(up-h*rt(n2)/2);
        R time=av*up;
        R rvar=p*q*k*k/(k-N)*(1-sq(w))/sq(U*D);
        R vm=av*(1-av)*up + 2*sq(av)*M*k/(4*(k-3*N))+sq(av)*(vu+vd+rvar);
        if(L.l>B/10){
            R slope=frac(79789,100000);
            R sigma=2*h*coef*slope*(rt(vm)+h)/rt(L);
            R base=2*coef*slope*rt(time+M);
            R drift=8*sq(q)*sq(z)*h/U/D;
            R width=rt(A2-V0-sq(drift));
            R fourth=3*sq(A1)+M*(sq(sq(q+p/(1+w)))*vu+sq(sq(q+p/(1-w)))*vd);
            R wbound=rt(A1/10+rt(fourth*vm*M/sq(L-6*M)));
            R penalty=base*drift+sigma*width+wbound*rt(A2-V0);
            R bonus=A1+A2-2*penalty;
            cross=small(cross,M*((P-Q)+2*sq(drift/2))/4-M*bonus/16);
        }
    }
    // Retain u>=0 when the signed drift is monotone.
    if((variant&4) && (q*(1-w)).l>=p.h)
        cross=small(cross,M*((P-Q)+2*sq(4*sq(q)*sq(z)*h/U/D)*stay)/4);
    R A=R(1)/(1+q*M)/C;
    // Shift the central tilt by H0. The preferred first difference
    // now switches when left-right changes sign.
    R b0=(1+3*sq(p))/5, H0=1+b0*M;
    R rm=A*sq(C)/(sq(C)-sq(w))/H0;
    R rp=A*(1-sq(w))*H0;
    R left=sq(z)*(A*H0+rm/sq(C)),right=A*b0*(1+1/H0);
    R loss=left-right, reverse=right-left;
    R factor=(1-sq(q*M))*(sq(C)-sq(w))/(9*X*Y);
    R gain=2*(1+p*q*M)*A;
    // Split the signed numerator instead of losing the quadratic gain.
    R unit=A*M*sq(z)/H0/(sq(C)-sq(w));
    R extra=(2*p+sq(p)*M)*sq(H0)+2*b0+sq(b0)*M;
    gain=gain+unit*(extra-sq(z)*sq(H0));
    R psi=1+(sq(p)/2-p*q)*M/(1-p*M/2)-(p*q-sq(p)/2)*M/(1-p*M/2);
    R cost=(frac(196565,100000)*psi + frac(28,1000)*sq(psi)*M)+A*sq(b0)*M/H0+unit*(sq(z)*sq(H0)-extra)+2*M*(loss*p/(1-sq(w))+reverse*q);
    R err=large(rm,rp)*(bd+cross)+loss*2*z*M*X*V/U/(1-w);
    R debit=err+(cost-gain)*hi;
    R credit=(gain-cost)*low + M*((loss+reverse)*bonus+loss*(drift+add)+reverse*deletion+large(rm,rp)*rebate);
    if(credit.l>debit.h){
        assert(z.h<=B*200/100);
        return -((credit-debit)*factor*expneg(sq(z)/(1-sq(w)))).l;
    }
    return ((debit-credit)*factor*upper).h;
}
constexpr int P=32, H=20, C=160;
I calls=0;
I mesh(R p,R h){
    I w=(p*h/2).h,sum=0;
    for(int c=0;c<5*C;++c){
        R z(max(0LL,frac(c,C).l-w),frac(c+1,C).h+w);
        sum+=bound(p,h,z);
        ++calls;
    }
    return sum;
}
// Cover the integral on [0,5] by summing possible centers.  Cells
// whose inclusion is uncertain are far enough out to have a nonnegative
// upper bound.  The central cell, when present, has half its usual mass.
I centers(R p,R h,int variant=15,int parities=2){
    R width=p*h;
    I best=-100*B;
    assert(width.l>B/200 && width.h<12*B/100);
    for(int parity=0;parity<parities;++parity){
        I total=0;
        for(int d=parity;;d+=2){
            R z=frac(d,2)*width;
            if(z.l>506*B/100)break;
            z.h=min(z.h,506*B/100);
            I a=bound(p,h,z,variant);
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

I worst=-100*B, withCorrection=-100*B;
int skipped=0,meshes=0,wide=0,cuts=0;
// Necessary conditions from t >= 203, L >= 117.5 and K >= 430.
bool allowed(R p,R h){
    return
             (sq(h)*(1-p)).l<=frac(1,203).h && (sq(h)*p).l<=frac(2,235).h &&
             (sq(h)*p*(1-p)).l<=frac(1,430).h;
}
// Split a rectangle in both coordinates only if its bound is too large.
I cover(R p, R h, int depth){
    if(!allowed(p,h)){++skipped;return -100*B;}
    bool direct=((p*h).l>B/120);
    I val=direct ? centers(p,h) : mesh(p,h);
    I margin=(p.l*3>=2*B ? 3 : 20)*C*B/1000000;
    if(val>=-margin && depth<10){
        ++cuts;
        I pc=(p.l+p.h)/2,hc=(h.l+h.h)/2;
        return max({cover(R(p.l,pc),R(h.l,hc),depth+1),cover(R(p.l,pc),R(hc,h.h),depth+1),
                    cover(R(pc,p.h),R(h.l,hc),depth+1),cover(R(pc,p.h),R(hc,h.h),depth+1)});
    }
    if(val>=-margin)fprintf(stderr,"failed p=%lld h=%lld val %lld\n",p.l,h.l,val);
    assert(val < -margin);
    if(p.l*3<2*B)withCorrection=max(withCorrection,val);
    direct ? ++wide : ++meshes;
    return val;
}
int main(){
    for(int i=0;i<P;++i){
        I row=-100*B;
        for(int j=0;j<H;++j){
            R p(frac(i,P).l,frac(i+1,P).h);
            R h(frac(1155*j,10000*H).l,frac(1155*(j+1),10000*H).h);
            row=max(row,cover(p,h,0));
        }
        printf("%2d  %lld / %lld   (%lld boxes)\n",i,row,C*B,calls);fflush(stdout);
        worst=max(worst,row);
    }
    assert(skipped+meshes+wide==P*H+3*cuts);
    assert(worst*1000000 < -3*C*B);
    assert(withCorrection*100000 < -2*C*B);
    printf("worst %lld / %lld, potential correction %lld / %lld\n",worst,C*B,withCorrection,C*B);
    printf("rectangles skipped %d, mesh %d, centers %d, splits %d\n",skipped,meshes,wide,cuts);
    printf("boxes %lld\n",calls);
}
