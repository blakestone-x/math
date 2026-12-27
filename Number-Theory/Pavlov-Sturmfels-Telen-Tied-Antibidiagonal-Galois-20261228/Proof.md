# Pavlov–Sturmfels–Telen tied anti-bidiagonal pencil: exact all-size symmetric Galois group

Independently internally audited mathematical theorem, not a claim of external acceptance. The generic pencil in Remark 4.5 of the final Gibbs manifolds paper (Remark 4.6 of the arXiv version) has full symmetric Galois group in every size. The reach is the actual tied two-parameter pencil, not a specialization of the previously established independent-entry sparse theorem.

## 1. Source and prior

D. Pavlov, B. Sturmfels, S. Telen, Gibbs manifolds, Information Geometry 7 (2024), S691–S717, https://doi.org/10.1007/s41884-023-00111-2; arXiv https://arxiv.org/html/2211.15490, discussion around equations (13)–(14) and Remark 4.6; journal https://pmc.ncbi.nlm.nih.gov/articles/PMC12630195/pdf/, Remark 4.5. The question asserts that the characteristic polynomial of the displayed anti-bidiagonal matrix has Galois group S_n over Q(y_1,y_2). The source conditional theorem gives the ideal and dimensions of the corresponding Gibbs varieties under this hypothesis.

There is important exact algebraic prior on the associated quasi-orthogonal Chebyshev polynomials: K. Dilcher and K. Stolarsky, Resultants and discriminants of Chebyshev and related polynomials, Trans. Amer. Math. Soc. 357 (2005), 965–981, https://doi.org/10.1090/S0002-9947-04-03687-6, Theorem 4. Their discriminant formula for U_n+kU_{n-1} uses exactly the critical-root evaluation appearing in Section 3 below. This reduction and discriminant are not claimed new. A primary author manuscript by K. Tran reproducing that formula explicitly is https://zimmer.fresnostate.edu/~khangt/MuttJeffPolys-4th.pdf, p. 1. See also the quasi-orthogonal discriminant paper https://doi.org/10.2969/jmsj/79877987, and standard Chebyshev derivative identities https://dlmf.nist.gov/18.9.22. General tridiagonal determinant/Chebyshev formulas have long been known; see da Fonseca–Kowalenko, https://doi.org/10.2478/ausm-2022-0004. The proof below uses the precise Chebyshev locus to establish simple distinct branch values, then identifies the actual tied matrix splitting field by a rational inverse and a Cassini identity. David P. Roberts's Chebyshev covers and exceptional number fields uses different covers, notably ratios of powers of completed Chebyshev polynomials (Eq. 1.1), not the consecutive U ratio here. Public primary-source and exact problem/registry searches did not locate a proof of the named Gibbs-manifolds pencil question; this is not a guarantee of priority.

## 2. Exact square reduction

Let n≥2. Write R for the reversal matrix, S for the upper shift S_{i,i+1}=1, and name the main anti-diagonal parameter a and its adjacent lower anti-diagonal parameter b. The displayed journal matrix and the following proof interchange the labels y_1,y_2; equivalently rename them as a,b. This does not change Q(y_1,y_2). The source matrix after this renaming is

Y = R(aI+bS),

whose anti-diagonals i+j=n+1 and n+2 carry a and b, respectively, with 1-based indices. The matrix is symmetric since RS=S^T R. Set t=b/a; then Q(a,b)=Q(a,t), and Y=aM(t), where M=R(I+tS). Treat a,t as algebraically independent. There is no assertion about special numerical t or a.

Since RSR=S^T and S^T S=I-e_1e_1^T,

M² = (1+t²)I + t(S+S^T) - t² e_1e_1^T.

Set μ=1+t²+2tz. Let U_j be the Chebyshev polynomials of the second kind, with U_{-1}=0, U_0=1, U_1=2z and U_j=2zU_{j-1}-U_{j-2}. The standard tridiagonal determinant recurrence gives det(2zI-S-S^T)=U_n(z), and the first diagonal cofactor is U_{n-1}(z). Thus

det(μI-M²)=t^n F_n(z,t),   F_n(z,t)=U_n(z)+tU_{n-1}(z).

For t transcendental all roots are simple: at t=0 the polynomial F_n becomes U_n, with distinct roots cos(jπ/(n+1)), 1≤j≤n. In particular, the squared matrix eigenvalues are generically distinct. They are also nonzero because det M=det R is ±1.

## 3. Full symmetric monodromy of the consecutive Chebyshev ratio

Consider the rational map h(z)=-U_n(z)/U_{n-1}(z) on the complex projective line. The recurrence shows consecutive U polynomials are coprime. Its degree is n. All finite poles, the roots of U_{n-1}, are simple; infinity is also a simple pole since deg U_n=deg U_{n-1}+1. Consequently no point of the fiber over infinity ramifies.

The derivative identities

(1-z²)U_n'=-nzU_n+(n+1)U_{n-1},
(1-z²)U_{n-1}'=(n+1)zU_{n-1}-nU_n

follow by differentiating U_j(cos θ)=sin((j+1)θ)/sin θ and extending polynomially (or by standard identities and the recurrence). Hence

(1-z²) F_z = -n(z+t) F + B(z,t) U_{n-1},
B(z,t)=(2n+1)zt+n+1+nt².                         (1)

This is the same critical-root locus used in the Dilcher–Stolarsky discriminant formula. We exploit it for the following finer ramification fact.

Suppose F=F_z=0 at finite (z,t), with z≠±1. Necessarily t≠0 because U_n has simple roots, and U_{n-1}(z)≠0 by coprimality. Equation (1) implies

z=-(n+1+nt²)/((2n+1)t).                             (2)

In particular each such finite critical value t has at most one critical point above it. Holding t fixed and differentiating (1) again at F=F_z=B=0 yields

(1-z²)F_{zz}=(2n+1)tU_{n-1}(z)≠0.

Since F_t=U_{n-1}(z)≠0 as well, the local analytic solution t=h(z) has h'=0, h''=-F_{zz}/F_t≠0. This is simple ramification, giving a single transposition in the local monodromy.

Check the two excluded points explicitly. U_j(1)=j+1, U_j'(1)=j(j+1)(j+2)/3 (from the recurrence, or sine expansion). If F(1,t)=0 then t=-(n+1)/n, and

F_z(1,t)=n(n+1)(n+2)/3 - (n+1)(n-1)(n+1)/3
         =(n+1)(2n+1)/3≠0.

By U_j(-z)=(-1)^j U_j(z), the point -1 is likewise noncritical. We have now exhausted every point on the source projective line, including poles and infinity.

Delete the finitely many branch values from the target and delete their complete inverse image from the source. Both are connected punctured spheres. The restriction of h is a connected n-sheeted covering, so its monodromy is transitive. The fundamental group of the punctured target is generated by loops around the branch values. Each corresponding permutation is a transposition, because exactly one point of the fiber is ramified and its ramification index is two. A transitive group generated by transpositions is S_n: the graph on sheets with the generating transpositions as edges is connected, and edge transpositions of any connected graph generate the full symmetric group. Thus the geometric Galois group of F_n over C(t) is S_n. This argument also shows all 2n−2 critical values are distinct by Riemann–Hurwitz.

For completeness, those branch values are nonreal: for real t the equation is the characteristic equation of the real symmetric Jacobi matrix S+S^T-t e_1e_1^T at eigenvalue 2z. Every eigenvalue is simple since a first coordinate fixes the entire eigenvector by recurrence, and symmetry implies semisimplicity. This last fact is not needed for the proof.

## 4. Exact splitting-field equivalence, not only a lower bound

Let z be any generic root of F_n and μ=1+t²+2tz. Normalize the unique μ-eigenvector of M² by v_1=1; the recurrence gives

v_j=U_{j-1}(z)+tU_{j-2}(z), 1≤j≤n.

Indeed the first-row equation gives v_2=2z+t, interior equations give v_{j+1}=2zv_j-v_{j-1}, and the last equation is equivalent to F_n=0. Because M commutes with M² and the μ-eigenspace is one-dimensional, Mv=λv for some λ. The first row of M has only its last entry 1, so

λ=v_n=U_{n-1}(z)+tU_{n-2}(z).

The Cassini identity U_{n-1}²-U_nU_{n-2}=1 follows immediately by the recurrence and induction from U_0²-U_1U_{-1}=1. Substitution of t=-U_n/U_{n-1} therefore gives the exact root maps

λ=1/U_{n-1}(z),    z=(λ²-1-t²)/(2t).              (3)

Every generic squared eigenvalue μ corresponds to one eigenvalue λ of M, and the n such λ are distinct since their squares are distinct. Thus (3) is a Galois-equivariant bijection of root sets with rational inverse over Q(t). The splitting fields of F_n and det(λI-M) are exactly equal, over Q(t) and over C(t). In particular there is no uncontrolled sign extraction when passing from M² to M.

By Section 3, the geometric group is S_n. Its inclusion in the arithmetic permutation Galois group over Q(t), which is a subgroup of S_n, forces equality. The arithmetic splitting field is regular over Q, since arithmetic and geometric degrees coincide. Pure transcendental extension by a preserves the group, and scaling the roots by a does not affect the splitting field over Q(a,t). Therefore

Gal(det(xI-Y)/Q(a,b)) = S_n.

For n=1 the characteristic polynomial is x-a and the assertion is trivial.

## 5. Consequences for the source theorem

The hypothesis of the conditional source theorem (journal Theorem 4.4, arXiv Theorem 4.5) is now verified for every intended n≥2. In its own notation, the Gibbs variety GV(L_[n]) has the prime ideal generated by the displayed linear equations (13) and 2×2 minors (14); the dimensions of GP(L_[n]) and GV(L_[n]) are 2n−1 and n+1 respectively. These are consequences of the already proved conditional source theorem, not independent novelty claims.

A direct useful check on the mechanism: a rational linear relation among the eigenvalues of Y must have equal coefficients, since applying any transposition and subtracting gives the coefficient difference times a nonzero eigenvalue difference. The trace is a when n is odd and b when n is even, so even this common-coefficient relation is impossible unless all coefficients vanish. The homogeneous scaling parameter then shows that the exponentiated eigenvalue tuple has no nonzero Laurent-polynomial relation over the base rational parameter field: distinct integral exponent vectors give distinct linear eigenvalue combinations, and their exponentials along a generic scaling line are linearly independent over rational functions (or by elementary exponential Vandermonde for constant coefficients). This is consistent with the source theorem; the source theorem itself supplies the exact ideal/dimension consequence.

Scope: generic symbolic pencil only; no claim that every fixed rational specialization has S_n, nor about arithmetic density of exceptional specializations. No independent-entry specialization is used to infer the tied group.

## 6. Audit checklist

Verify source numbering and exact anti-diagonal orientation; verify U determinant cofactor and derivative identity (1), the two excluded z points, simple poles/infinity, and the distinction of finite branch values; verify connected-cover monodromy gives S_n; verify first row of M and the inverse Cassini field map (3); check pure transcendental and arithmetic/geometric steps; validate prior credit for the critical-root locus and source conditional consequences. Seek exact current prior focusing on consecutive Chebyshev ratio monodromy and the Gibbs-manifold remark, and label any found overlap. Pending two independent reviews.
