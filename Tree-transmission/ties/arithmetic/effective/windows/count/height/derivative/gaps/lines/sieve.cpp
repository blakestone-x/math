// Translated lattices, modular scores and certified lower bounds for absolute scores.
// C++17 with 128-bit integers and the GMP C++ interface. Keep assertions on.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <algorithm>
#include <utility>
#ifndef LEAF
#define LEAF 256
#endif
#include <gmpxx.h>
#ifdef NDEBUG
#error "The proof uses assertions"
#endif
#ifndef LAST
#define LAST 50000000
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
constexpr int b=45, prec=80, mod=48;
constexpr L S=L(1)<<b;
constexpr I T=I(S)*S, eps=T/1024;
constexpr U one=U(1)<<prec, margin=U(1)<<34;
constexpr Word mask=(Word(1)<<mod)-1;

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
U phase(const Z& a,int bits) {
    Z t=a>>(bits-prec);
    U out=t.get_ui();
    t>>=64;
    return out+(U(t.get_ui())<<64);
}
Word residue(const Z& a) {
    Word x=a.get_ui();
    return a<0 ? -x : x;
}
struct Counts {
    Word tested=0,retained=0,zeros=0,refined=0;
    L low=L(1)<<28;
    int where=-1;
    void show(int h,int e) const {
        std::cout<<h<<" "<<e<<" "<<tested<<" "<<retained<<" "<<zeros<<" "<<refined<<" "<<low<<" "<<where<<std::endl;
    }
};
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

// Column data at base index h0, scaled by 2^bits.
// q is denominator / 2^h0, g is (denominator*theta - numerator)*2^h0.
// R[e] is a chosen representative for gamma_e*denominator mod 1.
// f[j] holds the two radical phases mod 2^48.
struct Vector {
    Z q,g,R[2],f[2];
    Word i=0,j=0;
};
struct Anchor {
    Word i=0,j=0;
    Z f[2];
};
struct State {
    int bits=0,base=0;
    L D=1;
    Vector v[2];
    Anchor z[2];
};
struct Matrix {
    Z c[2][2]={{1,0},{0,1}};
    L det=1;
    void check(int n) const {
        for(auto& row:c) for(auto& x:row)
            assert(mpz_sizeinbase(x.get_mpz_t(),2)<=unsigned(n+40));
    }
};
Matrix multiply(const Matrix& A,const Matrix& B) {
    Matrix C;
    C.det=A.det*B.det;
    for(int i:{0,1}) for(int j:{0,1})
        C.c[i][j]=A.c[i][0]*B.c[0][j]+A.c[i][1]*B.c[1][j];
    return C;
}
Counts cnt[2];
U shifts[2][3];
#ifdef VERIFY
Z alpha,beta[2];
L exactRatio;
int full;
Word directcut(const Z& a,int e) {
    return residue(e+2*((sqrt(a)+1-e)/2))&mask;
}
#endif
// Compute a child directly from its parent, incorporating the matrix of
// the left half when forming the right half. The chosen carries can change.
State rebase(const State& x,int jump,int n,int depth,const Matrix& M) {
    State y;
    const int bits=y.bits=2*n+256+64*depth;
    const int sh=x.bits-bits;
    assert(sh>=2*jump+64);
    y.base=x.base+jump;
    y.D=x.D*M.det;
    Z u[2][2];
    for(int a:{0,1}) {
        auto& w=y.v[a];
        const auto& l=x.v[0];const auto& r=x.v[1];
        const auto& A=M.c[a][0];const auto& B=M.c[a][1];
        w.i=residue(A)*l.i+residue(B)*r.i;
        w.j=residue(A)*l.j+residue(B)*r.j;
        w.q=(A*l.q+B*r.q)>>(sh+jump);
        w.g=(A*l.g+B*r.g)>>(sh-jump);
        for(int j:{0,1}) {
            w.f[j]=(A*l.f[j]+B*r.f[j])>>sh;
            reduce(w.f[j],bits+mod);
            w.R[j]=(A*l.R[j]+B*r.R[j])>>sh;
            u[a][j]=w.R[j]>>bits;
            reduce(w.R[j],bits);
        }
    }
    for(int e:{0,1}) {
        Z w[2];
        for(int a:{0,1}) {
            w[a]=y.D*(u[0][e]*M.c[1][a]-u[1][e]*M.c[0][a]);
            assert(mpz_sizeinbase(w[a].get_mpz_t(),2)<=unsigned(jump+42));
        }
        auto& z=y.z[e];
        z.i=x.z[e].i+residue(w[0])*x.v[0].i+residue(w[1])*x.v[1].i;
        z.j=x.z[e].j+residue(w[0])*x.v[0].j+residue(w[1])*x.v[1].j;
        for(int j:{0,1}) {
            z.f[j]=(x.z[e].f[j]+w[0]*x.v[0].f[j]+w[1]*x.v[1].f[j])>>sh;
            reduce(z.f[j],bits+mod);
        }
    }
    return y;
}
void advance(State& x,Matrix& M,L a) {
    auto& l=x.v[0]; const auto& r=x.v[1];
    l.i+=Word(a)*r.i;l.j+=Word(a)*r.j;
    l.q+=a*r.q; l.g+=a*r.g;
    for(int j:{0,1}) {
        M.c[0][j]+=a*M.c[1][j];
        swap(M.c[0][j],M.c[1][j]);
        l.f[j]+=a*r.f[j];reduce(l.f[j],x.bits+mod);
    }
    for(int e:{0,1}) {
        l.R[e]+=a*r.R[e];
        L carry=scaled(l.R[e],x.bits);
        assert(-((L)1<<35)<carry && carry<((L)1<<35));
        reduce(l.R[e],x.bits);
        auto& z=x.z[e];
        z.i+=Word(x.D*carry)*r.i; z.j+=Word(x.D*carry)*r.j;
        for(int j:{0,1}) {
            z.f[j]+=x.D*carry*r.f[j];reduce(z.f[j],x.bits+mod);
        }
    }
    std::swap(x.v[0],x.v[1]); x.D=-x.D; M.det=-M.det;
}
#ifdef VERIFY
// Recover the exact small-run lattice pair by replaying its full matrix.
void verify(const Matrix& C,int e,L D,L u,L v,int h,I ix,I er,
            Word i0,Word j0,U r,U s,const U sh[3],Word val) {
    const Z &Q=C.c[0][0],&q=C.c[1][0],&P=C.c[0][1],&p=C.c[1][1];
    assert(C.det==D && Q*p-q*P==D);
    Z a=(beta[e]*Q>>full)+u,b=-(beta[e]*q>>full)+v;
    Z i=D*(a*q+b*Q), j=D*(a*p+b*P);
    assert(residue(i)==i0 && residue(j)==j0);
    Z E=alpha*i+beta[e]-(j<<full);
    assert(std::abs(L(ix/S)-scaled(i,h-45))<=S/1024);
    assert(std::abs(L(er/S)-scaled(E,full-h-45))<=S/1024);
    Z x=2*i+e,n=2*(i*i+e*i+j)+e;
    Z t=4*n-3-e,a0=4*n-8+(x-1)*(x-1),b0=4*n-8+(x+1)*(x+1);
    Word Y=directcut(t,e),Z0=directcut(a0,e),Z1=directcut(b0,e);
    assert((cutoff(r+sh[0],e)&mask)==Y && (cutoff(s+sh[1],e)&mask)==Z0
           && (cutoff(s+sh[2],e)&mask)==Z1);
    Z base=12*n*n+(6*x-6*x*x+24)*n+2*x*x*x-6*x*x-8*x-36*e;
    auto fullPhi=[&](const Z& a)->Z {
        Z k=e+2*((sqrt(a)+1-e)/2); return k*(3*a-k*k+1);
    };
    Z absolute=abs(base+fullPhi(a0)+fullPhi(b0)-4*fullPhi(t));
    Z ratio=(absolute<<46)/x;
    assert(mpz_fits_slong_p(ratio.get_mpz_t()));
    exactRatio=ratio.get_si();
    assert(((residue(base)+phi(residue(a0),Z0)+phi(residue(b0),Z1)
             -4*phi(residue(t),Y))&mask)==val);
}
#endif
// Fixed-point bound for the absolute value of 3D/K at precision 2^-48.
constexpr L scale=L(1)<<48;
L evaluate(L x,L y,int e,U rp,U sp) {
    auto frac=[&](U a){return L((a&(one-1))>>(prec-48));};
    U j=rp+shifts[e][0],m=sp+shifts[e][1],p=sp+shifts[e][2];
    L d=L((p-m+(m&(one-1)))>>prec)&1;
    L A=scale-2*frac(j),B=scale-frac(m)-frac(p);
    constexpr L c[2][2]={{4197565796356076,5391762984954658},
                          {4310697285404860,5504894474003442}};
    L aa=L(I(A)*A/scale),bb=L(I(B)*B/scale);
    return std::abs(c[d][e]+L(I(1194197188598582)*aa/scale)
                    -L(I(731293441083183)*bb/scale)-L(6*I(x)*y/scale));
}
void lower_bound(const State& st,int h,int e,L u,L v,I ix,I er,L bigG,U rp,U sp) {
    const I divisor=T/scale;
    L val=evaluate(L(ix/divisor),L(er/divisor),e,rp,sp);
    L err=2048*(std::abs(u)+std::abs(v)+12+bigG);
    auto& out=cnt[e];
#ifdef VERIFY
    assert(std::abs(exactRatio-val)<=err+1);
#else
    if(val-err >= (L(1)<<28)) return;
#endif
    ++out.refined;
    const auto& l=st.v[0]; const auto& r=st.v[1];
    int shift=h-st.base,B=st.bits;
    Z a=(Z(u)<<B)-l.R[e],b0=(Z(v)<<B)+r.R[e];
    L x=scaled(st.D*(a*r.q+b0*l.q),2*B+shift-48);
    L y=scaled(st.D*(a*r.g+b0*l.g),2*B-shift-48);
    assert(0<x && x<3*scale && -scale<y && y<6*scale);
    val=evaluate(x,y,e,rp,sp);
#ifdef VERIFY
    assert(std::abs(exactRatio-val)<=257);
#endif
    assert(val>256);
    if(val-256<out.low){out.low=val-256;out.where=h;}
}
void block(const State& x,int h,int e
#ifdef VERIFY
           ,const Matrix& C
#endif
           ) {
    const auto& l=x.v[0]; const auto& r=x.v[1];
    const L D=x.D;
    const int shift=h-x.base,bits=x.bits;
    L q=scaled(r.q,bits+shift-b), Q=scaled(l.q,bits+shift-b);
    L g=scaled(r.g,bits-shift-b);
    Z big=l.g>>(bits-shift-b);
    assert(mpz_sizeinbase(big.get_mpz_t(),2)<=75);
    I G=big.get_ui(); bool neg=big<0;
    if(neg)big=-big;
    big>>=64; G+=I(big.get_ui())<<64;
    if(neg)G=-G;
    assert(q>=(S>>30) && q<=S && 0<=Q && Q<=q);
    assert(-S<=g && g<=S && -(I(S)<<30)<=G && G<=(I(S)<<30));
    L A=scaled(l.R[e],bits-b), B=scaled(r.R[e],bits-b);
    assert(0<=A && A<S && 0<=B && B<S);
    const auto& z=x.z[e];
    U r0=phase(z.f[0],bits),s0=phase(z.f[1],bits);
    U R=phase(l.f[0],bits),Ss=phase(l.f[1],bits);
    U R1=phase(r.f[0],bits),S1=phase(r.f[1],bits);
    L start=std::min(-g,-2*g)-B-S/1024,stop=std::max(-g,-2*g)+5*q-B+S/1024;
    // Bound v by inversion. Crop the u-loop using its first coordinate.
    for (L v=start/S-1;v<=stop/S+1;++v) {
        assert(-6<=v && v<=16);
        I y=I(v)*S+B;
        I dc=I(q)*A-I(Q)*y;
        I lo=dc+(D>0 ? T-eps : -2*T-eps), hi=dc+(D>0 ? 2*T+eps : -T+eps);
        I step=I(q)*S;
        L begin=L(lo/step)-1,end=L(hi/step)+1;
        assert(begin>-(L(1)<<32) && end<(L(1)<<32));
        I xx=I(begin)*S-A;
        I ix=D*(q*xx+Q*y), er=D*(g*xx+G*y);
        I dx=D*step, de=D*I(g)*S;
        for(L u=begin;u<=end;++u,ix+=dx,er+=de) {
            ++cnt[e].tested;
            if(ix<T-eps || ix>2*T+eps || er< -eps || er>5*T+eps)continue;
            ++cnt[e].retained;
            Word i=z.i+Word(D)*(u*r.i+v*l.i), j=z.j+Word(D)*(u*r.j+v*l.j);
            U rp=r0+U(D)*(u*R1+v*R),sp=s0+U(D)*(u*S1+v*Ss);
            Word val=score(i,j,e,rp,sp,shifts[e]);
#ifdef VERIFY
            verify(C,e,D,u,v,h,ix,er,i,j,rp,sp,shifts[e],val);
#endif
            cnt[e].zeros+=val==0;
            lower_bound(x,h,e,u,v,ix,er,L((G<0?-G:G)/S),rp,sp);
        }
    }
}
Matrix visit(State& x,int n,int depth
#ifdef VERIFY
             ,const Matrix& prefix
#endif
             ) {
    Matrix M;
    if(n<=LEAF) {
        assert(x.bits>=2*n+256);
        auto quotient=[&]{
            assert(x.v[1].g!=0);
            L a=scaled(divfloor(-x.v[0].g,x.v[1].g),0);
            assert(-1<=a && a<(L(1)<<34));
            return a;
        };
        L a=quotient();
        for(int t=0;t<n;++t) {
            while(x.v[0].q+a*x.v[1].q<=(Z(1)<<(x.bits+t))) {
                advance(x,M,a);
                a=quotient();
                assert(a>=1);
            }
            M.check(n);
            int h=x.base+t;
            if(h<FIRST)continue;
            for(int e:{0,1}) {
                block(x,h,e
#ifdef VERIFY
                     ,multiply(M,prefix)
#endif
                     );
                if(h==FIRST || h%500000==0 || h==LAST)cnt[e].show(h,e);
            }
        }
    } else {
        int k=n/2;
        State l=rebase(x,0,k,depth-1,M);
        Matrix U0=visit(l,k,depth-1
#ifdef VERIFY
                       ,prefix
#endif
                       );
        State r=rebase(x,k,n-k,depth-1,U0);
        Matrix U1=visit(r,n-k,depth-1
#ifdef VERIFY
                       ,multiply(U0,prefix)
#endif
                       );
        M=multiply(U1,U0);
        M.check(n);
    }
    return M;
}
int main() {
    static_assert(LEAF>=2 && LAST<100000000);
    int n=LAST+1,depth=0;
    for(int k=n;k>LEAF;k=(k+1)/2)++depth;
    State x;
    int bits=x.bits=2*n+256+64*depth;
    Z W=Z(1)<<bits;
    Z r=sqrt(2*W*W),s=sqrt(3*W*W),t=sqrt(6*W*W);
    Z A=divfloor(-5*W+16*r-12*s,6);
    Z B[2];
    B[0]=divfloor(114*W-4*r-12*s-48*t,18);
    B[1]=B[0]+divfloor(2*A-W,4);
#ifdef VERIFY
    alpha=A;beta[0]=B[0];beta[1]=B[1];full=bits;
    std::cout<<"Direct reconstruction of every retained point enabled."<<std::endl;
#endif
    x.v[0].i=1; x.v[0].q=W; x.v[0].g=A; x.v[0].f[0]=r; x.v[0].f[1]=s;
    x.v[1].j=1; x.v[1].g=-W;
    for(int e:{0,1}) {
        x.v[0].R[e]=B[e];reduce(x.v[0].R[e],bits);
        x.z[e].j=residue(divfloor(B[e],W));
        Z w[3];
        w[0]=divfloor(6*e*(r-W)+38*W-5*r-12*t,12);
        for(int j=1;j<3;++j)
            w[j]=divfloor(9*e*(s-W)-27*W-5*s+16*t+(j==1?-3:3)*s,18);
        for(int j=0;j<3;++j){reduce(w[j],bits+mod);shifts[e][j]=phase(w[j],bits);}
    }
    std::cout<<"last_h parity tested retained zero_mod_2^48 refined lower_3D_over_K_times_2^48 at_h"<<std::endl;
    visit(x,n,depth
#ifdef VERIFY
          ,Matrix{}
#endif
          );
    assert(!cnt[0].zeros && !cnt[1].zeros);
    std::cout<<"Excluded every block from "<<FIRST<<" through "<<LAST<<"."<<std::endl;
}
