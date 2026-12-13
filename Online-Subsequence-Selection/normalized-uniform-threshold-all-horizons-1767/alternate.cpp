// Independent all-horizon CFW finite calculations; g++ -std=c++17 -O3.
// Same mathematical enclosures, independent prefix integral implementations.
// Positive scales: slopes 2^25, affine 2^37; roots rounded at 1/(M*2^22).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using Z=long long;
using W=__int128_t;
Z floorq(W a,W b){
    assert(b>0);
    W q=a/b-(a%b<0);
    assert(q>-(W(1)<<63) && q<(W(1)<<63));
    return Z(q);
}
Z ceilq(W a,W b){return -floorq(-a,b);}
void mesh(bool compact){
    const Z B=1LL<<(compact?23:20), S=1LL<<25, N=compact?8192:64;
    vector<Z> x{0};
    for(Z h=1; x.back()<B; ){
        x.push_back(x.back()+h);
        if(compact && x.back()==8192*h)h*=2;
    }
    assert(x.back()==B);
    Z m=x.size()-1;
    vector<Z> slope(m+1,S),integral(m+1),lo(m+1),hi(m+1),pred(m+1),curv(m+1);
    for(int i=1;i<=m;++i)curv[i]=x[i-1]*(S/B);
    Z tests=0,half=0,widened=0,smallest=Z(1)<<60;
    for(Z n=1;n<=N;++n){
        const Z e=(compact && n==N?6*S:0);
        if(compact)while(2*n*x[m-1]>11*B)--m;
        assert(m && (!compact || n*x[m]<6*B));
        for(int i=0;i<=m;++i){
            assert(slope[i]>e && slope[i]<=n*S);
            lo[i]=slope[i]-e;
            hi[i]=min(n*S,slope[i]+n+(i?(x[i]-x[i-1])*n*(n-1)*(S/B):0)+e);
            if(i)integral[i]=integral[i-1]+(x[i]-x[i-1])*lo[i];
        }
        int k=0;
        for(int i=1;i<=m;i++){
            while(integral[k+1]<=integral[i]-S*B)++k;
            assert(k<i && (!k || integral[k]<=integral[i]-S*B));
            pred[i]=k;
        }
        for(int i=1;i<=m;++i){
            const Z L=x[i-1],R=x[i],u=lo[i],v=hi[pred[i-1]],ret=B-R+x[pred[i]];
            assert(u<=v && u<=hi[i-1]);
            const W square=2*u<=v?W(v)*v:W(4)*u*(v-u);
            // S*(1-2x*max_{p>=m} p(1-p/v)), with full-width fallback.
            Z source=S-(pred[i-1]>0 ? ceilq(R*square,W(2)*B*v) :
                         ceilq(W(2)*R*hi[i-1],B));
            if(n>=64 && n*R>=2*B){
                const W h=W(19)*B*S+W(200)*L*u;
                assert(h*h>=W(2)*n*R*B*(100*S)*(100*S));
                ++tests;
                if(compact){
                    assert(pred[i-1]>0 && source>=0);
                    if(2*u<=v)++half;
                    if(e)++widened;
                    smallest=min(smallest,source);
                }else{
                    assert(curv[i]>=0);
                    smallest=min(smallest,curv[i]);
                }
            }
            if(n==N)continue;
            slope[i]=S+ret*slope[i]/B;
            if(!compact){
                // Retention upper bound uses the exact 1/n, not floor(B/n)/B.
                const Z q=(curv[i]>=0?n*ret:n*B-min(n*L,B));
                curv[i]=floorq(W(curv[i])*q+W(source)*(source<0?R:L)*n,n*B);
            }
        }
        slope[0]+=S;
    }
    printf("%s: tests=%lld widened=%lld quadratic-maximum-at-midpoint=%lld minimum %s=%lld/%lld\n",
       compact?"compact":"base",tests,widened,half,compact?"G":"R",smallest,S);
}
void values(){
    const Z M=1LL<<19,S=1LL<<37,T=1LL<<22;
    vector<Z> v(M+1),p(M+1),b(M+1);
    Z prevLo=0,prevHi=0;
    for(Z n=1;n<=338;++n){
        for(Z i=1;i<=M;++i)p[i]=p[i-1]+v[i-1]+v[i];
        Z k=0;
        for(Z i=1;i<=M;++i){
            Z t=v[i]-S;
            while(v[k]<t)++k;
            assert(k<=i);
            W g=W(p[i])-p[k]-W(2)*t*(i-k);
            assert(g>=0);
            // Equality t=v[k] goes to the upper trapezoid, not partial cell.
            Z den=k?v[k]-v[k-1]:1;
            W tri=k?W(v[k]-t)*(v[k]-t):0;
            b[i]=v[i]+floorq(g*den+tri,W(2)*M*den);
            assert(b[i]>b[i-1] && b[i]<=32*S);
        }
        v.swap(b);
        Z e=n+ceilq(W(n-1)*n*(n+1)*S,W(48)*M*M);
        auto bracket=[&](bool upper){
            Z gap=S+(upper?e:-e);
            if(gap>=v[M])return M*T;
            Z i=M;
            while(v[M]-v[i]<gap)--i;
            Z d=v[i+1]-v[i];
            W part=W(v[M]-v[i]-gap)*T;
            // Compute and subtract the remaining *budget*, not a cost increment.
            return (M-i)*T-(upper?floorq(part,d):ceilq(part,d));
        };
        Z lo=bracket(false),hi=bracket(true);
        assert(lo>0 && lo<=hi && hi<=M*T);
        if(n>=2){
            assert(W(n)*lo*lo>W(n-1)*prevHi*prevHi);
            if(n>2)assert(W(n+1)*lo*lo>W(n)*prevHi*prevHi);
            else assert(W(n+1)*hi*hi<W(n)*prevLo*prevLo);
        }
        if(n==338)printf("d338=[%lld,%lld]/%lld\n",lo,hi,M*T);
        prevHi=hi;prevLo=lo;
    }
    puts("337 continuation increases, 336 total increases and one total drop from n=1 to n=2");
}
int main(){mesh(false);mesh(true);values();puts("PASS");}
