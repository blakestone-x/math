// Independent 2309 interval replay. W at the origin; V,Z the first base.
// g++ -O3 -std=c++20 independent.cpp -o independent && ./independent
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdint>
using namespace std;
#ifdef NDEBUG
#error Assertions required
#endif

using Int=int64_t;
using Big=__int128;
constexpr Int G=1LL<<36, small=G/16384, lim=1LL<<61;
struct B {
    Int l,h;
    B():l(0),h(0){}
    B(Int a,Int b):l(a),h(b){assert(a<=b && a>-lim && b<lim);}
};
Int down(Big x){Big y=x/G-(x%G<0);assert(y>-lim&&y<lim);return y;}
B mult(B a,B b){
    Big ll=Big(a.l)*b.l,lh=Big(a.l)*b.h,hl=Big(a.h)*b.l,hh=Big(a.h)*b.h;
    return {down(min({ll,lh,hl,hh})),-down(-max({ll,lh,hl,hh}))};
}
B operator*(B a,B b){return mult(a,b);}
B operator+(B a,B b){return {a.l+b.l,a.h+b.h};}
B operator-(B a,B b){return {a.l-b.h,a.h-b.l};}
B square(B x){
    Int m=x.l>0?x.l:x.h<0?-x.h:0, M=max(x.h,-x.l);
    return {down(Big(m)*m),-down(-Big(M)*M)};
}
B reciprocal(B x){
    assert(x.l>=G/1024);
    Big den=Big(G)*G;
    return {Int(den/x.h),Int((den+x.l-1)/x.l)};
}
Int root(Int a){
    if(a<=0)return 0;
    Big b=Big(G)*a;
    Int j=sqrtl((long double)b);
    assert(0<j&&j<(1LL<<53));
    while(Big(j)*j>b)--j;
    while(Big(j+1)*(j+1)<=b)++j;
    return j;
}
B radical(B x){assert(x.h>=0);return {root(x.l),root(x.h)+1};}
const B one(G,G),half(G/2,G/2),quarter(G/4,G/4),two(2*G,2*G);
bool meets(B a,B b){return a.l<=b.h&&b.l<=a.h;}
struct P{B x,y;};
P operator+(P a,P b){return {a.x+b.x,a.y+b.y};}
P operator-(P a,P b){return {a.x-b.x,a.y-b.y};}
P operator*(B a,P p){return {a*p.x,a*p.y};}
P J(P a){return {B()-a.y,a.x};}
B dot(P a,P b){return a.x*b.x+a.y*b.y;}
B len(P a){return square(a.x)+square(a.y);}
B enclose(B a,B b){return {min(a.l,b.l),max(a.h,b.h)};}
bool narrow(B& a,B b){
    if(!meets(a,b))return false;
    a=B(max(a.l,b.l),min(a.h,b.h));return true;
}
using Samples=array<P,7>;  // V,Z,X,W,N,R,S
using Palette=array<B,9>;
using Slots=array<B,12>;

bool capacity(const Samples& points,const Palette& list,int known){
    int n=known==8; // reserve circumcenter when a low is missing
    P accepted[12];
    for(int t=0;t<(known==8?3:1);++t){
        int a=t,b=(t+1)%3,c=(t+2)%3;
        P O=points[a],F=points[b],T=points[c];
        B d2=len(F-O);
        if(t==0)d2=list[known-1]; // VZ is the diameter
        B d=radical(d2);
        if(d.l<G/256)return true;
        P e=reciprocal(d)*(F-O);
        auto submit=[&](P q,int compulsory){
            // Here W=0, so both coordinates are within sqrt(2)<3/2.
            B box(-3*G/2,3*G/2),unknown(small,G);
            if(!narrow(q.x,box)||!narrow(q.y,box))return;
            for(int j=0;j<7;++j){
                B r=len(q-points[j]);
                bool any=false;
                if(!(compulsory&(1<<j)))
                    for(int k=0;k<known;++k)if(meets(r,list[k])){any=true;break;}
                if(!any && (known==9 || !narrow(unknown,r)))return;
            }
            if(n>=12)return;
            // A union with Euclidean diameter below 1/128 holds one site.
            for(int j=known==8;j<n;++j){
                P rect{enclose(q.x,accepted[j].x),enclose(q.y,accepted[j].y)};
                Big dx=rect.x.h-rect.x.l,dy=rect.y.h-rect.y.l;
                if(dx*dx+dy*dy<Big(small)*G){accepted[j]=rect;return;}
            }
            accepted[n++]=q;
        };
        auto on_line=[&](P foot,B rr,int mask){
            if(rr.h<0)return;
            P v=radical(rr)*J(e);
            submit(foot-v,mask); submit(foot+v,mask);
        };
        B inv=reciprocal(two*d);
        for(int u=0;u<known;++u){
            if(known==8){
                // A and B unknown and equal, radius about T known.
                B q=dot(half*(O+F)-T,e);
                on_line(T+q*e,list[u]-square(q),(1<<a)|(1<<b));
            }
            for(int v=0;v<known;++v){
                B q=(list[u]+d2-list[v])*inv;
                on_line(O+q*e,list[u]-square(q),t?(1<<c):0);
            }
            if(n>=12)return true;
        }
    }
    return n>=12;
}

using Box=array<B,3>;
int mode, deepest;
long long ct[6];
int certify(Box box,int depth){
    auto [x,y,z]=box;
    B p=x*y, dd=one+p, inv=reciprocal(dd);
    B m=half*(x+y), n=half*(x-y), h=radical(one-square(n));
    P W{},N{x,B()},R{m,h},S{n,h};
    P X{half*x,mode?h-radical(one-quarter*square(y)):radical(one-quarter*square(x))};
    P e=(half*z*inv)*R+(radical(dd-quarter*square(z))*inv)*J(R);
    P Z=z*e;
    B q=(square(z)-p)*reciprocal(two*z);
    if(!narrow(q,B(-G,G)))return 1;
    P V=q*e-radical(one-square(q))*J(e);
    // Five ZN,ZS,VN,VS,VR slots beyond the trapezoid,
    // plus three parameter slots, both opposite X legs, XZ and XV.
    Slots L={square(x),square(y),square(z),len(X-(mode?W:R)),len(X-(mode?N:S)),
             len(X-Z),len(X-V),len(Z-N),len(Z-S),len(V-N),len(V-S),len(V-R)};
    if(!narrow(L[7],square(x)+square(z)-two*x*Z.x))return 1;
    if(!narrow(L[8],one+square(z)-two*dot(S,Z)))return 1;
    for(B& f:L)if(!narrow(f,B(small,G)))return 1;
    sort(L.begin(),L.end(),[](B a,B b){return a.h==b.h?a.l>b.l:a.h<b.h;});
    // Earliest finishing non-overlapping intervals and a rank DP ending at 1.
    Palette pal;
    int count=0,rank[12]={};
    auto weight=[](Int lo,Int hi){
        int s=1;
        while((Big(lo)<<(s+s))<hi){++s;assert(s<=7);}
        return s;
    };
    for(int i=0;i<12;++i){
        if(!count||L[i].l>pal[count-1].h)pal[count++]=L[i];
        if(count>7)return 2;
        for(int j=0;j<i;++j)if(L[j].h<L[i].l)
            rank[i]=max(rank[i],rank[j]+weight(L[j].h,L[i].l));
        if(rank[i]+weight(L[i].h,G)>7)return 3;
    }
    if(count>=6 && depth>=(count==6?10:8)){
        pal[count]=one;pal[count+1]=dd;
        if(!capacity({V,Z,X,W,N,R,S},pal,count+2))return count-2;
    }
    return 0;
}
void walk(Box b,int depth){
    deepest=max(deepest,depth);
    int stop=certify(b,depth);
    if(stop||depth==22){++ct[stop];return;}
    for(int k=0;k<8;++k){
        Box child=b;
        for(int j=0;j<3;++j){
            Int h=(b[j].l+b[j].h)/2;
            if(k&(1<<j))child[j].h=h;else child[j].l=h;
        }
        walk(child,depth+1);
    }
}
int main(){
    for(mode=0;mode<=1;++mode){
        fill(ct,ct+6,0);deepest=0;
        B r(G/128,G);
        walk({r,r,r},0);
        printf("mode %d depth %d open %lld domain %lld chains %lld ranks %lld six %lld seven %lld\n",
               mode,deepest,ct[0],ct[1],ct[2],ct[3],ct[4],ct[5]);
        fflush(stdout);
        assert(!ct[0]);
    }
}
