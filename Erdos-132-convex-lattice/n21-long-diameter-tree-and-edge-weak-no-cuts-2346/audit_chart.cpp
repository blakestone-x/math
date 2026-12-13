// Independent 2346 chart. Reflect across the horizontal axis, use
// two-step rotations, a different height formula, and a backward label test.
// Arithmetic and backward solver adapted from this reviewer's 2341 audit.
// g++ -std=c++20 -O3 audit_chart.cpp -o audit_chart
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
using namespace std;
#ifdef NDEBUG
#error assertions required
#endif
using Z=int64_t;
using Wide=__int128_t;
constexpr int BITS=39;
constexpr Z U=Z(1)<<BITS;
constexpr Wide MAXVAL=Wide(1)<<61;

Z checked(Wide x){assert(-MAXVAL<x && x<MAXVAL);return Z(x);}
Z down(Wide x){return checked(x>=0?x>>BITS:-(((-x)+(U-1))>>BITS));}
Z up(Wide x){return -down(-x);}
struct Seg{Z lo,hi;};
constexpr Seg one{U,U},zero{0,0},fourth{U/4,U/4};
Seg operator+(Seg a,Seg b){return {checked(Wide(a.lo)+b.lo),checked(Wide(a.hi)+b.hi)};}
Seg operator-(Seg a,Seg b){return {checked(Wide(a.lo)-b.hi),checked(Wide(a.hi)-b.lo)};}
Seg operator*(Seg a,Seg b){
    Wide p=Wide(a.lo)*b.lo,q=Wide(a.lo)*b.hi,r=Wide(a.hi)*b.lo,s=Wide(a.hi)*b.hi;
    return {down(min(min(p,q),min(r,s))),up(max(max(p,q),max(r,s)))};
}
Seg square(Seg a){
    const Wide p=Wide(a.lo)*a.lo,q=Wide(a.hi)*a.hi;
    return {(a.lo<=0 && a.hi>=0)?0:down(min(p,q)),up(max(p,q))};
}
Seg half(Seg a){return {a.lo>>1,-((-a.hi)>>1)};}
Seg inverse(Seg a){
    assert(a.lo>0);
    Wide b=Wide(U)*U;
    return {checked(b/a.hi),checked((b+a.lo-1)/a.lo)};
}
Z lower_sqrt(Z a){
    if(a<=0)return 0;
    Wide q=Wide(U)*a;
    Z n=Z(sqrt((long double)q));
    assert(n>0 && n<(Z(1)<<55));
    while(Wide(n)*n>q)--n;
    while(Wide(n+1)*(n+1)<=q)++n;
    return n;
}
Seg radical(Seg a){
    assert(a.hi>=0);
    Z n=lower_sqrt(a.hi);
    return {lower_sqrt(a.lo),n+(Wide(n)*n<Wide(a.hi)*U)};
}
Seg meet(Seg a,Seg b){return {max(a.lo,b.lo),min(a.hi,b.hi)};}
bool overlaps(Seg a,Seg b){return a.lo<=b.hi && b.lo<=a.hi;}
struct Box{Seg x,y;};
Seg dist(Box a,Box b){return square(a.x-b.x)+square(a.y-b.y);}


Box operator+(Box a,Box b){return {a.x+b.x,a.y+b.y};}
Box operator-(Box a,Box b){return {a.x-b.x,a.y-b.y};}
Box operator*(Box a,Seg b){return {a.x*b,a.y*b};}
Box cw(Box a){return {a.y,zero-a.x};}
Box mult(Box a,Box b){return {a.x*b.x-a.y*b.y,a.y*b.x+a.x*b.y};}
Seg dot(Box a,Box b){return a.x*b.x+a.y*b.y;}
Seg twice(Seg a){return a+a;}
Seg quadruple(Seg a){return twice(twice(a));}
Seg unit2,third,range;
struct Labels{
    int n=0;
    Seg s[140];
    bool add(Seg x){
        assert(n<140);
        s[n]=meet(x,range);
        if(s[n].lo>s[n].hi)return false;
        ++n;return true;
    }
    bool valid(){
        sort(s,s+n,[](Seg a,Seg b){return a.lo>b.lo;});
        Z cur=unit2.lo*65536;
        int spent=0;
        for(int i=0;i<n;++i){
            Z l=s[i].lo*65536,r=s[i].hi*65536;
            while(!spent||cur>r){
                if(spent==8)return false;
                assert(cur%4==0);
                cur=max(l,cur/4);
                ++spent;
            }
            assert(cur>=l);
        }
        return true;
    }
};
// Return +1 for available, -1 impossible, 0 split.
int circle(Box a,Box b,Seg r,Seg s,int sign,Box& result){
    Seg w=dist(a,b);
    if(w.lo<=U/65536)return 0;
    Seg proj=w+(r-s);
    Seg area=quadruple(w*r)-square(proj);
    if(area.hi<0)return -1;
    Seg h=radical(area);
    if(sign<0)h=zero-h;
    // Foot plus signed height in reflected coordinates.
    result=a+((b-a)*proj+cw(b-a)*h)*inverse(twice(w));
    if(result.x.lo>2*U||result.x.hi<-2*U||result.y.lo>2*U||result.y.hi<-2*U)return -1;
    // Every point is at most one from P_0.
    result.x=meet(result.x,{-U,U});
    result.y=meet(result.y,{-U,U});
    if(result.x.lo>result.x.hi||result.y.lo>result.y.hi)return -1;
    return 1;
}
int t,par,mode,omit;
long long cnt[3]{};
int possible(Seg u,Seg v){
    Seg Uu=one+square(u),Vv=one+square(v),prod=u*v;
    Seg c=one-prod,s=u+v,r=inverse(Uu*Vv);
    unit2=meet(one-twice(quadruple(prod*c*r)),{3*U/4,U});
    if(unit2.lo>unit2.hi)return 1;
    Seg z=par==2?v:u, ZZ=par==2?Vv:Uu,other=par==2?Uu:Vv;
    third=unit2-quadruple(z*inverse(ZZ)*(s*radical(unit2*inverse(other))-z));
    Seg sep=square(radical(one-unit2*fourth)-half(radical(twice(unit2)+unit2)));
    range={max(unit2.lo/65536,sep.lo),min(unit2.hi,third.hi)};
    third=meet(third,{max(range.lo,twice(unit2).lo-U),range.hi});
    if(third.lo>third.hi)return 1;
    Box P[20],E[12];P[0]={zero,zero};E[0]={one,zero};
    E[1]={(one-square(u))*inverse(Uu),(zero-twice(u))*inverse(Uu)};
    Box two={(square(c)-square(s))*r,(zero-twice(s*c))*r};
    Labels core;
    if(!core.add(third))return 1;
    for(int i=0;i<t;++i){
        if(i>=2)E[i]=mult(E[i-2],two);
        if(E[i].y.lo>0||E[i].x.hi<U-twice(unit2).hi)return 1;
        P[i+1]=(i%2?P[i]-E[i]:P[i]+E[i]);
        for(int j=0;j<i;++j){
            Seg chord=dist(P[i+1],P[j]);
            if(i+1-j==3){if(!overlaps(unit2,chord))return 1;}
            else if(!core.add(chord))return 1;
        }
    }
    if(!core.valid())return 1;
    int N=t+1,S=t+2,T=t-t%2,H=t-1+t%2;
    int center[2][2]={{H,0},{T,1}};
    int unitEnd[2]={mode&1?N:S,mode&2?N:S};
    int start=unitEnd[0],end=N+S-start;
    for(int mask=0;mask<4;++mask){
        bool good=true;
        for(int j=0;j<2;++j){
            int k=j?end:start;
            int f=center[k-N][0],g=center[k-N][1];
            Seg R=unitEnd[0]==k?unit2:third;
            Seg V=unitEnd[1]==k?unit2:third;
            if(omit&&j){
                if(omit==1){f=start;R=one;}
                else {g=start;V=one;}
            }
            int sign=mask&(1<<j)?1:-1;
            int ok=circle(P[f],P[g],R,V,sign,P[k]);
            if(ok==0)return 0;
            if(ok<0){good=false;break;}
        }
        if(!good||!overlaps(dist(P[N],P[S]),one))continue;
        Box edge=P[S]-P[N];
        if(edge.y.lo>0||edge.x.hi<U-twice(unit2).hi ||
           dot(cw(E[t-1]),edge).hi<0||dot(E[t-1],edge).lo>twice(unit2).hi-U)continue;
        Labels all=core;
        for(int k=N;k<=S&&good;++k){
            for(int i=0;i<=t&&good;++i){
                Seg q=dist(P[k],P[i]);
                int j=i==center[k-N][0]?0:i==center[k-N][1]?1:-1;
                if(j>=0&&unitEnd[j]==k){good=overlaps(q,unit2);continue;}
                if(j>=0&&omit!=1+j&&!overlaps(q,third))good=false;
                if(!all.add(q))good=false;
            }
        }
        if(!good||!all.valid())continue;
        // Insert the four junctions in reverse order.
        int L[4]={S,N,H,T},R[4]={0,1,S,N};
        for(int j=0;j<4&&good;++j){
            int k=S+1+j;
            int ok=circle(P[L[j]],P[R[j]],unit2,unit2,1,P[k]);
            if(!ok)return 0;
            if(ok<0){good=false;break;}
            for(int i=0;i<k&&good;++i)
                if(i!=L[j]&&i!=R[j])good=all.add(dist(P[k],P[i]));
            if(good)good=all.valid();
        }
        if(good)return 0;
    }
    return 2;
}
void go(Seg u,Seg v,int depth){
    int status=possible(u,v);
    if(status||depth==(par==3?22:14)){++cnt[status];return;}
    Z a=(u.lo+u.hi)/2,b=(v.lo+v.hi)/2;
    for(Seg I:{Seg{u.lo,a},Seg{a,u.hi}}){
        if(par==3)go(I,I,depth+1);
        else for(Seg J:{Seg{v.lo,b},Seg{b,v.hi}})go(I,J,depth+1);
    }
}
int main(){
    Seg domain{0,U*37/64};
    cout<<"t charts early late open\n";
    for(t=5;t<=9;++t){
        int charts=0;fill(cnt,cnt+3,0LL);
        for(mode=0;mode<4;++mode)for(par=1;par<=3;++par)for(omit=0;omit<=2;++omit){
            if(t==5&&(mode==0||mode==3))continue;
            if(t>6&&par!=3)continue;
            if(omit&&!(t>=7&&t<=8&&(mode==0||mode==3)))continue;
            ++charts;
            go(domain,domain,0);
        }
        cout<<t<<" "<<charts<<" "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[0]<<endl;
        assert(cnt[0]==0);
    }
}
