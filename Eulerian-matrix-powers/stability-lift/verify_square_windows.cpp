// Exact dyadic-sign certificates for Eulerian squares using alternating windows.
// Build: g++ -O3 -fopenmp verify_square_windows.cpp -lgmpxx -lgmp -o verify_square_windows
// Run:   ./verify_square_windows 1025 1100
// Cross-check every sample against full Horner for a small row range:
//        ./verify_square_windows 1 64 --compare
// Full-Horner benchmark on the SAME grid and exact coefficients:
//        ./verify_square_windows 257 300 --full
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <climits>
#include <cmath>
#include <map>
#include <utility>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using Z = mpz_class;
struct Work {
    unsigned long long samples=0, horner_steps=0, windows=0, full=0;
};
static void add(Work& a,const Work& b) {
    a.samples+=b.samples; a.horner_steps+=b.horner_steps;
    a.windows+=b.windows; a.full+=b.full;
}
static bool log_concave(const std::vector<Z>& a) {
    Z l,r;
    for (int k=0;k<int(a.size());++k) {
        if(a[k]<=0) return false;
        if(k==0||k+1==int(a.size())) continue;
        mpz_mul(l.get_mpz_t(),a[k].get_mpz_t(),a[k].get_mpz_t());
        mpz_mul(r.get_mpz_t(),a[k-1].get_mpz_t(),a[k+1].get_mpz_t());
        if(l<r) return false;
    }
    return true;
}
// H(l,r) = sum a[i](-x)^(i-l) times D^(r-l), x=N/D,
// N=m*2^e,D=1 for e>=0; N=m,D=2^(-e) otherwise.
static Z horner(const std::vector<Z>& a,int l,int r,unsigned long m,int e,Work& W) {
    Z y=a[r],z;
    W.horner_steps+=unsigned(r-l);
    if(e>=0) {
        for(int i=r-1;i>=l;--i) {
            mpz_mul_ui(y.get_mpz_t(),y.get_mpz_t(),m);
            mpz_mul_2exp(y.get_mpz_t(),y.get_mpz_t(),unsigned(e));
            mpz_sub(y.get_mpz_t(),a[i].get_mpz_t(),y.get_mpz_t());
        }
    } else {
        for(int i=r-1;i>=l;--i) {
            mpz_mul_ui(y.get_mpz_t(),y.get_mpz_t(),m);
            mpz_mul_2exp(z.get_mpz_t(),a[i].get_mpz_t(),unsigned(-e)*static_cast<unsigned long>(r-i));
            mpz_sub(y.get_mpz_t(),z.get_mpz_t(),y.get_mpz_t());
        }
    }
    return y;
}
static int full_sign(const std::vector<Z>& a,unsigned long m,int e,Work& W) {
    ++W.full;
    const Z y=horner(a,0,int(a.size())-1,m,e,W);
    return mpz_sgn(y.get_mpz_t());
}
// Increasing x is required for the persistent mode across grid points.
// a[k+1]*x >= a[k] is checked exactly, and equality walks across a plateau.
static void update_mode(const std::vector<Z>& a,unsigned long m,int e,int& k) {
    Z l,r;
    while(k+1<int(a.size())) {
        mpz_mul_ui(l.get_mpz_t(),a[k+1].get_mpz_t(),m);
        if(e>=0) {
            mpz_mul_2exp(l.get_mpz_t(),l.get_mpz_t(),unsigned(e));
            if(l<a[k]) break;
        } else {
            mpz_mul_2exp(r.get_mpz_t(),a[k].get_mpz_t(),unsigned(-e));
            if(l<r) break;
        }
        ++k;
    }
}
// A zero return only means the window did not determine a strict sign.
// Multiply the original total by the positive x^(-t)*D^(d-t).
static int window_sign(const std::vector<Z>& a,unsigned long m,int e,int l,int r,Work& W) {
    ++W.windows;
    const int t=std::max(0,l-1), d=std::min(int(a.size())-1,r+1);
    const unsigned long denbits=e<0?unsigned(-e):0;
    const unsigned long numbits=e>=0?unsigned(e):0;
    Z y=horner(a,l,r,m,e,W);
    if(l&1) mpz_neg(y.get_mpz_t(),y.get_mpz_t());
    if(t<l) {
        mpz_mul_ui(y.get_mpz_t(),y.get_mpz_t(),m);
        mpz_mul_2exp(y.get_mpz_t(),y.get_mpz_t(),numbits);
    }
    if(d>r) mpz_mul_2exp(y.get_mpz_t(),y.get_mpz_t(),denbits);
    const int sy=mpz_sgn(y.get_mpz_t());
    if(!sy) return 0;
    // For positive y only a negative omitted tail matters; and conversely.
    Z harmful=0,z;
    if(t<l && ((t&1)?-1:1)!=sy) {
        mpz_mul_2exp(harmful.get_mpz_t(),a[t].get_mpz_t(),denbits*static_cast<unsigned long>(d-t));
    }
    if(d>r && ((d&1)?-1:1)!=sy) {
        mpz_ui_pow_ui(z.get_mpz_t(),m,unsigned(d-t));
        mpz_mul_2exp(z.get_mpz_t(),z.get_mpz_t(),numbits*static_cast<unsigned long>(d-t));
        mpz_addmul(harmful.get_mpz_t(),z.get_mpz_t(),a[d].get_mpz_t());
    }
    return mpz_cmpabs(y.get_mpz_t(),harmful.get_mpz_t())>0?sy:0;
}
// At x=sqrt(a[k-1]/a[k+1]) both neighboring term ratios are
// sqrt(a[k-1]*a[k+1]/a[k]^2); a strict ratio <1/2 certifies (-1)^k.
static bool strong(const std::vector<Z>& a,int k) {
    Z l,r;
    mpz_mul(l.get_mpz_t(),a[k].get_mpz_t(),a[k].get_mpz_t());
    mpz_mul(r.get_mpz_t(),a[k-1].get_mpz_t(),a[k+1].get_mpz_t());
    mpz_mul_2exp(r.get_mpz_t(),r.get_mpz_t(),2);
    return l>r;
}
static int cmp_dyadic_anchor(const std::vector<Z>& a,int k,unsigned long m,int e) {
    Z l,r=a[k-1];
    mpz_mul_ui(l.get_mpz_t(),a[k+1].get_mpz_t(),m);
    mpz_mul_ui(l.get_mpz_t(),l.get_mpz_t(),m);
    if(e>=0) mpz_mul_2exp(l.get_mpz_t(),l.get_mpz_t(),2ul*unsigned(e));
    else mpz_mul_2exp(r.get_mpz_t(),r.get_mpz_t(),2ul*unsigned(-e));
    return mpz_cmp(l.get_mpz_t(),r.get_mpz_t());
}
static int anchor_octave(const std::vector<Z>& a,int k) {
    Z l=a[k-1],r=a[k+1];
    long d=long(mpz_sizeinbase(l.get_mpz_t(),2))-long(mpz_sizeinbase(r.get_mpz_t(),2));
    if(d>=0) mpz_mul_2exp(r.get_mpz_t(),r.get_mpz_t(),d);
    else mpz_mul_2exp(l.get_mpz_t(),l.get_mpz_t(),-d);
    if(l<r) --d;
    return d>=0?d/2:-((-d+1)/2); // floor(d/2)
}
struct Point {
    unsigned long m;
    int e;
    std::pair<int,double> key; // exact scaled-binary order, since m < 2^53
};
static Point make_point(unsigned long m,int e) {
    while(!(m&1ul)) {m>>=1;++e;}
    int bit_exponent;
    double fraction=std::frexp(double(m),&bit_exponent);
    return {m,e,{e+bit_exponent,fraction}};
}
static double log2_hint(const Z& a) {
    signed long e;
    double f=mpz_get_d_2exp(&e,a.get_mpz_t());
    return double(e)+std::log2(f);
}
static bool certify(const std::vector<Z>& a,bool use_full,bool compare,Work& W) {
    const int n=a.size(),deg=n-1;
    if(a.front()<=0||a.back()!=1) return false;
    if(!deg) return true;
    const bool local=!use_full && log_concave(a);
    int left=0,right=deg;
    if(local) {
        while(left+1<deg && strong(a,left+1)) ++left;
        while(right-1>left && strong(a,right-1)) --right;
    }
    const int o_min=left>0?anchor_octave(a,left):-2*n-8;
    const int o_max=right<deg?anchor_octave(a,right):2*n+8;
    const int left_sign=(left%2?-1:1),right_sign=(right%2?-1:1);
    const int outside=left+deg-right;
    if(outside+(left_sign!=right_sign)==deg) return true;

    using Key=std::pair<int,double>;
    std::map<Key,int> known;
    Work test;
    int k=left,prev_radius=1;
    unsigned pass_samples=0;
    auto reset=[&](){k=left;prev_radius=1;pass_samples=0;};
    auto inside=[&](const Point& p,int o) {
        if(left>0&&(o<o_min||(o==o_min&&cmp_dyadic_anchor(a,left,p.m,p.e)<=0))) return false;
        if(right<deg&&(o>o_max||(o==o_max&&cmp_dyadic_anchor(a,right,p.m,p.e)>=0))) return false;
        return true;
    };
    auto exact_sample=[&](const Point& p){
        if(known.count(p.key)) return;
        const unsigned long m=p.m;
        const int e=p.e;
        int s=0; ++W.samples; ++pass_samples;
        if(local) {
            update_mode(a,m,e,k);
            // Nearby samples generally need a similar window; try halving occasionally.
            int radius=(pass_samples%16==0)?std::max(1,prev_radius/2):prev_radius;
            while(radius<deg) {
                const int l=std::max(0,k-radius),r=std::min(deg,k+radius);
                if(l==0 && r==deg) break;
                s=window_sign(a,m,e,l,r,W);
                if(s) {prev_radius=radius; break;}
                radius*=2;
            }
        }
        if(!s) s=full_sign(a,m,e,W);
        if(compare && s!=full_sign(a,m,e,test))
            throw std::runtime_error("local window and full Horner disagree");
        known.emplace(p.key,s);
    };
    auto count=[&]() {
        int last=left_sign,c=outside;
        for(const auto& q:known) if(q.second&&q.second!=last) {last=q.second;++c;}
        return c+(last!=right_sign);
    };
    // Heuristic only: coefficient log-ratio midpoints propose a sparse sample set.
    // Each proposed point, its ordering, and its sign are verified exactly.
    if(local) {
        std::vector<Point> probes;
        for(int j=std::max(1,left+1);j<std::min(deg,right);++j) {
            double u=(log2_hint(a[j-1])-log2_hint(a[j+1]))/2;
            const int e=int(std::floor(u))-19;
            unsigned long m=std::llround(std::exp2(u-e));
            Point p=make_point(m,e);
            if(inside(p,p.key.first-1)) probes.push_back(p);
        }
        std::sort(probes.begin(),probes.end(),[](const Point& x,const Point& y){return x.key<y.key;});
        reset();
        for(const auto& p:probes) exact_sample(p);
        if(count()==deg) return true;
    }
    // First refine only intervals whose certified endpoints have the same sign.
    // Root multiplicities are NEVER inferred from this heuristic: if it misses
    // intervals, the following ordinary full-grid passes remain available.
    for(int pass=0;pass<=5;++pass) {
        const bool selective=local&&pass==0;
        if(pass==0&&!local) continue;
        const int f=1<<std::max(0,pass-1);
        std::vector<std::pair<Key,int>> snapshot;
        if(selective) for(const auto& q:known) if(q.second) snapshot.push_back(q);
        reset();
        int cursor=0;
        for(int o=o_min;o<=o_max;++o) {
            int target=f*(2+(3*n)/(1+1LL*o*o)),bits=0;
            while((1L<<bits)<target) ++bits;
            for(unsigned long m=1ul<<bits;m<(2ul<<bits);++m) {
                const Point p=make_point(m,o-bits);
                if(!inside(p,o)) continue;
                if(selective) {
                    while(cursor<int(snapshot.size()) && snapshot[cursor].first<p.key) ++cursor;
                    const int sl=cursor?snapshot[cursor-1].second:left_sign;
                    const int sr=cursor<int(snapshot.size())?snapshot[cursor].second:right_sign;
                    if(sl!=sr) continue;
                }
                exact_sample(p);
            }
        }
        if(count()==deg) return true;
    }
    return false;
}
int main(int argc,char** argv) {
    if(argc<3||argc>4) return 2;
    int low=std::atoi(argv[1]),high=std::atoi(argv[2]);
    if(low<1 || high<low || high>10000) return 2;
    std::string mode=argc==4?argv[3]:"";
    if(mode!="" && mode!="--full" && mode!="--compare") return 2;
    std::vector<std::vector<Z>> A(high+1);
    A[0]={1};
    for(int n=1;n<=high;++n) {
        A[n].resize(n+1);
        for(int k=1;k<=n;++k) {
            A[n][k]=(n-k+1)*A[n-1][k-1];
            if(k<n) A[n][k]+=k*A[n-1][k];
        }
    }
    int fails=0;
    Work overall;
    const double t=omp_get_wtime();
    #pragma omp parallel for schedule(dynamic) reduction(+:fails)
    for(int n=low;n<=high;++n) {
        std::vector<Z> q(n);
        // No arithmetic shortcuts in the exact input coefficients.
        for(int k=1;k<=n;++k) for(int j=1;j<=k;++j)
            mpz_addmul(q[j-1].get_mpz_t(),A[n][k].get_mpz_t(),A[k][j].get_mpz_t());
        Work W;
        bool ok=false;
        try { ok=certify(q,mode=="--full",mode=="--compare",W); }
        catch(const std::exception& z) {
            #pragma omp critical
            std::cerr<<n<<": "<<z.what()<<"\n";
        }
        if(!ok) ++fails;
        #pragma omp critical
        {
            add(overall,W);
            if(!ok || n%25==0 || n==high)
                std::cerr<<n<<": "<<(ok?"certified":"not certified")<<"; samples "
                         <<W.samples<<", Horner steps "<<W.horner_steps
                         <<", windows "<<W.windows<<", full "<<W.full<<"\n";
        }
    }
    std::cout<<"samples "<<overall.samples<<"; Horner steps "<<overall.horner_steps
             <<"; windows "<<overall.windows<<"; full "<<overall.full
             <<"; row formation + sign checks seconds "<<(omp_get_wtime()-t)<<"\n";
    if(fails) return 1;
    std::cout<<"Rows "<<low<<" through "<<high<<": all simple real roots; "
             <<(1LL*(high-low+1)*(low+high-2)/2)<<" strictly negative roots.\n";
}
