// Cut-arm / selected full jump obstruction. Dyadic interval and rank
// routines adapted from the independent checks of 2309 and 2322.
// g++ -O3 -std=c++20 arms.cpp -o arms && ./arms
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
using Samples=array<P,7>;
using Palette=array<B,9>;
using Slots=array<B,12>;
const B low(small,G), chord(G/128,G), zero(0,0);
B F(B a){return radical(one-quarter*square(a));}

bool capacity(const Samples& points,const Palette& list,int known){
    assert(known==8 || known==9);
    constexpr int target=12;
    int n=known==8; // reserve circumcenter when a low is missing
    P accepted[12];
    for(int t=0;t<(known==8?3:1);++t){
        int a=t,b=(t+1)%3,c=(t+2)%3;
        P O=points[a],F=points[b],T=points[c];
        B d2=len(F-O);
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
            if(n>=target)return;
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
            if(n>=target)return true;
        }
    }
    return n>=target;
}


using Box=array<B,3>;
long long seen;
int deepest;

bool clip(P& x,P y){return narrow(x.x,y.x)&&narrow(x.y,y.y);}
struct Ranks {
    Slots lo;
    int n=0;
    B dd;
    void add(B x){assert(n<12);lo[n++]=x;}
    bool survive(int depth, const Samples& sites)const{
        assert(n==12);
        Slots L=lo;
        for(int j=0;j<n;++j)if(!narrow(L[j],low))return false;
        sort(L.begin(),L.begin()+n,[](B u,B v){return u.h==v.h?u.l>v.l:u.h<v.h;});
        int q=0, rank[12]={};
        Palette pal;
        auto cost=[](Int l,Int h){
            int j=1;
            while((Big(l)<<(2*j))<h){++j;assert(j<=7);}
            return j;
        };
        for(int j=0;j<n;++j){
            if(!q||L[j].l>pal[q-1].h)pal[q++]=L[j];
            if(q>7)return false;
            for(int k=0;k<j;++k)if(L[k].h<L[j].l)
                rank[j]=max(rank[j],rank[k]+cost(L[k].h,L[j].l));
            // The required unit rank lies strictly above every low.
            if(rank[j]+cost(L[j].h,G)>7)return false;
        }
        if(q<6||depth<(q==6?10:8))return true;
        pal[q]=one;pal[q+1]=dd;
        if(!capacity(sites,pal,q+2))return false;
        return true;
    }
};

bool possible(Box box,int d){
    auto [x,y,z]=box;
    B p=x*y;
    if(Big(1000)*p.l>Big(159)*G)return false;
    B dd=one+p,inv=reciprocal(dd);
    B a=half*(x+y),n=half*(x-y),H=F(x-y);
    P W{},N{x,zero},R{a,H},S{n,H};
    P X{half*x,F(x)};
    // Here w=p/z is not a measured chord. In particular it may exceed one.
    B w=p*reciprocal(z);
    B root3=radical(one+two);
    if(!narrow(w,B(0,root3.h+z.h)))return false;
    B diff=z-w;
    if(!narrow(diff,B(-root3.h, G)))return false;
    // W=0. Positive signed coordinate for Z, negative one for T.
    P E=inv*(half*(z+w)*R+F(diff)*J(R)),Z=z*E;
    B t=square(z)-quarter*square(square(z)-p);
    if(t.h<0||!clip(Z,inv*(half*(square(z)+p)*R+radical(t)*J(R))))return false;
    P T=half*Z-F(z)*J(E);
    B rt=quarter*square(w)+square(F(z)-F(diff));
    if(!narrow(rt,len(R-T)))return false;
    Ranks all;all.dd=dd;
    for(B u:{square(x),square(y),square(z),rt,len(X-R),len(X-S)})all.add(u);
    for(P U:{Z,T}){
        for(P V:{N,S,X}){
            B r=len(U-V);
            if(!narrow(r,len(U)+len(V)-two*dot(U,V)))return false;
            all.add(r);
        }
    }
    B minrad=radical(p+one-quarter)-half*root3;
    B mm=square(minrad);
    for(int k=0;k<all.n;k++)if(mm.l>all.lo[k].h)return false;
    return all.survive(d,{Z,T,X,W,N,R,S});
}

long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==17)return 1;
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
    printf("Cut-F: primary %lld depth %d unresolved %lld\n",seen,deepest,open);
    assert(!open);
}
