#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using I=int64_t;
using V=std::array<int,4>;
using U=uint64_t;
const std::array<int,4> moduli={5880,6720,8400,10080};

int det(const std::array<V,4>& a){
    std::array<int,4> p={0,1,2,3}; int D=0;
    do{int t=1,sg=1;for(int i=0;i<4;i++){t*=a[i][p[i]];for(int j=0;j<i;j++)if(p[j]>p[i])sg=-sg;}D+=sg*t;}while(std::next_permutation(p.begin(),p.end()));
    return D;
}
void determinant_certificate(){
    std::vector<V> E={{0,0,0,1},{0,0,0,-1},{1,-1,0,0},{-1,1,0,0},{1,1,0,0},{-1,-1,0,0}};
    for(int a:{-1,1})for(int b:{-1,1})for(int c:{-1,1})E.push_back({a,b,c,0});
    std::set<V> R;
    for(unsigned i=0;i<E.size();i++)for(unsigned j=0;j<i;j++){
        V v;int d=0;for(int k=0;k<4;k++){v[k]=E[i][k]-E[j][k];d=std::gcd(d,v[k]);}
        assert(d==1||d==2);for(int& x:v)x/=d;
        for(int x:v)if(x){if(x<0)for(int &y:v)y=-y;break;}
        R.insert(v);
    }
    std::vector<V> W(R.begin(),R.end());std::set<int> D;U count=0;
    for(unsigned i=0;i<W.size();i++)for(unsigned j=0;j<i;j++)for(unsigned k=0;k<j;k++)for(unsigned l=0;l<k;l++){D.insert(std::abs(det({W[i],W[j],W[k],W[l]})));count++;}
    assert(W.size()==34);
    assert((D==std::set<int>{0,1,2,3,4,5,6,7,8,10,12,14,16,20,24}));
    for(int x:D)if(x)assert(std::any_of(moduli.begin(),moduli.end(),[&](int N){return N%(420*x)==0;}));
    std::cout<<"primitive directions "<<W.size()<<", determinant tests "<<count<<", absolute determinants";
    for(int x:D)std::cout<<" "<<x;
    std::cout<<"\n";
}
bool prime(int p){if(p<2)return false;for(I d=2;d*d<=p;d++)if(p%d==0)return false;return true;}
template<int P>int mul(int a,int b){return int(I(a)*b%P);}
template<int P>int add(int a,int b){int c=a+b;return c>=P?c-P:c;}
template<int P>int sub(int a,int b){int c=a-b;return c<0?c+P:c;}
template<int P>int pw(int a,int b){int x=1;while(b){if(b&1)x=mul<P>(x,a);a=mul<P>(a,a);b>>=1;}return x;}

template<int N,int P,int ROOT> struct Field {
    std::array<int,N> power{},co{},si{},ic{},ta{};
    Field(){
        assert(prime(P)&&P%N==1&&pw<P>(ROOT,N)==1);
        // all proper prime-divisor quotients
        for(int k=2;k<=N;k++)if(N%k==0&&prime(k))assert(pw<P>(ROOT,N/k)!=1);
        power[0]=1;for(int a=1;a<N;a++)power[a]=mul<P>(power[a-1],ROOT);
        int i=power[N/4];assert(mul<P>(i,i)==P-1);
        int ih=pw<P>(2,P-2), ii=pw<P>(mul<P>(2,i),P-2);
        for(int a=0;a<N;a++){
            int b=(N-a)%N;
            co[a]=mul<P>(add<P>(power[a],power[b]),ih);
            si[a]=mul<P>(sub<P>(power[a],power[b]),ii);
            if(co[a]){ic[a]=pw<P>(co[a],P-2);ta[a]=mul<P>(si[a],ic[a]);}
        }
        for(int a=0;a<=N/2;a++)assert((si[a]==0)==(a==0||a==N/2));
    }
    int check(int a,int b,int c,int d)const{
        return co[d]==add<P>(mul<P>(si[a],si[b]),mul<P>(mul<P>(co[a],co[b]),co[c]));
    }
};

template<int N,int P,int R,int P2,int R2>void sweep(){
    Field<N,P,R> f; Field<N,P2,R2> h;
    std::vector<int16_t> inv(P,-1);
    for(int a=0;a<=N/2;a++){assert(inv[f.co[a]]<0);inv[f.co[a]]=a;}
    std::array<int,N> gcds{};for(int a=0;a<N;a++)gcds[a]=std::gcd(a,N);
    auto lat=[&](int a){return a!=N/4&&a!=3*N/4;};
    auto polar=[&](int a){return a==0||a==N/2;};
    auto angle=[&](int a){return a>0&&a<N/2;};
    auto trivial=[&](int a,int b,int c){return (polar(a)&&polar(b))||((polar(a)||polar(b))&&c==N/4);};
    U tries=0,first=0,second=0;
    std::set<V> survivors;
    auto hit=[&](int a,int b,int c,int d,int g){
        if(!angle(c)||!angle(d)||!lat(a)||!lat(b)||trivial(a,b,c))return;
        if(gcds[a]<g||gcds[b]<g||gcds[c]<g||gcds[d]<g)return;
        first++;
        if(h.check(a,b,c,d)){
            second++;survivors.insert({a,b,c,d});
        }
    };
    for(int g=1;g<N/2;g++)if(N%g==0){
        std::vector<int> A,B;
        for(int a=0;a<N;a++)if(lat(a)&&gcds[a]>=g)A.push_back(a);
        for(int a=1;a<N/2;a++)if(gcds[a]>=g)B.push_back(a);
        // Case 1: a latitude is canonical. By exchange call it a.
        if(lat(g))for(int b:A){
            int S=mul<P>(f.si[g],f.si[b]),T=mul<P>(f.co[g],f.co[b]);
            for(int c:B){tries++;int d=inv[add<P>(S,mul<P>(T,f.co[c]))];if(d>=0)hit(g,b,c,d,g);}
        }
        // Case 2: longitude difference canonical. Simultaneous negation of both
        // latitudes permits first a in [0,N/2]; exchange not needed.
        if(angle(g))for(int a:A)if(a<=N/2){
            int T=mul<P>(f.co[a],f.co[g]);
            for(int b:A){tries++;int d=inv[add<P>(mul<P>(f.si[a],f.si[b]),mul<P>(T,f.co[b]))];if(d>=0)hit(a,b,g,d,g);}
        }
        // Case 3: distance canonical. Divide by cos(a) cos(b) (nonzero).
        if(angle(g))for(int a:A)if(a<=N/2){
            int T=mul<P>(f.co[g],f.ic[a]);
            for(int b:A){tries++;int c=inv[sub<P>(mul<P>(T,f.ic[b]),mul<P>(f.ta[a],f.ta[b]))];if(c>=0)hit(a,b,c,g,g);}
        }
    }
    std::cout<<"N "<<N<<" primes "<<P<<" "<<P2<<" roots "<<R<<" "<<R2<<" tries "<<tries<<" first "<<first<<" second "<<second<<" distinct "<<survivors.size()<<"\n";
    for(V v:survivors)std::cout<<"survivor "<<N<<" "<<v[0]<<" "<<v[1]<<" "<<v[2]<<" "<<v[3]<<"\n";
}
int main(int argc,char** argv){
    determinant_certificate();
    if(argc!=2){std::cout<<"determinants only; pass N for one exact sweep or all\n";return 0;}
    std::string n=argv[1];
    if(n=="5880"||n=="all")sweep<5880,1005481,943,1000011601,619904727>();
    if(n=="6720"||n=="all")sweep<6720,994561,374690,1000023361,138244552>();
    if(n=="8400"||n=="all")sweep<8400,1008001,939624,1000011601,993524948>();
    if(n=="10080"||n=="all")sweep<10080,1008001,812248,1000056961,49184212>();
}
