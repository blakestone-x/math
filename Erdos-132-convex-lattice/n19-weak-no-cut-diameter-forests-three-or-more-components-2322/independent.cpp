// Independent 2322 replay. Grid engine developed for my independent 2309 check.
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
using Samples=array<P,8>;
using Palette=array<B,9>;
using Slots=array<B,24>;
const B low(small,G), chord(G/128,G), zero(0,0);
B F(B a){return radical(one-quarter*square(a));}

bool capacity(const Samples& points,const Palette& list,int known,int size){
    int target=19-size;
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
            // Here W=0 or Q=0, so both coordinates are within sqrt(2)<3/2.
            B box(-3*G/2,3*G/2),unknown(small,G);
            if(!narrow(q.x,box)||!narrow(q.y,box))return;
            for(int j=0;j<size;++j){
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
enum Kind {TWO1, TWO2, FF, FH, HF, LAST1, LAST2};
Kind kind;
const char* tag[]={"TWO1","TWO2","FF","FH","HF","LAST1","LAST2"};
long long seen, inner;
int deepest;

bool clip(P& x,P y){return narrow(x.x,y.x)&&narrow(x.y,y.y);}
struct Ranks {
    Slots lo;
    int n=0;
    B dd;
    void add(B x){assert(n<24);lo[n++]=x;}
    bool survive(int depth, Samples sites={},int count=0)const{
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
        if(!count||q<6||depth<(q==6?10:8))return true;
        pal[q]=one;pal[q+1]=dd;
        if(!capacity(sites,pal,q+2,count))return false;
        return true;
    }
};

template<class F> bool axis(B a,int depth,F& run){
    ++inner;
    if(!run(a,depth==0))return false;
    if(depth==0)return true;
    Int m=(a.l+a.h)/2;
    return axis(B(a.l,m),depth-1,run)||axis(B(m,a.h),depth-1,run);
}

// Unit-circle intersection at the directed side of length a; return
// its coordinates in Q=(0,0), B=(1,0) when p=abu and s=a/2-i=bu/2.
P cross_unit(B a,B s) {
    B i=half*a-s,L=F(a),g=radical(one-square(i));
    B slope=(i+half*a)*reciprocal(g+L);
    return {half*square(s)*(one+square(slope)),s*(L+half*a*slope)};
}

bool possible(Box box,int d){
    auto [x,y,z]=box;
    B p=kind==HF?x*y*z:x*y;
    bool many=kind==FF||kind>=LAST1;
    if(Big(1000)*p.l>Big(many?106:255)*G)return false;
    B dd=one+p,D=radical(dd),inv=reciprocal(dd);
    Ranks base;base.dd=dd;
    base.add(square(x));base.add(square(y));
    if(kind==HF){
        B i=half*(x-z*y),j=half*(y-z*x);
        B g=radical(one-square(i)),q=radical(one-square(j));
        P Q{},Bsite{one,zero},Psite{one-x*i,x*g},Fsite{y*j,y*q};
        P X=cross_unit(x,half*z*y),Y=cross_unit(y,half*z*x);
        B by=two*Y.x;Y.x=one-Y.x;
        base.add(two*X.x);base.add(by);
        base.add(len(X-Fsite));base.add(len(Y-Psite));
        B xy=len(X-Y),pf=len(Psite-Fsite);
        if(!narrow(xy,one-two*dot(X,Y-Bsite)))return false;
        if(!narrow(pf,one+two*p+two*x*y*(i*j-g*q)))return false;
        base.add(pf);base.add(xy);
        if(!base.survive(d))return false;
        if(d<6)return true;
        auto complete=[&](B r,bool end){
            B w=p*reciprocal(r);
            if(!narrow(w,chord))return false;
            P e=inv*(F(r-w)*J(Psite)-half*(r+w)*Psite);
            P K=Psite+r*e,O=Q-w*e;
            Ranks all=base;
            all.add(square(r));all.add(square(w));
            for(P t:{X,Y,Bsite,Fsite})for(P v:{K,O})all.add(len(t-v));
            return all.survive(d,{X,Y,K,Bsite,Psite,Q,Fsite,O},end?8:0);
        };
        return axis(chord,d+1,complete);
    }

    // Translating W to zero gives R=(a,H), S=(n,H).
    B a=half*(x+y),n=half*(x-y),H=F(x-y);
    P W{},N{x,zero},R{a,H},S{n,H};
    P X{half*x,kind==LAST2?H-F(y):F(x)};
    base.add(len(X-(kind==LAST2?W:R)));
    base.add(len(X-(kind==LAST2?N:S)));

    if(kind>=LAST1){
        P Y=reciprocal(D)*((one-half*square(z))*R-z*F(z)*J(R));
        B yr=square(D-one)+D*square(z);
        if(!narrow(yr,len(Y-R)))return false;
        B ys=len(Y-S),yn=len(Y-N);
        if(!narrow(ys,yr+square(y)+two*y*(Y.x-a)))return false;
        if(!narrow(yn,one+square(x)-two*x*Y.x))return false;
        for(B t:{yr,ys,yn,len(X-Y)})base.add(t);
        if(!base.survive(d))return false;
        if(d<7)return true;
        auto complete=[&](B c,bool end){
            P Z=half*square(c)*Y+c*F(c)*J(Y);
            Ranks all=base;all.add(square(c));
            for(P v:{N,S,X,R})all.add(len(Z-v));
            return all.survive(d,{X,Y,Z,W,N,R,S},end?7:0);
        };
        return axis(chord,d+1,complete);
    }

    B w=p*reciprocal(z);
    if(!narrow(w,kind==FH?B(0,G):chord))return false;
    if(kind==FF && (D*(H*F(z-w)-a*half*(z+w))).h < (radical(p)*(one+two-p)).l)return false;
    P E=inv*(half*(z+w)*R+F(z-w)*J(R));
    P Z=z*E;
    // Intersect direct and correlated expressions for the projections of Z.
    B t=square(z)-quarter*square(square(z)-p);
    if(t.h<0||!clip(Z,inv*(half*(square(z)+p)*R+radical(t)*J(R))))return false;
    B zn=len(Z-N),zs=len(Z-S),zx=len(Z-X);
    if(!narrow(zn,square(z)+square(x)-two*x*Z.x))return false;
    if(!narrow(zs,square(z)+one-two*dot(Z,S)))return false;
    if(!narrow(zx,square(z)+one-two*dot(Z,X)))return false;
    for(B v:{zn,zs,zx,square(z)})base.add(v);
    if(kind==FH){
        P Y{half*x,H-F(y)};
        for(P v:{W,N,X,Z})base.add(len(Y-v));
        return base.survive(d,{X,Y,Z,W,N,R,S},7);
    }
    P T=R-w*E;
    for(B v:{square(w),len(X-T),len(N-T),len(S-T)})base.add(v);
    if(kind==FF)return base.survive(d,{X,T,Z,W,N,R,S},7);
    P Y=kind==TWO1 ? half*Z-F(z)*J(E) : half*(R+T)+F(w)*J(E);
    for(P v:{X,N,S,kind==TWO1?R:W})base.add(len(Y-v));
    return base.survive(d,{X,T,Z,W,N,R,S,Y},8);
}

long long walk(Box box,int d){
    ++seen;deepest=max(deepest,d);
    if(!possible(box,d))return 0;
    if(d==20)return 1;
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

int main(int argc,char**argv){
    for(int t=0;t<7;++t){
        if(argc>1 && t!=argv[1][0]-'0')continue;
        kind=Kind(t);
        seen=inner=deepest=0;
        long long open=walk({chord,chord,t>=HF?B(0,G):chord},0);
        printf("%s primary %lld fourth-axis %lld depth %d unresolved %lld\n",
            tag[t],seen,inner,deepest,open);
        fflush(stdout);assert(!open);
    }
}
