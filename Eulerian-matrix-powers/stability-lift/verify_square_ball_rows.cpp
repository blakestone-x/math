// Exact Eulerian squares via outward-rounded integer dyadic balls.
// Build: g++ -O3 -fopenmp verify_square_ball_rows.cpp -lgmpxx -lgmp -o verify_square_ball_rows
// Run:   ./verify_square_ball_rows 1251 1272 1408
// A nonzero exit means incomplete certificate, not a counterexample.
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>

using Z=mpz_class;
struct Ball {Z l,h;long e=0;};
static long size2(const Z& x) {return mpz_sgn(x.get_mpz_t())?long(mpz_sizeinbase(x.get_mpz_t(),2)):0;}
static long top(const Ball& a){return size2(a.h)+a.e;}
static Z lo(const Z& a,long b){Z z;if(b>=0)mpz_fdiv_q_2exp(z.get_mpz_t(),a.get_mpz_t(),b);else mpz_mul_2exp(z.get_mpz_t(),a.get_mpz_t(),-b);return z;}
static Z hi(const Z& a,long b){Z z;if(b>=0)mpz_cdiv_q_2exp(z.get_mpz_t(),a.get_mpz_t(),b);else mpz_mul_2exp(z.get_mpz_t(),a.get_mpz_t(),-b);return z;}
static Ball trim(Ball a,int P){
    long k=std::max(size2(a.l),size2(a.h))-P;
    if(k>0){a.l=lo(a.l,k);a.h=hi(a.h,k);a.e+=k;}
    return a;
}
static Ball plus(const Ball& a,const Ball& b,int P){
    if(a.l==0&&a.h==0)return b;
    if(b.l==0&&b.h==0)return a;
    long e=std::max(a.e,b.e);
    return trim({lo(a.l,e-a.e)+lo(b.l,e-b.e),hi(a.h,e-a.e)+hi(b.h,e-b.e),e},P);
}
static Ball neg(const Ball& a){return {-a.h,-a.l,a.e};}
static Ball scale(const Ball& a,unsigned long m,long e){return {a.l*m,a.h*m,a.e+e};}
static Ball posmul(const Ball& a,const Ball& b,int P){return trim({a.l*b.l,a.h*b.h,a.e+b.e},P);}
static int cmp(const Z& a,long ea,const Z& b,long eb){
    if(ea>=eb){Z z=a;mpz_mul_2exp(z.get_mpz_t(),z.get_mpz_t(),ea-eb);return mpz_cmp(z.get_mpz_t(),b.get_mpz_t());}
    Z z=b;mpz_mul_2exp(z.get_mpz_t(),z.get_mpz_t(),eb-ea);return mpz_cmp(a.get_mpz_t(),z.get_mpz_t());
}
static int sign(const Ball& a){return a.l>0?1:a.h<0?-1:0;}
using Table=std::vector<std::vector<Ball>>;
using Tops=std::vector<std::vector<long>>;
static std::pair<Table,Tops> table(int n,int P){
    Table A(n+1);Tops B(n+1);
    A[0]={{1,1,0}};B[0]={1};
    for(int s=1;s<=n;++s){A[s].resize(s+1);B[s].resize(s+1);
        for(int j=1;j<=s;++j){
            Ball x=scale(A[s-1][j-1],s-j+1,0),y=j<s?scale(A[s-1][j],j,0):Ball{};
            A[s][j]=plus(x,y,P); B[s][j]=top(A[s][j]);
        }
    }
    return {std::move(A),std::move(B)};
}
static std::vector<Ball> square(const Table& A,const Tops& B,int n,int P,long& skips){
    std::vector<long> E(n,0),skip(n,0);
    for(int k=1;k<=n;++k){long u=B[n][k];for(int j=1;j<=k;++j)E[j-1]=std::max(E[j-1],u+B[k][j]-P);}
    std::vector<Ball> q(n);
    Z w,z;
    for(int k=1;k<=n;++k){
        const auto& u=A[n][k];long t=B[n][k];
        for(int j=1;j<=k;++j){
            if(t+B[k][j]<=E[j-1]){++skip[j-1];continue;}
            const auto& v=A[k][j];auto& qi=q[j-1];
            long s=E[j-1]-u.e-v.e;
            mpz_mul(w.get_mpz_t(),u.l.get_mpz_t(),v.l.get_mpz_t());
            mpz_mul(z.get_mpz_t(),u.h.get_mpz_t(),v.h.get_mpz_t());
            if(s>=0){mpz_fdiv_q_2exp(w.get_mpz_t(),w.get_mpz_t(),s);mpz_cdiv_q_2exp(z.get_mpz_t(),z.get_mpz_t(),s);}
            else{mpz_mul_2exp(w.get_mpz_t(),w.get_mpz_t(),-s);mpz_mul_2exp(z.get_mpz_t(),z.get_mpz_t(),-s);}
            qi.l+=w;qi.h+=z;
        }
    }
    for(int j=0;j<n;++j){q[j].e=E[j];q[j].h+=skip[j];skips+=skip[j];q[j]=trim(std::move(q[j]),P);}
    return q;
}
static bool logconcave(const std::vector<Ball>& a){
    for(int k=0;k<int(a.size());++k){if(a[k].l<=0)return false;
        if(k&&k+1<int(a.size())&&cmp(a[k].l*a[k].l,2*a[k].e,a[k-1].h*a[k+1].h,a[k-1].e+a[k+1].e)<0)return false;
    }
    return true;
}
static void mode(const std::vector<Ball>& a,unsigned long m,long e,int& L,int& R){
    int n=a.size();
    while(L+1<n&&cmp(a[L+1].l*m,a[L+1].e+e,a[L].h,a[L].e)>=0)++L;
    R=std::max(L,R);
    while(R+1<n&&cmp(a[R+1].h*m,a[R+1].e+e,a[R].l,a[R].e)>=0)++R;
}
static Ball eval(const std::vector<Ball>& a,int l,int r,unsigned long m,long ee,int P){
    Ball y=a[r];
    for(int j=r-1;j>=l;--j){
        const auto& x=a[j];long be=y.e+ee,e=std::max(be,x.e);
        y=trim({lo(x.l,e-x.e)-hi(y.h*m,e-be),hi(x.h,e-x.e)-lo(y.l*m,e-be),e},P);
    }
    return y;
}
static Ball power(unsigned long m,long e,int n,int P){
    Ball y={1,1,0},x=trim({m,m,e},P);
    while(n){if(n&1)y=posmul(y,x,P);n>>=1;if(n)x=posmul(x,x,P);}
    return y;
}
static int win(const std::vector<Ball>& a,int l,int r,unsigned long m,long e,int P){
    int t=std::max(0,l-1),d=std::min(int(a.size())-1,r+1);
    Ball y=eval(a,l,r,m,e,P);
    if(l&1)y=neg(y);
    if(t<l)y=scale(y,m,e);
    int s=sign(y);
    if(!s)return 0;
    if(t<l&&((t&1)?-1:1)!=s){
        Ball z{0,a[t].h,a[t].e};
        y=plus(y,s>0?neg(z):z,P);
    }
    if(r<d&&((d&1)?-1:1)!=s){
        Ball z=posmul({0,a[d].h,a[d].e},power(m,e,d-t,P),P);
        y=plus(y,s>0?neg(z):z,P);
    }
    return sign(y)==s?s:0;
}
using Key=std::pair<int,double>;
struct Point{unsigned long m;int e;Key key;};
static Point point(unsigned long m,int e){while(!(m&1ul)){m>>=1;++e;}int k;double x=std::frexp(double(m),&k);return {m,e,{e+k,x}};}
static double loghint(const Ball& a){signed long s;double f=mpz_get_d_2exp(&s,a.l.get_mpz_t());return std::log2(f)+s+a.e;}
struct Answer {int roots=0,first=0;long tried=0,strict=0,full=0;bool lc=false;};
static Answer certify(const std::vector<Ball>& A,int P){
    Answer W;
    const int n=A.size(),d=n-1;
    for(const Ball& a:A)if(a.l<=0)return W;
    W.lc=logconcave(A);
    if(!d)return W;
    std::vector<int> ps{std::min(64,P)};
    while(ps.back()<P)ps.push_back(std::min(P,2*ps.back()));
    std::vector<std::vector<Ball>> C;
    for(int p:ps){C.emplace_back();for(auto& a:A)C.back().push_back(trim(a,p));}
    std::map<Key,int> known;
    int L=0,R=0,pr=1,count=0;
    auto reset=[&](){L=R=0;pr=1;count=0;};
    auto add=[&](const Point& z){
        if(known.count(z.key))return;
        ++count;++W.tried;
        if(W.lc)mode(A,z.m,z.e,L,R);
        int rad=count%16==0?std::max(1,pr/2):pr,s=0;
        if(W.lc)for(;rad<n;rad*=2){
            int l=std::max(0,L-rad),r=std::min(d,R+rad);
            if(l==0&&r==d)break;
            auto it=std::lower_bound(ps.begin(),ps.end(),std::max(64,2*(r-l+1)));
            unsigned start=it==ps.end()?ps.size()-1:it-ps.begin();
            for(unsigned i=start;i<ps.size();++i){s=win(C[i],l,r,z.m,z.e,ps[i]);if(s)break;}
            if(s){pr=rad;break;}
        }
        if(!s){++W.full;for(unsigned i=0;i<ps.size();++i){s=sign(eval(C[i],0,d,z.m,z.e,ps[i]));if(s)break;}}
        if(s)++W.strict;
        known.emplace(z.key,s);
    };
    int end=(d&1)?-1:1;
    auto roots=[&](){int x=1,k=0;for(auto& q:known)if(q.second&&q.second!=x){x=q.second;++k;}return k+(x!=end);};
    std::vector<Point> proposals;
    for(int j=1;j<d;++j){double u=(loghint(A[j-1])-loghint(A[j+1]))/2;int e=int(std::floor(u))-19;proposals.push_back(point(std::llround(std::exp2(u-e)),e));}
    std::sort(proposals.begin(),proposals.end(),[](const Point& a,const Point& b){return a.key<b.key;});
    for(auto& z:proposals)add(z);
    W.roots=W.first=roots();
    for(int pass=0;pass<=1&&W.roots!=d;++pass){
        bool selective=pass==0;
        std::vector<std::pair<Key,int>> S;
        if(selective)for(auto& q:known)if(q.second)S.push_back(q);
        reset();size_t j=0;
        for(int o=-2*n-8;o<=2*n+8;++o){int t=2+(3*n)/(1+1LL*o*o),b=0;while((1ul<<b)<unsigned(t))++b;
            for(unsigned long m=1ul<<b;m<(2ul<<b);++m){auto z=point(m,o-b);
                if(selective){while(j<S.size()&&S[j].first<z.key)++j;
                    if((j?S[j-1].second:1)!=(j<S.size()?S[j].second:end))continue;}
                add(z);
            }
        }
        W.roots=roots();
    }
    return W;
}
int main(int argc,char**argv){
    if(argc!=4)return 2;
    int low=std::atoi(argv[1]),high=std::atoi(argv[2]),P=std::atoi(argv[3]);
    if(low<1||high<low||high>10000||P<32)return 2;
    auto [A,T]=table(high,P);
    int failed=0;
    #pragma omp parallel for schedule(dynamic) reduction(+:failed)
    for(int n=low;n<=high;++n){
        long skip=0;auto q=square(A,T,n,P,skip);
        Answer W;
        bool good=cmp(q.back().l,q.back().e,1,0)<=0&&cmp(q.back().h,q.back().e,1,0)>=0&&q[0].l>0;
        if(good){W=certify(q,P);good=W.roots==n-1;}
        if(!good)++failed;
        #pragma omp critical
        std::cout<<"row "<<n<<": "<<(good?"complete":"incomplete")<<"; roots "
                 <<W.roots<<"; first "<<W.first<<"; tried "<<W.tried<<"; strict "<<W.strict
                 <<"; full "<<W.full<<"; LC "<<W.lc<<"; skipped products "<<skip<<"\n";
    }
    return failed?1:0;
}
