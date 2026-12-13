// A cut on one side, a half-marked double selection on the other.
constexpr int measured=8;
#include "grid.hpp"

// Unit-circle intersection at the directed side of length a; return
// its coordinates in S=(0,0), W=(1,0) when p=abu and s=a/2-i=bu/2.
P cross_unit(B a,B s) {
    B i=half*a-s,L=F(a),g=radical(one-square(i));
    B slope=(i+half*a)*reciprocal(g+L);
    return {half*square(s)*(one+square(slope)),s*(L+half*a*slope)};
}


bool possible(Box box,int d){
    auto [a,b,u]=box;
    B p=a*b*u;
    if(Big(1000)*p.l>Big(159)*G)return false;
    B dd=one+p,inv=reciprocal(dd);
    Ranks base;base.dd=dd;
    B i=half*(a-u*b),j=half*(b-u*a);
    B g=radical(one-square(i)),q=radical(one-square(j));
    P S{},W{one,zero},N{one-a*i,a*g},R{b*j,b*q};
    P X=cross_unit(a,half*u*b),Y=cross_unit(b,half*u*a);
    B wy=two*Y.x;
    Y.x=one-Y.x;
    B xy=len(X-Y),nr=len(N-R);
    if(!narrow(xy,one-two*dot(X,Y-W)))return false;
    if(!narrow(nr,one+two*p+two*a*b*(i*j-g*q)))return false;
    for(B k:{square(a),square(b),xy,nr,wy,two*X.x,len(R-X),len(N-Y)})base.add(k);
    B root3=radical(one+two);
    B minrad=radical(p+one-quarter)-half*root3;
    B mm=square(minrad);
    for(int k=0;k<base.n;k++)if(mm.l>base.lo[k].h)return false;
    if(!base.survive(d))return false;
    if(d<6)return true;
    P r=R-W;
    auto complete=[&](B z,bool end){
        B w=p*reciprocal(z);
        if(!narrow(w,B(0,root3.h+z.h)))return false;
        B diff=z-w;
        if(!narrow(diff,B(-root3.h,G)))return false;
        P E=inv*(half*(z+w)*r+F(diff)*J(r)),offset=z*E;
        B t=square(z)-quarter*square(square(z)-p);
        if(t.h<0||!clip(offset,inv*(half*(square(z)+p)*r+radical(t)*J(r))))return false;
        P Z=W+offset,T=W+half*offset-F(z)*J(E);
        B rt=quarter*square(w)+square(F(z)-F(diff));
        if(!narrow(rt,len(R-T)))return false;
        Ranks all=base;
        all.add(square(z));all.add(rt);
        for(P V:{N,S,X,Y}){
            all.add(len(Z-V));all.add(len(T-V));
        }
        for(int k=8;k<all.n;k++)if(mm.l>all.lo[k].h)return false;
        return all.survive(d,{X,Y,Z,W,N,R,S,T},end);
    };
    return axis(chord,d+1,complete);
}
long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==14)return 1;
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
    long long open=walk({chord,chord,B(0,G)},0);
    printf("C-A2: primary %lld depth %d axis %lld unresolved %lld\n",seen,deepest,inner,open);
    return open!=0;
}
