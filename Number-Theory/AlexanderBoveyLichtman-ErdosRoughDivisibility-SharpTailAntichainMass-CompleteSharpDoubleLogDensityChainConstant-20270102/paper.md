# Sharp tail weight and sharp chain growth for power-rough divisibility

Blake Stone — January 2, 2027.

## Abstract

Erdős Problem 858 asks about antichains for the relation in which the quotient's least prime factor is larger than the smaller integer. Chojecki solved its finite harmonic extremum. Alexander's 1967 work established qualitative chains of arbitrarily prescribed successive roughness in sets of positive upper logarithmic density. Lichtman's L-primitive framework establishes a different tail-weight saturation and a quantitative chain result, with a sharpness question for that different relation. We determine the exact tail Erdős-sum constant and the exact optimal chain-growth coefficient for the **power-rough** relation \(P^-(b/a)>a^\gamma\), every fixed real \(\gamma\ge1\), including the original threshold. The proof constructs a probability-one infinite branch of the rough-divisibility tree using independent prime valuations. Its cylinder probabilities give exact mass conservation, including conditional local descendant tails. A branch averaging argument gives the chain lower bound for upper doubly logarithmic density; Bovey's established prime-prefix normal order and a deterministic thinning construction show sharpness for every prescribed density in \((0,1]\). We do not claim an improvement of the unrestricted ordinary divisibility chain theorem or a solution of Lichtman's distinct L-chain sharpness problem.

## 1. Statements and exact scope

Let \(\gamma\ge1\) be a real number, and write \(a\prec_\gamma b\) for positive integers \(a<b\) if \(a\mid b\) and
\[
 P^-(b/a)>a^\gamma.
\]
Let \(\preceq_\gamma\) include equality. For \(a\ge1\), define the arithmetic cylinder of descendants
\[
 {\cal C}_\gamma(a)=\{n:a\preceq_\gamma n\}.
\]
Let \(\gamma_{\mathrm E}\) denote Euler's constant, not the roughness power. Put
\[
 w_\gamma(a)=\frac1a\prod_{p\le a^\gamma}(1-1/p),
 \qquad c_\gamma^{\rm chain}=e^{-\gamma_{\mathrm E}}/\gamma.
\]
For \(x>1\), let \({\cal F}_\gamma(x)\) denote the infinite numerical frontier: integers \(a\ge x\) with no strict \(\gamma\)-rough ancestor \(b\ge x\). The root 1 is never in this frontier.

**Theorem 1 (exact mass saturation and tail weight).** For every \(\gamma\ge1,\ x>1\),
\[
 \sum_{a\in{\cal F}_\gamma(x)}w_\gamma(a)=1.                \tag{1}
\]
For every \(b\ge1\) and \(x>b\), the part of the frontier inside \({\cal C}_\gamma(b)\) has exact weight \(w_\gamma(b)\). Moreover, uniformly for all real \(\gamma\ge1\) as \(x\to\infty\),
\[
 \sup_{\substack{A\subset[x,\infty)\cap\mathbb N\\
                  A\text{ a }\gamma\text{-rough antichain}}}
          \sum_{a\in A}\frac1{a\log a}
   =\gamma e^{\gamma_{\mathrm E}}
          (1+O(e^{-c\sqrt{\log x}})).                       \tag{2}
\]
The same formula with a further restriction \(A\subset{\cal C}_\gamma(b)\) has right-hand side multiplied by \(w_\gamma(b)\), uniformly in \(1\le b<x\). The supremum in these statements is unchanged if restricted to finite antichains. The lower estimates follow from the actual infinite frontier (or its finite initial segments), not from a heuristic about a countably infinite union of arithmetic sets. The constant in (2) at \(\gamma=1\) is also an immediate consequence of Lichtman's L-primitive tail theorem and the rough cylinder upper bound; that leading value is credited, and no first claim for it is made.

For a set \(A\subset\mathbb N\), define its upper doubly logarithmic density
\[
 \overline\Delta(A)=\limsup_{x\to\infty}
 \frac1{\log\log x}\sum_{\substack{a\in A\\2\le a\le x}}
       \frac1{a\log a}.
\]
A \(\gamma\)-rough chain is an increasing sequence \(D\) whose consecutive terms satisfy \(\prec_\gamma\).

**Theorem 2 (optimal density-to-chain constant).** For every fixed \(\gamma\ge1\) and every \(A\subset\mathbb N\) with \(\overline\Delta(A)>0\), there is an infinite \(\gamma\)-rough chain \(D\subset A\) satisfying
\[
 \limsup_{x\to\infty}
  \frac{|D\cap[2,x]|}{\log\log x}
 \ge c_\gamma^{\rm chain}\overline\Delta(A).               \tag{3}
\]
The coefficient is best possible at **every** prescribed density \(0<\Delta\le1\): there exists a deterministic set \(A_{\gamma,\Delta}\) of doubly logarithmic density exactly \(\Delta\) such that every \(\gamma\)-rough chain \(D\subset A_{\gamma,\Delta}\), finite or infinite, satisfies the matching upper bound
\[
 \limsup_{x\to\infty}
 \frac{|D\cap[2,x]|}{\log\log x}
 \le c_\gamma^{\rm chain}\Delta.                           \tag{4}
\]
For \(\Delta=1\) the set can have natural density one. Thus the sharp threshold is precisely \(e^{-\gamma_{\mathrm E}}/\gamma\) in this power-rough relation. This is not the ordinary divisibility threshold of Erdős–Sárközy–Szemerédi, nor the L-divisibility threshold of Lichtman, whose comparison condition is \(P^-(b/a)\ge P^+(a)\) and is strictly weaker than ours.

## 2. Prefix tree and exact cylinder mass

For a finite integer \(n\) write its ordered prime factors with multiplicity, \(n=p_1\cdots p_r\), \(p_1\le\cdots\le p_r\). A proper \(\gamma\)-rough ancestor \(a\) of \(n\) has every prime factor at most \(a\le a^\gamma\), whereas all prime factors of the quotient are strictly larger than \(a^\gamma\). Thus it is precisely a proper prefix product with the next prime exceeding its \(\gamma\)-th power. Conversely all such prefixes qualify. If one qualifying prefix is contained in a larger one, it qualifies for the larger prefix itself. The largest proper ancestor is the unique parent, and the relation is exactly ancestry in a rooted tree. This is the original Chojecki prefix-tree mechanism [C], extended to all powers \(\gamma\ge1\) in [S].

Arithmetic cylinders therefore are disjoint for incomparable vertices, and \({\cal C}_\gamma(a)\subset{\cal C}_\gamma(b)\) exactly when \(b\preceq_\gamma a\). Indeed, any common descendant has both as prefixes, hence they are comparable; the nesting then follows by transitivity.

The set \({\cal C}_\gamma(a)\) consists precisely of \(a\) times numbers with no prime factor at most \(a^\gamma\), including the multiplier 1. Finite inclusion-exclusion, or residues modulo the product of primes at most \(a^\gamma\), gives natural density \(w_\gamma(a)\). The same number has an exact interpretation on a probability space, which we shall use rather than assuming countable additivity for natural density.

Take independent nonnegative integer random variables \(V_p\), indexed by all primes, with
\[
 \mathbb P(V_p=j)=(1-1/p)p^{-j}\qquad(j\ge0).
\]
Their joint probability space exists by the countable product construction. Define
\[
 E_a=\{V_p=v_p(a)\ \text{for every prime } p\le a^\gamma\}.
\]
Because all prime factors of \(a\) are included in this finite cylinder and all remaining \(v_p(a)\) there vanish, \(\mathbb P(E_a)=w_\gamma(a)\) exactly. Here \(E_1\) is the whole probability space.

If \(a<b\) and \(E_a\cap E_b\ne\varnothing\), the stipulated valuations up to \(a^\gamma\) in \(b\) match those of \(a\), because \(a^\gamma<b^\gamma\). Thus \(b=a t\) with \(P^-(t)>a^\gamma\), giving \(a\prec_\gamma b\). Conversely in this case \(E_b\subset E_a\). It follows that for every finite or infinite antichain \(A\),
\[
 \sum_{a\in A}w_\gamma(a)=\mathbb P\left(\bigcup_{a\in A}E_a\right)
 \le1.                                                     \tag{5}
\]
The same inequality is bounded by \(w_\gamma(b)\) for antichains inside descendants of \(b\).

## 3. An infinite branch almost surely, and exact saturation

We prove that almost surely the vertices for which \(E_a\) holds form an unbounded chain. Comparability has already been proved. It remains to establish infinitely many qualifying prefixes; this is a nontrivial exhaustion step, since natural densities of arbitrary disjoint countable unions need not add.

For real \(T\ge1\) put
\[
 S(T)=\sum_{p\le e^T}V_p\log p.
\]
The expectation of each \(V_p\) is \(1/(p-1)\). The classical estimate \(\sum_{p\le y}\log p/(p-1)\ll\log y\) (from Chebyshev or PNT and partial summation) gives an absolute \(C_0\ge1\) such that \(\mathbb E S(T)\le C_0 T\). Fix the power \(\gamma\) and choose an integer \(B>\gamma(1+2C_0)\), also \(B>1\).

Choose deterministic increasing real numbers \(T_i\), \(i\ge1\), sufficiently large that, putting \(R_i=2BT_i\), \(R_0=1\), one has \(T_i\ge i^2 R_{i-1}\) for \(i\ge2\). For example take a sufficiently large \(T_1\) and then \(T_i=(i+1)^2R_{i-1}\). Markov's inequality gives
\[
 \mathbb P(S(R_{i-1})>T_i)\le C_0R_{i-1}/T_i
       \ll i^{-2}.
\]
Hence by the first Borel–Cantelli lemma, the earlier-prime contribution \(S(R_{i-1})\le T_i\) for all sufficiently large i, almost surely. No independence is required for this conclusion.

Consider the following three events for the i-th disjoint window of primes \(e^{R_{i-1}}<p\le e^{R_i}\):
\[
 \begin{array}{ll}
 {\rm (i)}&\displaystyle
  \sum_{e^{R_{i-1}}<p\le e^{T_i}} V_p\log p\le2C_0T_i,\\
 {\rm (ii)}& V_p=0\quad(e^{T_i}<p\le e^{BT_i}),\\
 {\rm (iii)}& V_p\ge1\quad\text{for at least one }p\in(e^{BT_i},e^{2BT_i}].
 \end{array}
\]
The first has probability at least \(1/2\) by Markov; the second has probability tending to \(1/B>0\) by Mertens' product theorem, since it equals the ratio of the products over primes up to \(e^{BT_i}\) and \(e^{T_i}\). The third has probability tending to \(1/2\) by the same formula. They involve disjoint prime coordinate sets, so their joint probability is bounded below by a positive constant depending only on \(B\) for all sufficiently large i. The joint events for distinct windows are independent. Thus by the second Borel–Cantelli lemma they occur for infinitely many i almost surely.

On such a window, for all large i the total logarithmic product up through \(e^{T_i}\) is at most \((1+2C_0)T_i\). Let
\(a_i=\prod_{p\le e^{T_i}}p^{V_p}\)
and let \(p_i\) be the first prime after \(e^{T_i}\) with \(V_{p_i}>0\), which exists by event (iii). Then
\[
 \log p_i>BT_i>\gamma\log a_i.
\]
All primes of \(a_i\) are at most \(a_i\le a_i^\gamma\) (unless \(a_i=1\), in which case the same empty-support statement holds), and the first selected prime not dividing that finite prefix is \(p_i>a_i^\gamma\). Consequently \(E_{a_i}\) holds. The infinitely many good windows each contain a selected prime by (iii), and their prime intervals are disjoint and go to infinity. Hence \(S(T_i)\to\infty\) along the good windows, because the primes from all earlier good windows are included by their end. The qualifying integers \(a_i\) are therefore unbounded. We have proved the almost-sure assertion for every fixed finite \(\gamma\ge1\). The argument can be applied separately for any \(\gamma\), which suffices for the uniform estimates below.

On an outcome with unbounded chain, its least vertex \(a\ge x\) belongs to \({\cal F}_\gamma(x)\). Indeed any strict qualifying ancestor \(b\) of \(a\) has \(E_b\supset E_a\), so an ancestor \(b\ge x\) contradicts the least choice. This shows that the disjoint family \(E_a\) with \(a\in{\cal F}_\gamma(x)\) covers the probability space up to a null set. Equation (1) follows. Conditional on \(E_b\), the same probability-one event still holds, since \(w_\gamma(b)>0\). For \(x>b\) the least vertex above \(x\) is necessarily a strict descendant of \(b\), by comparability of all hit vertices. Thus the conditional frontier pieces have sum of their unconditional probabilities exactly \(w_\gamma(b)\). This proves the local saturation claim without appealing to any countable-union interchange for arithmetic densities.

## 4. Sharp Erdős tails

The quantitative classical Mertens product theorem, for example by the PNT remainder and partial summation as in the moving-power companion, gives absolute \(c>0\) such that uniformly for \(y\ge3\),
\[
 \prod_{p\le y}(1-1/p)=\frac{e^{-\gamma_{\mathrm E}}}{\log y}
        (1+O(e^{-c\sqrt{\log y}})).
\]
One may derive the relative error from the reciprocal-prime asymptotic and the absolutely convergent higher powers in \(\log(1-1/p)\). Therefore for \(a\ge x\), \(\gamma\ge1\),
\[
 w_\gamma(a)=\frac{e^{-\gamma_{\mathrm E}}}{\gamma a\log a}
           (1+O(e^{-c\sqrt{\log x}})),                     \tag{6}
\]
with absolute constants, since \(\log(a^\gamma)\ge\log x\). Inequality (5) now proves the upper bound of (2). The corresponding lower bound follows by summing (6) over the actual frontier, whose exact probability mass is one by (1). The same argument within \({\cal C}_\gamma(b)\) gives both weaker and stronger relative local estimates with the common factor \(w_\gamma(b)\). Because all weights are positive and their sum is finite by (5)–(6), finite initial segments approximate each infinite antichain's value from below, so the supremum agrees with the finite one. This proves all of Theorem 1.

Lichtman's earlier Proposition 5.3 [L] gives the exact tail constant \(e^{\gamma_{\mathrm E}}\) for L-primitive sets; since every such set is \(\gamma=1\) rough-primitive, it also gives the lower bound in (2) at \(\gamma=1\) immediately. The matching upper bound follows directly from (5) and Mertens, which is the classical L-density mechanism. We credit this implication explicitly; the new scope here is exact frontier mass, local power-rough tails, the all-power formula and uniform remainder. Lichtman's Proposition 5.7 is the earlier local theorem for L-primitive descendants with a fixed least prime, not this power-rough cylinder saturation.

## 5. Exact density-to-chain lower bound

Fix \(\gamma\ge1\) and \(A\subset\mathbb N\) of positive upper double-log density \(\Delta\). For the independent prime probability space above, restrict the almost-sure chain \(\{a:E_a\}\) to \(a\in A,\ a\ge2\), and let \(Z_A(x)\) count its vertices up to x. The expectation is exact, by linearity of this finite count:
\[
 \mathbb E Z_A(x)=\sum_{\substack{a\in A\\2\le a\le x}}w_\gamma(a).
\]
By (6) and the definition of \(\Delta\), there is a sequence \(x_i\to\infty\) for which
\[
 \frac{\mathbb E Z_A(x_i)}{\log\log x_i}\to
         c_\gamma^{\rm chain}\Delta.                      \tag{7}
\]
To justify discarding the weight approximation uniformly in A, for arbitrary large fixed threshold \(z\) the finitely many terms \(a<z\) are negligible after division by \(\log\log x\), and the relative error on \(a\ge z\) goes to zero as \(z\to\infty\), while the total normalized double-log sum stays bounded. Equivalently the stronger error in (6) even makes the total weight difference from \(c_\gamma^{\rm chain}/(a\log a)\) absolutely summable for fixed \(\gamma\).

We may apply reverse Fatou to the normalized random counts in (7). Indeed successive vertices \(b>a\ge2\) of any \(\gamma\)-rough chain satisfy \(b>a^{1+\gamma}\), so
\(\log\log b>\log\log a+\log(1+\gamma)\).
Accordingly every chain, pathwise, has
\[
 |D\cap[2,x]|\le 1+\frac{\log\log x-\log\log2}{\log(1+\gamma)}
 \qquad(x\ge2).
\]
For sufficiently large x this bounds the normalized variables by one common constant for the fixed \(\gamma\). Ordinary Fatou on that upper bound minus the variables gives \(\mathbb E\limsup_i Z_A(x_i)/\log\log x_i\ge c_\gamma^{\rm chain}\Delta\). Hence at least one outcome in the probability-one branch event satisfies the same lower bound on its limsup. More explicitly, for every \(\varepsilon>0\) the limsup exceeds \(c_\gamma^{\rm chain}\Delta-\varepsilon\) on a set of positive probability, and if it were strictly below \(c_\gamma^{\rm chain}\Delta\) almost everywhere its expectation would be strictly smaller. That outcome produces an infinite chain in A because \(\Delta>0\). The full limsup over x is at least the subsequential limsup. This proves (3). This probabilistic proof uses the fixed cylinder hit probabilities, rather than a replacement of a general divisibility chain by a rough chain after the fact.

## 6. Sharpness at every density, using Bovey's normal order

For a finite integer \(n>1\), let \(\ell_\gamma(n)\) be the number of proper ancestors of n in the rough tree, including root 1. This is its tree depth (number of edges on its ancestry path). By the prefix criterion, exactly one proper ancestor corresponds to every distinct prime \(p\mid n\) for which
\[
 \prod_{\substack{q^e\parallel n\\q<p}} q^e <p^{1/\gamma}.  \tag{8}
\]
Indeed the indicated product is the unique prefix immediately before the first occurrence of p; strict roughness forbids splitting a repeated prime, so prefixes ending part way through its powers do not supply another qualifying ancestor. This also counts the root, at the least prime.

We invoke the established result of Bovey (1977) in the exact formulation of Lichtman [L, Proposition 5.5, Eq. (31) in the journal edition]: for fixed \(v>0\), on a set of natural density one,
\[
 \frac{\#\{p\mid n:\prod_{q^e\parallel n,\ q<p}q^e\le p^v\}}
           {\log\log n}
 \longrightarrow e^{-\gamma_{\mathrm E}}\int_0^v\rho(s)\,ds,  \tag{9}
\]
where \(\rho\) is the Dickman function. This imported fact is not claimed as new. To apply it to strict (8), for every sufficiently small fixed \(\varepsilon>0\) sandwich the count between the two non-strict counts at \(v=1/\gamma-\varepsilon\) and \(v=1/\gamma\). The continuity of the integral and the identity \(\rho(s)=1\) for \(0\le s\le1\) show that
\[
 \frac{\ell_\gamma(n)}{\log\log n}\to
      c_\gamma^{\rm chain}=e^{-\gamma_{\mathrm E}}/\gamma       \tag{10}
\]
in natural density. One can choose a single set \(B\) of natural density one on which convergence in (10) holds in the usual pointwise sense as \(n\to\infty\) within \(B\). Here are explicit details of that standard diagonal selection. For each integer j choose increasing cutoffs \(X_j\) so that for all \(X\ge X_j\), the proportion of \(n\le X\) deviating from (10)'s limit by more than \(1/j\) is at most \(2^{-j}\). Increase the cutoffs further if necessary. Between \(X_j\) and \(X_{j+1}\) omit precisely those deviating by more than \(1/j\). For all \(X\ge X_j\) the removed numbers from all earlier stages with indices at least \(J\) count at most \(\sum_{i=J}^{j}2^{-i}X\): use the bound at the smaller of X and the endpoint of each stage. Earlier finitely many stages contribute \(o(X)\) as \(X\to\infty\). Let \(J\to\infty\) to see the omitted set has density zero. The tolerance in \(B\) tends to zero by construction.

Because comparable vertices are ancestors, their depths strictly increase by at least one for every step of a rough chain. Taking \(A=B\) already proves (4) at \(\Delta=1\): if \(d\le x\) is the last chain vertex, all preceding vertices are proper ancestors, and the count is at most \(1+\ell_\gamma(d)\le(c_\gamma^{\rm chain}+o(1))\log\log x\) for an infinite chain. A finite chain gives zero limsup. The set \(B\) has double-log density one by partial summation, as every natural-density-one set does.

For the stronger statement at an arbitrary prescribed \(0<\Delta<1\), choose a deterministic nonincreasing error function \(e(t)\ge0\) on \(t\ge t_0>1\) with \(e(t)\to0\), such that for every \(n\in B\) with \(t_n=\log\log n\ge t\),
\[
 |\ell_\gamma(n)-c_\gamma^{\rm chain}t_n|\le e(t)t_n.       \tag{11}
\]
For example take the supremum of the normalized absolute errors over all such \(n\), bounded at large t by (10). Choose successive real block endpoints
\[
 t_{j+1}=t_j+T_j,\qquad
 T_j=t_j \max(\sqrt{e(t_j)},t_j^{-1/2}),
\]
starting at a sufficiently large \(t_0\). Then \(t_j\to\infty\), since \(T_j\ge\sqrt{t_j}\), and
\[
 T_j\to\infty,\qquad T_j=o(t_j),\qquad e(t_j)t_{j+1}=o(T_j).   \tag{12}
\]
The last assertion follows from \(T_j/t_j\to0\) and \(e/\max(\sqrt e,t^{-1/2})\le\sqrt e\). Define
\[
 A_{\gamma,\Delta}=\{n\in B:\ t_j\le\log\log n<t_j+\Delta T_j
                                     \text{ for some }j\}.
\]
The selected initial fraction of each block has Lebesgue length precisely \(\Delta T_j\). Since \(T_j=o(t_j)\), any last partial block contributes at most \(o(t)\) to the count of lengths below t, so selected total length equals \(\Delta t+o(t)\). The elementary summation estimate
\[
 \sum_{2\le n\le X}\frac1{n\log n}=\log\log X+c'+o(1)
\]
with uniformly bounded remainder at all X shows that double-log weight in each half-open t-interval differs from its length by \(O(1)\); integer endpoint rounding adds at most \(O(1)\) too. By \(T_j\to\infty\) the number of blocks up to t is \(o(t)\), so all such errors total \(o(t)\). The complement of \(B\) has natural density zero and hence weighted sum \(o(\log\log X)\), by partial summation: beyond a fixed large cutoff its counting function is at most \(\varepsilon X\), giving \(O(\varepsilon\log\log X)\), and then let \(\varepsilon\downarrow0\). Removing it does not alter the computed density. Thus \(A_{\gamma,\Delta}\) has double-log density exactly \(\Delta\).

Consider any chain \(D\subset A_{\gamma,\Delta}\). In a full selected interval of block j, the depth span from its first to last vertex is at most \(c_\gamma^{\rm chain}\Delta T_j+2e(t_j)t_{j+1}\) by (11), irrespective of where the actual vertices fall within that interval. Distinct chain vertices have strictly increasing integer depths, so there are at most
\[
 1+c_\gamma^{\rm chain}\Delta T_j+2e(t_j)t_{j+1}
   =c_\gamma^{\rm chain}\Delta T_j+o(T_j)
\]
such vertices, by (12), including the cases of zero or one vertex. Summing full blocks up through \(t=\log\log x\) gives at most \(c_\gamma^{\rm chain}\Delta t+o(t)\), with all fixed initial exceptions negligible. A final partial block is bounded by its full-block estimate, which is \(O(T_j)=o(t_j)=o(t)\) by (12). Thus (4) follows for every chain. Combining (3) and (4) establishes the exact optimal coefficient for each density, completing Theorem 2.

## References and verification scope

[L] Jared Duker Lichtman, *A proof of the Erdős primitive set conjecture*, Forum of Mathematics, Pi 11 (2023), arXiv:2202.02384, https://arxiv.org/html/2202.02384 . Actual Proposition 5.3 (sharp L-primitive tail constant), Proposition 5.5 (Bovey 1977 prime-prefix count, journal Eq. (31)), Proposition 5.7 (fixed least-prime local L-tail), and Theorem 1.10 (L-chain lower growth and its explicitly stated possible sharpness) were reopened directly. His L-comparability condition is \(P^-(b/a)\ge P^+(a)\); this is a different, weaker restriction on chain steps. Proposition 5.5 cites Hall–Tenenbaum, *Divisors*, Cambridge Tracts 90 (1988), §1.2, for Bovey's theorem based on earlier work of Erdős. Formula (9) is exactly that imported normal order (the strict threshold is treated by sandwiching); no priority claim to it is made.

[A] Ralph Alexander, *Density and multiplicative structure of sets of integers*, Acta Arithmetica 12 (1967), 321–332, DOI 10.4064/aa-12-4-321-332, publisher's record https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/12/4/96312/density-and-multiplicative-structure-of-sets-of-integers . Theorem 3.10, pp.328–329, gives qualitative chains with arbitrarily prescribed successive roughness powers under positive upper ordinary logarithmic density, as reported in the detailed source catalogue; we do not claim that qualitative theorem. The indexed primary scan introduction and page snippets corroborate the strong division-chain scope; the full theorem statement is cited as catalogued rather than asserted independently re-transcribed from the image scan.

[ESS] P. Erdős, A. Sárközy and E. Szemerédi, *On divisibility properties of sequences of integers*, Studia Sci. Math. Hungar. 1 (1966), 431–435, and *On the solvability of certain equations in sequences of positive upper logarithmic density*, J. London Math. Soc. 43 (1968), 71–78. Ordinary chain and density statements credited. The sharp unrestricted ordinary divisibility chain coefficient (without the roughness requirement) is the separate result of Alexeev et al., arXiv:2605.00301, *Primitive sets and von Mangoldt chains*, which we do not reassert.

[C] Przemek Chojecki, *The asymptotic constant in Erdős problem #858*, April 2026, https://www.ulam.ai/research/erdos858-asymptotic.pdf, actual Theorem 1.1 and Lemma 2.1. His finite harmonic extremum and prefix ancestry mechanism are antecedents. Pajo's flow-network description is likewise credited in [S].

[S] *Exact harmonic antichain frontiers for power-rough divisibility, with sharp stability*, immutable repository version 3e1b6f93dbf525363a6495c0e8d5118d6291bcca, Number-Theory/ChojeckiPajo-Erdos858-RoughDivisibilityPowerThresholds-SharpExtremalFrontierAndStability-20270102/paper.md. The fixed-power finite frontier result is imported only as structural context.

Current targeted searches under rough divisibility, power roughness, primitive tail, chain growth and double-log density found the exact earlier Lichtman L-primitive tail and chain theorem, Alexander qualitative rough-chain results and Bovey prefix normal order, all credited. In particular the gamma-one leading tail constant is not a novel first bound. The new exact scope is all-power frontier probability saturation (including local descendant mass), quantitative uniform tail and the optimal doubly logarithmic density-to-chain coefficient for the strictly stronger power-rough steps at every prescribed density. Live WRS (14,045 records) and AIRR (5,368 records) broad title and abstract search at 09:12 UTC on January 2, 2027, under rough divisibility, rough multiplier, divisibility chains, primitive sets, Bovey, Lichtman, Chojecki and Alexander showed no matching manuscript. Only unrelated covariance positivity and other broad false matches appeared. The Director's canonical tree check at 3e1b6f93 found only the pinned fixed-power parent and unrelated primitive-ideal work, not these results. Independent cold mathematical reviews by the Director, comb and discovery passed the complete proof, reconstructing the cylinder nesting, two Borel–Cantelli arguments, exact local frontier mass, uniform Mertens error, reverse Fatou count bound and strict Bovey sandwich with deterministic thinning at every density. The Director directly reopened Lichtman Proposition 5.5 and earlier local/tail results, confirming their exact scope. These receipts are internal proof audits, not external peer review.