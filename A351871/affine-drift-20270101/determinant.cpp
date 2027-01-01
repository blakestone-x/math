// Independent determinant-and-residue search, C++20 with signed __int128.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using I=__int128_t;
using L=int64_t;
using Count=uint64_t;
struct Node {
    L a,b;
    I det;
    int x,y,depth;
};
constexpr int cap=512;
array<Count,cap> histogram{};
Count seeds,shifts,edges,generated;
L gcd_pos(L a,L b){
    while(b){L r=a%b;a=b;b=r;}
    return a;
}
int mod4(I n){return int(n&3);}
struct Search{
    vector<Node> pending;
    void emit(L a,L b,I e,int x,int y,int depth){
        if(depth>=cap || a<1 || b<1 || a>=(L(1)<<61) || b>=(L(1)<<61)
             || e<=-(I(1)<<124) || e>=(I(1)<<124))
            throw overflow_error("search incomplete");
        if(!((a+x)&1) || !((b+y)&1) || mod4(e)!=mod4(I(a)*y-I(b)*x))
            throw logic_error("residues");
        pending.push_back(Node{a,b,e,x,y,depth});
        ++histogram[depth];
        ++generated;
    }

    void expand(Node n) {
        auto [a,b,e,x,y,l]=n;
        if(!e){
            if(a%2==0 || b%2==0)return;
            int v=mod4(I(a)*x);
            if(mod4(I(b)*v)!=y || v%2)throw logic_error("ray");
            ++shifts;
            emit(b,1,I(b)*(a+b),y,mod4(v+a+b),l+1);
            return;
        }
        L sum=a+b;
        L rem=(e<0?-e:e)%sum;
        L H=gcd_pos(sum,rem);
        int allowed=int(gcd_pos(gcd_pos(4,x),y));
        auto test=[&](L g){
            if(gcd_pos(4,g)!=allowed)return;
            L c=sum/g;
            I f=I(b)*g-e/g;
            int z;
            if(g%2)z=mod4(I(g)*(1+x+y));
            else{
                if(b%2==0)throw logic_error("even slope");
                z=mod4(I(b)*mod4(f+I(c)*y));
            }
            if((z+c)%2==0)return;
            ++edges;
            emit(b,c,f,y,z,l+1);
        };
        for(L h=1;h*h<=H;++h)if(H%h==0){
            test(h);
            if(h*h!=H)test(H/h);
        }
    }
    void verify(L a,L b){
        ++seeds;
        emit(b,1,I(b)*(a+b),0,mod4(a+b),1);
        emit(b,1,I(b)*(a+b),2,mod4(a+b+2),1);
        while(!pending.empty()){
            Node n=pending.back();
            pending.pop_back();
            expand(n);
        }
    }
};
int main(int argc,char** argv){
    L m=argc>1?stoll(argv[1]):255;
    L first=argc>2?stoll(argv[2]):1;
    L last=argc>3?stoll(argv[3]):m;
    if(first<1||last<first||last>m||m>=10000000)throw invalid_argument("range");
    Search s;
    for(L b=m-1+m%2;b>0;b-=2)
        for(L a=first+1-first%2;a<=last;a+=2)
            if(gcd_pos(a,b)==1)s.verify(a,b);
    if(edges+shifts+2*seeds!=generated)throw logic_error("tree");
    cout<<"box "<<m<<" rows "<<first<<" "<<last<<"\n";
    cout<<"starts "<<seeds<<" visits "<<generated<<" rays "<<shifts<<" ordinary "<<edges<<"\n";
    cout<<"depths";
    for(int j=1;j<cap && histogram[j];j++)cout<<" "<<histogram[j];
    cout<<"\n";
}
