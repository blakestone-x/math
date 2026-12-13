// Independent interval diagnostic for the 2337 two obstruction charts.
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
template<size_t M> bool allow(const array<V,M>& site,const vector<R>& labels){
    bool oneMissing=labels.size()==8;
    if(oneMissing)++tested6;else ++tested7;
    int count=int(oneMissing); // Circumcenter reservation.
    vector<V> occupied;
    auto put=[&](V P,int mask)->bool{
        if(P.x.a>2*B||P.x.b< -2*B||P.y.a>2*B||P.y.b< -2*B)return false;
        P.x=R(max(P.x.a,-2*B),min(P.x.b,2*B));
        P.y=R(max(P.y.a,-2*B),min(P.y.b,2*B));
        z l=min2,h=B;
        for(int i=M-1;i>=0;--i){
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
        return ++count>=19-int(M);
    };
    // With a missing label, use alternative pairs as well.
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

V J(V v){return {R(0)-v.y,v.x};}
R dot(V v,V w){return v.x*w.x+v.y*w.y;}
bool meet(R& x,R y){
    if(!intersects(x,y))return false;
    x=R(max(x.a,y.a),min(x.b,y.b));return true;
}
bool clip(V& p,V q){return meet(p.x,q.x)&&meet(p.y,q.y);}
long long axiscount,mates;
template<class Fun> bool bisect(R t,int rem,const Fun& ok){
    ++axiscount;
    if(!ok(t,!rem))return false;
    if(!rem)return true;
    z m=(t.a+t.b)/2;
    return bisect(R(m,t.b),rem-1,ok)||bisect(R(t.a,m),rem-1,ok);
}
struct Slots{
    R D2,m;
    R L[24];
    int n=0;
    Slots(R p):D2(1+p),m(p/(rt(p+R(3*B/4,3*B/4))+rt(3)/2)){}
    bool add(R q){
        assert(n<24);
        if(!meet(q,R(max(sq(m).a,min2),B)))return false;
        L[n++]=q;return true;
    }
    template<size_t M=7> bool ok(int d=-1,array<V,M> T={}) {
        // Rank DAG in left-end order.
        sort(L,L+n,[](R a,R b){return a.a<b.a || (a.a==b.a&&a.b<b.b);});
        int rank[24]={};
        for(int i=0;i<n;i++){
            for(int j=0;j<i;j++)if(L[j].b<L[i].a){
                int step=1;wide t=wide(L[j].b)*4;
                while(t<L[i].a){++step;t*=4;}
                rank[i]=max(rank[i],rank[j]+step);
            }
            int tail=1;
            wide reach=wide(L[i].b)*4;
            while(reach<B){reach*=4;++tail;}
            if(rank[i]+tail>7)return false;
        }
        if(d<8)return true;
        vector<R> p;
        for(int j=n-1;j>=0;j--)if(p.empty()||L[j].b<p.back().a)p.push_back(L[j]);
        if(p.size()<6 || (p.size()==6&&d<10))return true;
        assert(p.size()<=7);
        p.push_back(1);p.push_back(D2);
        return allow(T,p);
    }
};
R side(B/128,B);
struct Wing{
    V Z,T;
    R q;
    bool chart(V W,V R0,R c,R p,bool hor){
        V r=R0-W;
        R v=p/c, D2=1+p, D=rt(D2);
        R L=c-v;
        if(!meet(L,R(-rt(3).b,B)))return false;
        R g=(c+v)/2,H=F(L);
        V E;
        if(hor)E={g/D,H/D};
        else E=(g/D2)*r+(H/D2)*J(r);
        R h=sq(c)-sq((sq(c)-p)/2);
        if(h.b<0)return false;
        Z=W+c*E;
        V Z2=hor?V{(sq(c)+p)/(2*D),rt(h)/D}:W+((sq(c)+p)/(2*D2))*r+(rt(h)/D2)*J(r);
        if(!clip(Z,Z2))return false;
        T=Z-F(c)*J(E)-(c/2)*E;
        if(!clip(T,W+R(B/2,B/2)*(Z-W)-F(c)*J(E)))return false;
        if(!clip(T,R0-(v/2)*E+(H-F(c))*J(E)))return false;
        q=sq(v/2)+sq(H-F(c));
        if(!meet(q,dist(T,R0)))return false;
        if(hor){
            if(!meet(T.x,(2+p-q)/(2*D)))return false;
            if(!meet(T.y,R(-B,0)-R(0)))return false;
            if(!meet(T.y,R(0)-rt(1-sq(T.x))))return false;
        }
        return true;
    }
};
bool ca(R a,R b,R u,int d) {
    R p=a*b*u;
    if(wide(1000)*p.a>wide(B)*159)return false;
    V O{0,0},W{1,0};
    auto arc=[&](R c,R b0,V& N,V& X){
        R s=b0*u/2,t=c/2-s,g=rt(1-sq(t)),f=F(c);
        N={1-c*t,c*g};
        X={1-c*t/2-f*g,c*g/2-f*t};
        // Rationalized shift.
        R e=(t+c/2)/(f+g);
        return clip(X,{sq(s)*(1+sq(e))/2,s*f+c*s*e/2});
    };
    V N,X,R0,Y;
    if(!arc(a,b,N,X)||!arc(b,a,R0,Y))return false;
    R YW=2*Y.x;
    R i=(a-u*b)/2,j=(b-u*a)/2;
    R nr=1+2*p+2*a*b*(i*j-rt(1-sq(i))*rt(1-sq(j)));
    R0.x=1-R0.x;Y.x=1-Y.x;
    R xy=1-2*dot(X,Y-W);
    if(!meet(nr,dist(N,R0))||!meet(xy,dist(X,Y)))return false;
    Slots base(p);
    for(R z:{sq(a),sq(b),xy,nr,YW,2*X.x,dist(X,R0),dist(Y,N)})if(!base.add(z))return false;
    if(!base.ok())return false;
    if(d<5)return true;
    auto test=[&](R z,bool end){
        Wing C;
        if(!C.chart(W,R0,z,p,false))return false;
        Slots all=base;
        if(!all.add(sq(z))||!all.add(C.q))return false;
        for(V v:{X,Y,N,O})if(!all.add(dist(C.Z,v))||!all.add(dist(C.T,v)))return false;
        return all.ok<8>(end?d:-1,{Y,X,C.Z,C.T,W,N,R0,O});
    };
    return bisect(side,d+2,test);
}
bool cc(R z,R x,R p,int d){
    Slots initial(p);
    R D=rt(1+p);
    V W{0,0},R0{D,0};
    Wing L,H;
    if(!L.chart(W,R0,z,p,true)||!H.chart(W,R0,x,p,true))return false;
    V Z=L.Z,T=L.T,N=H.Z,S=H.T;
    N.y=R(0)-N.y;S.y=R(0)-S.y;
    for(R k:{sq(z),sq(x),L.q,H.q,dist(Z,N),dist(Z,S),dist(T,N),dist(T,S)})
        if(!initial.add(k))return false;
    if(!initial.ok())return false;
    if(d<5)return true;
    auto last=[&](R rho,bool end){
        Slots all=initial;
        V A=(sq(rho)/2)*T+(rho*F(rho))*J(T);
        R AZ=rho*F(z)-z*F(rho);
        if(AZ.b<all.m.a)return false;
        R ar=dist(A,R0),az=sq(AZ);
        if(!meet(ar,1+p+sq(rho)-2*D*A.x)||!meet(az,dist(A,Z)))return false;
        for(R k:{sq(rho),az,ar,dist(A,N),dist(A,S)})if(!all.add(k))return false;
        if(!all.ok<7>(end?d:-1,{T,Z,A,R0,W,N,S}))return false;
        if(!end||d<10)return true;
        ++mates;
        for(int sign:{1,-1}){
            auto trial=[&](R h,bool){
                // tangent of the half-angle in [0,1/sqrt(3)].
                R k=sq(h),cs=(1-k)/(1+k),sn=2*h/(1+k);
                V B0=A+(D*cs)*(T-A)+(sign*D*sn)*J(T-A);
                Slots ext=all;
                R BT=2+p-2*D*cs;
                if(!meet(BT,dist(T,B0)))return false;
                for(R l:{BT,dist(W,B0),dist(R0,B0),dist(N,B0),dist(S,B0),dist(Z,B0)})
                    if(!intersects(l,1)&&!ext.add(l))return false;
                return ext.ok();
            };
            if(bisect(R(0,B*3/5+1),d+1,trial))return true;
        }
        return false;
    };
    return bisect(R(max(z.a,p.a),B),d+2,last);
}
long long visits,leaves,unresolved;
int depth;
using Test=bool(*)(R,R,R,int);
void run(array<R,3> v,int d,Test test){
    depth=max(depth,d);++visits;
    if(!test(v[0],v[1],v[2],d)){++leaves;return;}
    if(d==17){++leaves;++unresolved;return;}
    for(int i=0;i<8;i++){
        auto w=v;
        for(int j=0;j<3;j++){
            z t=(w[j].a+w[j].b)/2;
            if(i&(1<<j))w[j].b=t;else w[j].a=t;
        }
        run(w,d+1,test);
    }
}
int main(){
    for(Test test:{ca,cc}){
        depth=0;visits=leaves=unresolved=axiscount=mates=tested6=tested7=0;
        run({side,side,test==ca?R(0,B):R(0,B/8)},0,test);
        cout<<(test==ca?"C-A2":"C-C")<<" primary "<<visits<<" depth "<<depth<<" axis "<<axiscount<<" capacity6 "<<tested6<<" capacity7 "<<tested7<<" mate "<<mates<<" unresolved "<<unresolved<<endl;
        assert(8*leaves==7*visits+1&&unresolved==0);
    }
}
