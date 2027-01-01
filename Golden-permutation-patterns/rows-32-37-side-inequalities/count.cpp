// Two counts of patterns involving the maximum by the row 34 method.
// score retains the new patterns. fixed retains all patterns with a maximum occurrence.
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
constexpr int limit=38;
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
    U run(bool forced){
        for(int z=1;z<n-int(forced);z++){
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
U direct(const Word& w,bool forced){
    int n=int(w.size());
    set<Word> seen;
    U count=0;
    for(U mask=0;mask<bit(n);mask++){
        Word pattern;
        for(int j:w)if(bit(j-1)&mask)pattern.push_back(popcount(below(j)&mask));
        if((!forced||mask>=bit(n-1)) && seen.insert(pattern).second && mask>=bit(n-1))count++;
    }
    return count;
}
struct Slices : Walker<Dense,true>{
    using Base=Walker<Dense,true>;
    U keep,required;
    Slices(const Word& w,Dense& D,int pattern,int width,int s): Base(w,width,D),
            keep((top>>s)-1),required(U(pattern)*(top>>s)) {}
    void extend(U d,U yes,U done,int depth,int i){
        U options=lower&~bit(i);
        for(int a=depth-1;a>=0 && options;--a)
            options&=region[target[a]][dir[source[a]][i]];
        while(options){
            int j=take(options);
            U add=d|zone[i][j];
            if(!allowed(add))continue;
            source[depth]=i;target[depth]=j;
            step(add,yes|bit(i),done,depth+1);
        }
    }
    void step(U d,U yes,U done,int depth){
        visits++;
        // A required high donor must enter when its bit is swept.
        U forced = d & required & ~yes;
        if(forced){
            int i=take(forced);
            if(lower&bit(i))extend(d,yes,done|bit(i),depth,i);
            return;
        }
        cover.add(yes&keep,d&~yes&keep);
        U rem=d&lower&~done&keep;
        while(rem){
            int i=take(rem);
            done|=bit(i);
            extend(d,yes,done,depth,i);
        }
    }
    U run(bool forced){
        for(int z=1;z<n-int(forced);z++){
            if(z!=n-1 && !(bit(z)&(keep|required)))continue;
            lower=below(z);
            permitted=below(z==n-1?n:n-1);
            permitted&=~(required&~below(z+1));
            for(int j=0;j<z;j++){
                U d=zone[z][j];if(!allowed(d))continue;
                source[0]=z;target[0]=j;
                step(d,bit(z),bit(z),1);
            }
        }
        return cover.survivors();
    }
};

U solve(const Word& w,bool forced,int bits){
    int n=int(w.size());
    if(n<1||n>38||bits<0||bits>8)throw invalid_argument("range");
    auto v=w;
    sort(v.begin(),v.end());
    for(int i=0;i<n;i++)if(v[i]!=i+1)throw invalid_argument("permutation");
    bits=min(bits,n-1);
    if(!bits){
        Dense a(n-1);
        return Walker<Dense,false>(w,n-1,a).run(forced);
    }
    U total=0;
    for(int pattern=0;pattern<(1<<bits);pattern++){
        Dense d(n-1-bits);
        Slices s(w,d,pattern,n-1,bits);
        total+=s.run(forced);
    }
    return total;
}

void tests(){
    mt19937 gen(345681);
    int count=0;
    for(int j=1;j<=15;j++){
        Word w(j);iota(w.begin(),w.end(),1);
        auto check=[&]{
            for(bool f:{false,true}){
                U d=direct(w,f);
                if(solve(w,f,0)!=d||solve(w,f,4)!=d)throw runtime_error("counter mismatch");
                count++;
            }
        };
        if(j<=6){do{check();}while(next_permutation(w.begin(),w.end()));}
        else for(int i=0;i<25;i++){shuffle(w.begin(),w.end(),gen);check();}
    }
    cout<<"passed "<<count<<" direct comparisons"<<endl;
}
int main(int argc,char**argv){
    if(argc==1){tests();return 0;}
    if(argc<4)return 1;
    string mode=argv[1];
    if(mode!="score"&&mode!="fixed")return 2;
    Word w;
    for(int i=3;i<argc;i++)w.push_back(stoi(argv[i]));
    cout<<solve(w,mode=="fixed",stoi(argv[2]))<<endl;
}
