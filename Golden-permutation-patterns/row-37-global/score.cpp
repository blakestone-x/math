// Count new patterns contributed by the maximum, or certify an upper bound.
// C++20. Arguments: exact w1 ... wn, or cap h w1 ... wn. No args = tests.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
using Word=vector<int>;
constexpr int limit=37;
inline U bit(int i){return U(1)<<i;}
inline U below(int i){return bit(i)-1;}
inline int take(U& m){int x=countr_zero(m);m&=m-1;return x;}

// A cube represents all masks containing yes and disjoint from no.
struct Cube{U yes,no;};
struct Dense{
    int n;
    U high, table[4096];
    vector<U> marked;
    explicit Dense(int size):n(size),high(below(n)>>6),marked(1+high,0){
        U stripe[]={0xaaaaaaaaaaaaaaaaull,0xccccccccccccccccull,0xf0f0f0f0f0f0f0f0ull,
                    0xff00ff00ff00ff00ull,0xffff0000ffff0000ull,0xffffffff00000000ull};
        for(int a=0;a<64;a++)for(int b=0;b<64;b++){
            U w=~U(0);
            for(int i=0;i<6;i++){
                if(a&bit(i))w&=stripe[i];
                if(b&bit(i))w&=~stripe[i];
            }
            if(n<6)w&=below(int(bit(n)));
            table[a+64*b]=w;
        }
    }
    inline void add(U yes,U no){
        U word=table[(yes&63)+64*(no&63)];
        U required=(yes>>6)&high;
        U available=high&~((yes|no)>>6), s=available;
        for(;;){
            marked[required|s]|=word;
            if(!s)break;
            s=(s-1)&available;
        }
    }
    U survivors()const{
        U s=bit(n);
        for(U x:marked)s-=popcount(x);
        return s;
    }
};

// For short lists of cubes split on the upper coordinates first and
// reuse one small dense block. Coordinate reordering affects only speed.
struct Blocks{
    int n;
    Dense block;
    vector<Cube> raw;
    explicit Blocks(int size,int width=21):n(size),block(min(size,width)){}
    void add(U a,U b){raw.push_back({a,b});}
    U solve(int depth,const vector<Cube>& v){
        if(v.empty())return bit(depth);
        if(depth==block.n){
            fill(block.marked.begin(),block.marked.end(),0);
            for(auto x:v)block.add(x.yes,x.no);
            return block.survivors();
        }
        vector<Cube> lo,hi;
        lo.reserve(v.size());hi.reserve(v.size());
        U k=bit(depth-1);
        for(auto x:v){
            if(!(x.yes&k))lo.push_back(x);
            if(!(x.no&k))hi.push_back(x);
        }
        return solve(depth-1,lo)+solve(depth-1,hi);
    }
    U survivors(){
        U weight[limit]{},to[limit]{};
        for(auto x:raw){
            U m=x.yes|x.no, volume=bit(n-popcount(m));
            while(m)weight[take(m)]+=volume;
        }
        Word order(n);iota(order.begin(),order.end(),0);
        stable_sort(order.begin(),order.end(),[&](int i,int j){return weight[i]<weight[j];});
        for(int i=0;i<n;i++)to[order[i]]=bit(i);
        auto shift=[&](U m){
            U a=0;
            while(m)a|=to[take(m)];
            return a;
        };
        for(auto& x:raw)x={shift(x.yes),shift(x.no)};
        return solve(n,raw);
    }
};

// Internal labels are 0..n-1. zone[i][j] is the union of the two closed
// intervals swept out by replacing i by j, one on each coordinate axis.
template<class Cover,bool capped> struct Walker{
    int n,h;
    U top,lower,permitted,visits=0;
    U region[limit][4]{},zone[limit][limit]{};
    int dir[limit][limit]{},source[limit],target[limit];
    Cover& cover;
    Walker(const Word& w,int bound,Cover& cv):n(int(w.size())),h(bound),top(bit(n-1)),cover(cv){
        int at[limit]{};
        for(int i=0;i<n;i++)at[w[i]-1]=i;
        for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){
            dir[i][j]=(i<j)+2*(at[i]<at[j]);
            region[i][dir[i][j]]|=bit(j);
            for(int k=0;k<n;k++)
                if((k-i)*(k-j)<=0||(at[k]-at[i])*(at[k]-at[j])<=0)
                    zone[i][j]|=bit(k);
        }
    }
    inline bool allowed(U d)const{
        if(d&~permitted)return false;
        if constexpr(capped)return popcount(d&~top)<=h;
        return true;
    }
    void grow(U d,U yes,U done,int depth){
        ++visits;
        cover.add(yes&~top,d&~yes);
        // Choose the next included donor among still unexamined labels
        // in the growing union. Earlier skipped labels remain absent.
        U rem=d&lower&~done;
        while(rem){
            int i=take(rem); done|=bit(i);
            U options=lower&~bit(i);
            for(int a=depth-1;a>=0&&options;--a)
                options&=region[target[a]][dir[source[a]][i]];
            while(options){
                int j=take(options);
                U add=d|zone[i][j];
                if(!allowed(add))continue;
                source[depth]=i;target[depth]=j;
                grow(add,yes|bit(i),done,depth+1);
            }
        }
    }
    U run(){
        for(int z=1;z<n;z++){
            // At the highest changed label the old occurrence has z.
            // A maximum above z is fixed, so must lie outside the zone.
            lower=below(z);
            permitted=below(z==n-1?n:n-1);
            for(int j=0;j<z;j++){
                U d=zone[z][j];if(!allowed(d))continue;
                source[0]=z;target[0]=j;
                grow(d,bit(z),bit(z),1);
            }
        }
        return cover.survivors();
    }
};
U direct(const Word& w){
    int n=int(w.size());
    set<Word> seen;
    U count=0;
    for(U mask=0;mask<bit(n);mask++){
        Word pattern;
        for(int j:w)if(bit(j-1)&mask)pattern.push_back(popcount(below(j)&mask));
        if(seen.insert(pattern).second && mask>=bit(n-1))count++;
    }
    return count;
}
void tests(){
    mt19937 rng(8697);int total=0;
    for(int n=1;n<=15;n++){
        Word w(n);iota(w.begin(),w.end(),1);
        auto verify=[&]{
            U brute=direct(w);
            Dense dense(n-1);
            Blocks full(n-1,8), small(n-1,7);
            U x=Walker<Dense,false>(w,n-1,dense).run();
            U y=Walker<Blocks,true>(w,n-1,full).run();
            U z=Walker<Blocks,true>(w,n/2,small).run();
            if(x!=brute||y!=brute||z<brute)throw runtime_error("direct check failed");
            total++;
        };
        if(n<=6){do{verify();}while(next_permutation(w.begin(),w.end()));}
        else for(int i=0;i<(n<=13?50:10);i++){shuffle(w.begin(),w.end(),rng);verify();}
    }
    cout<<"verified "<<total<<" cases\n";
}
#ifndef OMIT_SCORE_MAIN
int main(int argc,char**argv){
    if(argc==1){tests();return 0;}
    string mode=argv[1];
    bool capped=mode=="cap";
    if((!capped&&mode!="exact")||argc<(capped?4:3))throw invalid_argument("usage: exact w... or cap h w...");
    Word w;
    for(int i=capped?3:2;i<argc;i++)w.push_back(stoi(argv[i]));
    int n=int(w.size());
    Word v=w;sort(v.begin(),v.end());
    if(n>limit)throw invalid_argument("word too long");
    for(int i=0;i<n;i++)if(v[i]!=i+1)throw invalid_argument("use 1..n");
    if(capped){
        int h=stoi(argv[2]);
        if(h<0||h>n-1)throw invalid_argument("bad cap");
        Blocks blocks(n-1);
        Walker<Blocks,true> visit(w,h,blocks);
        U answer=visit.run();
        cout<<answer<<" "<<visit.visits<<endl;
    }else{
        Dense dense(n-1);
        Walker<Dense,false> visit(w,n-1,dense);
        U answer=visit.run();
        cout<<answer<<" "<<visit.visits<<endl;
    }
}
#endif
