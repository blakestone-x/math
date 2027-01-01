// Enumerate necessary affine paths of a putative arithmetic ray return.
// C++20 with a 128-bit integer type. All bounds cause failure, never pruning.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint64_t;
using W=__uint128_t;
constexpr U limit=U(1)<<61;
constexpr int length=512;
array<U,length> freq{};
U starts=0,visits=0,rays=0,big=0,recordA,recordB,recordT,A,B,T,steps=0;
int longest=0;
array<U,length> history{},witness{};
vector<vector<unsigned>> divisors(2048);
void check(bool b){if(!b)throw runtime_error("verification failure");}

void grow(U a,U b,U x,U y,int depth){
    if(depth>=length || max(max(a,b),max(x,y))>=limit){
        cerr<<"unresolved "<<A<<" "<<B<<" "<<T<<" at depth "<<depth<<"\n";
        throw runtime_error("unresolved path");
    }
    ++visits;
    ++freq[depth];
    if(depth>longest) {
        longest=depth;recordA=A;recordB=B;recordT=T;witness=history;
    }
    big=max(big,max(max(a,b),max(x,y)));
    if(W(a)*y==W(b)*x){
        // The direction is primitive. A ray must have two odd slopes.
        if((a&b&1)==0)return;
        ++rays;
        check(x%a==0 && y%b==0 && ((x/a)&1)==0);
        history[depth]=0;
        grow(b,1,y,x/a+a+b,depth+1);
        return;
    }
    U s=a+b,t=x+y;
    U d=gcd(s,t);
    // The required parity of the third observation: t/g+g+s/g is odd.
    // If s is even, g is even and must have the full 2-part of s+t.
    U e=s&1 ? 1 : (s+t)&-(s+t);
    if(d%e!=0 || gcd(e,U(4))!=gcd(x|y,U(4)))return;
    U odd=d>>countr_zero(d);
    auto branch=[&](U factor){
        U g=e*factor;
        U c=s/g,z=t/g+g;
        check(((c+z)&1)==1);
        ++steps;
        history[depth]=g;
        grow(b,c,y,z,depth+1);
    };
    if(odd<divisors.size()){
        for(auto f:divisors[odd])branch(f);
    }else for(U i=1;i*i<=odd;i+=2)if(odd%i==0){
        branch(i);
        if(i*i!=odd)branch(odd/i);
    }
}

int main(int argc,char **argv){
    U m=argc>1?stoull(argv[1]):255;
    U start=argc>2?stoull(argv[2]):1;
    U stop=argc>3?stoull(argv[3]):m;
    check(1<=start && start<=stop && stop<=m && m<10000000);
    for(unsigned i=1;i<divisors.size();i+=2)
        for(unsigned j=i;j<divisors.size();j+=2*i)divisors[j].push_back(i);
    for(A=start|1;A<=stop;A+=2){
        for(B=1;B<=m;B+=2)if(gcd(A,B)==1){
            ++starts;
            for(T=0;T<=2;T+=2){
                history[0]=0;
                grow(B,1,B*T,A+B+T,1);
            }
        }
    }
    check(steps+rays+2*starts==visits);
    cout<<"box "<<m<<" rows "<<start<<" "<<stop<<"\n";
    cout<<"starts "<<starts<<" visits "<<visits<<" rays "<<rays<<" ordinary "<<steps<<"\n";
    cout<<"longest "<<longest<<" max coefficient "<<big<<"\n";
    cout<<"example "<<recordA<<" "<<recordB<<" residue "<<recordT<<" steps";
    for(int j=0;j<longest;j++)cout<<" "<<witness[j];cout<<"\n";
    cout<<"depths";for(int i=1;i<=longest;i++)cout<<" "<<freq[i];cout<<endl;
}
