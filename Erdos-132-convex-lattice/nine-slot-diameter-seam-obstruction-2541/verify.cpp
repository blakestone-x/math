// Capacity of a two-spoke, common-unit anchor in a nine-slot palette.
// All interval endpoints are integers in units of 2^-18.
// Compile with g++ -O3 -std=c++20 and assertions enabled.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cmath>
#include <iostream>
#include <string>
#ifdef NDEBUG
#error Assertions required
#endif
using std::min;
using std::max;
using Z = long long;
using Mask = unsigned __int128;
constexpr Z T = 262144;
struct Range {
    Z low=0, high=0;
    bool vacant()const{return high<low;}
    bool meets(Range v)const{return max(low,v.low)<=min(high,v.high);}
    void retain(Range v){low=max(low,v.low);high=min(high,v.high);}
    Range operator+(Range v)const{return {low+v.low,high+v.high};}
    Range operator-(Range v)const{return {low-v.high,high-v.low};}
    Range times(Z n)const{assert(n>=0);return {n*low,n*high};}
    Range over(Z n)const{
        assert(low>=0 && n>0);
        return {low/n,(high+n-1)/n};
    }
    Range prod(Range v)const{
        assert(low>=0 && v.low>=0 && high<100000*T && v.high<100000*T);
        return {Z(__int128(low)*v.low/T),Z((__int128(high)*v.high+T-1)/T)};
    }
    Range square()const{
        auto a=std::abs(low),b=std::abs(high);
        Range w{low<=0&&high>=0?0:min(a,b),max(a,b)};
        return w.prod(w);
    }
    static Z floorroot(Z x){
        if(x<=0)return 0;
        assert(x<200000*T);
        Z y=x*T,h=std::sqrt((long double)y);
        assert(0<=h && h<500*T);
        for(;h*h>y;--h){}
        for(;(h+1)*(h+1)<=y;++h){}
        return h;
    }
    Range root()const{
        assert(high>=0);
        return {floorroot(low),floorroot(high)+1};
    }
};
constexpr Range unit{T,T};
using Palette = std::array<Range,9>;
using Word = std::array<int,9>;
struct Placement {
    Range longitude, altitude;
};
static int first(Mask x){
    auto w=(unsigned long long)x;
    return w?std::countr_zero(w):64+std::countr_zero((unsigned long long)(x>>64));
}
static Mask id(int i){return Mask(1)<<i;}
struct Graph {
    Placement v[72]; Mask near[72]{};
    int n=0;
    void add(Range a,Range z){
        v[n++]={a,z};
        if(z.high>0)v[n++]={a,{-z.high,-z.low}};
    }
    // Partition the candidate masks into independent classes.
    bool enough(Mask x,int count)const{
        while(x){
            if(--count==0)return true;
            Mask y=x;
            while(y){
                int k=first(y);
                x ^= id(k);
                y &= ~near[k]; // includes k
            }
        }
        return false;
    }
    bool possible(const Palette &d,int count){
        for(int i=0;i<n;++i){
            near[i]|=id(i);
            for(int j=0;j<i;++j){
                Range p=(v[i].longitude-v[j].longitude).square()
                       +(v[i].altitude-v[j].altitude).square();
                if(p.low>d[8].high||p.high<d[0].low)continue;
                for(auto w:d)if(w.meets(p)){
                    near[i]|=id(j);
                    near[j]|=id(i);
                    break;
                }
            }
        }
        // Delete vertices whose neighborhoods have insufficient chromatic capacity.
        Mask available=id(n)-1;
        for(int i=0;i<n;++i){
            if(!enough(near[i]&available,count))available^=id(i);
        }
        // In any clique, its greatest index has enough earlier neighbors.
        for(int i=n-1;i>=count-1;--i)if(available&id(i)){
            Mask earlier=near[i] & (id(i)-1) & available;
            if(count==1||enough(earlier,count-1))return true;
        }
        return false;
    }
};

struct Sweep {
    Word cut{};
    int qslot,xslot;
    Z roots=0,visits=0,empty=0,few=0,blocked=0,live=0;
    int deepest=0;
    Range x,f,height,excess,diam2;
    bool tighten(Palette &p){
        for(int sweep=0;sweep!=5;++sweep){
            for(int row=1;row<9;++row){
                int col=cut[row];
                p[row].retain({p[row-1].low,2*p[row-1].high});
                if(col)p[row].low=max(p[row].low,p[col-1].low+T);
                if(col<row)p[row].high=min(p[row].high,p[col].high+T);
            }
            for(int row=8;row>0;--row){
                int col=cut[row];
                if(p[row].vacant())return false;
                p[row-1].retain({p[row].low/2,p[row].high});
                if(col<row)p[col].low=max(p[col].low,p[row].low-T);
                if(col)p[col-1].high=min(p[col-1].high,p[row].high-T);
            }
            if(p[0].vacant())return false;
            Range second=p[7];
            x=p[xslot];
            f=(second.square()-x.square().over(4)).root();
            f.low=max(f.low,second.low*6/7);
            height=unit+f;
            excess=height+f;
            diam2=second.square()+excess;
            p[8].retain(diam2.root());
            p[7].retain({p[8].low-T,p[8].high-T*6/7});
            if(p[7].vacant()||p[8].vacant())return false;
        }
        return true;
    }
    // a,z are coordinates of the upper possibility for one (r,s).
    bool cell(int i,int j,const Palette &p,const Palette &d,Range &a,Range &z){
        if(i==8&&(xslot==0||j==7))return false;
        assert(x.low>0);
        auto r=p[i],s=p[j],diff=r-s,sum=r+s;
        diff.retain({0,T});
        if(diff.vacant()||sum.high<T)return false;
        sum.low=max(sum.low,T);
        a=(unit+diff.prod(sum)).over(2);
        z=((unit-diff.square()).prod(sum.square()-unit).over(4)).root();
        a.high=min(a.high,r.high);
        z.high=min(z.high,s.high);
        if(i==8){
            a.low=max(a.low,height.low);
            z.high=min(z.high,x.over(2).high);
        }
        if(a.vacant()||z.vacant())return false;
        // Ordinary case 2f(a-1) >= s^2+Xz; diameter case 2Ha = r^2+Xz.
        Range xz=x.prod(z);
        bool special=i!=8 && 2*xz.high>=excess.low && height.prod(a).times(2).meets(d[i]+xz);
        if(!special){
            a.low=max(a.low,T+(d[j].low+xz.low)*T/(2*f.high));
            if(a.vacant())return false;
        }
        if(z.square().low>d[i].high||a.square().low>d[i].high)return false;
        z.retain((d[i]-a.square()).root());
        Range sy=d[j]-(a-unit).square();
        if(sy.high<0)return false;
        z.retain(sy.root());
        if(z.vacant())return false;
        xz=x.prod(z);
        Range center=diam2+d[i]-height.prod(a).times(2);
        Range small=center-xz,big=center+xz;
        auto axial=(height-a).square(),half=x.over(2);
        small.retain(axial+(half-z).square());
        big.retain(axial+(half+z).square());
        if(small.vacant()||big.vacant())return false;
        Range awork{2*height.high,0},zwork{2*height.high,0};
        int last=i==8?xslot-1:special?8:7;
        for(int k=0;k<=min(7,last);k++){
            Range left=small;
            left.retain(d[k]);
            if(left.vacant())continue;
            for(int l=k;l<=last;l++){
                if(l==k&&(z.low>0||diff.high<T))continue;
                if(p[l].low>p[k].high+x.high||p[l].high+p[k].high<x.low)continue;
                Range right=big;
                right.retain(d[l]);
                if(right.vacant()||!(right-left).meets(xz.times(2)))continue;
                if(!(right+left).meets(center.times(2)))continue;
                // Recover coordinates from the support pair as well.
                Range c1=a,c2=z;
                if(l<8){
                    if(i<=qslot)continue;
                    c1.low=max(c1.low,T+(d[j].low+xz.low)*T/(2*f.high));
                }
                if(l==k){
                    c2.high=0;
                    c1.retain(r);
                }else{
                    c2.retain({max(0LL,(right.low-left.high)*T/(2*x.high)),
                               (right.high-left.low)*T/(2*x.low)+1});
                }
                if(c1.vacant()||c2.vacant())continue;
                auto w=(diam2+d[i]).times(2)-(left+right);
                c1.retain({w.low*T/(4*height.high),w.high*T/(4*height.low)+1});
                if(c1.vacant())continue;
                auto m1=d[i]-c2.square(),m2=d[j]-c2.square();
                if(m1.high<0||m2.high<0)continue;
                c1.retain(m1.root());
                if(c1.low>=T)c1.retain(unit+m2.root());
                if(c1.vacant())continue;
                auto a1=d[i]-c1.square(),a2=d[j]-(c1-unit).square();
                if(a1.high<0||a2.high<0)continue;
                c2.retain(a1.root());
                c2.retain(a2.root());
                if(c2.vacant())continue;
                awork.low=min(awork.low,c1.low);awork.high=max(awork.high,c1.high);
                zwork.low=min(zwork.low,c2.low);zwork.high=max(zwork.high,c2.high);
            }
        }
        a=awork;z=zwork;
        return !a.vacant()&&!z.vacant();
    }
    bool accept(Palette &p,int count){
        if(!tighten(p)){++empty;return false;}
        Palette d;
        for(int i=0;i<9;++i)d[i]=p[i].square();
        Graph g;
        for(int i=1;i<9;++i)for(int j=cut[i];j<i;++j){
            Range a,z;
            if(cell(i,j,p,d,a,z))g.add(a,z);
        }
        if(g.n<count){++few;return false;}
        if(!g.possible(d,count)){++blocked;return false;}
        return true;
    }
    void walk(Palette p,int depth){
        ++visits;
        deepest=max(deepest,depth);
        if(!accept(p,15))return;
        int slot=-1;
        Z top=0;
        for(int i=0;i<8;++i){
            Z span=p[i].high-p[i].low;
            int weight=(i==xslot||i==7)?3:2;
            if(span>1&&span*weight>top){top=span*weight;slot=i;}
        }
        if(depth>=180||slot==-1){
            ++live;
            if(live<=2){
                for(auto z:p)std::cerr<<z.low<<":"<<z.high<<"  ";
                std::cerr<<'\n';
            }
            return;
        }
        auto &v=p[slot];Z h=v.high;
        v.high=(v.low+h)/2;
        walk(p,depth+1);
        v.low=v.high;v.high=h;
        walk(p,depth+1);
    }
    int shard,index=0;
    void generate(int row,int total){
        if(row==9){
            if(index++%64!=shard||total<9)return;
            for(qslot=0;qslot<8;++qslot)for(xslot=0;xslot<8;++xslot){
                Palette data;
                data.fill({0,128*T});
                data[0]={0,T};
                data[7]={T,128*T};
                data[8]={T,129*T};
                data[qslot]=unit;
                ++roots;
                walk(data,0);
            }
        }else{
            for(int j=cut[row-1];j<=min(7,row);++j){
                cut[row]=j;
                generate(row+1,total+row-j);
            }
        }
    }
};
int main(int argc,char **argv){
    static_assert(sizeof(Mask)==16);
    if(argc==2&&std::string(argv[1])=="check"){
        Sweep test;
        int n;
        while(std::cin>>n>>test.qslot>>test.xslot){
            for(int &j:test.cut)std::cin>>j;
            Palette p;
            for(auto &w:p)std::cin>>w.low>>w.high;
            assert(std::cin&&n>=5&&test.accept(p,n-4));
            std::cout<<n<<" control accepted\n";
        }
        return 0;
    }
    int start=0,end=64;
    if(argc==2)start=std::stoi(argv[1]),end=start+1;
    assert(argc<=2&&start>=0&&end<=64);
    for(int i=start;i<end;++i){
        Sweep replay;replay.shard=i;replay.generate(1,0);
        assert(replay.index==3432&&replay.visits+replay.roots==2*(replay.few+replay.empty+replay.blocked+replay.live));
        std::cout<<i<<" "<<replay.roots<<" "<<replay.visits<<" "<<replay.empty<<" "<<replay.few<<" "<<replay.blocked<<" "<<replay.deepest<<" "<<replay.live<<std::endl;
        if(replay.live)return 1;
    }
}
