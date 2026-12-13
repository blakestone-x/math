// Independent outward interval census: reflected chart, backwards ratio
// feasibility, reverse greedy disjoint witnesses, both circle signs, and
// a separate recursive cover. Build: g++ -O3 -std=c++20 audit.cpp -o audit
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

// Sort by decreasing left endpoint. Work BACKWARD from the forced unit,
// in units 4^-8 times the interval ticks so every bridge division is exact.
bool feasible(Seg* a,int n){
    assert(n>=1 && n<=19);
    for(int j=0;j<n;j++){
        a[j]=meet(a[j],{U/65536,U});
        if(a[j].lo>a[j].hi)return false;
    }
    sort(a,a+n,[](Seg x,Seg y){return x.lo!=y.lo ? x.lo>y.lo : x.hi<y.hi;});
    Z cur=U*65536;
    int spent=0;
    for(int j=0;j<n;j++){
        Z l=a[j].lo*65536,r=a[j].hi*65536;
        while(!spent || cur>r){
            if(spent==8)return false;
            assert(!(cur%4));
            cur=max(l,cur/4);
            ++spent;
        }
        assert(cur>=l);
    }
    return true;
}

using Cell=array<Seg,3>;
int deepest=0;
Z guard=0,stab=0,open=0,direct=0,tile=0,nodes=0;
array<Z,9> tested{},cReject{},rReject{},limited{},visited{};
struct Geo {
    // 0 X, 1 Y, 2 W, 3 N, 4 R, 5 S, 6 Z
    Box p[7];
    Seg diam,base[19];
    int k=0;
    Seg low[9];
    Z cutoff=0;
    bool by_intersection(){
        Seg delta=p[0].y-p[1].y;
        if(delta.lo<=0)return false;
        Seg inv=inverse(delta+delta);
        Seg center=half(p[0].y+p[1].y);
        int possible=0;
        for(int a=0;a<8;a++)for(int b=0;b<8;b++){
            Seg y=center+(low[b]-low[a])*inv;
            Seg rad=low[a]-square(y-p[0].y);
            rad=meet(rad,low[b]-square(y-p[1].y));
            if(rad.hi<0 || rad.lo>rad.hi)continue;
            Seg x=radical(rad);
            for(auto xr : {zero-x,x}){
                bool ok=true;
                for(int i=2;i<7 && ok;i++){
                    Seg q=dist({xr,y},p[i]);
                    if(q.hi<cutoff || q.lo>diam.hi)ok=false;
                    else if(!overlaps(q,one) && !overlaps(q,diam)){
                        ok=false;
                        for(int j=0;j<8;j++)if(overlaps(q,low[j])){ok=true;break;}
                    }
                }
                if(ok && ++possible==14)return false;
            }
        }
        return true;
    }
    Box bins[14];
    int used=0,seen=0;
    bool compact(Box b){
        Wide u=b.x.hi-b.x.lo,v=b.y.hi-b.y.lo;
        return u*u+v*v<Wide(cutoff)*U;
    }
    bool cover(Z x,Z y,Z w){
        if(++seen>80000)return false;
        Box b{{x,x+w},{y,y+w}};
        Seg slots[19];
        int n=12;
        for(int i=0;i<7;i++){
            Seg q=dist(b,p[i]);
            if(q.hi<cutoff || q.lo>diam.hi)return true;
            if(i<2 || (!overlaps(q,one) && !overlaps(q,diam)))slots[n++]=q;
        }
        copy(base,base+12,slots);
        if(!feasible(slots,n))return true;
        if(compact(b)){
            for(int i=used-1;i>=0;--i){
                auto join=[](Seg q,Seg r){return Seg{min(q.lo,r.lo),max(q.hi,r.hi)};};
                Box temp{join(bins[i].x,b.x),join(bins[i].y,b.y)};
                if(compact(temp)){bins[i]=temp;return true;}
            }
            if(Wide(w)*w*512<Wide(cutoff)*U){
                assert(used<14);
                bins[used++]=b;return used<14;
            }
        }
        assert(w>=2 && w%2==0);
        w/=2;
        return cover(x+w,y+w,w)&&cover(x,y+w,w)&&cover(x+w,y,w)&&cover(x,y,w);
    }
    bool reject(Cell input,int dep){
        Seg x=input[0],y=input[1],z=input[2];
        diam=one+x*y;
        if(Wide(3)*(diam.lo-U)>U){guard++;return true;}
        Seg f=radical(one-fourth*square(x));
        Seg g=radical(one-fourth*square(y));
        Seg h=radical(one-fourth*square(x-y));
        Seg dx=half(x),dy=half(y),a=dx+dy,K=half(square(z)*inverse(diam));
        Seg sn=radical(K*(one+one-K));
        // Mirror the usual chart: W lies on the right, S above it.
        Seg u=h*sn-a*K,v=h*K+a*sn;
        p[0]={zero,f};p[1]={zero,h-g};
        p[2]={dx,zero};p[3]={zero-dx,zero};
        p[4]={zero-dy,h};p[5]={dy,h};p[6]={dx+u,v};
        cutoff=max(U/65536,square(radical(diam-fourth)-half(radical(one+one+one))).lo);
        // All twelve measured low pairs, not identifying reflected duplicates.
        const int endpoints[12][2]={{2,3},{4,5},{0,1},{1,2},{1,3},{0,4},{0,5},
                                    {2,6},{3,6},{5,6},{0,6},{1,6}};
        for(int i=0;i<12;i++)base[i]=dist(p[endpoints[i][0]],p[endpoints[i][1]]);
        base[7]=meet(base[7],square(z));
        // Tighten distances to Z with |Z-W|^2 and the known base norms.
        for(int i=8;i<=10;i++){
            int j=endpoints[i][0];
            Seg dot=(p[2].x-p[j].x)*u-p[j].y*v;
            Seg alt=(i==8?square(x):one)+square(z)+dot+dot;
            base[i]=meet(base[i],alt);
        }
        for(int i=0;i<12;i++){
            base[i]=meet(base[i],{cutoff,U});
            if(base[i].lo>base[i].hi){guard++;return true;}
        }
        if(!feasible(base,12)){stab++;return true;}
        if(dep<8)return false;
        for(int j=0;j<12;j++){
            if(k && base[j].hi>=low[k-1].lo)continue;
            assert(k<8);
            low[k++]=base[j];
        }
        tested[k]++;
        if(k==8 && by_intersection()){
            direct++;cReject[k]++;return true;
        }
        if(dep<10 || (k<=6 && dep<11))return false;
        bool fail=cover(-2*U,-2*U,4*U);
        visited[k]+=seen;
        if(!fail){limited[k]++;return false;}
        tile++;rReject[k]++;return true;
    }
};
void tree(Cell a,int dep){
    ++nodes;
    deepest=max(deepest,dep);
    Geo g;
    if(g.reject(a,dep))return;
    if(dep==14){open++;return;}
    Cell t=a;
    for(int j=7;j>=0;--j){
        for(int k=0;k<3;++k){
            Z mid=a[k].lo+(a[k].hi-a[k].lo)/2;
            assert(mid>a[k].lo && mid<a[k].hi);
            if(j&(1<<k))t[k]={a[k].lo,mid};
            else t[k]={mid,a[k].hi};
        }
        tree(t,dep+1);
    }
}
int main(){
    Seg v{U/256,U};
    tree({v,v,v},0);
    cout<<"nodes "<<nodes<<" guards "<<guard<<" ratio "<<stab<<" circles "<<direct
        <<" covers "<<tile<<" deepest "<<deepest<<" open "<<open<<"\n";
    for(int j=0;j<=8;j++)if(tested[j])
        cout<<j<<" tested "<<tested[j]<<" direct "<<cReject[j]<<" tiled "<<rReject[j]
            <<" visits "<<visited[j]<<" deferred "<<limited[j]<<"\n";
    Z leaves=guard+stab+direct+tile+open;
    assert(nodes==1+8*(nodes-leaves));
    assert(!open);
}
