// Closed interval and palette tests adapted from 2334.
// Each translation unit defines 'measured' before including this file.
#pragma once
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
static_assert(measured==7 || measured==8);
using Samples=array<P,measured>;
using Palette=array<B,9>;
using Slots=array<B,24>;
const B low(small,G), chord(G/128,G), zero(0,0);
B F(B a){return radical(one-quarter*square(a));}

bool capacity(const Samples& points,const Palette& list,int known){
    assert(known==8 || known==9);
    constexpr int target=19-measured;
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
            // Here either W or S is at 0, so both coordinates are within sqrt(2)<3/2.
            B box(-3*G/2,3*G/2),unknown(small,G);
            if(!narrow(q.x,box)||!narrow(q.y,box))return;
            for(int j=0;j<measured;++j){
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
    void add(B x){assert(n<24);lo[n++]=x;}
    bool survive(int depth, Samples sites={},bool last=false)const{
        Slots L=lo;
        for(int j=0;j<n;++j)if(!narrow(L[j],low))return false;
        sort(L.begin(),L.begin()+n,[](B u,B v){return u.h==v.h?u.l>v.l:u.h<v.h;});
        int q=0, rank[24]={};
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
        if(!last||q<6||depth<(q==6?10:8))return true;
        pal[q]=one;pal[q+1]=dd;
        if(!capacity(sites,pal,q+2))return false;
        return true;
    }
};

long long inner=0;
template<class F> bool axis(B a,int depth,F& run){
    ++inner;
    if(!run(a,depth==0))return false;
    if(depth==0)return true;
    Int m=(a.l+a.h)/2;
    return axis(B(a.l,m),depth-1,run)||axis(B(m,a.h),depth-1,run);
}

