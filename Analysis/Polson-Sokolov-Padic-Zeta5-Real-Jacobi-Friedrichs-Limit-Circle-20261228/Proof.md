# The real Jacobi operator of the 2-adic ζ₂(5) recurrence: exact Friedrichs positivity and limit-circle classification

Status: internally independently audited mathematical result for the numerical spectral remark in Polson–Sokolov Chapter30, not a new p-adic irrationality theorem or a claim that the real inverse moment equals a p-adic number. Main result: the actual infinite Jacobi matrix selects a strictly positive compact-resolvent Friedrichs realization under finite-section approximation, but the minimal operator is not essentially selfadjoint. In fact a selfadjoint realization with any prescribed negative eigenvalue is possible. Thus the canonical extension matters.

## 1. Exact source and prior

Polson–Sokolov, *On Langlands Conjectures: Probabilistic Methods*, edition1, v1.4.0, Chapter30 remark "the 2 adic recurrence", https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex lines984–995. The authors record the recurrence from Lai–Sprang–Zudilin and the real Jacobi candidate with diagonal b_n and offdiagonal a_n below; it is not diagonally dominant, and they say it is numerically positive definite (least finite-section eigenvalue approximately 78.06). They explicitly attach no p-adic meaning to the numerical real inverse moment ≈0.012746. They do not specify a selfadjoint boundary condition at infinity in that remark.

The recurrence itself is prior: Lai–Sprang–Zudilin, *A note on the irrationality of ζ₂(5)*, arXiv2505.05005, equation(1.1) and Lemma4.2, https://arxiv.org/pdf/2505.05005, published IMRN2026 issue16 rnag180, https://doi.org/10.1093/imrn/rnag180. Their recurrence is

(n+1)^5 ρ_{n+1}−32(2n+1)(8n⁴+16n³+20n²+12n+3)ρ_n+2^16 n⁵ ρ_{n−1}=0.

The underlying p-adic irrationality result was first achieved independently by Calegari–Dimitrov–Tang and is credited by Lai–Sprang–Zudilin. None of that arithmetic is new here.

For the real Jacobi coefficients define

a_n=256 n⁵, n≥0,
b_n=32(2n+1)(8n⁴+16n³+20n²+12n+3)
=512n⁵+1280n⁴+1792n³+1408n²+576n+96.

We use the unitarily equivalent negative-offdiagonal gauge, denoting its difference expression by

(Tu)_n = −a_n u_{n−1}+ b_n u_n −a_{n+1}u_{n+1}, n≥0,

where the n=0 absent term is zero. Multiplication of u_n by (−1)^n gives the source's positive-offdiagonal Jacobi matrix and fixes e_0.

## 2. An exact positive supersolution, not diagonal dominance

For h_n=(n+1)^−2>0 one computes

(Th)_n/h_n
= b_n −256 n³(n+1)² −256 (n+1)^7/(n+2)²
= [128+896n+2656n²+3392n³+1664n⁴+256n⁵]/(n+2)²
=: V_n.

The n=0 formula correctly omits the lower neighbor and gives V_0=32. The identity is direct multiplication by (n+2)² and polynomial expansion; all displayed coefficients in its numerator are positive. In particular V_n≥32 (subtract 32(n+2)² from numerator, leaving nonnegative coefficients), and V_n≈(n+1)^3 as n→∞. This supersolution provides the quantitative replacement for failed ordinary row dominance.

For each finitely supported complex u, expand the following exact ground-state identity:

⟨u,Tu⟩=Σ_{n≥0} a_{n+1}h_n h_{n+1}|u_{n+1}/h_{n+1}−u_n/h_n|²+Σ_{n≥0} V_n |u_n|².

Indeed, each term joining n,n+1 has cross contribution −2 a_{n+1} Re(ū_n u_{n+1}); the diagonal contributions from adjacent squares equal (a_n h_{n−1}+a_{n+1}h_{n+1})/h_n, completed to b_n by V_n. This algebra is valid on arbitrary complex vectors of finite support.

Thus the symmetric densely defined minimal operator is bounded below by 32I, and its quadratic form has a Friedrichs closure q_F, with the same lower bound. The weighted lower bound q_F(u)≥Σ V_n|u_n|² holds on the closed form domain by approximation and Fatou's lemma. The embedding of that domain, endowed with the form norm, into ℓ² is compact because V_n→∞ (uniform tail control and finite coordinate compactness). Therefore its selfadjoint Friedrichs realization T_F has compact resolvent and satisfies T_F≥32I. In fact T_F^−1 is trace class: form monotonicity gives T_F^−1≤diag(V_n^-1), whose trace is finite since V_n≈n³. No claim about the exact least eigenvalue 78.06 is needed to establish positivity.

The finitely supported spaces are a form core by the very definition of Friedrichs closure. Let T^{(N)} be the principal (N+1)-matrix through n=N. Its quadratic form is the restriction to that subspace and exactly the finite matrix used by the source under the sign gauge. By the minmax principle and core approximation, each finite-section eigenvalue of fixed index decreases to the corresponding eigenvalue of T_F. To see the upper bound carefully, approximate an orthonormal finite-dimensional span of the first k+1 eigenvectors in form norm by finite-support vectors; their Gram and form matrices converge, so the maximal Rayleigh quotient converges. The reverse bound follows from inclusion. The origin inverse moment likewise converges monotonically by the variational supremum

⟨e_0,T_F^−1e_0⟩=sup_u (2Re u_0−q_F(u)).

Finite-section positivity and convergence are therefore rigorous and canonical, not assumptions from numerical diagonalization.

## 3. The minimal operator actually has a boundary ambiguity

Fix arbitrary complex z. Consider any formal solution of (T−z)u=0 for all sufficiently large n, with arbitrary two starting values. The recurrence implies

a_{n+1}(u_{n+1}−u_n)=a_n(u_n−u_{n−1}) + (b_n−a_n−a_{n+1}−z)u_n.
b_n−a_n−a_{n+1}=−768n³−1152n²−704n−160.

Put D_n=n(u_n−u_{n−1}) and v_n=(u_n,D_n)^T for n≥1. Since a_n/a_{n+1}=(n/(n+1))^5=1−5/n+O(n^-2), and (b_n−a_n−a_{n+1}−z)/a_{n+1}=−3/n²+O_z(n^-3), the preceding recurrence gives the exact asymptotic transfer

v_{n+1}=[I+M/n+O_z(n^-2)]v_n,
M=[ [0,1], [−3,−4] ].

For example, u_{n+1}=(1+q_n)u_n+(r_n/n)D_n and D_{n+1}=(n+1)q_n u_n+((n+1)/n)r_nD_n with q_n,r_n the displayed ratios. This proves each matrix entry's remainder estimate, with no uniformity in unbounded z needed.

The fixed 2×2 real matrix M has distinct eigenvalues −1 and −3. In a fixed eigenbasis the transfer is diag(1−1/n,1−3/n)+O_z(n^-2), whose Euclidean operator norm for n large is at most 1−1/n+C_z/n². Multiplying this bound from any sufficiently large starting n gives O_z(1/n) because Σ n^-2 converges and Σ 1/n grows logarithmically. In particular every formal tail solution has |u_n|=O_z(1/n), and is square summable. This elementary argument yields the full Weyl limit-circle classification without invoking a delicate critical Jacobi asymptotic theorem.

For completeness, let T_min be the closure of the finite-support symmetric difference operator, and T_max=T_min*. The maximal domain comprises ℓ² sequences with their formal expression T u∈ℓ²: this follows by testing the adjoint equation against coordinate unit vectors, and conversely finite-support summation by parts. For nonreal z, the origin equation b_0 u_0−a_1u_1=z u_0 and recurrence uniquely determine the formal solution from u_0. It is nonzero for u_0≠0 and square summable by the preceding estimate. Since Tu=z u∈ℓ², it belongs to Dom T_max. Thus dim ker(T_max−z)=1 for z=i and z=−i; the deficiency indices are (1,1). This is precisely the limit-circle alternative and proves lack of essential selfadjointness. Standard Jacobi extension theory and the von Neumann deficiency theorem are prior (e.g. Teschl, *Jacobi Operators and Completely Integrable Nonlinear Lattices*, AMS 2000, https://www.mat.univie.ac.at/~gerald/ftp/book-jac/jacop.pdf); the transfer estimate is proved here for the actual coefficients.

## 4. Not every selfadjoint extension is positive

The Friedrichs extension was rigorously positive above. The ambiguity is real: fix any real z<0. The unique nonzero origin-normalized formal real solution u^(z) lies in ℓ² by Section3, and in Dom T_max with T_max u^(z)=z u^(z). It cannot lie in Dom T_min because T_min≥32I.

On Dom T_max the skew-Hermitian boundary pairing B(u,v)=⟨T_max u,v⟩−⟨u,T_max v⟩ vanishes when either vector lies in Dom T_min, since T_max is its adjoint. The quotient Dom T_max/Dom T_min has complex dimension two by deficiency indices (1,1); the induced pairing is nondegenerate (if it vanishes against every vector then u belongs to Dom T_max*=Dom T_min). The one-dimensional span of the nonzero class of u^(z) is isotropic because z real implies B(u^(z),u^(z))=0. It is therefore maximal isotropic. Consequently the restriction of T_max to Dom T_min+Cu^(z) is selfadjoint: its adjoint domain is exactly the B-orthogonal complement, equal to that same domain. This extension contains u^(z) as an eigenvector with negative eigenvalue z.

This argument does not assert every other extension has a negative eigenvalue, and says nothing about the spectrum of arbitrary extensions beyond this explicit existence. It establishes why the source's finite-section positivity must be understood in the Friedrichs sense, not as an extension-independent assertion.

## 5. The canonical probability Thorin measure

The source's positive gauge is U T_F U with Uu_n=(−1)^n u_n. Denote its spectral probability measure at e_0 by μ_{2,5}. Compact resolvent, positivity and the recurrence at the origin give

μ_{2,5}=Σ_k w_k δ_{λ_k}, λ_k≥32, λ_k→∞, w_k>0, Σ_k w_k=1.

Every eigenspace is simple and every eigenvector has nonzero zeroth coordinate, because zero zeroth coordinate forces all entries zero by recurrence. The first moment is b_0=96 as e_0 belongs to the minimal operator domain, so logarithmic integrability is automatic. The inverse moment equals the real continued-fraction limit from the author remark, characterized without ambiguity by the Friedrichs extension. It lies in (0,1/32], and the finite positive inverse approximation converges monotonically. A GGC of independent gamma variables weighted by 1/λ_k is therefore well defined. No equality to the p-adic ζ₂(5), no p-adic positivity interpretation, and no number-theoretic identification of the real inverse moment.

Preliminary exact-title/author and Jacobi/limit-circle queries returned the arithmetic source and its coefficient definitions but no matching real extension classification; priority remains provisional. The supersolution identity and elementary transfer analysis are the contribution. The source's numerical finite-matrix positivity is confirmed, and the previously unaddressed choice of infinite selfadjoint realization is made precise. This is a source numerical-remark theorem, not a separately named conjecture count.
