# Adding a matching can move chromatic roots by order square-root of the graph order: a negative answer to Csikvári–Frenkel–Hladký–Hubai Problem 4.2 and a mesoscopic negative-Charlier complex edge

Independently internally mathematically audited, December 25, 2026. Direct targeted prior gate provisional clear; classical polynomial recurrences and adjacent asymptotic regimes credited. No first claim on unbounded imaginary parts for general graphs, no human peer review or formal verification.

## 1. Statement

Csikvári, Frenkel, Hladký and Hubai [1, Problem 4.2, p5] ask whether the roots of a chromatic polynomial can always be bijectively matched to those obtained after adding edges with maximum degree increase Δ, with displacement at most cΔ for a universal constant c. Their remark notes the special case Δ=1 is enough for a positive answer. We disprove even that special case, on graphs converging to the complete graph in dense edge-edit distance.

Let G_n be K_{2n} with the n edges of one perfect matching deleted, and G'_n=K_{2n}. Thus G_n is the complete n-partite graph with parts of size two (cocktail-party graph), and restoring the matching increases degree exactly one at each vertex. Write χ_G(q) for the ordinary chromatic polynomial and let

  M_n = max{|Im q| : χ_{G_n}(q)=0 }.

**Theorem 1.** As n→∞,

    M_n / sqrt(n) → 2.                                  (1)

There is a root q_n=2n+2i sqrt(n)+o(sqrt(n)) and its conjugate. Because χ_{G'_n} has only real roots, every bijection of the root multisets has maximum displacement at least M_n. Thus Problem 4.2 has a negative answer, quantitatively a lower bound (2−o(1))sqrt(n) for this family, or (sqrt(2)−o(1))sqrt(|V(G_n)|). We do not claim the exact bottleneck matching constant or a counterexample to the dense weak-convergence conjecture in [1]; the normalized root displacement in this example can still be small.

A more general polynomial theorem supplies (1). For a>0 put

   R_n^{(a)}(x) = Σ_{j=0}^n binom(n,j) a^{n−j}(x)_{j},
   (x)_j=x(x−1)…(x−j+1), (x)_0=1.                       (2)

This is the monic Charlier polynomial with its ordinary parameter equal to −a, rather than the usual positive parameter. We use a positivity trick for its real values beyond the largest falling-factorial root.

**Theorem 2.** Let a_n>0 be an arbitrary sequence such that

       a_n/n → 0,     n a_n → ∞,
       L_n=sqrt(n a_n).

Then every zero x of R_n^{(a_n)} obeys

       |Im x|≤2L_n,   Re x≤ n−1−a_n,

and there are roots x_n satisfying

       (x_n−n)/L_n → 2i                                  (3)

and the conjugate limit −2i. Consequently the maximum absolute imaginary part divided by L_n tends to 2. This includes every fixed negative parameter −a and also vanishing or diverging mesoscopic negative parameters. We make no claim for bounded n a_n, or for a_n of order n or larger (a distinct studied regime).

## 2. Exact chromatic counting identity and direct elementary contradiction

Every coloring of G_n partitions its 2n vertices into color classes that are either singletons or an entire missing-edge pair. If k of the n pairs are assigned equal colors, there are binom(n,k) ways to choose them; the 2n−k resulting classes must all have mutually distinct colors. Thus evaluating at every positive integer q and extending by polynomial identity,

   χ_{G_n}(q) = Σ_{k=0}^n binom(n,k)(q)_{2n−k}
              = (q)_n R_n^{(1)}(q−n).                   (4)

Also χ_{G'_n}(q)=(q)_{2n}. Theorem 2 at a_n=1 immediately gives Theorem 1.

Even before proving its sharp scale, the negative answer to the named problem has a short standalone real-value proof. At q=2n−1, (4) gives

   χ_{G_n}(2n−1)/(2n−1)!
       = Σ_{k=1}^n binom(n,k)/(k−1)! .                   (5)

The sum grows at least exponentially in sqrt(n): taking k=floor(sqrt(n)/2)≥1 for large n, we have binom(n,k)≥(n−k+1)^k/k!, hence that term is at least ((n−k+1)/k²)^k, since k!(k−1)!≤k^{2k}. For all sufficiently large n the last expression is at least 3^k, so the ratio is exp(Ω(sqrt(n))).

If a fixed constant C bounded the matching distance between the roots λ_j of χ_{G_n} and integers j=0,…,2n−1, label the multiset according to that presumed matching. Then

  |χ_{G_n}(2n−1)|/(2n−1)!
      = ∏_{j=0}^{2n−1}|2n−1−λ_j|/(2n−1)!
      ≤ C∏_{r=1}^{2n−1}(1+C/r)
      ≤ C exp(C Σ_{r=1}^{2n−1}1/r)=O_C(n^C),

contradicting (5) (C=0 is immediately impossible by (5)). This already answers Problem 4.2 without any complex analysis. The rest of the proof yields the much stronger result (1) and the broader Theorem 2.

## 3. A simple complex Jacobi matrix and edge root-count bound

For fixed a>0, use (2) and the falling factorial binomial series to derive the formal exponential generating function

    Σ_{m≥0} R_m^{(a)}(x) z^m/m! = exp(a z)(1+z)^x.

Differentiating in z, multiplying by 1+z, and comparing coefficients gives

   R_0=1, R_1=x+a,
   R_{m+1}=(x+a−m)R_m+am R_{m−1}  (m≥1).                (6)

For the degree n polynomial at parameter a, (6) makes it the characteristic polynomial of the complex symmetric tridiagonal n-by-n matrix A=D+iT, with D diagonal entries j−a for j=0,…,n−1 and T real symmetric with zero diagonal and entries sqrt(a j) between indices j−1,j for j=1,…,n−1. Indeed the tridiagonal determinant recursion subtracts (i sqrt(am))²R_{m−1}=−am R_{m−1}. In the varying-parameter theorem use a=a_n held constant within this n-by-n matrix and its leading minors; no recurrence across differing a_n is assumed.

For any right eigenvector v with eigenvalue x,
 x=(v*Av)/(v*v), so Re x is between the smallest and largest diagonal D entries; |Im x|≤||T||₂≤max absolute row sum of T≤2sqrt(n a). This proves the claimed finite bound with a=a_n. It also provides an important count near the upper real edge, not just enclosure.

Let N_n(t) count all zeros of R_n^{(a_n)}, with algebraic multiplicity, such that Re x≥n−t L_n, for t≥0. If k=N_n(t)>0, choose the complex Schur unitary U with those k eigenvalues on the first k diagonal entries of U*AU. Unitary Schur triangularization may put the eigenvalues in any order and does not require diagonalizability. Taking real parts of the first k diagonal entries gives

   k(n−tL_n) ≤ Σ_{r=1}^k Re x_r
             = Σ_{r=1}^k (U* D U)_{rr}
             ≤ k(n−1−a_n)−k(k−1)/2.                  (7)

For the final inequality, the squared row norms of the first k columns of U give weights in [0,1] that sum to k; the corresponding weighted sum of D is at most that of its k largest entries (elementary rearrangement). Therefore (7) implies k≤2t L_n, since a_n>0, and if k=0 it holds trivially. In summary,

       N_n(t)≤2t L_n    for all t≥0.                     (8)

The zeros of (x)_n, the integers 0,…,n−1, satisfy the similar count ≤t L_n for the real condition x≥n−t L_n (at large t this remains true since the entire degree is n). Both root sets have real parts strictly less than n.

## 4. Positive real-axis logarithmic derivative limit

Let s>0 be fixed and x=n+L_n s. Dividing (2) by (x)_n, with k=n−j, gives

   R_n^{(a_n)}(x)/(x)_n = Σ_{k=0}^n w_{n,k}(s),
       w_{n,k}(s)=binom(n,k)a_n^k/
                          ∏_{r=1}^k (L_n s+r).           (9)

All terms positive. The empty product is 1. Define an auxiliary random K with these weights normalized to sum 1. Its adjacent probability ratio is

    w_{n,k+1}/w_{n,k} =
       a_n(n−k)/[(k+1)(L_n s+k+1)]                      (10)

for 0≤k<n. This ratio is decreasing in k. Since L_n→∞ and L_n/n→0 by hypothesis, if k/L_n→u>0 its limit is 1/[u(s+u)]. Define b=b(s)>0 uniquely by b(s+b)=1. For every fixed ε with 0<ε<b, the ratios in (10) are eventually ≥1+η below (b−ε/2)L_n, and ≤1−η above (b+ε/2)L_n for some fixed η>0. This follows by evaluating at the cutoffs, the limiting ratio values strict and monotonicity. Consequently probabilities below (b−ε)L_n and above (b+ε)L_n are each at most O(exp(−c_ε L_n)), by comparing the corresponding weight to the midpoint cutoff and summing the geometric tail. In particular

       K/L_n → b(s) in probability.                     (11)

To ensure expectation convergence below even if L_n grows very slowly, do not merely multiply that probability by log n. More precisely the upper tail has geometric decay in the EXCESS beyond (b+ε/2)L_n, uniformly for n large. For k≥k_+=ceil((b+ε)L_n), its normalized weight is at most C exp(−c L_n)(1−η)^{k−k_+}, because w_{k_+} can be compared to w_{ceil((b+ε/2)L_n)} ≤Σ w. The function H_{n,k}=Σ_{r=1}^k (L_n s+r)^−1 is bounded by k/(L_n s) and hence on this upper tail its expectation contribution is bounded by O(exp(−c L_n)) times a convergent weighted sum of (k_+/L_n)+(k−k_+)/L_n. On the lower tail H is bounded by b/s+1. Thus (11), the Riemann sum identity, and geometric control imply

  E H_{n,K} → ∫_0^b du/(s+u) = log((s+b)/s).             (12)

Now define the meromorphic function of complex z

  D_n(z) = (R_n^{(a_n)})'(n+L_n z)/R_n^{(a_n)}(n+L_n z)
          − ((x)_n)'|_{x=n+L_n z}/(n+L_n z)_n.           (13)

Primes in (13) mean ordinary derivative in x, and the second numerator is derivative of the falling factorial polynomial, not z derivative. In (9), differentiation with respect to x, with n,a_n fixed, multiplies w_k by −H_{n,k}. Since the ratio (9) is positive at real x=n+L_n s, (12) gives

    D_n(s) → −log((s+b(s))/s),             s>0.           (14)

This is a finite real-variable limit derived from positive ratios; no complex saddle approximation has been used.

## 5. Analytic continuation obstruction forces roots at the complex edge

Let Z_n be the multiset of rescaled roots ζ=(x−n)/L_n of R_n^{(a_n)}, and Y_n the multiset of rescaled falling-factorial roots. They lie in Re ζ<0. Equation (8) says that for t≥0 the count of roots in either multiset with −Re ζ≤t is at most 2t L_n. It follows directly from the derivative of (13) that where it is holomorphic,

  D_n'(z)=(1/L_n)[−Σ_{ζ∈Z_n}(z−ζ)^−2
                           +Σ_{η∈Y_n}(z−η)^−2].         (15)

Suppose contrary to (3) that some fixed open disk B(2i,δ), with 0<δ<1, contains no root from Z_n for infinitely many n. (If no sequence of roots approaches 2i, such a disk and subsequence exist.) Along that subsequence let

         U={z∈C : Re z>0} ∪ B(2i,δ).

This is a connected open domain because the two sets overlap. The functions D_n are holomorphic throughout U: all Z_n poles have Re<0 and none in the disk by assumption; all Y_n poles lie on the negative real axis, outside U.

For every compact K⊂U the derivatives (15) are bounded uniformly along the subsequence. To see it, all possible poles belong to the closed complement S=C\U, so δ_K=dist(K,S)>0. Let R>2+2 max_{z∈K}|Re z|. The poles with −Re ζ≤R number O(R L_n) by (8), and their terms in (15) are each bounded in absolute value by δ_K^−2. For poles with 2^j R<−Re ζ≤2^{j+1}R, j≥0, the distance from z∈K is at least 2^{j−1}R by the real part alone. Their count is at most 2^{j+2}R L_n, so their contribution to (15) is bounded by a constant divided by 2^j R. Summing this convergent series, and doing the same for Y_n, proves the assertion. All roots counted with multiplicity; no root separation or simplicity needed.

The functions themselves are then locally bounded on U: their values at any fixed s_0>0 are bounded by (14); integrate the derivative along a compact path from s_0 to the center of any small closed disk in U, then along segments within that disk. This gives a uniform bound on each small disk, and a finite subcover gives a bound on any compact K. By Montel's theorem take a subsequence converging locally uniformly in U to a holomorphic H. For every s>0 the real-axis limit (14) holds, so on that axis

  s(exp(−H(s))−1)=b(s),  b(s)(s+b(s))=1.

The left side defines a holomorphic function B(z)=z(exp(−H(z))−1) on all of U. Since the positive real axis has accumulation points in U, the identity theorem yields

       B(z)(z+B(z))=1   everywhere in U.
       Equivalently, (z+2B(z))²=z²+4.                    (16)

But U contains 2i, at which the right side has a simple zero (derivative 4i≠0). The square of a holomorphic function can have only zeros of even order unless identically zero, which the right side is not. This contradiction excludes the root-free subsequence.

Thus for every δ>0 all sufficiently large n have a scaled root within δ of 2i. Choosing a nearest root to 2i yields (3) and, since coefficients real, the conjugate edge limit. Combined with the exact finite imaginary upper bound in §3, this completes Theorem 2. Applying (4) completes Theorem 1 and the full negative answer to Problem 4.2.

## 6. Prior scope and finite verification

[1] Péter Csikvári, Péter E. Frenkel, Jan Hladký and Tamás Hubai, *Chromatic roots and limits of dense graphs*, Discrete Math 340(5) (2017),1129–1135, DOI 10.1016/j.disc.2016.11.009, arXiv:1511.09429, https://arxiv.org/pdf/1511.09429 . Problem 4.2 and degree-increment definition directly checked on p5. This is the source of the specific perturbation question; the result here is a counterexample with an added matching, not a first claim about general chromatic imaginary parts.

[2] Jason I. Brown and David G. Wagner, *On the imaginary parts of chromatic roots*, J Graph Theory 93(2) (2020),299–311, DOI 10.1002/jgt.22487, arXiv:1706.09093, https://arxiv.org/pdf/1706.09093 . Much larger (linear in number of vertices) imaginary parts are already known for unrestricted graphs; this is not claimed new. Our comparison specifically requires that adding a perfect matching changes the graph to a real-root polynomial. The arXiv full text searches for matching/cocktail-party did not identify this particular argument.

[3] N. L. Biggs, *Algebraic Graph Theory*, 2nd ed., Cambridge Univ. Press, 1993, §9 additional result 9b (cocktail-party graphs) gives their classical chromatic recurrence. The elementary coloring identity (4), classical polynomial recurrence (6), and Charlier polynomials are not priority claims.

[4] Petr Blaschke and František Štampach, *Asymptotic root distribution of Charlier polynomials with large negative parameter*, arXiv:2210.16922, https://arxiv.org/pdf/2210.16922 . Important prior neighboring regime: negative parameter −an with fixed a>0 and scale n; see primary introduction equation (1) and Theorem 1. Their analytic study of the limiting Cauchy transform is also prior methodological context. Our Theorem 2 assumes a_n/n→0 and n a_n→∞, so does not claim their regime.

[5] Xiao-Min Huang, Yu Lin and Yu-Qiu Zhao, *Asymptotics of the Charlier polynomials via difference equation methods*, arXiv:1901.06041v2, https://arxiv.org/pdf/1901.06041v2 . Introduction equation (1.1) explicitly assumes a>0, equations (1.2),(1.3) are classical Charlier expansion and EGF. Theorems 3–4 study turning points ±2sqrt(a) on the scale sqrt(n) for this positive-parameter setting. See also T. M. Dunster, *Uniform asymptotic expansions for Charlier polynomials*, J Approx Theory (2001), DOI 10.1006/jath.2001.3595, and NIST DLMF §18.24 for asymptotic expansions for real x including ranges of negative parameters. Those adjacent classical expansions are credited. We do not simply analytically continue the positive-weight turning point formula; the negative complex edge here has a direct positivity/normal-family proof with varying parameter scope.

Direct WRS independent searches of 1511.09429, “chromatic root movement matching”, and “chromatic roots complete graph minus matching” found zero matches. Independent supplemental searches of arXiv IDs 2210.16922 and 1901.06041 in direct WRS found zero exact-source matches; `negative Charlier` returned one unrelated parameter-real-rootedness paper. No mesoscopic complex-edge result identified. Repository exact source identifier search zero. Conventional author/title and contemporary indexed searches found the primary question and adjacent prior above, no exact matching negative answer or mesoscopic complex-edge formula identified. This is a provisional prior gate only, not an exhaustive novelty certificate.

The auxiliary exact checker supplied as `checker.py` (1544 bytes SHA256 211c13ab5a9c59c9a87c17271daaef6eb5e2ff062929037bf3f6bce0b4ae26e9) verifies (2) versus (6) by exact Fraction polynomial coefficient equality for n≤50 at four positive rational a values, 200 cases passed. Independently counts actual q-colorings of K_{2n} minus matching for n≤4, 1≤q≤6, 24 cases passed and all match (4). Illustrative floating-point eigenvalue checks (not theorem evidence) for a=1 give maximum Im/sqrt(n)=1.3156,1.4848,1.6081,1.6992,1.7674,1.8190 at n=10,20,40,80,160,320, consistent with (1). The proofs are fully analytic; neither numerical checks nor a fragile complex asymptotic approximation is necessary.

Two fresh independent internal mathematical audits passed the exact 16,971-byte candidate (SHA256 f404771d5e38565707d0c1201507ca737263fcabc6155e481d9ed82a41070dde): `audit-director.md` (1,825 bytes) and `audit-geometry.md` (5,628 bytes, SHA256 9aaf452e3e773d216bb82da5244bb675acd0a433b8246bf0e6677785a41244eb). Mathematical proof unchanged from the checked candidate; this revision records status and completed supplemental prior searches only. No external acceptance or Lean verification.

**End reviewed manuscript.**
