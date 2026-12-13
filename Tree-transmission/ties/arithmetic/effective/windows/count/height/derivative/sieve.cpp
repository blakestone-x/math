// Continued fractions with two translated lattices and modular scores.
// C++17 with 128-bit integers and the GMP C++ interface. Keep assertions on.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <gmpxx.h>
#ifdef NDEBUG
#error "The proof uses assertions"
#endif
#ifndef LAST
#define LAST 600000
#endif
#ifndef FIRST
#define FIRST 128
#endif
using Z = mpz_class;
using I = __int128;
using U = unsigned __int128;
using L = long;
using Word = unsigned long;
static_assert(sizeof(Word)==8 && FIRST>=128 && LAST>=FIRST);
constexpr int bits=2*LAST+64, b=40, prec=80, mod=48;
constexpr L S=L(1)<<b;
constexpr I T=I(S)*S, eps=T/4096;
constexpr U one=U(1)<<prec, margin=U(1)<<30;
constexpr Word mask=(Word(1)<<mod)-1;
const Z W=Z(1)<<bits;
Z divfloor(const Z& a, const Z& b0) {
    Z t;
    mpz_fdiv_q(t.get_mpz_t(),a.get_mpz_t(),b0.get_mpz_t());
    return t;
}
void reduce(Z& a,int width) {
    mpz_fdiv_r_2exp(a.get_mpz_t(),a.get_mpz_t(),width);
}
L scaled(const Z& a,int shift) {
    Z t=a>>shift;
    assert(mpz_fits_slong_p(t.get_mpz_t()));
    return t.get_si();
}
U phase(const Z& a) {
    Z t=a>>(bits-prec);
    U out=t.get_ui();
    t>>=64;
    return out+(U(t.get_ui())<<64);
}
Word residue(const Z& a) {
    Word x=a.get_ui();
    return a<0 ? -x : x;
}
struct Vector {
    Z q,p,g,R[2],f[2];
};
struct Anchor {
    Word i=0,j=0;
    Z f[2];
};
struct Counts {
    Word tested=0,retained=0,zeros=0;
    void show(int h,int e) const {
        std::cout<<h<<" "<<e<<" "<<tested<<" "<<retained<<" "<<zeros<<std::endl;
    }
};
// Update the old vector to old+a*cur, before interchanging vectors.
// R stores B_e*q modulo W and f stores q times each scaled radical.
void step(Vector& old,const Vector& cur,L a,L D,Anchor z[2]) {
    old.p+=a*cur.p; old.q+=a*cur.q; old.g+=a*cur.g;
    for(int j=0;j<2;++j) {
        old.f[j]+=a*cur.f[j];
        reduce(old.f[j],bits+mod);
    }
    for(int e=0;e<2;++e) {
        old.R[e]+=a*cur.R[e];
        const L carry=scaled(old.R[e],bits);
        assert(std::abs(carry)<(L(1)<<32));
        reduce(old.R[e],bits);
        z[e].i+=Word(D*carry)*residue(cur.q);
        z[e].j+=Word(D*carry)*residue(cur.p);
        for(int j=0;j<2;++j) {
            z[e].f[j]+=D*carry*cur.f[j];
            reduce(z[e].f[j],bits+mod);
        }
    }
}
// Twice a rounded radical, modulo 2^48. The offset includes +1/2.
Word cutoff(U x,int e) {
    U frac=x&(one-1);
    assert(frac>margin && frac<one-margin);
    return 2*Word(x>>prec)+e;
}
Word phi(Word t,Word w) { return w*(3*t-w*w+1); }
Word score(Word i,Word j,int e,U r,U s,const U shifts[3]) {
    const Word x=2*i+e, n=2*(i*i+e*i+j)+e;
    const Word y=cutoff(r+shifts[0],e);
    const Word z=cutoff(s+shifts[1],e), w=cutoff(s+shifts[2],e);
    const Word base=12*n*n+(6*x-6*x*x+24)*n+2*x*x*x-6*x*x-8*x-36*e;
    return (base+phi(4*n-8+(x-1)*(x-1),z)
                +phi(4*n-8+(x+1)*(x+1),w)-4*phi(4*n-3-e,y))&mask;
}
#ifdef VERIFY
Z testA,testB[2];
Word directcut(const Z& a,int e) {
    return residue(e+2*((sqrt(a)+1-e)/2))&mask;
}
void verify(int h,int e,const Vector& old,const Vector& cur,L D,
            L u,L v,I ix,I er,Word i0,Word j0,U r,U s,const U sh[3],Word val) {
    const Z B=testB[e];
    Z c=divfloor(B*old.q,W)+u,d=-divfloor(B*cur.q,W)+v;
    Z i=D*(c*cur.q+d*old.q), j=D*(c*cur.p+d*old.p);
    assert(residue(i)==i0 && residue(j)==j0);
    Z E=testA*i+B-W*j;
    assert(std::abs(L(ix/S)-scaled(i,h-b))<=S/4096);
    assert(std::abs(L(er/S)-scaled(E,bits-h-b))<=S/4096);
    Z x=2*i+e,n=2*(i*i+e*i+j)+e;
    Z t=4*n-3-e,a=4*n-8+(x-1)*(x-1),b0=4*n-8+(x+1)*(x+1);
    Word Y=directcut(t,e), Z0=directcut(a,e), Z1=directcut(b0,e);
    assert((cutoff(r+sh[0],e)&mask)==Y && (cutoff(s+sh[1],e)&mask)==Z0
           && (cutoff(s+sh[2],e)&mask)==Z1);
    Z base=12*n*n+(6*x-6*x*x+24)*n+2*x*x*x-6*x*x-8*x-36*e;
    assert(((residue(base)+phi(residue(a),Z0)+phi(residue(b0),Z1)
             -4*phi(residue(t),Y))&mask)==val);
}
#endif
void block(int h,int e,const Vector& old,const Vector& cur,L D,
           const Anchor& z,const U shifts[3],Counts& cnt) {
    L q=scaled(cur.q,h-b), Q=scaled(old.q,h-b);
    L g=scaled(cur.g,bits-h-b), G=scaled(old.g,bits-h-b);
    assert(q>=(S>>22) && q<=S && 0<=Q && Q<=q);
    assert(-S<=g && g<=S && -(S<<22)<=G && G<=(S<<22));
    L A=scaled(old.R[e],bits-b), B=scaled(cur.R[e],bits-b);
    assert(0<=A && A<S && 0<=B && B<S);
    L bound=2*((S+q-1)/q)+13;
    assert(bound<(L(1)<<24));
    Word q0=residue(cur.q),Q0=residue(old.q),p0=residue(cur.p),P0=residue(old.p);
    U r0=phase(z.f[0]),s0=phase(z.f[1]);
    U r=phase(cur.f[0]),R=phase(old.f[0]),s=phase(cur.f[1]),S1=phase(old.f[1]);
    for (L v=-14;v<=13;++v) {
        I y=I(v)*S+B;
        I x=-I(bound)*S-A;
        I ix=D*(q*x+Q*y), er=D*(g*x+G*y);
        I dx=D*I(q)*S, de=D*I(g)*S;
        for (L u=-bound;u<=bound;++u,ix+=dx,er+=de) {
            ++cnt.tested;
            if(ix<T-eps || ix>2*T+eps || er< -eps || er>11*T+eps)continue;
            ++cnt.retained;
            Word i=z.i+Word(D)*(u*q0+v*Q0), j=z.j+Word(D)*(u*p0+v*P0);
            Word val=score(i,j,e,r0+U(D)*(u*r+v*R),s0+U(D)*(u*s+v*S1),shifts);
#ifdef VERIFY
            verify(h,e,old,cur,D,u,v,ix,er,i,j,r0+U(D)*(u*r+v*R),
                   s0+U(D)*(u*s+v*S1),shifts,val);
#endif
            cnt.zeros+=val==0;
        }
    }
}
int main() {
    Z r=sqrt(2*W*W),s=sqrt(3*W*W),t=sqrt(6*W*W);
    Z A=divfloor(-5*W+16*r-12*s,6);
    Z B[2];
    B[0]=divfloor(114*W-4*r-12*s-48*t,18);
    B[1]=B[0]+divfloor(2*A-W,4);
#ifdef VERIFY
    testA=A;testB[0]=B[0];testB[1]=B[1];
    std::cout<<"Direct reconstruction of every retained point enabled."<<std::endl;
#endif
    U shifts[2][3];
    Anchor z[2];
    Vector old,cur;
    L D=1;
    old.q=1;old.p=0;old.g=A; old.f[0]=r;old.f[1]=s;
    cur.q=0;cur.p=1;cur.g=-W;
    for(int e=0;e<2;++e){
        old.R[e]=B[e];reduce(old.R[e],bits);
        z[e].j=residue(divfloor(B[e],W));
        // Offset to the nearest integral cutoff, including the parity shift.
        Z w[3];
        w[0]=divfloor(6*e*(r-W)+38*W-5*r-12*t,12);
        for(int j=1;j<3;++j)
            w[j]=divfloor(9*e*(s-W)-27*W-5*s+16*t+(j==1?-3:3)*s,18);
        for(int j=0;j<3;++j){reduce(w[j],bits+mod);shifts[e][j]=phase(w[j]);}
    }
    Counts count[2];
    std::cout<<"last_h parity tested retained zero_mod_2^48"<<std::endl;
    L a=scaled(divfloor(-old.g,cur.g),0);
    for(int h=FIRST;h<=LAST;++h) {
        Z M=Z(1)<<h;
        while(old.q+a*cur.q<=M) {
            step(old,cur,a,D,z);
            swap(old.q,cur.q);swap(old.p,cur.p);swap(old.g,cur.g);
            for(int j=0;j<2;++j){swap(old.R[j],cur.R[j]);swap(old.f[j],cur.f[j]);}
            D=-D;
            assert(cur.g!=0 && old.q<=cur.q && cur.q>0);
            a=scaled(divfloor(-old.g,cur.g),0);
            assert(a>0 && a<(L(1)<<32));
        }
        for(int e=0;e<2;++e){
            block(h,e,old,cur,D,z[e],shifts[e],count[e]);
            if(h==FIRST || h%50000==0 || h==LAST)count[e].show(h,e);
        }
    }
    assert(!count[0].zeros && !count[1].zeros);
    std::cout<<"Excluded every block from "<<FIRST<<" through "<<LAST<<"."<<std::endl;
}
