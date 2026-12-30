#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Point { int x,y,z; };
struct Result { int w; vector<array<int,3>> dirs; };
int mod(int x,int N) {int y=x%N; return y<0?y+N:y;}
bool clean(int a,int b,int N) {
    return gcd(a,N)==1 && gcd(b,N)==1 && gcd(a+b-1,N)==1;
}
// Interior points: z=1,...,N-1, x=ceil(az/N), y=ceil(bz/N).
// Stop once more than cap points are found if only the small-k cases are needed.
vector<Point> interior(int a,int b,int N,int cap) {
    vector<Point> out;
    for(int z=1;z<N;++z) {
        if((a*z)%N+(b*z)%N>N+z) {
            out.push_back({(a*z+N-1)/N,(b*z+N-1)/N,z});
            if((int)out.size()>cap) break;
        }
    }
    return out;
}
// All nonzero directions whose width is at most W. W^3 <= 2N < (W+1)^3.
Result width(int a,int b,int N) {
    int W=1; while ((W+1)*(W+1)*(W+1)<=2*N) ++W;
    Result out={W,{}};
    for(int r=-W;r<=W;++r)for(int s=-W;s<=W;++s)
        for(int t=-W;t<=W;++t) {
            if((r==0&&s==0&&t==0)||mod(t-a*r-b*s,N)!=0)continue;
            int w=max({0,r,s,t})-min({0,r,s,t});
            if(w>out.w)continue;
            if(w<out.w){out.w=w;out.dirs.clear();}
            out.dirs.push_back({r,s,(t-a*r-b*s)/N});
        }
    assert(!out.dirs.empty());
    return out;
}
void witness(int a,int b,int N,array<int,3> direction,int missing) {
    assert(clean(a,b,N));
    auto pts=interior(a,b,N,N);auto ans=width(a,b,N);
    assert(find(ans.dirs.begin(),ans.dirs.end(),direction)!=ans.dirs.end());
    auto [r,s,v]=direction;
    int t=a*r+b*s+N*v;
    assert(min({0,r,s,t})<missing && missing<max({0,r,s,t}));
    cout<<"Witness "<<a<<","<<b<<","<<N<<" k="<<pts.size()
        <<" width="<<ans.w<<" direction="<<r<<","<<s<<","<<v
        <<" missing="<<missing<<" interior:";
    for(auto p:pts){
        int val=r*p.x+s*p.y+v*p.z;
        assert(val!=missing);
        cout<<" ("<<p.x<<","<<p.y<<","<<p.z<<"; "<<val<<")";
    }
    cout<<"\n";
}
int main() {
    long long counts[6]={}, clean_count=0, failures=0;
    int maxwidth[6]={}, maxN[6]={};
    for(int N=2;N<=216;++N)for(int a=1;a<N;++a)for(int b=1;b<N;++b) {
        if(!clean(a,b,N))continue; ++clean_count;
        int k=interior(a,b,N,5).size();
        if(k<1||k>5||N>36*(k+1))continue;
        ++counts[k]; maxN[k]=max(maxN[k],N);
        auto ans=width(a,b,N);
        maxwidth[k]=max(maxwidth[k],ans.w);
        if(ans.w>k+1)++failures;
    }
    cout<<"clean normal forms visited "<<clean_count<<"\n";
    long long sum=0;
    for(int k=1;k<=5;++k) {
        cout<<"k="<<k<<" forms="<<counts[k]<<" maxN="<<maxN[k]
            <<" maxwidth="<<maxwidth[k]<<"\n";
        sum+=counts[k];
    }
    cout<<"small positive k tested "<<sum<<", width failures "<<failures<<"\n";
    assert(failures==0);
    witness(3,5,23,{1,0,0},2);
    witness(3,5,17,{3,2,-1},1);
    cout<<"PASS\n";
}
