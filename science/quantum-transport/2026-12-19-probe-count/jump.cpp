// Rigorous line-integral certificate using jumps in the vertical price.
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>

using namespace std;
using Z = long long;
using W = __int128_t;
constexpr Z UNIT = 10000000000LL;
constexpr Z ANG = 108LL << 37;
constexpr Z SCALE = 48600000000LL;
constexpr Z INF = 31*SCALE;
constexpr Z TOP = 1024*ANG;
using Point = pair<Z,Z>;
using Event = map<Z,Z>;

void require(bool ok){
    if (!ok) throw runtime_error("Invalid or unresolved geometric certificate");
}

struct Step {
    Z x, rise, fall;
    W pos, neg;
};
struct Side {
    Z a,b;
    vector<Step> steps;
    W P,N;
    Side(Point parameters, const Event& changes){
        a=parameters.first;
        b=parameters.second;
        Z price=0,prev=-INF;
        P=N=0;
        for(auto [e,inc]:changes){
            if(inc==0)continue;
            P+=W(e-prev)*max(price,0LL);
            N+=W(e-prev)*max(-price,0LL);
            price+=inc;
            steps.push_back({e,max(price,0LL),max(-price,0LL),P,N});
            prev=e;
        }
        require(price==0);
    }
    // Integral from -infinity to y of the signed jump's positive or negative part
    W primitive(Z y,bool pos) const {
        if (y<=steps.front().x) return 0;
        if (y>=steps.back().x) return pos?P:N;
        auto v=prev(upper_bound(steps.begin(),steps.end(),y,[](Z e,const Step &w){return e<w.x;}));
        return pos?v->pos+W(y-v->x)*v->rise:v->neg+W(y-v->x)*v->fall;
    }
};
struct Cross {
    const Side *side;
    Z e;
    W d;
    // For slope t, the probe is above the side when (t-a)(E-e)>d.
    // Enclose the cutoff e+d/(t-a) on the open interval between slopes.
    Z cutoff(Z slope,bool above,bool up) const {
        if (d==0) return e;
        if (slope==0) return ((d>0)==above)?INF:-INF;
        W z=d/slope+e;
        if(z>=INF)return INF;
        if(z<=-INF)return -INF;
        return static_cast<Z>(z)+(up?1:-1);
    }
    W bound(Z lo,Z hi) const {
        Z u=lo-side->a,v=hi-side->a;
        bool above=u>=0;
        require(above || v<=0);
        Z left=cutoff(d>=0?v:u,above,false);
        Z right=cutoff(d>=0?u:v,above,true);
        require(left<=right);
        if(above) return side->P-side->primitive(left,true)-side->N+side->primitive(right,false);
        return side->primitive(right,true)-side->primitive(left,false);
    }
};

vector<Cross> cuts;
Z leaves=0;
W limit;
void verify(Z lo,Z hi) {
    W total=0;
    for (auto &c:cuts) total+=c.bound(lo,hi);
    if(total<=limit){ ++leaves; return; }
    Z mid=(lo+hi)/2;
    if(!(lo<mid && mid<hi)){
        cerr<<"unresolved cap "<<static_cast<double>(total)/(double(SCALE)*UNIT)<<" at slope "<<double(lo)/ANG<<"\n";
        throw runtime_error("Refine price witness or raise cap");
    }
    verify(lo,mid); verify(mid,hi);
}

int main(){
    ios_base::sync_with_stdio(false);
    Z n,cap;
    require(bool(cin>>n>>cap));
    require(n>0 && n<10000 && UNIT<=cap && cap<2*UNIT);
    limit=W(cap)*SCALE;
    set<Point> vertices;
    set<Z> slopes{0,TOP};
    map<Point,Event> lines;
    for(Z i=0;i<n;++i){
        Z l,r,a,b,c,d,q;
        require(bool(cin>>l>>r>>a>>b>>c>>d>>q));
        require(-30*SCALE<=l && l<r && r<=30*SCALE);
        require(0<a&&a<=ANG&&0<c&&c<=ANG);
        require(-5*SCALE<=b&&b<=5*SCALE&&-5*SCALE<=d&&d<=5*SCALE);
        require(0<=q&&q<=UNIT);
        for(auto [s,t,k]:{array<Z,3>{a,b,q},array<Z,3>{c,d,-q}}) {
            for(auto e:{l,r}) {
                W z=W(s)*e+W(t)*ANG;
                require(z%ANG==0);
                vertices.emplace(e,z/ANG);
            }
            slopes.insert(s);
            lines[{s,t}][l]+=k;
            lines[{s,t}][r]-=k;
        }
        for(auto e:{l,r})require(W(a-c)*e+W(b-d)*ANG<=0);
    }
    vector<Side> sides;
    for(auto &entry:lines) {
        Side side(entry.first,entry.second);
        if(!side.steps.empty())sides.push_back(move(side));
    }
    for(auto [e,x]:vertices) {
        cuts.clear();
        for(const auto& side:sides)cuts.push_back({&side,e,W(side.a)*e+W(side.b-x)*ANG});
        for(auto i=next(slopes.begin());i!=slopes.end();++i)verify(*prev(i),*i);
    }
    cout<<"PASS "<<n<<" polygons, "<<vertices.size()<<" vertices, "<<sides.size()<<" supporting lines, "<<leaves<<" slope intervals, cap "<<cap<<"/"<<UNIT<<"\n";
}
