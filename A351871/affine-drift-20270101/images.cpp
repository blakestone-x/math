// Exact forward images of signed determinant sets. C++20.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using Count=uint64_t;
struct Interval{
    int l,r;
    bool operator<(const Interval& x)const{return l<x.l || (l==x.l && r<x.r);}
};
struct Address{
    unsigned first=0,size=0;
};
int floor_div(int t,int g){return t<0?-((-t+g-1)/g):t/g;}
int main(int argc,char**argv){
    int M=argc>1?stoi(argv[1]):53;
    if(M<1 || M>7000)throw invalid_argument("bound");
    const int B=8*M*M;
    auto key=[&](int a,int b){return (a-1)*M+b-1;};
    vector<Address> old(M*M),now(M*M);
    vector<Interval> cur,out,acc;
    vector<int> active,future;
    for(int b=1;b<=M;b++)for(int c=1;c<=M;c++)if(gcd(b,c)==1){
        int k=key(b,c),p=(b+c)&1;
        old[k]={unsigned(cur.size()),1};
        cur.push_back({-B+p,B-p});
        active.push_back(k);
    }
    auto log=[&](int it){
        Count total=0;
        for(auto [l,r]:cur)total+=1+(r-l)/2;
        cout<<it<<" "<<active.size()<<" "<<cur.size()<<" "<<total<<endl;
    };
    log(0);
    for(int it=1;it<=2000;++it){
        out.clear();
        future.clear();
        for(int k:active){
            int b=k/M+1,c=k%M+1,p=(b+c)&1;
            acc.clear();
            int lo=b/c+1,hi=(M+b)/c;
            int step=1;
            if(p){step=2;lo+=((lo+c)&1);}
            for(int g=lo;g<=hi;g+=step){
                int a=g*c-b;
                Address from=old[key(a,b)];
                for(unsigned j=0;j<from.size;++j){
                    auto [x,y]=cur[from.first+j];
                    int l=max(-B,g*b-floor_div(y,g));
                    int r=min(B,g*b+floor_div(-x,g));
                    l+=((l+p)&1);
                    r-=((r+p)&1);
                    if(l<=r)acc.push_back({l,r});
                }
            }
            if(acc.empty())continue;
            future.push_back(k);
            sort(acc.begin(),acc.end());
            auto start=out.size();
            for(auto x:acc){
                if(out.size()==start || x.l>out.back().r+2)out.push_back(x);
                else out.back().r=max(out.back().r,x.r);
            }
            if(out.size()>4000000000ULL)throw length_error("index");
            now[k]={unsigned(start),unsigned(out.size()-start)};
        }
        for(int k:active)old[k]=Address{};
        now.swap(old);cur.swap(out);future.swap(active);
        log(it);
        if(cur.empty())return 0;
    }
    throw logic_error("nonempty remainder");
}
