// F0 chart. Compile separately with g++ -std=c++20 -O3.
#include "common.hpp"
using Box=array<B,3>;

bool possible(Box box,int d){
    auto [z,x,p]=box;
    if(Big(1000)*p.l>Big(125)*G)return false;
    B dd=one+p,D=radical(dd),inv=reciprocal(D),root3=radical(one+two);
    B minrad=radical(p+one-quarter)-half*root3;
    B mm=square(minrad);
    P W{},R{D,zero};
    auto wing=[&](B c,P& Z,P& T,B& tt){
        if(c.h<minrad.l)return false;
        B v=p*reciprocal(c);
        if(!narrow(v,B(0,root3.h+c.h)))return false;
        B diff=c-v;
        if(!narrow(diff,B(-root3.h,G)))return false;
        B L=F(diff);
        P E{half*(c+v)*inv,L*inv};
        Z=c*E;
        B h=square(c)-quarter*square(square(c)-p);
        if(h.h<0||!narrow(Z.x,half*inv*(square(c)+p))||!narrow(Z.y,inv*radical(h)))return false;
        T=half*Z-F(c)*J(E);
        if(!clip(T,R-(half*v*E+(F(c)-L)*J(E))))return false;
        tt=quarter*square(v)+square(F(c)-L);
        if(!narrow(tt,len(T-R))||!narrow(tt,low))return false;
        if(!narrow(T.x,half*inv*(one+dd-tt))||!narrow(T.y,B(-G,0)))return false;
        return true;
    };
    P Z,T,N,S;
    B t,s;
    if(!wing(z,Z,T,t))return false;
    B y=p*reciprocal(x);
    if(!narrow(y,chord))return false;
    P e{half*(x+y)*inv,(zero-F(x-y))*inv};
    N=x*e;S=R-y*e;s=square(y);
    if(!narrow(N.x,half*(square(x)+p)*inv))return false;
    if(!narrow(S.x,D-half*(square(y)+p)*inv))return false;
    Ranks base;base.dd=dd;
    auto add=[&](Ranks& b,B c){if(!narrow(c,B(mm.l,G)))return false;b.add(c);return true;};
    for(B v:{square(z),square(x),t,s,len(Z-N),len(Z-S),len(T-N),len(T-S)}){
        if(!add(base,v))return false;
    }
    if(!base.survive(d))return false;
    if(d<5)return true;
    auto complete=[&](B rho,bool end){
        if(rho.h<z.l)return false;
        B az=rho*F(z)-z*F(rho);
        if(az.h<minrad.l)return false;
        P A=half*square(rho)*T+rho*F(rho)*J(T);
        B ar=len(A-R);
        if(!narrow(ar,dd+square(rho)-two*D*A.x))return false;
        Ranks all=base;
        for(B v:{square(rho),square(az),ar,len(A-N),len(A-S)}){
            if(!add(all,v))return false;
        }
        if(!all.survive(d,{Z,T,A,W,R,N,S},end))return false;
        if(!end || d<11)return true;
        P E=T-A;
        for(B sign:{one,zero-one}){
            auto test=[&](B y,bool bend){
                P B0=A+D*((one-two*square(y))*E+sign*y*radical(one-square(y))*two*J(E));
                Ranks ext=all;
                for(P V:{W,R,T,N,S,Z}){
                    B v=len(B0-V);
                    if(!meets(v,one)&&!add(ext,v))return false;
                }
                return ext.survive(d,{Z,T,A,W,R,N,S},bend);
            };
            if(axis(B(0,G/2),d,test))return true;
        }
        return false;
    };
    return axis(B(max(z.l,p.l),G),d+1,complete);
}
long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==16)return 1;
    long long ct=0;
    for(int j=0;j<8;++j){
        Box b=box;
        for(int k=0;k<3;++k){
            Int m=(b[k].l+b[k].h)/2;
            if(j>>k&1)b[k].l=m;else b[k].h=m;
        }
        ct+=walk(b,d+1);
    }
    return ct;
}
int main(){
    long long open=walk({chord,chord,B(0,G/8)},0);
    printf("F0: primary %lld depth %d axis %lld unresolved %lld\n",seen,deepest,inner,open);
    assert(open==0);
}
