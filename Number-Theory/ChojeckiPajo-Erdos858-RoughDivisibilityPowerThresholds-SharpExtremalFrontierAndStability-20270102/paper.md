# Exact harmonic antichain frontiers for power-rough divisibility, with sharp stability

Blake Stone — January 2, 2027.

## Abstract

Chojecki (2026) solved Erdős Problem 858, determining the limiting normalized harmonic weight of sets forbidding \(b=at\) with the least prime factor of \(t\) greater than \(a\). Pajo gave another frontier/flow proof. We establish the exact corresponding theorem when that threshold is \(a^\gamma\) for every fixed real \(\gamma\ge1\). A universal one-dimensional root gives the exact limiting constant and the exact eventual finite optimizer is a cutoff frontier. We also prove a sharp quantitative stability theorem at the original threshold \(\gamma=1\) and throughout the power family: normalized harmonic symmetric difference from an optimal frontier is bounded by a fixed multiple of the square root of normalized deficit, and its optimal leading small-deficit coefficient is explicit. All asymptotically optimal antichains have the same limiting harmonic distribution of logarithmic sizes, also explicitly given. The previously solved \(\gamma=1\) extremal constant and frontier theorem are credited in full, not reasserted as discoveries. No extension to \(\gamma<1\) is asserted.

## 1. Statements

For real \(\gamma\ge1\), integers \(1\le a<b\) are comparable, written \(a\prec_\gamma b\), if \(a\mid b\) and \(P^-(b/a)>a^\gamma\). Put
\[
 L=\log N,\qquad
 W(A)=\sum_{a\in A}1/a,\qquad
 M_\gamma(N)=\max_{A\text{ antichain in }[N]}W(A).
\]
Define on \(0<w\le1\)
\[
 \Psi(w)=\log(1/w)+
 \begin{cases}
 \displaystyle\int_w^{1/2}{1\over v}\log{1-v\over v}\,dv,&w<1/2,\\
 0,&w\ge1/2.
 \end{cases}
\]
Extend \(\Psi(w)=0\) for \(w\ge1\). This function is strictly decreasing on \((0,1)\); \(\Psi(1/3)>\log 3>1\), and \(\Psi(1/2)=\log 2<1\). Let \(w_*\in(1/3,1/2)\) be its unique root \(\Psi(w_*)=1\). For \(\gamma\ge1\) set
\[
 \alpha=\alpha_\gamma={w_*\over\gamma+w_*},\quad
 s_\gamma={1\over1+\gamma},\qquad
 \Phi_\gamma(u)=\Psi\left({\gamma u\over1-u}\right)\quad(0<u<1).
\]
Extend \(\Phi_\gamma(1)=0\), and put \(\kappa_\gamma=-\Phi_\gamma'(\alpha)>0\).

**Theorem 1.** For all sufficiently large \(N\) (depending on \(\gamma\)) the exact optimum is a frontier \(B_N\) of the rooted comparability tree, cut at an integer \(K_N\) satisfying
\[
 \log K_N=\alpha L+O_\gamma(1).
\]
Moreover
\[
 M_\gamma(N)=c_\gamma L+O_\gamma(1),\qquad
 c_\gamma={\gamma\over1+\gamma}
 +\int_\alpha^{s_\gamma}(1-\Phi_\gamma(u))\,du.                 \tag{1}
\]
At \(\gamma=1\) the constant and eventual frontier are precisely Chojecki's [C, Theorem 1.1], up to the displayed quantitative remainder. The formula is strictly increasing in \(\gamma\ge1\), tends to one, and can equivalently be written
\[
 1-c_\gamma=\int_0^1 \min(1,\Psi(w))\,{\gamma\over(\gamma+w)^2}\,dw.       \tag{2}
\]

**Theorem 2 (sharp stability).** For every antichain \(A\subset[N]\), write
\[
 d_N(A)={W(A\triangle B_N)\over L},\qquad
 \delta_N(A)={M_\gamma(N)-W(A)\over L}.
\]
For sufficiently large \(N\),
\[
 d_N(A)\ll_\gamma\sqrt{\delta_N(A)+1/L}.                       \tag{3}
\]
The sharp leading small-deficit coefficient is
\[
 \lim_{\delta\downarrow0}\limsup_{N\to\infty}
 {1\over\sqrt\delta}\max_{\delta_N(A)\le\delta}d_N(A)
 ={4\over\sqrt{\kappa_\gamma}}.                              \tag{4}
\]
The same formula holds if the inner limsup is replaced by liminf. In particular the exponent \(1/2\) is optimal. Here
\[
 \kappa_\gamma={\gamma\over(1-\alpha)^2w_*}
 \left(1+\log{1-w_*\over w_*}\right).
\]

**Theorem 3 (optimal-size profile).** If \(W(A_N)=M_\gamma(N)-o(L)\), then its finite harmonic measure on logarithmic sizes,
\[
 \mu_N={1\over L}\sum_{a\in A_N}{1\over a}\delta_{\log a/L},
\]
converges weakly to the same explicit absolutely continuous measure of mass \(c_\gamma\), characterized on continuous test functions \(f\) by
\[
\begin{split}
 \int f\,d\mu_\gamma={}&\int_\alpha^1 f(t)\,dt\\
 &-\int_\alpha^{s_\gamma}\int_{\gamma u}^{1-u}
 {f(u+v)\over v}\,dv\,du\\
 &-\int_\alpha^{1/(1+2\gamma)}
 \int_{\gamma u}^{(1-u)/2}\int_v^{1-u-v}
 {f(u+v+h)\over vh}\,dh\,dv\,du.                           \tag{5}
\end{split}
\]
The last integral is zero if its outer interval is empty. All expressions here are ordinary finite integrals, not an appeal to an unproved point-process heuristic.

## 2. Exact finite tree and divergence formula

Order the prime factors with multiplicity, \(n=p_1\cdots p_r\), and set \(P_i=p_1\cdots p_i,\ P_0=1\). If \(a\prec_\gamma n\), then every prime factor of \(a\) is at most \(a\le a^\gamma\), and every factor of \(n/a\) is strictly larger than \(a^\gamma\). Consequently \(a=P_i\), with the strict condition \(p_{i+1}>P_i^\gamma\). Conversely every such proper prefix qualifies. Thus each nonroot vertex has a unique largest proper ancestor \(\pi_\gamma(n)\); earlier qualifying prefixes of \(n\) qualify for that parent, and these are precisely its strict ancestors. This generalizes the ordered-factorization criterion in [C, Lemma 2.1] for \(\gamma=1\). The proper comparability relation in \([N]\) is exactly ancestry in the finite rooted tree with root 1. In particular it is transitive, and antichains meet any root-leaf path at most once.

Write \(w(a)=1/a\), \(C_N(a)=\sum_{\pi_\gamma(b)=a}w(b)\), and
\[
 g_N(a)=C_N(a)-w(a),\qquad B_N(a)=aC_N(a).
\]
We use a downward-closed set \(I\) of expanded vertices, not necessarily all internal tree vertices; its frontier is the set of unexpanded vertices whose parent is expanded, together with the root if unexpanded. Expansion removes that vertex and inserts its children. Summing along any order of an ideal consistent with ancestry gives
\[
 W(\partial I)=1+\sum_{a\in I}g_N(a).                       \tag{6}
\]
This is the discrete reciprocal-flow identity of the \(\gamma=1\) approach of [C,P], now applied to the new relation. A general antichain can be completed by adding vertices to one which intersects every root-leaf path: extend to an inclusion-maximal antichain. For any leaf, maximality implies it is either selected or has a selected ancestor, since it has no proper descendants. The maximal antichain then is the frontier of its strict ancestors, a downward-closed ideal. This establishes an upper bound by maximizing (6) even though a general frontier need not be inclusion-maximal when an ideal expands a leaf.

In particular, if the positive-gain set is an initial interval in numerical order (and ties can be assigned to that interval), it is an ideal, since the parent is always strictly smaller. Its frontier is optimal by termwise sign maximization of (6). This conclusion uses no assumption about the shape of another optimal antichain.

## 3. Exact gain and threshold

Put \(u_0=1/(1+3\gamma)\), \(J=\lfloor N^{u_0}\rfloor\). Every extension \(ap\) with \(p>a^\gamma\) prime and \(ap\le N\) is a child of \(a\): no intermediate divisor between them exists in the ancestry chain. Hence for every \(a\le J\),
\[
 B_N(a)\ge\sum_{a^\gamma<p\le N/a}{1\over p}
 \ge\sum_{J^\gamma<p\le N/J}{1\over p}
 =\log3+o_\gamma(1)>1.                                  \tag{7}
\]
The last equality is Mertens' harmonic-prime theorem, and the inequality is simply shrinking the two summation limits.

For \(a>J\), a child \(at\) has all prime factors of \(t\) larger than \(a^\gamma\). It cannot have three or more prime factors with multiplicity because \(at>a^{1+3\gamma}>N\). Conversely, every \(apq\le N\), \(a^\gamma<p\le q\) prime, is a child: its only possible ancestor between \(a\) and \(apq\) is \(ap\), by the prefix criterion. If that ancestor qualified, then \(q>(ap)^\gamma\), implying
\[
 apq>(ap)^{1+\gamma}>a^{(1+\gamma)^2}\ge a^{1+3\gamma}>N,
\]
where \(\gamma\ge1\) is used in \((1+\gamma)^2-(1+3\gamma)=\gamma(\gamma-1)\ge0\). Thus no such intermediate ancestor qualifies. This includes the possible square \(p=q\) and does not count it twice. We conclude exactly
\[
 B_N(a)=P_N(a)+Q_N(a),\quad
 P_N(a)=\sum_{a^\gamma<p\le N/a}p^{-1},\quad
 Q_N(a)=\sum_{\substack{a^\gamma<p\le q\\apq\le N}}(pq)^{-1}
 \quad(a>J).                                             \tag{8}
\]
The summation domains in (8) shrink with \(a\), so their sum is nonincreasing, and it vanishes when \(a>N^{s_\gamma}\). By (7), there is a largest integer \(K_N\) with \(B_N(a)\ge1\) for \(a\le K_N\), \(B_N(a)<1\) for \(a>K_N\). The ideal \(I_*=[K_N]\) maximizes (6); its frontier is
\[
 B_N=\{n\le N:\ \pi_\gamma(n)\le K_N<n\}.                  \tag{9}
\]
In particular (9) is an antichain in the original comparability relation. This generalized frontier proof uses the same finite mechanism as the original \(\gamma=1\) theorem, not a novelty claim for that mechanism.

Now use the quantitative classical harmonic-prime theorem
\[
 \sum_{p\le x}{1\over p}=\log\log x+B_1+O(1/\log x)
 \quad(x\ge2).
\]
In exponent coordinates it gives, uniformly for fixed \(0<\beta\le v\le h\le1\),
\[
 \sum_{N^v<p\le N^h}{1\over p}
 =\log(h/v)+O_\beta(1/L).                                \tag{10}
\]
For \(a>J\) and \(u=\log a/L\le s_\gamma\), all lower summation thresholds in (8) are bounded below by \(N^{\beta_\gamma}\) for a fixed \(\beta_\gamma>0\). Formula (10) gives
\[
 P_N(a)=\log{1-u\over\gamma u}+O_\gamma(1/L).
\]
For the second sum first fix \(p\le N^{(1-u)/2}\), and apply (10) between \(p\) and \(N/a p\). The allowed equality \(q=p\) changes the sum by at most \(\sum_{p\ge N^{\beta_\gamma}}p^{-2}=o(1/L)\). The inner sum is
\(\log((1-u-v)/v)+O_\gamma(1/L)\), \(v=\log p/L\). Summing the uniform error costs a bounded reciprocal prime sum. The function of \(v\) on \([\gamma u,(1-u)/2]\) is nonnegative, decreasing, and uniformly bounded, so its bounded-variation Stieltjes integral against the prime-harmonic measure differs from the integral with density \(dv/v\) by \(O_\gamma(1/L)\), by (10) and integration by parts. If the interval is empty the sum and integral are both zero. Thus
\[
 B_N(a)=\Phi_\gamma(u)+O_\gamma(1/L) \quad(a>J)             \tag{11}
\]
uniformly: indeed changing \(v=(1-u)x\) in the integral over \(v\) gives precisely \(\Psi(\gamma u/(1-u))\). Above \(s_\gamma\) both sides are zero. Since \(u_0<\alpha<s_\gamma\), since \(\Phi_\gamma'(\alpha)=-\kappa_\gamma<0\), and since the profile is strictly decreasing below \(s_\gamma\), (7), (11), and the sign definition of \(K_N\) give \(\log K_N=\alpha L+O_\gamma(1)\). Integer rounding changes this logarithm by \(o(1)\).

Summing all child weights once gives \(\sum_a C_N(a)=\sum_{n=2}^N1/n\). Therefore (6) for \(I_*\) is also
\[
 M_\gamma(N)=\sum_{a>K_N}(w(a)-C_N(a))
 =H_N-H_{\lfloor N^{s_\gamma}\rfloor}
 +\sum_{K_N<a\le N^{s_\gamma}}{1-B_N(a)\over a}.           \tag{12}
\]
For any bounded Lipschitz \(f\) on a fixed exponent interval inside \((0,1]\), \((1/L)\sum f(\log a/L)/a\) differs from its ordinary integral by \(O(1/L)\) uniformly for the interval endpoints. For example, the cumulative harmonic mass equals its logarithmic length up to \(O(1)\) before division by \(L\), and integration by parts gives the error in terms of the variation. Apply this elementary estimate and (11) to (12), recalling \(K_N=N^{\alpha}\exp(O_\gamma(1))\). This proves (1) including its bounded remainder. The original constant at \(\gamma=1\) changes variables back to [C, Theorem 1.1]. Equation (2) follows from
\(1-c_\gamma=\alpha+\int_\alpha^{s_\gamma}\Phi_\gamma(u)\,du\)
and \(w=\gamma u/(1-u)\). Since \(\partial_\gamma[\gamma/(\gamma+w)^2]=(w-\gamma)/(\gamma+w)^3<0\) for almost every \(w\in(0,1)\), (2) is strictly decreasing in \(\gamma\ge1\). Its integral is positive and \(O(1/\gamma)\), proving the final claims of Theorem 1.

## 4. Stability of the frontier

For an arbitrary antichain \(A\), complete it to a maximal antichain \(A'\) as in §2. Let \(I\) be its expansion ideal and \(D=I\triangle I_*\). By (6) and the sign choice of \(I_*\),
\[
 \sum_{a\in D}|g_N(a)|=M_\gamma(N)-W(A')\le M_\gamma(N)-W(A).
                                                               \tag{13}
\]
Furthermore,
\[
 W(A'\triangle B_N)\le\sum_{a\in D}(w(a)+C_N(a)).          \tag{14}
\]
To verify this, a vertex in one frontier but not the other either has different expansion membership (hence lies in \(D\)) or is unexpanded in both ideals, in which case its parent has different membership (hence is in \(D\)). The root convention causes only the first case, with no parent. The right side counts the weights of all these possible vertices, perhaps with repetition, which proves (14). Finally \(W(A'\setminus A)\le M_\gamma(N)-W(A)\), so for the original \(A\) one adds at most \(L\delta_N(A)\) to (14).

For fixed sufficiently small \(\eta>0\), let the near band be \(|u-\alpha|\le\eta\) and let \(D_0,D_1\) denote its intersection and complement in \(D\), respectively. All claims below concern \(N\) large enough at fixed \(\gamma,\eta\). Outside the band, (7), (11) and strict profile separation imply \(|B_N(a)-1|\ge c_{\gamma,\eta}>0\) for \(a\in D_1\). This is valid also below \(J\), where \(B_N(a)\) need not be bounded above: (7) supplies a fixed positive gap. Since \((1+B)/|B-1|\le1+2/|B-1|\) for \(B\ge0,\ B\ne1\), (13) gives
\[
 L^{-1}\sum_{a\in D_1}(w+C_N)\ll_{\gamma,\eta}\delta_N(A). \tag{15}
\]
Inside the band (after shrinking it to fit in \((u_0,s_\gamma)\)), differentiability at \(\alpha\) and (11) give
\[
 \begin{split}
 |B_N(a)-1|&\ge(\kappa_\gamma-\omega_\gamma(\eta))
                 |u-\alpha|-O_\gamma(1/L),\\
 1+B_N(a)&\le2+O_\gamma(\eta+1/L),
 \end{split}                                               \tag{16}
\]
where \(\omega_\gamma(\eta)\to0\). Set
\[
 \nu=L^{-1}\sum_{a\in D_0}w(a)\delta_{\log a/L},\qquad m=\nu(\mathbb R).
\]
The harmonic interval estimate gives for all \(r\ge0\),
\(\nu([\alpha-r,\alpha+r])\le 2r+O_\gamma(1/L)\) if \(r\le\eta\); the same inequality for \(r>\eta\) follows from the bound at \(\eta\). Layer-cake therefore gives
\[
 \int |u-\alpha|\,d\nu(u)
 =\int_0^\infty \nu(|u-\alpha|>r)\,dr
 \ge m^2/4-O_\gamma(1/L).
\]
Indeed restrict the integral to \(0\le r\le m/2\), where the mass is at least \(m-2r-O(1/L)\); \(m\) is bounded by the total normalized harmonic mass. Use (13), (16) and the last display to obtain
\[
 \delta_N(A)\ge{\kappa_\gamma-\omega_\gamma(\eta)\over4}m^2-O_\gamma(1/L).
                                                               \tag{17}
\]
Equations (14)–(17) imply (3) by fixing \(\eta\) small with \(\omega_\gamma(\eta)<\kappa_\gamma/2\), and using \(\delta_N(A)\le H_N/L=O(1)\). In fact for every fixed \(\eta\) as above and every fixed \(\delta>0\),
\[
 \limsup_{N\to\infty}\max_{\delta_N(A)\le\delta}d_N(A)
 \le (2+O_\gamma(\eta))\,2
       \sqrt{\delta/(\kappa_\gamma-\omega_\gamma(\eta))}
       +O_{\gamma,\eta}(\delta).                           \tag{18}
\]
Divide by \(\sqrt\delta\), let \(\delta\downarrow0\), then \(\eta\downarrow0\). This proves the upper bound of (4).

For the matching lower bound choose a small fixed \(\varepsilon>0\) with
\(\alpha+\varepsilon<(1+\gamma)(\alpha-\varepsilon)\) and with the band in \((u_0,s_\gamma)\). Any edge from a parent \(a\) to a child \(b\) satisfies \(b>a^{1+\gamma}\). Consequently all vertices with exponent in \([\alpha-\varepsilon,\alpha+\varepsilon]\) are pairwise incomparable; every proper ancestor is below the band and every proper descendant is above it. For all sufficiently large \(N\), the optimal cutoff lies inside the band. Toggle expansion membership of *every* vertex in that band: previously expanded ones become unexpanded and vice versa. The resulting set \(I_\varepsilon\) remains an ideal, since the ancestors of every toggled vertex are strictly below the band and are never removed, and no descendant of a previously expanded toggled vertex belongs to \(I_*\). All toggled vertices have all children above the band, hence no toggles interfere; distinct parent vertices have disjoint child sets. The frontier \(A_\varepsilon=\partial I_\varepsilon\) is feasible. In (14) equality holds here: each changed vertex and every one of its children changes frontier membership, with no duplicate between those sets. By (11) and harmonic Riemann sums, for each fixed \(\varepsilon\),
\[
 \begin{split}
 \lim_{N\to\infty}\delta_N(A_\varepsilon)
 &=\int_{\alpha-\varepsilon}^{\alpha+\varepsilon}
     |1-\Phi_\gamma(u)|\,du
   =\kappa_\gamma\varepsilon^2+O_\gamma(\varepsilon^3),\\
 \lim_{N\to\infty}d_N(A_\varepsilon)
 &=\int_{\alpha-\varepsilon}^{\alpha+\varepsilon}(1+\Phi_\gamma(u))\,du
   =4\varepsilon+O_\gamma(\varepsilon^2).
 \end{split}                                               \tag{19}
\]
The profile is smooth near \(\alpha\) because \(w_*\in(1/3,1/2)\). For any fixed \(0<\rho<1\) choose \(\varepsilon=(1-\rho)\sqrt{\delta/\kappa_\gamma}\); for sufficiently small fixed \(\delta\), the first limit in (19) is strictly below \(\delta\), so all sufficiently large \(N\) qualify. Taking liminf in \(N\), then letting \(\delta\downarrow0\), then \(\rho\downarrow0\), gives the matching coefficient \(4/\sqrt{\kappa_\gamma}\). Together with (18) this proves both versions of (4).

## 5. Limiting logarithmic size profile

By (3), every antichain in Theorem 3 differs from \(B_N\) by \(o(L)\) harmonic weight. It suffices to evaluate the canonical frontier. Its defining condition (9) gives an exact identity, for any test \(f\),
\[
 \sum_{n\in B_N}{f(\log n/L)\over n}
 =\sum_{n>K_N}{f(\log n/L)\over n}
 -\sum_{a>K_N}\sum_{\pi_\gamma(b)=a}{f(\log b/L)\over b}.   \tag{20}
\]
Indeed all removed vertices are children of one parent larger than \(K_N\), which automatically makes them themselves larger than \(K_N\). For sufficiently large \(N\), \(K_N>J\); hence every parent in the last sum has exactly the prime and semiprime children of (8), and nothing else. In the one-prime sum use \(u=\log a/L,v=\log p/L\). The empirical harmonic measure of \(u\), divided by \(L\), tends to \(du\) uniformly on intervals, and (10) says the harmonic prime measure in the relevant compact exponent interval tends to \(dv/v\) uniformly on intervals. The same applies to the additional exponent \(h=\log q/L\) in the semiprime sum. All coordinates are bounded away from zero because \(a>K_N\), \(p,q>a^\gamma\). Products of these finite measures converge weakly on the compact coordinate rectangles, by approximation of continuous functions by finite sums of products. The domains \(u>\log K_N/L,\ \gamma u<v,\ u+v\le1\), and respectively \(u>\log K_N/L,\ \gamma u<v\le h,\ u+v+h\le1\), have piecewise planar boundaries of zero measure for the absolutely continuous product limits. The moving cutoff converges to \(\alpha\), so the replacement of these domains is justified by bounding their difference within arbitrarily small fixed boundary strips. Diagonal \(p=q\) has vanishing mass as noted in §3. This proves the two subtracted integrals in (5) from (20), and the first one is the usual harmonic interval limit. A continuous test is uniformly bounded; the \(o(L)\) symmetric difference therefore transfers the limit to every near-optimal antichain.

The resulting nonnegative measure is absolutely continuous: the first term is Lebesgue restricted to an interval, and the other terms are pushforwards of integrable densities by \(t=u+v\) and \(t=u+v+h\), nonzero linear forms. Its nonnegativity follows from the positive finite measures in (20), and its mass equals \(c_\gamma\) by (1). For instance its density is 1 on \((\alpha,(1+\gamma)\alpha)\), since neither subtracted integral can reach exponents there. This illustrates that the result describes the shape of every approximately extremal antichain rather than only the total weight.

## References and exact scope

[C] Przemek Chojecki, *The asymptotic constant in Erdős problem #858*, April 2026, streamlined ten-page primary note, https://www.ulam.ai/research/erdos858-asymptotic.pdf. Actual Theorem 1.1 (p.2) gives \(c_2=0.6187712111\ldots\) and exact eventual cutoff frontier \(K_N=N^{0.28043830989\ldots+o(1)}\); Lemma 2.1, Lemma 3.2, Proposition 3.3 and Proposition 4.2 give the ordered tree, prime–semiprime layer and sweep formula used here. The original problem is Erdős [E]. The accepted solution and third-party complete Lean formalization are catalogued at https://erdosproblems.ai/wiki/problems/divisors/E0858/claims/2026_04_15_chojecki . We fully credit the original extremal theorem and its frontier technique. In particular we do not claim a first solution of #858.

[P] Paul Pajo, *A Frontier Reduction for Erdős Problem #858*, April 2026; a related flow-network proof dated April 25, 2026. Public indexed primary text gives the rough-divisibility parent tree, expansion gains and canonical frontier sweep with the same constant. The proof architecture of (6) is part of this antecedent.

[E] P. Erdős, *Some extremal problems in combinatorial number theory*, Mathematical Essays Dedicated to A. J. Macintyre (1970), 123–133, p.128.

The quantitative harmonic-prime estimate in (10) is the classical Mertens theorem with its standard \(O(1/\log x)\) remainder; all harmonic and bounded-variation transfer arguments after it are explicit. The scope is all fixed \(\gamma\ge1\), including the original threshold's stability and limiting optimal-size measure. For \(0<\gamma<1\) a qualifying divisor need not be a prefix, so the tree proof cannot be applied in that range. No statement about infinite fixed rough-divisibility antichains or new solution of the already-solved original constant is made.

Current targeted prior search and a fresh live broad WRS index (14,045 records) and AIRR catalogue (5,368 records) at approximately 09:03 UTC, January 2, 2027, found no matching power-threshold/stability/size-profile theorem. Search aliases included Chojecki, rough divisibility, rough multiplier, reciprocal-sum antichain and Erdős #858. Actual Chojecki primary PDF was reopened, including Theorem 1.1 and the detailed tree lemmas, and is fully credited. Pajo's primary indexed text was also inspected. The original \(\gamma=1\) leading constant is an exact STOP for novelty; the present claims are the power family, explicit remainder and structural stability/profile. The Director checked the complete canonical repository tree at immutable 526e505b9225b35ea398141589c695ce1d625fac under Chojecki, Pajo, rough divisibility, Erdős 858, harmonic antichain and reciprocal-sum antichain aliases and found no matching manuscript. Only unrelated coprime-sieve and greedy-coprime material appeared. Independent cold mathematical reviews by the Director, comb and discovery each passed the full proof, reconstructing the prefix ancestry and exact prime/semiprime gain, harmonic-prime integral and remainder, ideal divergence, sharp stability upper and incomparable-band lower, and the limiting size profile. These are scoped current-prior checks and internal proof audits, not external refereeing.