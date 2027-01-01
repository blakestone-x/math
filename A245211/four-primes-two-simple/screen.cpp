// Independent enumeration of the actual second prime in increasing order.
#include <algorithm>
#include <iostream>
#include <sstream>
#include <vector>
#include <stdexcept>
#include <cstdint>
using namespace std;
struct Range{int x,i,j,L,U;};
struct Table{int p;vector<bool> zero;};
vector<Table> zeros[114];
int main(){
    ios::sync_with_stdio(false);
    vector<Range> ranges;
    int top=500;
    for(Range R{};cin>>R.x>>R.i>>R.j>>R.L>>R.U;){
        if(!(R.x>50 && R.i>=4 && R.i<=113 && R.j>=4 && R.j<=113 &&
             R.L>R.x && R.L<=R.U && R.U<300000000))throw runtime_error("data");
        ranges.push_back(R);
        top=max(top,2*R.U+1);
    }
    if(!cin.eof())throw runtime_error("input");
    // Odd-only sieve of Eratosthenes.
    vector<uint8_t> composite(top/2+1);
    vector<int> primes;
    for(int p=3;p<=top;p+=2)if(!composite[p/2]){
        primes.push_back(p);
        if(p<=top/p)for(int q=p*p;q<=top;q+=2*p)composite[q/2]=1;
    }
    for(int j=1;j<=113;++j)for(int p:primes){
        if(p>499)break;
        Table a{p,vector<bool>(p)};
        bool nonempty=false;
        for(int t=1;t<p;++t){
            int h=0;
            for(int k=j+1;k>=1;--k)h=(h*t+k)%p;
            if(!h){nonempty=true;a.zero[t]=true;}
        }
        if(nonempty)zeros[j].push_back(a);
    }
    size_t test=0,hit=0;
    for(size_t index=0;index<ranges.size();++index){
        auto [x,i,j,L,U]=ranges[index];
        int C=4*(i+1)*(j+1)+1;
        auto keep=[&](int e,int r,int y){
            for(const auto& a:zeros[e]){
                if(a.p>=y)break;
                if(a.zero[r%a.p] && a.p!=x && C%a.p!=0)return false;
            }
            return true;
        };
        for(auto it=lower_bound(primes.begin(),primes.end(),L);it!=primes.end()&&*it<=U;++it){
            int y=*it;
            ++test;
            unsigned tag=keep(j,y,y)?1:0;
            int t=y+y+1;
            if(!composite[t/2]){
                if(keep(1,t,y))tag|=4;
                if(keep(j,t,y))tag|=8;
            }else if(t%x==0)tag|=2;
            if(tag){
                cout<<index<<" "<<y<<" "<<tag<<"\n";
                ++hit;
            }
        }
    }
    cerr<<ranges.size()<<" ranges "<<test<<" second primes "<<hit<<" lines"<<endl;
}
