# AG outgrowth survival: exact asymptotic constant, failure of the proposed universal coefficient

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review. This follows the continuum and dimension companions; establishes the exact tail coefficient and its nonuniversality.

## 1. Source and theorem

Stefánsson–Zohren, *Spectral Dimension of Trees with a Unique Infinite Spine*, J. Stat. Phys. 147 (2012), 942–962, DOI10.1007/s10955-012-0510-1, arXiv:1202.5388v2, §5 after conjecture (95), specifically suggests that the height survival of an outgrowth collection A at a spine vertex satisfies \(\nu(X_h^i>0)\sim1/(\alpha h)\), where \(X_h^i\) counts vertices of A at height h. The companion dimension theorem establishes all-parameter O(1/h), yielding the source's full quenched dimensions. This stronger equivalent with specific numerical coefficient is a separate assertion. It fails trivially at the already known caterpillar γ=0, and we now establish failure even for some positive γ. The model law, (76),(79), and the original AG first-split formula of Stefánsson arXiv:1103.3445 Proposition3.2 are prior.

Fix \(0<\alpha<1\), finite \(D\ge3\) or \(D=\infty\) with \(\gamma\in(0,1]\); put \(\eta=-(1-\alpha)/(D-2)\) for finite D and \(\eta=1-\gamma\) for D=∞. Thus η<1. From the companion scaling theorem, let \(H_{\alpha,\eta}\) denote the height of the conservative continuum fragmentation tree with index −α and dislocation measure
\[
 \mathcal N_{\alpha,\eta}(ds)
 =\frac{\Gamma(1-\eta)}{\Gamma(2-\alpha-\eta)}
 \left[1-\eta-\alpha+\alpha\sum_i\frac{s_i}{1-s_i}\right]
 \mathrm{PD}(\eta,1-\alpha-\eta)(ds).
\tag{1}
\]
Here negative discount means the ranked finite symmetric Dirichlet distribution on D−1 coordinates of parameter −η; η≥0 uses usual Poisson–Dirichlet. The absolute metric normalization in (1) is the companion theorem's \(N^{-\alpha}\) graph-distance scaling, so heights carry no unspecified multiplicative constant.

Let \(P=(P_i)_{i\ge1}\) have law \(\mathrm{PD}(\eta,1-\alpha)\), independent of iid \(H_i\) with distribution \(H_{\alpha,\eta}\). In the negative-discount case this time the finite Dirichlet has D−2 coordinates, each −η (D=3 is one atom of mass one). Define
\[
 Y_{\alpha,\eta}=\sup_i P_i^\alpha H_i
\tag{2}
\]
(terms with zero mass are zero).

**Theorem.** Under the above noncaterpillar AG parameters, the exact spine-outgrowth survival asymptotic is
\[
 \lim_{h\to\infty}h\,\nu(h(A)\ge h)
 =\frac{\mathbb E Y_{\alpha,\eta}}{\Gamma(1-\alpha)}
 =:K_{\alpha,\eta}\in(0,\infty).
\tag{3}
\]
In particular this answers the stronger asymptotic-shape question with a well-defined continuum-height constant, not necessarily a closed elementary number. Moreover for each fixed \(0<\alpha<1\),
\[
 \lim_{\eta\uparrow1,\ D=\infty}K_{\alpha,\eta}=0.
\tag{4}
\]
Thus for every α in this range there exist noncaterpillar AG models (positive γ=1−η) for which the stronger proposed value \(1/\alpha\) is false; in fact it fails for all sufficiently small positive γ. At D=∞, γ=0 the source's known outgrowth height≤1 gives eventual survival zero, consistent with (4). At α=1 the path has zero outgrowth height, and is separately trivial; α=0 is not in the original single-spine domain.

## 2. Conditional outgrowth mass partition

Let M=|A| denote the number of edges in the finite outgrowth collection at a spine vertex, excluding spine edges. Source (79) gives
\[
 \Pr(M=m)=\frac{\alpha\Gamma(m+1-\alpha)}
                 {\Gamma(1-\alpha)\Gamma(m+2)},\quad m=0,1,\ldots,
\qquad
 \Pr(M=m)\sim\frac{\alpha}{\Gamma(1-\alpha)}m^{-1-\alpha}.
\tag{5}
\]
In particular M+1 is Sibuya(α).

For m≥1, conditional outgrowth size counts have an exact paintbox law. Write θ=1−α>0. Let r attached finite trees have positive sizes \(m_1,\ldots,m_r\), summing to m, with their source ordering, forgetting the positions left or right of the spine. The aggregate source (76) joint size law (the one summed in (79)) gives, after summing over subtree shapes,
\[
 \Pr(r,m_1,\ldots,m_r)
 =\frac{\alpha}{m+1}\frac{(\theta/\eta)_r}{r!}
     \prod_{i=1}^r\frac{\eta\Gamma(m_i-\eta)}
       {\Gamma(1-\eta)\Gamma(m_i+1)}.
\tag{6}
\]
Here (x)_r is the rising factorial polynomial. Formula (6) includes negative eta by cancelling signs and eta=0 by continuity/polynomial limit; the product \(\eta^r(\theta/\eta)_r=\prod_{j=0}^{r-1}(\theta+j\eta)\) is nonsingular. At D finite, θ=−(D−2)η, so r≤D−2; at D=3 precisely one attached tree if m>0, as expected. The source's awkward zero-collection convention after (76) is not used: (5) handles m=0 exactly and all claims here condition on m>0.

The probability of the same ordered block-size vector from m paintbox samples of \(\mathrm{PD}(\eta,\theta)\), ordering the occupied blocks uniformly, is the standard Ewens–Pitman formula
\[
 Q_{m,\eta,\theta}(m_1,\ldots,m_r)
 =\frac{m!}{r!\prod_i m_i!}
 \frac{\prod_{j=1}^{r-1}(\theta+j\eta)}{(\theta+1)_{m-1}}
 \prod_i(1-\eta)_{m_i-1}.
\tag{7}
\]
For η<0 this is the symmetric Dirichlet multinomial formula with D−2 atoms of weight −η. Comparing (6),(7), using \((1-\eta)_{m_i-1}=\Gamma(m_i-\eta)/\Gamma(1-\eta)\), gives
\[
 \Pr(r,m_1,\ldots,m_r)
 =\frac{\alpha\theta(\theta+1)_{m-1}}{(m+1)m!}
       Q_{m,\eta,\theta}(m_1,\ldots,m_r)
 =\Pr(M=m) Q_{m,\eta,\theta}(m_1,\ldots,m_r).
\tag{8}
\]
Indeed the scalar equals
\(\alpha\Gamma(m+1-\alpha)/[\Gamma(1-\alpha)\Gamma(m+2)]\).
Only ranked counts are needed below, so even if one chooses a different convention for ordering left/right subtrees, (8) determines the same ranked law.

Conditional on the complete ordered sizes and degree, the finite outgrowth shapes are independent with their respective finite AG laws \(\nu_{m_i}\), because all factors in (76) other than the product \(\prod_i\nu_{m_i}(T_i)\) depend only on sizes and degree. Forgetting left/right placement and ranking preserves conditional independence for the purposes of the maximum; ties can be ordered deterministically from the previous order. Thus (8) identifies the ranked random forest given its total edge mass m exactly.

## 3. Height limit of the conditional forest

Let \(Y_m\) be the height h(A) divided by \(m^\alpha\) under \(\nu(\cdot\mid M=m)\). We show
\[
 Y_m \Rightarrow Y_{\alpha,\eta},\quad m\to\infty,
 \qquad
 \sup_{m\ge1}\mathbb E Y_m^p\le C_p
\tag{9}
\]
for every fixed \(p>1/\alpha\).

Couple sampled sizes \(m_i^{(m)}\) via iid paintbox draws from a single mass partition \(P\sim\mathrm{PD}(\eta,\theta)\), ranked and zero padded. As in the continuum-scale companion, their fractions \(P_i^{(m)}=m_i^{(m)}/m\) converge to \(P_i\) in \(\ell^1\) almost surely by conditional strong laws and total mass control; sorting is nonexpansive. For each fixed i with \(P_i>0\), \(m_i^{(m)}\to\infty\). The finite tree height divided by its own size to power α converges weakly to \(H_{\alpha,\eta}\) by the companion rooted GHP limit (height is continuous under rooted GH, since maximal root distance changes at most twice the ambient approximation error). For finitely many fixed positive limiting blocks, conditional independence from (8) gives joint conditional convergence of those normalized heights to independent copies \(H_i\), along each deterministic sequence of sampled sizes on the almost-sure convergence event. Conditional bounded continuous tests then yield joint convergence of their products with the size fractions, using dominated convergence over the samples. The limiting copies are independent of P, because the size-dependent conditional laws converge to the same fixed height law along every such sequence. If a fixed limiting block has mass zero (finite-atom case), regard its term as zero; the moment bound below shows its contribution converges to zero in probability.

By the companion finite-height lemma, for \(p>1/\alpha\) and \(q=\alpha p>1\),
\[
 \mathbb E[H_n^p]\le C_p n^{\alpha p}
 \quad(n\ge1),
\tag{10}
\]
where \(H_n\) here is the unscaled finite-tree height. Thus conditional on the ranked sampled fractions,
\[
 \mathbb E[Y_m^p\mid (P_i^{(m)})_i]
 \le C_p\sum_i(P_i^{(m)})^q\le C_p.
\tag{11}
\]
The same bound gives, for each fixed ε>0,
\[
 \begin{aligned}
 \Pr\big(\max_{i>k} H_{m_i^{(m)}}/m^\alpha>\varepsilon
       \,\big|\,(P_i^{(m)})_i\big)
 &\le C_p\varepsilon^{-p}\sum_{i>k}(P_i^{(m)})^q\\
 &\le C_p\varepsilon^{-p}(k+1)^{-(q-1)}.
 \end{aligned}
\tag{12}
\]
The last inequality is deterministic since the largest unretained fraction is at most 1/(k+1) and the fractions sum to one. It holds uniformly in m and includes zero blocks as zero terms.

Fatou (or Portmanteau for truncations) in the finite-to-continuum height convergence shows \(\mathbb E H_{\alpha,\eta}^p\le C_p\). Accordingly (11),(12) also hold for \(Y_{\alpha,\eta}\) and its infinite tail with the PD frequencies, conditional on P. In particular \(Y_{\alpha,\eta}\) finite almost surely; it is strictly positive almost surely because there is a positive ranked block mass and the conservative continuum fragmentation tree has a diffuse probability measure on leaves (a.s. not the one-point tree, hence positive height). Finite-block convergence and (12), letting k→∞, prove the weak limit (9). The moment bound in (9) is exactly (11). This proof does not require the distribution of the limiting maximum height to have a density.

## 4. Integrating the conditional limit against the mass law

For h→∞ through positive integers, put \(a_h=h^{1/\alpha}\), so \(a_h^\alpha=h\). Equations (5),(8),(9) give
\[
 h\Pr(h(A)\ge h)
 =h\sum_{m\ge1}\Pr(M=m)\Pr(Y_m\ge h/m^\alpha).
\tag{13}
\]
We justify the scaling integral rigorously, because replacing an infinite sum by a limiting distribution without uniform bounds would not suffice.

For any fixed \(0<\delta<L<\infty\), first restrict \(\delta a_h\le m\le L a_h\). By the Gamma ratio in (5), for every t in [δ,L] and integer m=\(\lfloor ta_h\rfloor\),
\[
 h a_h \Pr(M=m)\to
 \frac{\alpha}{\Gamma(1-\alpha)}t^{-1-\alpha},
\]
uniformly on such compact t intervals, since m→∞ uniformly. The conditional threshold \(h/m^\alpha\to t^{-\alpha}\), and weak convergence (9) implies
\(\Pr(Y_m\ge h/m^\alpha)\to\Pr(Y_{\alpha,\eta}\ge t^{-\alpha})\)
whenever the limiting Y has no atom at \(t^{-\alpha}\). The set of exceptional t is countable, as every probability law has only countably many atoms and \(t\mapsto t^{-\alpha}\) is injective. View the sum as the integral of the corresponding step functions constant on \([m/a_h,(m+1)/a_h)\), multiplied by a_h in their heights. They are uniformly bounded on compact t intervals using (5), probabilities≤1, and compact asymptotic; endpoint intervals contribute o(1). Thus dominated convergence proves that the restricted sum tends to
\[
 \frac{\alpha}{\Gamma(1-\alpha)}
 \int_\delta^L t^{-1-\alpha}
       \Pr(Y_{\alpha,\eta}\ge t^{-\alpha})\,dt.
\tag{14}
\]

For the missing large m tail use (5):
\[
 h\sum_{m>La_h}\Pr(M=m)\Pr(\cdots)
 \le h\Pr(M>La_h)\le C L^{-\alpha}.
\]
For the small m tail use (11) and Markov:
\[
 \begin{aligned}
 h\sum_{1\le m<\delta a_h}\Pr(M=m)\Pr(Y_m\ge h/m^\alpha)
 &\le C h^{1-p}
 \sum_{1\le m<\delta a_h}m^{\alpha p}\Pr(M=m)
 \le C\delta^{\alpha(p-1)}
 \end{aligned}
\tag{15}
\]
for sufficiently large h with δa_h≥1, since the mass bound in (5) is \(C(m+1)^{-1-\alpha}\). Here \(p>1/\alpha>1\), and \(h^{1-p}a_h^{\alpha(p-1)}=1\). Therefore taking δ↓0,L↑∞ establishes the full integral. Let z=t^(−α), so dz=−αt^(−1−α)dt. Then Tonelli and the standard nonnegative tail integral yield
\[
 \frac{\alpha}{\Gamma(1-\alpha)}
 \int_0^\infty t^{-1-\alpha}\Pr(Y_{\alpha,\eta}\ge t^{-\alpha})\,dt
 =\frac1{\Gamma(1-\alpha)}
 \int_0^\infty\Pr(Y_{\alpha,\eta}\ge z)\,dz
 =\frac{\mathbb E Y_{\alpha,\eta}}{\Gamma(1-\alpha)}.
\tag{16}
\]
Finiteness and positivity were proved in §3. This establishes (3) exactly, with no numerical approximation to the unknown continuum-height expectation.

## 5. Nonuniversality of the coefficient in the infinite-degree regime

Fix α∈(0,1), D=∞. We derive bounds uniform in η near one from the exact tilt of the continuum-scale companion. That proof gives for the finite AG first-split proportions \(s_i=n_i/m\), m=N−1, the density relative to the ranked sampled counts of \(\mathrm{PD}(\eta,\vartheta)\) with \(\vartheta=1-\alpha-\eta\):
\[
 C_N B_N(s),\qquad
 C_N=\frac{\Gamma(1-\eta)\Gamma(N-\alpha-\eta)}
            {\Gamma(2-\alpha-\eta)\Gamma(N-\eta)},\quad
 B_N(s)=1-\eta-\alpha+\alpha\sum_i\frac{s_i}{1+1/m-s_i}.
\tag{17}
\]
Every positive sampled fraction is at least 1/m, so
\[
 B_N(s)=1-\eta+
   \alpha\sum_i\frac{s_i(s_i-1/m)}{1+1/m-s_i}\ge1-\eta.
\tag{18}
\]
This identity also handles zero fractions (summands zero) and the trivial split. Uniformly for η in any fixed [η_0,1) near one and large N,
\[
 C_N(1-\eta)=
 \frac{\Gamma(2-\eta)}{\Gamma(2-\alpha-\eta)}
 \frac{\Gamma(N-\alpha-\eta)}{\Gamma(N-\eta)}
 \ge c_\alpha N^{-\alpha}.
\tag{19}
\]
The first ratio is continuous positive up to η=1 (denominator argument ≥1−α>0); for the second, the Gamma-ratio asymptotic is uniform over the indicated compact shifts, directly by the uniform Stirling expansion.

For the underlying PD paintbox masses \(S\), the same EPPF formula gives
\[
 \mathbb E\sum_i S_i^2=\Pr(\text{two samples in same block})
    =\frac{1-\eta}{1+\vartheta}
    =\frac{1-\eta}{2-\alpha-\eta}.
\]
Consequently for m iid paintbox draws the ranked empirical fractions satisfy
\[
 \mathbb E\sum_i s_i^2
 =\frac1m+\left(1-\frac1m\right)\frac{1-\eta}{2-\alpha-\eta}.
\tag{20}
\]
This follows by counting the m diagonal pairs and m(m−1) ordered distinct pairs of sample labels and dividing by m². The fraction in (20) tends to zero as η↑1. Choose η_0 sufficiently close to one and m_0 sufficiently large, depending only on α, so for all η∈[η_0,1) and m≥m_0 this expectation is ≤9/32. By Markov applied to \(\max_i s_i^2\le\sum_i s_i^2\),
\[
 \Pr_{\mathrm{paintbox}}(\max_i s_i\le3/4)\ge1/2.
\]
Combining with (17)–(19) gives the AG first-split macroscopic event lower bound
\[
 \Pr_{\mathrm{AG}}(\max_i n_i\le3N/4)\ge c'_\alpha N^{-\alpha},
\tag{21}
\]
uniformly over η∈[η_0,1), because m=N−1. The finite-tree height moment induction from the dimension companion uses only this bound and the base inequality H_N≤N; both these and the exponent/constants are now uniform in η. Explicitly for \(p>1/\alpha,\ q=\alpha p\),
the conditional subtree moment deficit uses \(\mathbb E\sum_i n_i^q\le N^q(1-aN^{-\alpha})\) with \(a>0\) depending only on α,p and (21). Minkowski yields \((\mathbb E H_N^p)^{1/p}\le1+C_p N^\alpha-C_pa/p\) and closing constants \(C_p\ge p/a\), enlarged by the same deterministic finite-size bound. Hence
\[
 \sup_{\eta\in[\eta_0,1),N\ge1}
  \mathbb E_{\eta}(H_N/N^\alpha)^p<\infty.
\tag{22}
\]
Passing N→∞ separately at each fixed η and using the already proven scaling limit gives
\(\sup_{\eta\in[\eta_0,1)}\mathbb E H_{\alpha,\eta}^p<\infty\).
No joint scaling theorem in varying η,N is claimed.

Now choose p so \(\alpha p\ge2\) (then p>1/α). Using (2) and conditioning on the independent outgrowth masses \(P\sim\mathrm{PD}(\eta,\theta=1-\alpha)\),
\[
 \mathbb E Y_{\alpha,\eta}^p
 \le \mathbb E H_{\alpha,\eta}^p\cdot
      \mathbb E\sum_i P_i^{\alpha p}
 \le C_{\alpha,p}\,\mathbb E\sum_i P_i^2
 =C_{\alpha,p}\frac{1-\eta}{2-\alpha}.
\tag{23}
\]
Again the last equality is exactly the two-sample EPPF probability, now at the different concentration θ rather than ϑ. Lyapunov's inequality yields \(\mathbb E Y_{\alpha,\eta}\le
[C_{\alpha,p}(1-\eta)/(2-\alpha)]^{1/p}\to0\).
Dividing by the fixed positive number Γ(1−α) proves (4). In particular, all sufficiently small positive γ make \(K_{\alpha,1-\gamma}<1/\alpha\). These are genuinely noncaterpillar models (η<1, all AG definitions apply), so the source's stronger universal coefficient cannot hold even after excluding its obvious degenerate boundary case. This does not contradict the source's desired O(1/h) or the exact full quenched dimensions, already proved; their exponent is correct throughout the noncaterpillar domain, but the coefficient is not universal.

## 6. Attribution, priority, and limitations

For D=3, α=1/2, the prior source Eq.(90) with integral term zero gives the critical binary recursion F_R=(1+F_{R-1}^2)/2, yielding tail∼2/R as in source Eq.(94). That special coefficient is already source-derived, not claimed new. Classical regular-variation/Breiman-type mixture reasoning is also prior. Main cited primary definitions and formulas: Stefánsson–Zohren arXiv:1202.5388v2 §4.2 (76), §4.3 (79), §5 (95) and sentence following it; primary original AG arXiv:1103.3445 Prop3.2 and finite tree Markov branching. Existing Pitman Ewens–Pitman EPPF (Pitman 2006 Combinatorial Stochastic Processes, Thm3.2/(3.6)), Haas–Miermont vertex-indexed fragmentation scaling theory arXiv:1003.3632 Theorem6 and height moment method Lemma33 are classical inputs explicitly credited. Source-specific factorization and scaling theorem in the companion, and finite-tree moment bounds in dimension companion, are necessary proved dependencies; this manuscript is a mathematical follow-on, not an independent proof of those full results.

Direct searches for AG outgrowth exact height coefficient, source conjecture (95), and full AG scaling/PD relation were performed in the companion work on December26, 2026, no matching conventional indexed result. Prior screen remains provisional; no new priority claim until specialist review, and no submitted or externally verified paper. This result identifies the coefficient by continuum-tree heights, not a closed elementary formula or a numerical table. We do not claim that all nondegenerate parameter choices differ from \(1/\alpha\); the established strict failure for every fixed α and sufficiently small positive γ is enough to disprove universality. The η→1 limit in (4) is an iterated limit (first h→∞ for each model), not uniform h-asymptotics in varying parameters. No general vertex-splitting, α=0 or planar-order claim.

