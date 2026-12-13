// B2 chart. Compile separately with g++ -std=c++20 -O3.
#include "common.hpp"
using Box=array<B,4>;

bool possible(Box box,int d){
    auto [x,y,u,m]=box;
    B p=x*y*u;
    if(8*p.l>G)return false;
    B dd=one+p,inv=reciprocal(dd);
    B a=half*(x+y),b=half*(x-y),C=F(x-y),H=radical(dd-square(a));
    if(d>0){
        // D cos(2 chi + psi) upper bound for a
        B U=two-p;
        B val=(square(U)-two*dd-U*p*radical(B(8*G,8*G)-p))*half*inv;
        if(a.l>val.h)return false;
    }
    B s=m*(one-u)*reciprocal(C+H),k=x*y*s;
    B lam=s*y,mu=s*x,L=radical(one+square(lam)),M=radical(one+square(mu));
    B nx=x*L,ny=y*M;
    if(!narrow(nx,chord)||!narrow(ny,chord))return false;
    B root3=radical(one+two),minrad=radical(p+one-quarter)-half*root3,mm=square(minrad);
    B dx=F(nx)*reciprocal(L),dy=F(ny)*reciprocal(M);
    P W{},R{a,H},N{x,k},S{b,H+k};
    P X{half*x-dx*lam,half*k+dx},Y{half*x-dy*mu,H+half*k-dy};
    B w=square(k)+one-x*y*(one-u),h=two*H*k;
    B ws=w+h,nr=w-h;
    Ranks base;base.dd=dd;
    auto add=[&](Ranks& z,B c){if(!narrow(c,B(mm.l,G)))return false;z.add(c);return true;};
    for(B t:{square(nx),square(ny),ws,nr,len(X-R),len(Y-W),len(X-S),len(Y-N),len(X-Y)})if(!add(base,t))return false;
    if(!base.survive(d))return false;
    if(d<4)return true;
    auto complete=[&](B z,bool end){
        if(z.h<minrad.l)return false;
        B w=p*reciprocal(z);
        if(!narrow(w,B(0,root3.h+z.h)))return false;
        B diff=z-w;
        if(!narrow(diff,B(-root3.h,G)))return false;
        P E=inv*(half*(z+w)*R+F(diff)*J(R)),Z=z*E;
        B t=square(z)-quarter*square(square(z)-p);
        if(t.h<0||!clip(Z,inv*(half*(square(z)+p)*R+radical(t)*J(R))))return false;
        P T=half*Z-F(z)*J(E);
        B rt=quarter*square(w)+square(F(z)-F(diff));
        if(!narrow(rt,len(R-T)))return false;
        Ranks all=base;
        if(!add(all,square(z))||!add(all,rt))return false;
        for(P V:{X,Y,N,S})if(!add(all,len(Z-V))||!add(all,len(T-V)))return false;
        return all.survive(d,{Z,T,X,W,N,R,S},end);
    };
    return axis(chord,d+1,complete);
}

long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==15)return 1;
    long long ct=0;
    int split= d<2 ? 2:4;
    for(int j=0;j<(1<<split);++j){
        Box b=box;
        for(int k=0;k<split;++k){
            Int m=(b[k].l+b[k].h)/2;
            if(j>>k&1)b[k].l=m;else b[k].h=m;
        }
        ct+=walk(b,d+1);
    }
    return ct;
}
int main(){
    long long open=walk({B(G/256,G),B(G/256,G),B(0,G),B(0,G)},0);
    printf("B2: primary %lld depth %d axis %lld unresolved %lld\n",seen,deepest,inner,open);
    assert(open==0);
}
