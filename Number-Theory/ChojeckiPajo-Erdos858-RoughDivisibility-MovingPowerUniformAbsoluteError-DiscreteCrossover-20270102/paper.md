# A uniform moving-power crossover for harmonic rough-divisibility antichains

Blake Stone — January 2, 2027.

## Abstract

The fixed-power companion generalizes Chojecki's solution to Erdős Problem 858 and proves sharp stability of its extremal frontiers. We now allow the real roughness exponent \(\gamma\ge1\) to vary arbitrarily with \(N\), deriving one uniform discrete formula for the absolute extremal deficit from the full harmonic sum. It has exponentially small absolute error, including at the original power. In the regime \(\gamma=o(\log N)\) the continuum constant remains valid with an error tending to zero, not merely a relative asymptotic; the Euler–Mascheroni correction cancels exactly. When \(\gamma\) has size \(\log N\) the correct limit instead is a finite discrete profile, with explicit integer cutoff transitions and absolute-deficit stability to one or two frontiers. When \(\gamma\ge\log N/\log2-1\), the optimum consists of all nonroot integers. The original fixed-power solution and its mechanism are explicitly credited.

## 1. Uniform theorem

For integers \(N\ge2\) and real \(\gamma\ge1\), let \(M_\gamma(N)\) be the maximum of \(\sum_{a\in A}1/a\) for sets \(A\subseteq[1,N]\) with no pair \(b=at>a\) and \(P^-(t)>a^\gamma\). Put \(H_N=\sum_{a\le N}1/a\), \(L=\log N\), and define
\[
 \Psi(w)=\log(1/w)+\int_w^{1/2}{\log((1-v)/v)\over v}\,dv
       \quad(0<w<1/2),
\quad \Psi(w)=\log(1/w)\quad(1/2\le w\le1).
\]
Set \(f(w)=\min(1,\Psi(w))\) for \(0<w<1\), \(f(0)=1\), and \(f(w)=0\) for \(w\ge1\). Let \(w_*\in(1/3,1/2)\) be the unique root \(\Psi(w_*)=1\). Thus \(f\) is continuous, nonincreasing, identically one on \([0,w_*]\), and Lipschitz, with a derivative bounded on its nonconstant part. As in the fixed-power companion [S], put
\[
 \alpha_\gamma={w_*\over\gamma+w_*},\qquad
 1-c_\gamma=\int_0^1 f(w){\gamma\over(\gamma+w)^2}\,dw.
\]

**Theorem 1.** There are absolute positive constants \(c,C,N_0\) such that for all \(N\ge N_0\) and simultaneously all real \(\gamma\ge1\) an exact optimal antichain is a numerical cutoff frontier in the power-rough divisibility tree. Furthermore
\[
 H_N-M_\gamma(N)=
 \sum_{1\le a<N}{1\over a}\,
 f\!\left({\gamma\log a\over L-\log a}\right)
 +O\!\left((1+L/\gamma)e^{-c\sqrt L}\right),                 \tag{1}
\]
with absolute implied constant. In particular
\[
 M_\gamma(N)=c_\gamma L+
 O\!\left(e^{-\alpha_\gamma L}+(1+L/\gamma)e^{-c\sqrt L}\right).
                                                                  \tag{2}
\]
At every fixed \(\gamma\ge1\), this gives \(M_\gamma(N)=c_\gamma\log N+O_\gamma(e^{-c'\sqrt{\log N}})\) for a positive \(c'\), substantially stronger error information than the leading constant alone. In the entire range \(\gamma=o(L)\), including bounded powers, the error in (2) tends to zero.

If instead \(\gamma=\gamma_N\) and \(\gamma_N/L\to t\in(0,\infty)\), then
\[
 H_N-M_{\gamma_N}(N)\ \longrightarrow\
 D(t):=\sum_{a=1}^{\infty}{f(t\log a)\over a}.               \tag{3}
\]
This is a finite sum for each t, includes the term \(a=1\) equal to one, and is continuous on \(t>0\). It equals one exactly for \(t\ge1/\log2\). As \(t\downarrow0\),
\[
 D(t)={I\over t}+\gamma_{\mathrm E}
       +O(e^{-w_*/t}),\qquad I=\int_0^1 f(w)\,dw>0.          \tag{4}
\]
If \(\gamma_N\to\infty\), \(\gamma_N=o(L)\), the deficit is asymptotic to \(I L/\gamma_N\). If \(\gamma\ge L/\log2-1\), for \(N\ge4\) the exact value is \(M_\gamma(N)=H_N-1\).

We also locate the integer cutoff transitions and describe all antichains of absolute deficit \(o(1)\) in the regime of (3).

## 2. Uniform exact tree signs

We import the elementary finite structure from [S, §§2–3], generalizing the original \(\gamma=1\) Chojecki and Pajo frontier mechanism. Namely for \(\gamma\ge1\), \(a\prec_\gamma b\) means precisely that \(a\) is a qualifying prefix of the ordered prime factorization of \(b\). The parent \(\pi_\gamma(b)\) is the largest strict qualifying prefix, and the root is 1. For \(a\le N\) write
\[
 w(a)=1/a,\quad C(a)=\sum_{\pi_\gamma(b)=a}1/b,\quad B(a)=aC(a),
 \quad g(a)=C(a)-w(a).
\]
For any downward-closed ideal \(I\) of expanded vertices its frontier has weight
\[
 W(\partial I)=1+\sum_{a\in I}g(a).
\]
Every antichain can be extended to such a frontier, by inclusion-maximality on all root-leaf paths. Thus a sign cutoff for \(g\) gives an exact optimal frontier. These combinatorial facts are valid for every \(N,\gamma\), with no asymptotic hypothesis.

The issue is uniformity of the analytic signs when \(\gamma\) is unbounded. Write \(u_0=1/(1+3\gamma)\), \(J=\lfloor N^{u_0}\rfloor\). The classical prime number theorem with de la Vallée Poussin remainder, by partial summation, gives absolute constants \(c_0,C_0>0\) for which
\[
 \sum_{p\le x}p^{-1}=\log\log x+b_0+
           O(e^{-c_0\sqrt{\log x}})\quad(x\ge2).            \tag{5}
\]
For clarity, the partial-summation remainder follows by inserting
\(\pi(x)=\operatorname{li}(x)+O(xe^{-c_1\sqrt{\log x}})\);
the integral tail after dividing by \(x^2\) is
\(\int_{\log x}^\infty e^{-c_1\sqrt v}\,dv\),
bounded by a constant times \((1+\sqrt{\log x})e^{-c_1\sqrt{\log x}}\), absorbed by reducing the positive constant \(c_0\). Thus uniformly for \(1/4\le v\le h\le1\),
\[
 \sum_{N^v<p\le N^h}{1\over p}
       =\log(h/v)+O(e^{-c\sqrt L})                         \tag{6}
\]
with absolute constants.

If \(a\le J\), all primes \(N^{\gamma u_0}<p\le N^{1-u_0}\) supply children \(ap\) because \(a^\gamma\le N^{\gamma u_0}\), \(N/a\ge N^{1-u_0}\). Since \(\gamma u_0=\gamma/(1+3\gamma)\ge1/4\) and \((1-u_0)/(\gamma u_0)=3\), (6) proves
\[
 B(a)\ge\log3+O(e^{-c\sqrt L})>1
\]
uniformly, even when \(J=1\). In particular the root has positive gain. In contrast, for \(a>J\) the prime–semiprime child characterization in [S, §3] is exact: all children have form \(ap\) or \(apq\) with \(p,q>a^\gamma\), \(p\le q\), and product at most \(N\). Indeed three factors would force \(a^{1+3\gamma}>N\), and an intermediate ancestor \(ap\) of \(apq\) would force \((ap)^{1+\gamma}>a^{(1+\gamma)^2}\ge a^{1+3\gamma}>N\). Conversely every such extension is a child, including squares. Therefore
\[
 B(a)=\sum_{a^\gamma<p\le N/a}p^{-1}
       +\sum_{\substack{a^\gamma<p\le q\\apq\le N}}(pq)^{-1}\quad(a>J).
                                                               \tag{7}
\]
The domains shrink as \(a\) increases. For \(a>N^{1/(1+\gamma)}\) both vanish. This establishes the cutoff sign property absolutely uniformly in \(\gamma\) for all sufficiently large N.

For \(a>J\), set \(u=\log a/L\). All nonempty prime summation domains in (7) start above \(a^\gamma=N^{\gamma u}>N^{\gamma u_0}\ge N^{1/4}\). Their reciprocal masses are bounded by an absolute constant, and the inner semiprime sum is, in the notation \(v=\log p/L\), \(\log((1-u-v)/v)+O(e^{-c\sqrt L})\) uniformly over \(\gamma u<v\le(1-u)/2\). The diagonal of equality \(q=p\) contributes at most \(\sum_{p>N^{1/4}}p^{-2}=O(N^{-1/4})\). The displayed logarithmic function is nonnegative, decreasing and bounded by an absolute constant on its nonempty domain. Bounded-variation integration against (6) hence proves, after rescaling \(v\) by \(1-u\),
\[
 B(a)=\Psi\!\left({\gamma u\over1-u}\right)+O(e^{-c\sqrt L})
              \quad(a>J,\ u<1),                           \tag{8}
\]
where \(\Psi=0\) beyond w=1 by convention. Empty domains are exact zero. At \(a=N\) the child mass is zero and the argument of f can be interpreted as \(+\infty\). All constants in (8) are absolute, including for \(\gamma\) arbitrarily large; a nonempty sum forces every exponent in its calculation into the compact polynomial range covered by (6).

By the exact sign ideal and the sum of all child weights, the deficit is
\[
 H_N-M_\gamma(N)=\sum_{a\le N}\min(w(a),C(a))
               =\sum_{a\le N}{\min(1,B(a))\over a}.         \tag{9}
\]
For \(a\le J\) the summand in (9) is exactly \(1/a\), just as in (1): \(\gamma u/(1-u)\le1/3<w_*\). At the root this ratio is zero. For other vertices use the 1-Lipschitz map \(x\mapsto\min(1,x)\) in (8). Only vertices \(a\le N^{1/(1+\gamma)}\) can contribute among those above \(J\), since otherwise both terms vanish. Their harmonic sum is bounded by \(1+L/(1+\gamma)\). The uniform error in (1) follows immediately from (9).

## 3. Euler correction and continuous powers

Define for real \(x\ge1\)
\[
 F_{N,\gamma}(x)=
 \begin{cases}
 f(\gamma\log x/(L-\log x)),&1\le x<N,\\
 0,&x\ge N.
 \end{cases}
\]
It is continuous and nonincreasing, equal to one on \(1\le x\le R:=e^{\alpha_\gamma L}\), and zero for \(x\ge e^{L/(1+\gamma)}\). Its negative Stieltjes derivative is a probability measure supported on \([R,\infty)\). By summation by parts,
\[
 \sum_{a\ge1}{F_{N,\gamma}(a)\over a}
    =\int_{[1,\infty)} H_{\lfloor x\rfloor}(-dF_{N,\gamma}(x)).
\]
The endpoint \(1\) causes no missing atom: \(F\) is one from \(1\) through \(R>1\), and \(H_{\lfloor x\rfloor}\) counts all integers up to x. One may also obtain the identity directly from
\(F(a)=\int_{[a,\infty)}(-dF)\)
and Tonelli. For real \(x\ge1\),
\(H_{\lfloor x\rfloor}=\log x+\gamma_E+O(1/x)\).
Its remainder on the derivative support is \(O(1/R)\), uniformly in \(\gamma,N\). Another integration by parts, or Tonelli with \(\log x=\int_1^x dy/y\), therefore gives
\[
 \sum_{a\ge1}{F_{N,\gamma}(a)\over a}
 =\int_1^\infty F_{N,\gamma}(x){dx\over x}
       +\gamma_E+O(e^{-\alpha_\gamma L}).                  \tag{10}
\]
Set \(u=\log x/L\), then \(w=\gamma u/(1-u)\). The integral in (10) is exactly \(L\int_0^1 f(w)\gamma/(\gamma+w)^2\,dw=L(1-c_\gamma)\). Subtract (1) from \(H_N=L+\gamma_E+O(1/N)\). Since \(e^{-\alpha_\gamma L}\ge1/N\), this proves (2), with the constant correction cancelling, including when \(\gamma\) is not fixed. If \(\gamma=o(L)\), then \(\alpha_\gamma L=w_*L/(\gamma+w_*)\to\infty\); both errors in (2) tend to zero. If in addition \(\gamma\to\infty\), dominated expansion of \(\gamma/(\gamma+w)^2\) on \([0,1]\) gives
\(1-c_\gamma=I/\gamma+O(1/\gamma^2)\).
Because \(L/\gamma\to\infty\), the \(O(1)\) Euler constant in the absolute deficit is negligible relative to \(I L/\gamma\). This proves the sublinear growing-power assertion of Theorem 1.

## 4. Discrete crossover and integer transition windows

If \(\gamma_N/L\to t>0\), the support of the sum in (1) lies below \(e^{L/(1+\gamma_N)}\), bounded independently of N. For each fixed \(a\ge1\), \(\gamma_N\log a/(L-\log a)\to t\log a\); continuity of \(f\) and the vanishing uniform error prove (3). The same bounded-support argument on a compact t-neighborhood proves continuity of \(D\). It is one for \(t\ge1/\log2\), since then every \(a\ge2\) has \(t\log a\ge1\). Conversely if \(t<1/\log2\) the term for \(a=2\) is positive, so \(D(t)>1\). The finite sum is explicitly evaluable by ordinary one-dimensional quadrature and the cutoff \(a\le e^{1/t}\); there is no hidden limit in this definition.

To obtain (4), repeat the Stieltjes argument (10) with \(F_t(x)=f(t\log x)\). Its negative derivative has mass one supported at \(x\ge e^{w_*/t}\). The integral in (10) becomes \(I/t\), and its remainder is \(O(e^{-w_*/t})\), proving (4) with the same Euler constant. Finally the exact finite extreme case holds whenever \(2^{1+\gamma}\ge N\): if \(b=at>a\) with \(a\ge2\) qualifies, \(t>a^\gamma\) and so \(b>a^{1+\gamma}\ge2^{1+\gamma}\ge N\), impossible. Thus every nonroot vertex is a leaf and the root compares with all. All nonroot integers form an antichain of weight \(H_N-1>1\) for \(N\ge4\), larger than the only antichain containing the root. This proves the exact assertion.

For every fixed integer \(a\ge2\), the ideal membership of \(a\) has a sharp moving-power transition centered at
\[
 \gamma_a(N)=w_*\,{L-\log a\over\log a}.
\]
There are absolute positive constants \(c,C\) such that, for \(N\) large in terms of \(a\), if
\[
 \gamma\le\gamma_a(N)-C{L\over\log a}e^{-c\sqrt L},
\]
then a lies in the canonical expanded ideal; if
\[
 \gamma\ge\gamma_a(N)+C{L\over\log a}e^{-c\sqrt L},
\]
then a is not expanded. Indeed when \(a\le J\) the sign is strictly positive. Otherwise (8) compares \(B(a)\) to \(\Psi(w)\) with \(w=\gamma\log a/(L-\log a)\); \(\Psi'(w_*)<0\) and monotonicity away from \(w_*\) imply a strict sign whenever the distance from \(w_*\) exceeds \(C e^{-c\sqrt L}\). Multiplying by \((L-\log a)/\log a\) proves the displayed windows. Near the root value \(w_*>1/3\), the vertex is automatically in the semiprime layer, so no ambiguity of the lower cutoff is involved. No decision on an integer exactly inside this tiny transition window is asserted.

In particular, if \(t>0\) is fixed and \(t\log a\ne w_*\) for every integer \(a\ge2\), the canonical expanded ideal for \(\gamma_N/L\to t\) is eventually the fixed finite interval \(\{a:t\log a<w_*\}\), including the root. If there is equality at an integer \(a_0\), all other decisions are eventually fixed; at most one vertex is ambiguous, since the logarithm is strictly increasing. This integer transition is the discrete effect absent from a continuum-only approximation.

## 5. Absolute-deficit stability in the discrete regime

Fix \(t>0\) and suppose \(\gamma_N/L\to t\). Let \(A_N\) be an antichain with absolute deficit \(M_{\gamma_N}(N)-W(A_N)=o(1)\). Then \(A_N\) is \(o(1)\) away in harmonic symmetric-difference weight from the frontier expanding exactly the vertices \(a\) with \(t\log a<w_*\), or the frontier expanding those vertices and the possible unique integer \(a_0\ge2\) satisfying \(t\log a_0=w_*\). If there is no equality, the first frontier is the unique limiting choice. The ideal descriptions apply inside each finite \([N]\) and use the actual moving-\(\gamma_N\) parent map.

Here is a direct proof. Complete \(A_N\) to an inclusion-maximal antichain, obtaining an expansion ideal \(I\). The added weight is at most its original absolute deficit, hence \(o(1)\). As in (13)–(14) of [S], relative to the exact optimizer \(I_*\),
\[
 \sum_{a\in I\triangle I_*}|g(a)|=o(1),\qquad
 W(\partial I\triangle\partial I_*)\le
       \sum_{a\in I\triangle I_*}(w(a)+C(a)).
\]
For sufficiently large \(N\) every nonroot vertex with children lies in a single fixed finite interval of integers, since \(a^{1+\gamma_N}<N\) must hold. Outside this interval a vertex has \(C(a)=0\), so the contribution to the second bound equals its contribution to the first. Within the finite interval, every vertex other than the possible tie \(a_0\), including the root, has a gain bounded away from zero in absolute value. For nonroot vertices below the layer use the uniform lower sign in §2; otherwise use (8), and note that if \(t\log a=1/3\) either estimate gives a fixed positive margin. For the root the prime lower bound gives a fixed positive margin. The hypothesized absolute deficit therefore rules out all such changes once N is sufficiently large. The changed leaves have total weight \(o(1)\).

If the possible tie vertex differs from its sign choice in \(I_*\), toggle that one vertex of \(I_*\) to match \(I\). This still gives a numerical initial interval, as all other signs are eventually fixed. The exact canonical frontier may accordingly be replaced by its neighboring cutoff frontier, with weight difference \(|g(a_0)|=o(1)\) by (8). Relative to this choice, only leaves can differ in expansion membership, and their weights sum to \(o(1)\), since those leaves were unchanged by the one-vertex toggle. Applying the same symmetric-difference estimate and including the original \(o(1)\) completion proves the claim. Both neighboring frontiers at a tie are in fact asymptotically optimal in this absolute sense. No stability relative to only one of two tied choices is asserted.

## References and scope

[S] *Exact harmonic antichain frontiers for power-rough divisibility, with sharp stability*, January 2, 2027, companion fixed-power theorem. Immutable repository version 3e1b6f93dbf525363a6495c0e8d5118d6291bcca, Number-Theory/ChojeckiPajo-Erdos858-RoughDivisibilityPowerThresholds-SharpExtremalFrontierAndStability-20270102/paper.md; §§2–3 and §4 supply the finite tree, prime–semiprime child formula, exact ideal divergence and symmetric-difference bound. The present work extends analytic estimates uniformly to moving powers and identifies the continuum/discrete crossover and absolute-deficit rigidity.

[C] Przemek Chojecki, *The asymptotic constant in Erdős problem #858*, April 2026, https://www.ulam.ai/research/erdos858-asymptotic.pdf. Actual Theorem 1.1 and Lemmas 2.1, 3.2, Proposition 3.3 and Proposition 4.2 state the original fixed \(\gamma=1\) constant, parent tree, eventual frontier and sweep method. The accepted original solution and complete third-party Lean formalization are catalogued at https://erdosproblems.ai/wiki/problems/divisors/E0858/claims/2026_04_15_chojecki .

[P] Paul Pajo, *A Frontier Reduction for Erdős Problem #858*, April 2026, and related flow-network note; the original finite divergence and frontier strategy are credited.

The analytic input (5) is classical PNT with its classical error, not a new theorem on primes. The original \(\gamma=1\) leading constant was already solved; only the stronger absolute error, uniform parameter formula and complete crossover/near-optimal finite profile are new claims here. The fixed-power companion includes the distinct sharp stability constant at fixed \(\gamma\) and limiting logarithmic-size density; these are not reasserted as novel in the moving-power proof. Targeted current scope search returned the original fixed-power Chojecki and Pajo statements, not the moving-power deficit formula or absolute error. The live broad WRS/AIRR gate at 09:03 UTC on January 2, 2027, covered rough divisibility and reciprocal-antichain aliases and gave no relevant result. The canonical own-tree screen identified only the pinned fixed-power companion and unrelated material, not this uniform moving-power result. Independent cold reviews by the Director, comb and discovery each passed the full proof, including uniform prime cutoffs and PNT remainder, exact min-deficit sum, harmonic Stieltjes Euler correction, discrete regimes and transition windows, and absolute-deficit rigidity at isolated ties. The actual Chojecki primary theorem was checked separately. This is scoped current-prior screening, not external refereeing.