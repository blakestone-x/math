# Sharp logarithmic entropy for resonant fractional translation: positive Hankel factorization

Internally audited addendum to Resonant-Orbit-Criterion.md. This improves its (10) to a uniform all-product O(log L) bound and, with its existing random-product number variance lower, matching Θ(log L) expected entropy. All prior and scope limitations inherited. The beta integral and trace-norm inequality are standard; two independent mathematical/source audits passed for this application. Not a local-real-Hamiltonian result or first Fourier shift.

Let L=2m, A={0,...,m−1}, B its other half, and W(τ) be the fractional shift (7) with |τ|≤1/2. General t=k+τ and U(t)=W(τ) T_k, where T_k is the exact integer cyclic shift. Because I ranges over all site sets, shifting I by k preserves the set of possible occupied projectors, and the random fixed-size law is also invariant. Thus it suffices to bound W(τ) for all τ.

Reverse the rows a=m−1−i of W_AB, i=0,...,m−1, and write columns b=m+j, j=0,...,m−1. Then b−a=i+j+1=s. The geometric sum gives

 W_{a,b}(τ) = (1−exp(−2πiτ))/(L(1−exp(−2πi(s+τ)/L)))
            = exp(iπ(s+τ)/L−iπτ) sin(πτ)/(L sin(π(s+τ)/L)).

All s+τ strictly between 0 and L. The complex phase is a constant times a separate row and column phase, and row reversal and diagonal unitary matrices preserve singular values. Define the real Hankel matrix

 K_{ij}=1/[L sin(π(i+j+1+τ)/L)].

Euler's beta integral (substitute y=exp(Lu)) gives for 0<h<L,
 1/[L sin(π h/L)] = (1/π)∫_{−∞}^{∞} e^{hu}/(1+e^{Lu})du.

Hence K_{ij}=(1/π)∫ e^{iu}e^{ju} e^{(1+τ)u}/(1+e^{Lu})du, where i,j in the exponent denote nonnegative integer row and column indices, NOT imaginary units. The integrand is a positive rank-one real matrix at each u, all entries integrable by 0<i+j+1+τ<L. Thus K is positive semidefinite. It follows exactly that

 ||W_AB(τ)||_1=|sinπτ| Tr K
             =|sinπτ|Σ_{i=0}^{m−1}1/[L sin(π(2i+1+τ)/L)].

This formula includes τ=0, when off-diagonal block identically zero. Use sin(πr/L)≥2 min(r,L−r)/L on 0<r<L. For τ∈[−1/2,1/2], 2i+1+τ≥2i+1/2 and L−(2i+1+τ)≥2(m−1−i)+1/2. Thus Tr K≤CΣ_{j=0}^{m−1}1/(j+1)≤C'log(L+1) uniformly. Unitarity gives ||W_BA||_1=||W_AB||_1: W_AB W_AB*=I_A−W_AA W_AA*, while W_BA*W_BA=I_A−W_AA* W_AA, which are isospectral because W_AA square. The singular-value lists coincide (including zeros).

For any diagonal occupancy P_I=P_{I∩A}⊕P_{I∩B}, C=W P_I W*. The cross block is

 C_AB=W_AA P_{I∩A} W_BA*+W_AB P_{I∩B} W_BB*.

All other factors have operator norm≤1 by compression of a unitary and orthogonal projections. The trace-class ideal inequality yields ||C_AB||_1≤||W_BA||_1+||W_AB||_1≤2C'log(L+1). Purity of C gives C_A(1−C_A)=C_AB C_AB*. Thus h(z)≤C_0√(z(1−z)) on [0,1] yields S_I=Tr h(C_A)≤C_0||C_AB||_1. Consequently

 sup_{I⊆Z/LZ,t∈R} S_I(t) ≤C''log(L+1).

The existing companion §3 shows M(H,P)=Θ(log L), and exact random fixed-size variance E_I overline V_I=κM. Since h(z)≥2z(1−z), for N/L bounded away from zero and one,

 E_I overline S_I = Θ(log L).

Thus even the maximally cut-balanced flat eigenbasis with simple bounded-energy spectrum can have only logarithmic quench entropy for every site-product input at every time, and the logarithmic scale is sharp in the random fixed-density time-mean sense. It is not asserted that every individual initial state has lower of this scale; integer times have zero entropy and empty/full occupancy has zero for all times. All assumptions, novelty limits and direct source links are inherited from the parent companion.