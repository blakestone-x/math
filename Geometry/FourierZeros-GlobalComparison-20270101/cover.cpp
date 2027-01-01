// Comparisons for arbitrary centrally symmetric bodies. No transcendental
// evaluations are used by the cover. Scalar bounds are verified in constants.py.
#include "fixed.hpp"
#include <array>
#include <string>
#include <vector>
#include <map>
using namespace std;
#ifndef BLOCKS
#define BLOCKS 20
#endif
constexpr int N=BLOCKS;
static_assert(N>=12 && N<=80);
template<size_t k> using V=array<I,k>;
using Six=V<6>;
I a(int j){assert(j>0);return frac(1,4LL*j*j-1);}
I w(int j){return j? a(6*abs(j)):I(0);}
const I h=micro(24700),l=micro(12500),hr=micro(22952),lr=micro(11516);
const I Wr=nano(105768),Pr=pico(690851),W=nano(107600);
const I lam=nano(114);
const Six Xlim{0,nano(24500),micro(102),micro(148),micro(197),frac(66,99000)};
const Six Xscale{0,micro(500),micro(2000),micro(3000),micro(5000),micro(10600)};
const Six C{0,nano(805500000),nano(510800000),nano(79710000),nano(5926000),nano(261250)};
const int lowB[]={0,499,2649,3932,5066,6144};
const int highB[]={0,502,2654,3942,5082,6169};
const int third[]={0,2114,4910,11252,18588,27137};
const int fourth[]={0,8,7,28,60,106};
const int cLow[]={0,69928,15543,7015,3623,1598};
const int cHi[]={0,64955,11958,4518,2038,827};
I beta(int j){return {frac(lowB[j],1000).l,frac(highB[j],1000).h};}
I norm2(const Six& s){
    I x=0;
    for(int j=1;j<=5;j++)x+=sq(s[j]);
    return upper(x);
}
I rows(const Six& v,int n){
    I x=0;
    for(int i=0;i<n;i++){
        I y=0;
        for(int j=0;j<n;j++)if(i!=j)y+=v[abs(j-i)];
        x=mx(x,y);
    }
    return upper(x);
}
struct Tables{
    V<N+1> wt{},next{};
    array<Six,N+1> f{};
    array<V<3>,N+1> Lr{};
    Tables(){
        constexpr int m=400;
        I tail=2*sq(w(1))/(3*m*m*m);
        for(int r=0;r<=N;r++){
            for(int j=1;j<=5;j++)f[r][j]=a(6*r+j);
            if(!r)continue;
            wt[r]=w(r);
            next[r]=f[r][1];
            for(int j=0;j<3;j++){
                I x=0;
                for(int i=1;i<=m;i++)x+=w(i)*a(6*(r+i)+j);
                Lr[r][j]=6*I(x.l,(x+tail/2).h)/wt[r];
            }
        }
    }
} tab;

I tighter(I fallback,I x,I den){
    return den.l>0?cap(fallback,x/den):upper(fallback);
}
struct Parameters{
    I D,t,q,d,u,e,z2,v2,def,Wt,Extra,tailM;
    V<N+1> Q{},av{};
    Parameters(I D_,I t_,I q_):D(D_),t(t_),q(q_){
        assert(D.l>=0 && t.l>=0 && q.l>=0 && q.h<=I(2).h);
        d=sq(D);
        u=rt(1-d);
        u=mn(I(1),mx(micro(860000),u));
        e=1/(1+u);
        z2=2*sq(u)*q;
        v2=rt(pos(1-d*z2));
        v2=cap(v2,1);
        // Q_r is an upper bound for (1-|mu_6r|^2)/D^2.
        def=0;
        for(int r=1;r<=N;r++){
            I Y=(r*r/4)*q+(r%2)*e;
            I a0=upper(Y),b=lower(d);
            I qq;
            if((b*a0).h>=I(1).l)qq=b.l>0?1/b:I(r*r);
            else qq=a0*(2-b*a0);
            Q[r]=cap(qq,r*r);
            if(r==1)Q[r]=1;
            def+=2*sq(tab.wt[r])*Q[r];
            av[r]=upper(tab.wt[r]*(r==1?upper(u):(r==2?v2:I(1))));
        }
        tailM=2*sq(a(6))/(3*N*N*N);
        def=cap(def+tighter(2*sq(a(6))/N,tailM,d),micro(161));
        Wt=upper(hr-2*a(6)*(1-upper(u))-2*a(12)*(1-v2));
        // Guaranteed losses of the regular fourth moment.
        I u2=sq(u);
        Extra=6*sq(sq(a(6)))*(1+u2);
        Extra+=24*sq(a(6))*sq(a(12))*(1+z2*u2);
        Extra+=8*sq(a(6))*a(6)*a(18)*(1+u+u2)/(1+u);
        Extra+=24*sq(a(6))*sq(a(18));
        Extra=lower(frac(689,100)*Extra);
    }
};
struct Estimate{
    const Parameters& p;
    I D,t,q,d,u,e;
    Six x,U{},r2{},r3{},s{},res{};
    I G5,G6,L2,w5,tailB,B,loss,rel,abs0,c3,eta,x10,qL,qH,lowCost,upperS;
    V<N+1> b{};
    array<Six,N+1> y{};
    Estimate(const Parameters& pp,const Six& xx,I upper0):p(pp),D(pp.D),t(pp.t),
        q(pp.q),d(pp.d),u(pp.u),e(pp.e),x(xx),upperS(upper0){
        for(int j=1;j<=5;j++)U[j]=upper(x[j]*(4*j*j-1));
        L2=norm2(U);
        w5=rows(U,5);
        G5=cap(1+D*w5,frac(102,100));
        G6=cap(1+D*rows(U,6),frac(1086,1000));
        blocks();
        high();
        relative();
        absolute();
        harmonics();
    }
    void blocks(){
        y[0]=x;
        b[0]=upper(rt(norm2(x)));
        B=2*sq(b[0]);
        for(int r=1;r<=N;r++){
            I c=0,c1=0;
            I sqrQ=upper(rt(p.Q[r]));
            for(int j=1;j<=5;j++){
                I a0=tab.f[r][j];
                I b0=(r+1)*U[j]+r*U[6-j]+r*(r+1)*upper(D)*upper(e);
                I v=cap(U[j]+sqrQ,b0);
                y[r][j]=upper(a0*tighter(v,1,D));
                c+=sq(y[r][j]);
                c1+=sq(a0*U[j]);
            }
            I T=cap(rt(c),rt(c1)+tab.next[r]*rt(G5*p.Q[r]));
            T=tighter(T,tab.next[r]*rt(G5),D);
            b[r]=T;
            for(int j=1;j<=5;j++)y[r][j]=cap(T,y[r][j]);
            B+=2*sq(T);
        }
        tailB=tighter(2*sq(a(6))*sq(rt(G5)+rt(L2)/(N+1))/N,p.tailM*G5,d);
        B=cap(B+tailB,micro(700));
    }

    void high(){
        // Lower bound for the high cubic deficit divided by D^2.
        loss=0;
        I term=L2+sq(w5)/4;
        for(int r=1;r<=N;r++){
            I mass=tab.wt[r];
            auto Lr=tab.Lr[r];
            I off=0,v=0;
            for(int j=1;j<=5;j++){
                off+=U[j]*y[r][j];
                v+=tab.f[r][j]*sq(U[j]);
            }
            off=cap(off,rt(L2)*b[r]);
            I z0=(r==1?I(1):(r==2?p.z2:I(0)));
            I p0=2*p.av[r]*off;
            // p.av[r] bounds a_{6r} |mu_{6r}|.
            I direct=sq(mass)*Lr[0]*z0-p0*Lr[1]-G5*sq(b[r])*Lr[2];
            I factor=term*(12*r+3)/4;
            I den=mass-G5*tab.next[r];
            if(den.l>0)factor=cap(factor,v/den);
            factor=tighter((1+G6)*factor,sq(G6)-1,d);
            I spectral=-factor*sq(mass)*Lr[0];
            loss+=mx(lower(direct),lower(spectral));
        }
        loss-=3*(1+G6)*term*sq(a(6))*hr*(frac(3,2*N*N)+frac(1,4*N*N*N));
        loss=lower(loss);
    }
    void relative(){
        // Replace X by its sixfold average in the residual.
        I cur=frac(752,100)*(sq(h)+2*h*p.Wt+3*sq(p.Wt))*B;
        I dep=mx(micro(2112)*p.def-micro(1946)*B,micro(938)*p.def-micro(936)*B);
        // min/sup choices below only combine inequalities valid for the same body.
        I cr=I(frac(19676,10000).l,frac(19677,10000).h);
        rel=upper(dep+nano(84)+micro(163)*B+cur-p.Extra-cr*loss);
    }
    void absolute(){
        // Improved range by the degree-six correction.
        I lo=lr-micro(1870)*(1-upper(u)),hi=hr-micro(3770)*(1-upper(u));
        for(int j=1;j<=5;j++){
            lo+=upper(D)*U[j]*cHi[j]/100000;
            hi+=upper(D)*U[j]*cLow[j]/100000;
        }
        hi=cap(h,hi);
        lo=cap(l,lo);
        assert(hi.l>=lo.h && hi.l>lr.h);
        I W0=cap(W,Wr-2*d*(sq(a(6))+p.z2*sq(a(12)))+B*d);
        I c=-micro(2600),r=frac(7264,1000);
        I L0=frac(97,10000000)+r*(hi*lo+2*c*(hi-lo)-sq(c));
        I w=mn(W0,L0*100/1742);
        I K0=frac(19712,10000)+r*(hi-lo-2*c);
        I mean=-pico(1318800)+r*sq(c)*lo*hi+L0*w-frac(871,100)*sq(w)+K0*(Pr-loss*d);
        I q6=2*a(6)*a(12)*u*(1-q*d)-frac(386,100000000)-B*d;
        I f6=a(6)*u+I(frac(7195,1000).l,frac(7228,1000).h)*q6-
             frac(36964,1000)*rt(W*pico(42250))-168*pico(42250);
        assert(f6.l>0);
        I H6=2*nano(7659)*f6-pico(1);
        abs0=upper(mean-H6);
        c3=K0;
    }
    I angularLimit(I S,int j){
        I z=(j<=3?4:1)*lam;
        // A trial parameter whose feasibility is valid on the entire box.
        I a0=rt(upper(S)/z);
        I g=mx(nano(1),a0);
        g=cap(g,lower(1/((j<=3?4:1)*upper(D))));
        assert(g.l>0 && times(g.h,(j<=3?4:1)*D.h)<=times(scale,scale));
        I x0=S/(2*g)+z*g/2+(j<=3?2:1)*eta;
        return tighter(x0,nano(j<=3?341:172),D);
    }
    void harmonics(){
        eta=upper(nano(392)*y[1][1]+nano(112)*rt(B));
        upperS=cap(upperS,frac(17,100)*B+nano(500));
        upperS=tighter(upperS,nano(341),d);
        I extra=2*rt(p.tailM*(tailB+2*sq(b[N])));
        for(int j=1;j<=5;j++){
            I q2=0;
            for(int k=1;k<=N;k++)
                q2+=2*p.av[k]*(y[k][j]+y[k-1][6-j]);
            r2[j]=cap(q2+extra+upper(D)*B,2*rt(W*B));
            r3[j]=upper(micro(540)*rt(B));
            res[j]=upper(frac(third[j],1000)*r3[j]+4*fourth[j]*h*micro(206)*rt(B));
            s[j]=upper(res[j]+angularLimit(upperS,j)/C[j]);
        }
        qL=0;
        for(int j=1;j<=4;j++){
            qL+=x[j]*x[5-j]*upper(D);
            qL+=2*x[j]*(j==1?p.av[1]:(y[1][j-1]*upper(D)));
        }
        qL=upper(qL);
        qH=tighter(r2[5],frac(361,10000000),D);
        x10=upper(y[1][4]*upper(D));
        I pen=0;
        for(int j=1;j<=4;j++){
            I row=0;
            for(int i=1;i<=4;i++){
                int k=i+j;
                row+=(k<6?upper(D)*x[k]*(k<=4?2:1):
                      (k==6?p.av[1]:upper(D)*y[1][k-6]));
            }
            pen=mx(pen,6*row);
        }
        lowCost=0;
        for(int j=1;j<=4;j++){
            I w=6/beta(j);
            I a=upper(w*s[j]),c=lower(w-pen);
            assert(c.l>0);
            I t=mn(x[j],a/(2*c));
            lowCost+=a*t-c*sq(t);
        }
        lowCost=upper(lowCost);
    }
    I bound(I coef,I highBound){
        I yy=t/99;
        I v=coef*6;
        I K=v/(2*C[5]*beta(5));
        I a0=K*yy;
        I par=tighter(a0,1,D);
        // Upper bound on the part proportional to y^2. At saturation keep
        // the additional negative term from the bound on the high cross term.
        I minY=mn(yy,1/(K*upper(D)));
        I excess=0;
        if(D.l>0)excess=pos(yy-1/(K*D));
        I charge=2*C[5]-v*mn(frac(361,10000000),qH*D);
        assert(charge.l>0 && (2*C[5]-lam*K).l>0);
        I ans=highBound+coef*lowCost+v*sq(yy)*x10
            -K*(2*C[5]-lam*K)*sq(minY)-charge*excess/upper(D)
            +2*par*(C[5]*(res[5]+beta(5)*qL)+eta);
        return upper(ans);
    }
    I grade(){
        I cr={frac(19676,10000).l,frac(19677,10000).h};
        I a=bound(cr,rel);
        I b=d.l>0?bound(c3,upper(abs0/d)):I(1);
        I y5=t/99;
        I fifth=6*y5*(cap(qH,(s[5]-y5)/beta(5)+qL)+y5*x10);
        I whole=lowCost+fifth;
        I S=rel+cr*whole;
        if(d.l>0)S=mn(S,abs0/d+c3*whole);
        if((y5-s[5]-beta(5)*r2[5]).l>0)return -1;
        upperS=cap(upperS,S);
        return cap(cap(a,b),upperS);
    }
    void update(Six& nx,I& ns){
        ns=upperS;
        for(int j=1;j<=4;j++)nx[j]=cap(x[j],s[j]+beta(j)*r2[j]);
    }
};
I attempt(I D,I t,I q,int steps){
    assert(D.h>0);
    I d=sq(D);
    if(d.l>(1-sq(frac(86,100))).h || (D*t).l>micro(66000).h)return -1;
    Parameters p(D,t,q);
    Six x{};
    for(int j=1;j<=4;j++)x[j]=tighter(Xscale[j],Xlim[j],D);
    x[5]=tighter(upper(t/99),Xlim[5],D);
    I S=micro(200);
    I best=1;
    for(int i=0;i<steps;i++){
        Estimate f(p,x,S);
        I res=f.grade();
        best=cap(best,res);
        if(best.h<0)return best;
        Six old=x;
        I s0=S;
        f.update(x,S);
        if(S.h==s0.h && old[1].h==x[1].h && old[2].h==x[2].h &&
           old[3].h==x[3].h && old[4].h==x[4].h)break;
    }
    return best;
}
struct Region{int a,b,c,d,e,f;};
struct Stats{
    long long count=0,leaves=0,cuts=0;
    I maxFrac=-1;
    bool active=true;
    void go(Region r,int depth=0){
        if(!active)return;
        auto [a,b,c,d,e,f]=r;
        assert(a>=0 && b>a && d>c && f>e);
        if(1LL*a*c>66000000000LL){
            cuts++;return;
        }
        ++count;
        I D=interval(a,b),t=interval(c,d),q=interval(e,f);
        I k=attempt(D,t,q,depth<10?2:depth<18?4:8);
        if(k.h < -pico(1000).h){
            maxFrac=mx(maxFrac,k);
            ++leaves;return;
        }
        if(depth>=55||(b-a<16 && d-c<10 && f-e<150)){
            cout<<"Unresolved "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<e<<" "<<f<<" bound "<<k*1000000<<endl;
            active=false;
            return;
        }
        auto A=r,B=r;
        L scoreD=100LL*(b-a),scoreT=180LL*(d-c),scoreQ=9LL*(f-e);
        if(scoreD>=scoreQ && scoreD>=scoreT){
            A.b=B.a=(a+b)/2;
        }else if(scoreT>=scoreQ){
            A.d=B.c=(c+d)/2;
        }else{
            A.f=B.e=(e+f)/2;
        }
        go(A,depth+1);
        go(B,depth+1);
    }
};
int main(){
    Stats stats;
    stats.go({0,511000,0,1050000,0,2000000});
    cout<<"Blocks per side "<<N<<endl;
    cout<<"Boxes "<<stats.count<<" leaves "<<stats.leaves<<" geometric cuts "<<stats.cuts
        <<" max bound in millionths "<<stats.maxFrac*1000000<<endl;
    if(!stats.active)return 1;
    assert(stats.count+stats.cuts==2*(stats.leaves+stats.cuts)-1);
    assert(stats.maxFrac.h < -pico(1000).h);
    cout<<"PASS"<<endl;
}
