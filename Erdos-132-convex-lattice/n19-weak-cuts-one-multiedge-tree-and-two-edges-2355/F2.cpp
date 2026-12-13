// F2 chart. Compile separately with g++ -std=c++20 -O3.
#include "common.hpp"
using Box=array<B,3>;

bool possible(Box box,int d){
    auto [x,y,z]=box;
    B p=x*y;
    if(Big(1000)*p.l>Big(125)*G)return false;
    B dd=one+p,inv=reciprocal(dd);
    B a=half*(x+y),n=half*(x-y),H=F(x-y);
    P W{},N{x,zero},R{a,H},S{n,H};
    P X{half*x,F(x)},Y{half*x,H-F(y)};
    // Here w=p/z is not a measured chord. In particular it may exceed one.
    B w=p*reciprocal(z);
    B root3=radical(one+two);
    if(!narrow(w,B(0,root3.h+z.h)))return false;
    B diff=z-w;
    if(!narrow(diff,B(-root3.h, G)))return false;
    // W=0. Positive signed coordinate for Z, no second cut endpoint required.
    P E=inv*(half*(z+w)*R+F(diff)*J(R)),Z=z*E;
    B t=square(z)-quarter*square(square(z)-p);
    if(t.h<0||!clip(Z,inv*(half*(square(z)+p)*R+radical(t)*J(R))))return false;
    Ranks all;all.dd=dd;
    for(B u:{square(x),square(y),square(z),len(X-R),len(Y-W),len(X-Y)})all.add(u);
    for(P V:{N,S,X,Y}){
        B r=len(Z-V);
        if(!narrow(r,len(Z)+len(V)-two*dot(Z,V)))return false;
        all.add(r);
    }
    B minrad=radical(p+one-quarter)-half*root3;
    B mm=square(minrad);
    for(int k=0;k<all.n;k++)if(mm.l>all.lo[k].h)return false;
    return all.survive(d,{Z,Y,X,W,N,R,S},true);
}

long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==12)return 1;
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
    long long open=walk({chord,chord,chord},0);
    printf("F2: primary %lld depth %d axis %lld unresolved %lld\n",seen,deepest,inner,open);
    assert(open==0);
}
