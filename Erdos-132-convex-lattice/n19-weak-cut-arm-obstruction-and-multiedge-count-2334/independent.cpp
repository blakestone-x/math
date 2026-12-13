// Independent interval diagnostic for the Cut-F seven-site roles.
// g++ -std=c++20 -O3 -Wall independent.cpp -o independent && ./independent
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using z=long long;
using wide=__int128_t;
constexpr z B=1LL<<40, min2=B/16384;
#ifdef NDEBUG
#error Enable assertions
#endif
z rounded(wide a,wide b){ // floor, b > 0
    assert(b>0);
    wide t=a/b-(a<0 && a%b!=0);
    assert(-(wide(1)<<60) < t && t < (wide(1)<<60));
    return z(t);
}
struct R {
    z a,b;
    R(int x=0):a(B*x),b(B*x){}
    R(z l,z h):a(l),b(h){assert(a<=b);}
};
R operator+(R x,R y){return {x.a+y.a,x.b+y.b};}
R operator-(R x,R y){return {x.a-y.b,x.b-y.a};}
R operator*(R x,R y){
    auto [l,h]=minmax({wide(x.a)*y.a,wide(x.a)*y.b,wide(x.b)*y.a,wide(x.b)*y.b});
    return {rounded(l,B),-rounded(-h,B)};
}
R operator/(R x,R y){
    assert(y.a>0);
    return {rounded(wide(x.a)*B,x.a<0?y.a:y.b),-rounded(-wide(x.b)*B,x.b<0?y.b:y.a)};
}
R sq(R x){
    z a=x.a<=0 && x.b>=0 ? 0:min(abs(x.a),abs(x.b));
    z b=max(abs(x.a),abs(x.b));
    return {rounded(wide(a)*a,B),-rounded(-wide(b)*b,B)};
}
z irt(z x){
    if(x<=0)return 0;
    wide y=wide(B)*x; z a=sqrtl((long double)y);
    while(wide(a)*a>y)--a;
    while(wide(a+1)*(a+1)<=y)++a;
    assert(wide(a)*a<=y && wide(a+1)*(a+1)>y);
    return a;
}
R rt(R x){return {irt(x.a),irt(x.b)+1};}
R F(R x){return rt(1-sq(x/2));}
bool intersects(R x,R y){return x.a<=y.b && y.a<=x.b;}
struct V {R x,y;};
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
V operator*(R a,V b){return {a*b.x,a*b.y};}
R dist(V a,V b){return sq(a.x-b.x)+sq(a.y-b.y);}
long long tested6=0,tested7=0;
bool allow(const array<V,7>& site,const vector<R>& labels){
    bool oneMissing=labels.size()==8;
    if(oneMissing)++tested6;else ++tested7;
    int count=int(oneMissing); // Circumcenter reservation.
    vector<V> occupied;
    auto put=[&](V P,int mask)->bool{
        if(P.x.a>2*B||P.x.b< -2*B||P.y.a>2*B||P.y.b< -2*B)return false;
        P.x=R(max(P.x.a,-2*B),min(P.x.b,2*B));
        P.y=R(max(P.y.a,-2*B),min(P.y.b,2*B));
        z l=min2,h=B;
        for(int i:{3,4,5,6,2,1,0}){
            R d=dist(P,site[i]);
            if(!(mask & (1<<i)) && any_of(labels.begin(),labels.end(),[&](R t){return intersects(d,t);}))continue;
            if(!oneMissing)return false;
            l=max(l,d.a);h=min(h,d.b);
            if(l>h)return false;
        }
        if(oneMissing){
            for(V& point:occupied){
                R x(min(P.x.a,point.x.a),max(P.x.b,point.x.b));
                R y(min(P.y.a,point.y.a),max(P.y.b,point.y.b));
                if(192*max(x.b-x.a,y.b-y.a)<=B){
                    point={x,y};
                    return false; // 2/192^2 < 1/128^2.
                }
            }
            occupied.push_back(P);
        }
        return ++count>=12;
    };
    // First X,V; for an absent label, next X,Z (V missing), then V,Z (X missing).
    for(auto ij:{pair{0,1},pair{0,2},pair{1,2}}){
        auto [i,j]=ij;
        int k=3-i-j;
        V A=site[i],C=site[j],H=site[k],v=C-A;
        R L=dist(C,A),d=rt(L);
        if(d.a<B/256)return true;
        V u{v.x/d,v.y/d},w{R(0)-u.y,u.x};
        for(R p:labels){
            if(oneMissing){
                // Only H known, A and C equidistant. Project H to the bisector.
                V r=H-R(B/2,B/2)*(A+C);
                R t=r.x*u.x+r.y*u.y;
                R f=p-sq(t);
                if(f.b>=0){
                   V base=H-t*u,delta=rt(f)*w;
                   if(put(base+delta,(1<<i)|(1<<j))||put(base-delta,(1<<i)|(1<<j)))return true;
                }
            }
            for(R q:labels){
                R a=(L+p-q)/(2*d),f=p-sq(a);
                if(f.b<0)continue;
                V base=A+a*u,delta=rt(f)*w;
                int missing=(j==1?0:(1<<k));
                if(put(base+delta,missing)||put(base-delta,missing))return true;
            }
        }
        if(!oneMissing)break;
    }
    return false; // Every formula and sign has been considered.
}
int mode;
int decide(R x,R y,R z0,int level){
    R D2=1+x*y, h=F(x-y), f=F(x), gy=F(y);
    V W{R(0)-x/2,0},N{x/2,0},P{y/2,h},S{R(0)-y/2,h};
    V X{0,mode? h-gy:f};
    // Direct two-circle reconstruction: R-W has length D;
    // its scalar product with the WZ unit direction is (z^2+p)/(2z).
    R p=x*y;
    if(wide(1000)*p.a>wide(B)*159)return 1;
    R m=p/(rt(p+R(3*B/4,3*B/4))+rt(3)/2);
    R g=(sq(z0)+p)/(2*z0*D2), k2=1/D2-sq(g);
    if(k2.b<0)return 1;
    R k=rt(k2),a=(x+y)/2;
    V e{a*g-h*k,h*g+a*k},Z=W+z0*e;
    V T=W+(z0/2)*e-F(z0)*V{R(0)-e.y,e.x};
    vector<R> L{sq(x),sq(y),sq(z0),dist(X,mode?W:P),dist(X,mode?N:S),
        dist(Z,X),dist(T,X),dist(Z,N),dist(Z,S),dist(T,N),dist(T,S),dist(T,P)};
    for(R& q:L){
        z cut=max(sq(m).a,min2);
        if(q.a>B || q.b<cut)return 1;
        q=R(max(q.a,cut),min(q.b,B));
    }
    // Rank DAG ordered by left endpoints (squared values).
    sort(L.begin(),L.end(),[](R a,R b){return a.a<b.a || (a.a==b.a && a.b<b.b);});
    vector<int> rank(L.size(),1);
    for(size_t i=0;i<L.size();i++){
        for(size_t j=0;j<i;j++)if(L[j].b<L[i].a){
            int step=1;wide t=wide(L[j].b)*4;
            while(t<L[i].a){++step;t*=4;}
            rank[i]=max(rank[i],rank[j]+step);
        }
        int tail=1;
        wide reach=wide(L[i].b)*4;
        while(reach<B){reach*=4;++tail;}
        if(rank[i]+tail>8)return 2;
    }
    if(level<8)return 0;
    // Decreasing start endpoint; one realization value per retained slot.
    vector<R> labels;
    for(auto it=L.rbegin();it!=L.rend();++it)if(labels.empty()||it->b<labels.back().a)labels.push_back(*it);
    if(labels.size()<6 || (labels.size()==6&&level<10))return 0;
    labels.push_back(1);labels.push_back(D2);
    return allow({X,T,Z,W,N,P,S},labels)?0:3;
}
long long leaves[4]{},visits=0;
int deep=0;
void run(array<R,3> v,int level){
    deep=max(deep,level);++visits;
    int ans=decide(v[0],v[1],v[2],level);
    if(ans||level==19){
        ++leaves[ans];if(!ans&&leaves[0]<=3)cerr<<"open "<<v[0].a<<' '<<v[1].a<<' '<<v[2].a<<'\n';
        return;
    }
    for(int i=0;i<8;++i){
        auto w=v;
        for(int j=0;j<3;++j){
            z t=(w[j].a+w[j].b)/2;
            if(i&(1<<j))w[j].b=t;else w[j].a=t;
        }
        run(w,level+1);
    }
}
int main(){
    tested6=tested7=0;
    R t(B/128,B);for(mode=0;mode<2;mode++)run({t,t,t},0);
    cout<<"visits "<<visits<<" depth "<<deep<<" tested6 "<<tested6<<" tested7 "<<tested7<<'\n';
    cout<<"open "<<leaves[0]<<" bounds "<<leaves[1]<<" rank "<<leaves[2]<<" capacity "<<leaves[3]<<endl;
    assert(8*(leaves[0]+leaves[1]+leaves[2]+leaves[3])==7*visits+2);
    assert(leaves[0]==0);
}
