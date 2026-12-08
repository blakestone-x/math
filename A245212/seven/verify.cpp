#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>

using Z = mpz_class;
using count_t = std::uint64_t;
struct Moments { Z u, h, s; };

Moments moments(const Z& prime, unsigned exponent) {
    Z power;
    mpz_pow_ui(power.get_mpz_t(), prime.get_mpz_t(), exponent);
    const Z sigma = (power * prime - 1) / (prime - 1);
    const Z u = (exponent + 1) * power;
    return {u, (prime * u - sigma) / (prime - 1), sigma};
}

Moments product(const Moments& lhs, const Moments& rhs) {
    return {lhs.u * rhs.u, lhs.h * rhs.h, lhs.s * rhs.s};
}

unsigned twos(unsigned x) {
    unsigned v = 0;
    while (x % 2 == 0) { ++v; x /= 2; }
    return v;
}

unsigned long small(const Z& n) {
    if (n < 0 || !mpz_fits_ulong_p(n.get_mpz_t())) std::abort();
    return n.get_ui();
}

struct Pattern { unsigned b,c,d; unsigned long first,last; };
struct Residues { unsigned u,h,s; };
std::vector<std::vector<Residues>> residue_table(unsigned m, unsigned max_e) {
    std::vector<std::vector<Residues>> t(max_e + 1,std::vector<Residues>(m));
    for (unsigned p=0; p<m; ++p) {
        unsigned power=1, sigma=1, h=1;
        t[0][p]={1,1,1};
        for (unsigned e=1;e<=max_e;++e) {
            power=power*p%m;
            sigma=(sigma+power)%m;
            h=(h+(e+1)*power)%m;
            t[e][p]={(e+1)*power%m,h,sigma};
        }
    }
    return t;
}

// The range check in main ensures that both prime bases are units modulo each sieve modulus.
std::vector<bool> locally_possible(unsigned mod, const std::vector<std::vector<Residues>>& t,
                                   const Pattern& z) {
    std::vector<bool> ok(mod);
    const auto a=t[6][2], b=t[z.b][7];
    const unsigned u=a.u*b.u%mod,h=a.h*b.h%mod,s=a.s*b.s%mod;
    for(unsigned i=0;i<mod;++i) {
        if (std::gcd(i,mod)!=1) continue;
        const auto v=t[z.c][i];
        for(unsigned j=0;j<mod;++j) {
            if(std::gcd(j,mod)!=1) continue;
            const auto w=t[z.d][j];
            if((h*v.h*w.h+s*v.s*w.s)%mod==(2*u*v.u*w.u)%mod) {ok[i]=true; break;}
        }
    }
    return ok;
}

int main(int argc,char** argv) {
    const unsigned lim=argc==2?std::stoul(argv[1]):256;
    if(lim==0 || lim>256) return 1;
    std::vector<Moments> cores(128);
    std::vector<Pattern> patterns;
    unsigned long maximum=0;
    const Moments dyad=moments(2,6);
    count_t v_reject=0, gap_reject=0;
    unsigned exponent_gap=0;
    for(unsigned b=49;b<=127;++b) {
        cores[b]=product(dyad,moments(7,b));
        const auto& [u,h,s]=cores[b];
        if(h>=2*u) return 6;
        const Z rmin=1+h/(2*(2*u-h));
        Z step=1;
        unsigned j=0;
        while(step<3*u*(lim+1)) {step*=rmin; ++j;}
        exponent_gap=std::max(exponent_gap,j);
        for(unsigned c=1;c<=lim;++c) for(unsigned d=1;d<=lim;++d) {
            const int hval=int(twos(b+2)+twos(c+2)+twos(d+2))-3;
            const int smin=(b%2)?2:0;
            const bool fixed_s=(c%2==0 && d%2==0);
            if((hval<7 && hval<smin) || (fixed_s && hval!=smin)) {++v_reject;continue;}
            const unsigned k=(c+1)*(d+1);
            const Z g=(2*u-h)*k-s;
            if(g<=0) {++gap_reject;continue;}
            unsigned long first=1+small((h*c*(d+1)+s)/g);
            unsigned long last=small((4*u*k)/g);
            patterns.push_back({b,c,d,std::max(first,11ul),last});
            maximum=std::max(maximum,last);
        }
    }
    std::vector<bool> prime(maximum+1,true);
    if (maximum<2) return 2;
    prime[0]=prime[1]=false;
    for(unsigned long i=2;i<=maximum/i;++i) if(prime[i])
        for(unsigned long j=i*i;j<=maximum;j+=i) prime[j]=false;
    std::vector<std::uint32_t> primes;
    if(maximum>UINT32_MAX) return 4;
    for(unsigned long n=11;n<=maximum;++n) if(prime[n]) primes.push_back(n);
    const std::array<unsigned,10> mods = {3,5,11,13,17,19,23,31,128,49};
    std::vector<std::vector<std::vector<Residues>>> tables;
    for(unsigned mod:mods) tables.push_back(residue_table(mod,std::max(lim,127u)));
    count_t tested=0, candidates=0, constant_divides=0;
    for (const Pattern& z: patterns) {
        std::array<std::vector<bool>,10> allowed;
        bool empty=false;
        if(z.first<=31) return 5;
        for(unsigned i=0;i<mods.size();++i) {
            allowed[i]=locally_possible(mods[i],tables[i],z);
            if(std::none_of(allowed[i].begin(),allowed[i].end(),[](bool v){return v;})) {empty=true;break;}
        }
        if(empty) continue;
        auto lo=std::lower_bound(primes.begin(),primes.end(),z.first);
        auto hi=std::upper_bound(lo,primes.end(),z.last);
        for(auto it=lo;it!=hi;++it) {
            const auto q=*it;
            bool good=true;
            for(unsigned i=0;i<mods.size();++i)
                if(!allowed[i][q%mods[i]]) {good=false;break;}
            if(!good) continue;
            ++tested;
            const auto [u,x,y]=product(cores[z.b],moments(q,z.c));
            const Z g=(z.d+1)*(2*u-x)-y;
            if(g<=0) continue;
            const Z r=(z.d*x+y+g-1)/g;
            if (r<=q) break; // The normalized numerator decreases and the denominator increases with q.
            ++candidates;
            const Z con=x+y;
            if(!mpz_divisible_p(con.get_mpz_t(),r.get_mpz_t())) continue;
            ++constant_divides;
            const auto v=moments(r,z.d);
            if (x*v.h+y*v.s==2*u*v.u) {
                std::cerr << "integer solution " <<z.b<<' '<<q<<' '<<z.c<<' '<<r<<' '<<z.d<<'\n';return 3;
            }
        }
    }
    std::cout<<"exponent_limit "<<lim<<"\npatterns "<<79ul*lim*lim<<"\nvaluation_rejections "<<v_reject
      <<"\ngap_rejections "<<gap_reject<<"\nremaining_patterns "<<patterns.size()
      <<"\nmaximum_exponent_gap "<<exponent_gap<<"\nmaximum_prime_sieve "<<maximum<<"\nprime_prefixes_tested "<<tested
      <<"\nlarger_base_candidates "<<candidates<<"\nconstant_divisibilities "<<constant_divides
      <<"\ninteger_solutions 0\n";
}
