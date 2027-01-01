# Independent proofs for the central-pile conjecture: Poissonized edge expansion and single-gap variance mechanism

Blake Stone — January 1, 2027

## Abstract

Aldous and Diaconis's 1999 Conjecture 11 on patience sorting predicts, for the size \(S_n(i)\) of pile \(i\) in a uniformly random permutation and \(i\sim\theta\sqrt n\), \(0<\theta<2\), both
\[
 E S_n(i)\sim \theta\log(2/\theta)\sqrt n,\qquad
 \operatorname{Var}(S_n(i))=o(\sqrt n).
\]
Both assertions were already decided in the December 24, 2026 companion manuscripts [Mean24, Var24]. We give a new self-contained-in-its-dependencies route to their conclusions: for every such central-rank sequence,
\[
 \liminf_{n\to\infty} \frac{\operatorname{Var}(S_n(i))}{\sqrt n}>0.
\]
Unlike [Mean24], the mean proof does not require the separate stationary-gap monotonicity theorem: it combines Bornemann's 2024 unconditional Poissonized edge expansion with a uniform moment control for first-row birth gaps in Plancherel growth, obtained directly from the hook-length formula. That control is also the crucial tail device, avoiding any use of an unproved uniform-tail or analytic de-Poissonization hypothesis. For the variance, we preserve the earlier block-switch principle [Var24] but remove its dependence on a joint local adjacent-gap limit: we expose independent blocks of the original fixed-size iid uniform-card sequence using a single-gap estimate. A six-card local interchange leaves all final pile top cards exactly unchanged while changing the size of the selected pile by one. A quantitative upstream guard and a conditional skeleton preserve this undetectable fair bit through every subsequent block. There are order \(\sqrt n\) such opportunities in expectation in the central region. The variance objection is therefore a lower bound in the exact fixed-\(n\) ensemble, not an extrapolation from Poissonization, and even survives conditioning on the final vector of pile top cards. Both proofs are unconditional and need no December 24 companion theorem as an input. We make no first-resolution claim.

## 1. Exact source and theorem

Given a permutation of \(n\) distinct cards, patience sorting deals each successive card into the leftmost pile whose current top card is strictly larger; if none exists it creates a new pile to the right. Let \(S_n(i)\) be the number of cards ever dealt into pile \(i\), set to zero if that pile is not created. Since only the relative order matters, the uniform random permutation ensemble is exactly reproduced by \(n\) independent random variables uniform in \((0,1)\) in their arrival order. We use this latter form throughout.

David Aldous and Persi Diaconis [AD99], *Longest increasing subsequences: from patience sorting to the Baik–Deift–Johansson theorem*, Bulletin of the AMS 36 (1999), 413–432, actual Conjecture 11, printed p.427, states, as \(n\to\infty\), \(i\sim\theta n^{1/2}\), \(0<\theta<2\),
\[
 E S_n(i)=(\theta\log(2/\theta))n^{1/2}+o(n^{1/2}),
 \qquad \sigma^2[S_n(i)]=o(n^{1/2}).
 \tag{1}
\]
Their Theorem 12 establishes the integrated cumulative pile-size limit, not the individual-pile assertion (1). Their Proposition 9 on the same page supplies the exact mean representation and fixed-rank logarithmic asymptotics. The earlier 1993 notes [AD93] give the stationary drift-jump representation for the top-card ranks. The December 24, 2026 manuscripts [Mean24, Var24] already prove both conclusions (2) and (3) for the central-rank model, using separate stationary-gap monotonicity/local exponential-gap companions. In particular [Var24, Sections 3–4] uses an exact four-card endpoint-preserving switch, a conditional guard density argument, and an adaptive fair-bit transcript. The present companion gives independent gap asymptotics with no reliance on those manuscripts or their gap dependencies, and a six-card switch requiring only a single-gap estimate. The terminal-top conditional formulation (4) is also implicit in the earlier transcript and is not claimed as a first consequence.

**Theorem 1.** For every fixed \(0<\theta<2\) and every integer sequence \(i=i_n\) with \(i_n/\sqrt n\to\theta\),
\[
 \boxed{\displaystyle
   \frac{E S_n(i_n)}{\sqrt n}\longrightarrow
                      \theta\log(2/\theta),}
 \tag{2}
\]
and there exists \(c_\theta>0\), depending only on \(\theta\), such that
\[
 \boxed{\displaystyle
   \liminf_{n\to\infty}
       \frac{\operatorname{Var}(S_n(i_n))}{\sqrt n}
                       \ge c_\theta .}
 \tag{3}
\]
In fact let \({\cal T}_n\) be the terminal vector of all pile top cards (with absent piles padded by \(1\)). Then the stronger bound
\[
 \liminf_{n\to\infty}
     \frac{E[\operatorname{Var}(S_n(i_n)\mid{\cal T}_n)]}{\sqrt n}
                  \ge c_\theta
 \tag{4}
\]
holds, with the same construction of \(c_\theta\).

This independently re-establishes the true mean clause and false variance clause already obtained in [Mean24, Var24] for every central-rank sequence. We do not assert a matching upper bound on variance, a central-pile CLT, or failure of concentration of \(S_n(i_n)/\sqrt n\) in probability. A variance of order at least \(\sqrt n\) is quite compatible with a deterministic leading-scale normalized size. The earlier [AD93, Conjecture 16, p.23] asks specifically for \(L^1\) convergence of this normalized size; that distinct concentration question is not settled by the present result.

The only advanced asymptotic inputs in the proof of (2) are the classical Baik–Deift–Johansson longest-increasing-subsequence limit and the *unconditional Poissonized* expansion of Bornemann [B24, Theorem 4.1 and Eq. (4.6)]. We do not use its separate tameness hypothesis or its conjectural uniform-tail extension. The proof of (3)–(4) does not require any two-point last-passage asymptotics and uses no unverified modern theorem. An elementary weaker disproof of the variance clause, independent even of the 2024 expansion, is given at the end.

## 2. Exact top-card gaps and a uniform hook bound

Write \(T_i(m)\in(0,1]\) for the top card of pile \(i\) after \(m\) iid uniform cards, with the convention \(T_i(m)=1\) for absent piles, and \(T_0(m)=0\). These coordinates are nondecreasing in \(i\) and each is nonincreasing in \(m\). Set
\[
 G_i(m)=T_i(m)-T_{i-1}(m)\ge0 .
 \tag{5}
\]
Given the history through card \(m\), the next card is dealt into pile \(i\) precisely when it lies strictly between \(T_{i-1}(m)\) and \(T_i(m)\), up to probability-zero endpoints. Therefore
\[
 E S_n(i)=\sum_{m=0}^{n-1}E G_i(m),\qquad
 E[T_i(m)-T_i(m+1)\mid{\cal F}_m]=\tfrac12 G_i(m)^2.
 \tag{6}
\]
The second identity follows by integrating \(T_i(m)-z\) over that same uniform interval. It remains exact for absent piles: if both of the two relevant positions equal \(1\) the gap is zero, and when the next pile is created the top decreases from \(1\) to the new card. Formula (6) is the elementary conditional drift underlying the later guard estimate.

We now give a useful uniform bound for the second moment of \(G_i(m)\). This is stronger than a mere hydrodynamic description and holds at all ranks and times.

Consider the discrete Plancherel growth chain \(\Lambda_b\) of Young diagrams obtained by Robinson–Schensted insertion of successive iid continuous ranks. Its one-box transition is
\[
 p(\lambda,\mu)=\frac{f^\mu}{(|\lambda|+1)f^\lambda},
 \tag{7}
\]
where \(f^\lambda\) counts standard Young tableaux. Indeed the recording-tableau history for a uniform permutation prefix has probability \(f^\lambda/|\lambda|!\) for every particular recording tableau of shape \(\lambda\). The recording tableau at the next step extends the old recording tableau by one box. Taking the ratio of these probabilities gives (7), depending only on the shapes; this is the ordinary Plancherel growth law. Write
\[
 B_i=\min\{b:(\Lambda_b)_1=i\},\quad B_0=0,\qquad
 D_i=B_i-B_{i-1}.
 \tag{8}
\]
The widths grow by zero or one at each step and \(B_1=1\). Every fixed width is reached almost surely, for example by taking disjoint blocks of \(i\) consecutive iid ranks and looking for a block in increasing order.

For a shape \(\lambda\) of first-row length \(w=i-1\), its probability of extending that row in the next Plancherel step is at least \(1/i\). To check this directly, let \(h_{1j}\) denote the hook lengths of cells in that row, \(1\le j\le w\). Adding the end cell increases these hooks by exactly one, leaves every other old hook unchanged, and gives the new cell hook one. The hook-length formula in (7) therefore gives exactly
\[
 p(\lambda,\lambda+(1,0,\ldots))
    =\prod_{j=1}^{w}\frac{h_{1j}}{h_{1j}+1}
    \ \ge\ \prod_{j=1}^{w}
              \frac{w-j+1}{w-j+2}=\frac1i .
 \tag{9}
\]
Here the fraction \(h/(h+1)\) is increasing in \(h\), and \(h_{1j}\ge w-j+1\). For \(i=1\) the product is empty, giving probability one.

Applying this bound at every step until the next first-row birth, conditionally on the entire past, yields
\[
 \Pr(D_i\ge r\mid{\cal F}_{B_{i-1}})\le(1-1/i)^{r-1}
            \qquad(r\ge1).
 \tag{10}
\]
This holds also for \(i=1\), with its evident deterministic interpretation. The waiting time is thus stochastically dominated by a geometric random variable of success probability \(1/i\) on the positive integers. Consequently
\[
 E D_i\le i,\qquad E[D_i(D_i+1)]\le2i^2 .
 \tag{11}
\]

To relate (8) to the original card process, condition the first \(m\) iid uniforms on their increasing order statistics \(U_{(1)}<\cdots<U_{(m)}\). The permutation of their ranks in arrival order is uniform and independent of their actual ordered values. The top card of pile \(i\) is the least possible ending value of an increasing subsequence of length \(i\), by the usual patience-sorting induction. Its rank is thus the first label \(b\) such that the subpermutation restricted to labels \(1,\ldots,b\) has LIS length \(i\). By inversion of the uniform permutation, the joint law of these LIS lengths as \(b\) increases is that of LIS lengths of successive prefixes of an iid continuous sample through \(m\): inversion exchanges the value restriction and position restriction of a permutation diagram, preserving increasing paths. Therefore the top-card rank vector has exactly the law of \(B_i\) capped at \(m+1\), independently of the ordered values. Set \(U_{(0)}=0,U_{(m+1)}=1\). Jointly in \(i\), at each fixed \(m\),
\[
 T_i(m)\ \stackrel d=\ U_{(\min(B_i,m+1))},
 \tag{12}
\]
where the ordered uniforms are independent of the birth-index process. The rank \(i=0\) convention is also respected.

The uniform order-statistic spacings have the Dirichlet\((1,\ldots,1)\) distribution. The sum of any \(d\) of those \(m+1\) spacings has mean \(d/(m+1)\) and second moment \(d(d+1)/((m+1)(m+2))\), including a degenerate zero sum for \(d=0\) and the full sum for \(d=m+1\). This follows by integrating the constant density on the simplex, or from the elementary beta marginal of such a sum. Define
\[
 D_i^{(m)}=\min(B_i,m+1)-\min(B_{i-1},m+1).
\]
Then \(0\le D_i^{(m)}\le D_i\), so (11)–(12) give
\[
 \boxed{
 E G_i(m)=\frac{E D_i^{(m)}}{m+1}\le\frac{i}{m+1},
 \qquad
 E G_i(m)^2=\frac{E[D_i^{(m)}(D_i^{(m)}+1)]}{(m+1)(m+2)}
                   \le\frac{2i^2}{(m+1)(m+2)}.}
 \tag{13}
\]
These estimates do not presume any independence of the two top-card ranks. The fixed-time order-statistic representation and the corresponding moment transfer are already in [Var24, Section 2]. Here the hook bound (9) directly supplies the needed moments rather than deriving them from the separate stationary-gap second-moment theorem.

We also record the equivalent finite mean identity by summing (13)'s exact first equality. Since \(D_i^{(m)}\) counts the integers \(b\in\{0,\ldots,m\}\) where \(B_{i-1}\le b<B_i\), it follows that
\[
 E D_i^{(m)}=\sum_{b=0}^m \Pr(L_b=i-1),\qquad
 E S_n(i)=\sum_{b=0}^{n-1}(H_n-H_b)\Pr(L_b=i-1).
 \tag{14}
\]
Here \(H_b\) is the harmonic sum, \(H_0=0\), and \(L_b\) is the LIS length of a uniform \(b\)-permutation, including \(L_0=0\). The second equality is exactly [AD99, Proposition 9] after rearranging its sums. We credit that existing identity and the earlier moment-transfer method of [Var24]; the new direct estimate is the use of (9) to control the rank gap and thus its tails uniformly as \(i\) grows.

## 3. Sharp large-rank expected gap from the Poissonized expansion

Poissonize Plancherel growth with independent unit exponential holding times \(E_1,E_2,\ldots\) between successive insertion steps. Write
\[
 X_i=\Gamma_{B_i},\qquad
 \Gamma_b=E_1+\cdots+E_b,\quad X_0=0 .
 \tag{15}
\]
If \(N_u\) is the number of arrivals by time \(u\) on this same clock, the width at time \(u\) has the law of \(L_{N_u}\). For fixed \(u\), \(N_u\) is Poisson of mean \(u\), independent of the shape chain. Pathwise the interval during which the width is \(i-1\) is exactly \([X_{i-1},X_i)\). Define \(c_i=E D_i\). Conditioning on the independent clock and using gamma moments in conjunction with (11) gives
\[
 c_i=E(X_i-X_{i-1})
    =\int_0^\infty\Pr(L_{N_u}=i-1)\,du,\qquad
 E(X_i-X_{i-1})^2=E[D_i(D_i+1)]\le2i^2.
 \tag{16}
\]
This is also the stationary top-card gap in [AD93, Eq. (42)], but here only the Poissonized Young-diagram construction is used.

**Lemma 2.** As \(i\to\infty\),
\[
                           c_i\sim i/2 .
 \tag{17}
\]

*Proof.* Put \(l=i-1\) and \(r_l=l^2/4\). Let \(F\) be the GUE Tracy–Widom CDF, with its smooth probability density \(F'\). The classical Poissonized Baik–Deift–Johansson theorem [BDJ] states that for \(u\to\infty\)
\[
 \Pr\bigl((L_{N_u}-2\sqrt u)/u^{1/6}\le t\bigr)\ \longrightarrow\ F(t).
 \tag{18}
\]
We also need the following quantitative input. The actual *unconditional* Poissonized expansion in Bornemann [B24, Theorem 4.1 and Eq. (4.6)] implies, with truncation order \(m=0\),
\[
 \Pr(L_{N_u}\le j)=F(t_j(u))+O(u^{-1/3}),\qquad
                     t_j(u)=\frac{j-2\sqrt u}{u^{1/6}},
 \tag{19}
\]
uniformly as \(u,j\to\infty\) with \(t_j(u)\) in a fixed compact interval. Indeed his full remainder is \(u^{-1/3} O(e^{-t})\) at this order, uniformly in the indicated range. No deterministic-size expansion or uniform left-tail expansion is needed. In particular neither the separate tameness hypothesis for analytic de-Poissonization nor the Uniform Tails Hypothesis in his §7 enters (19).

Fix any \(A>0\) and restrict for the moment to
\[
 I_A(l)=[r_l-A r_l^{2/3},\,r_l+A r_l^{2/3}].
\]
For large \(l\) the interval is positive. Write \(u=r_l+y r_l^{2/3}\), \(|y|\le A\). Taylor expansion gives, uniformly on this interval,
\[
 t_l(u)=-y+O_A(r_l^{-1/3}),\qquad
 t_{l-1}(u)=t_l(u)-u^{-1/6}.
\]
Both arguments in (19) stay in a fixed compact interval. Subtract (19) at \(j=l-1\) from its value at \(j=l\), and Taylor expand the smooth \(F\) on that compact interval. This yields
\[
 \Pr(L_{N_u}=l)=u^{-1/6}F'(t_l(u))+O_A(u^{-1/3})
                \qquad(u\in I_A(l)).
 \tag{20}
\]
Thus after the change of variable \(y\),
\[
 \frac{1}{\sqrt{r_l}}\int_{I_A(l)}
           \Pr(L_{N_u}=l)\,du
          \longrightarrow \int_{-A}^{A}F'(-y)\,dy .
 \tag{21}
\]
The integrated error divided by \(\sqrt{r_l}\) is \(O_A(r_l^{-1/6})\); the coefficient of the leading integrand is \(r_l^{2/3}u^{-1/6}/\sqrt{r_l}\to1\). This computation explains why the order-zero Poissonized expansion suffices.

The missing tails in (21) cannot simply be bounded by integrating a one-point weak limit; the integral has an additional width scale. Instead use the complete occupation interval representation (16) and its second-moment bound. If \([X_{i-1},X_i)\) has positive length outside \(I_A(l)\), then \(X_{i-1}<r_l-A r_l^{2/3}\) or \(X_i>r_l+A r_l^{2/3}\). Consequently
\[
 \begin{split}
 \int_{[0,\infty)\setminus I_A(l)}\Pr(L_{N_u}=i-1)\,du
 &\le E\bigl[(X_i-X_{i-1})\,1_{E_A(l)}\bigr]\\
 &\le \sqrt2\,i\,\Pr(E_A(l))^{1/2},
 \end{split}
 \tag{22}
\]
where \(E_A(l)\) is the union of those two endpoint events. The first endpoint event is that the width has reached \(i-1=l\) by the left endpoint, and the second is that the width has not reached \(i=l+1\) by the right endpoint. By (18), continuity of \(F\), and the same centering computation at \(y=\pm A\),
\[
 \limsup_{l\to\infty}\Pr(E_A(l))
         \le 1-F(A)+F(-A).
 \tag{23}
\]
For the left term use \(\Pr(L_{N_{u_-}}\ge l)\), whose complement is the CDF at \(l-1\); its scaled argument tends to \(A\). For the right term use the CDF at \(l\), whose argument tends to \(-A\). Since \(F\) is a probability CDF the bound tends to zero as \(A\to\infty\).

Combine (16), (21)–(23), first at fixed \(A\) and then as \(A\to\infty\). Since \(\sqrt{r_l}=l/2\sim i/2\), the central contribution divided by \(i/2\) tends to one and the normalized upper bound of the tails tends to zero. This proves (17). \(\square\)

The role of the hook estimate is essential in (22). A fixed compact edge expansion plus unscaled tail probabilities alone would not give a sufficiently strong integral error on the growing window. The exact second-moment control of the occupation time makes this argument independent of the distant point-probability tails.

## 4. Transfer to the exact-size central pile mean

For \(i=i_n\) with \(i/\sqrt n\to\theta\), put \(s_*=\theta^2/4\in(0,1)\). Fix any sequence \(m=m_n\) with \(m/n\to s\in(0,1]\) and \(s\ne s_*\). If \(s>s_*\), the classical LIS law of large numbers \(L_m/\sqrt m\to2\) in probability gives \(\Pr(B_i>m)=\Pr(L_m<i)\to0\). On the complement of this event \(D_i^{(m)}=D_i\); on the event itself the difference is at most \(D_i\). Hence by (11)
\[
 0\le c_i-E D_i^{(m)}
           \le E[D_i1_{\{B_i>m\}}]
           \le \sqrt2\,i\,\Pr(B_i>m)^{1/2}=o(i).
 \tag{24}
\]
If \(s<s_*\), then \(\Pr(B_{i-1}\le m)=\Pr(L_m\ge i-1)\to0\), and \(D_i^{(m)}=0\) unless \(B_{i-1}\le m\) (the endpoint \(B_{i-1}=m+1\) also gives zero). Thus
\[
 E D_i^{(m)}\le \sqrt2\,i\,\Pr(B_{i-1}\le m)^{1/2}=o(i).
 \tag{25}
\]
Together with (13) and (17) this proves
\[
 \sqrt n\, E G_{i_n}(m_n)
   \longrightarrow
   \begin{cases}
       0,&0<s<s_*,\\
       \theta/(2s),&s_*<s\le1.
   \end{cases}
 \tag{26}
\]
Convergence on compact subintervals not containing \(s_*\) is uniform in the discrete time choice, by the subsequence characterization of uniform convergence and the continuity of the limiting functions there. In particular the positive branch gives a uniform lower bound on the mean gap in any closed macroscopic time interval strictly after the central pile's arrival threshold.

Apply the dominated convergence theorem to the step-function form of (26) on \([\epsilon,1]\) for any fixed sufficiently small \(\epsilon>0\); the bound \(E G_i(m)\le i/(m+1)\) from (13) gives a uniform bound for the rescaled integrand there. The omitted early times require a separate estimate. If \(m<i-1\) then \(D_i^{(m)}=0\); for other \(m\), the elementary union bound on increasing subsequences of length \(i-1\) gives
\[
 \Pr(L_m\ge i-1)\le \frac{\binom{m}{i-1}}{(i-1)!}
           \le \left(\frac{e^2 m}{(i-1)^2}\right)^{i-1}.
 \tag{27}
\]
For \(m\le\epsilon n\), choose \(\epsilon>0\) so small that for all large \(n\) the parenthesis is at most \(1/2\). By the bound in (25), now using (27) instead of the LLN, the sum of the early mean gaps is at most \(\sqrt2\,i\,(1+\log n)\,2^{-(i-1)/2}=o(\sqrt n)\). We can and do take \(\epsilon<s_*\).

Using (6), (26), and the Riemann-sum/dominated-convergence argument,
\[
 \begin{split}
 \lim_{n\to\infty}\frac{E S_n(i_n)}{\sqrt n}
 &=\int_{s_*}^1\frac{\theta}{2s}\,ds\\
 &=\theta\log(2/\theta).
 \end{split}
\]
This proves (2) in the original fixed-size ensemble. The only Poissonization was the auxiliary expression for the common rank-gap mean in Lemma 2; (12)–(27) give its exact transfer, not a formal de-Poissonization of a pile-size random variable.

## 5. Local six-card interchange with the same full final state

We now work only with the original \(n\) independent uniform cards, not with a Poisson number of cards. An endpoint-preserving local interchange will give variance that cannot be removed by future changes to the pile tops. The underlying idea, including an upstream guard and conditional fair bits, is the four-card argument of [Var24, Sections 3–4]. That construction requires an upper bound on the two adjacent gaps' sum in its good-state event, obtained there from a separate joint local-gap limit. Our six-card modification first places both relevant tops inside a band below the original target top, allowing the band width and good-state event to depend only on the single target gap.

Suppose at the start of a block the target pile \(i\) and its immediate left and right piles are present; \(i\ge2\). Write their initial top positions as
\[
 t_-=T_{i-1},\quad t_0=T_i,\quad t_+=T_{i+1},\qquad
 t_-<t_0<t_+.
\]
Choose a lower boundary \(\ell<t_-\), and consider the band \(I=(\ell,t_0)\). Suppose precisely six card values in the entire block lie in \(I\), and that they are
\[
             t_-<a<b<c<d<e<f<t_0 .
 \tag{28}
\]
The remaining block cards are outside \(I\), with their locations in the time sequence and their values fixed. The six designated values occur in one of two orders within the block:
\[
 \begin{array}{ll}
 \text{order A:}&e,f,b,a,d,c,\\
 \text{order B:}&e,f,d,b,a,c .
 \end{array}
 \tag{29}
\]
The designated values may be interleaved arbitrarily with outside-band cards. Suppose also that the first \(i-1\) piles, driven by the outside-band cards alone from their initial configuration, never have their \((i-1)\)-st top card below \(\ell\) at any step of the block. Call this the upstream guard condition. Because all six designated values exceed the initial \(t_-\) and all top cards are nonincreasing in time, they never enter a pile strictly left of \(i\) in any order. The upstream process is thus indeed the actual same process in either (29), driven just by the outside-band cards.

**Lemma 3.** Under these conditions the two orders in (29) yield exactly the same vector of all terminal pile top cards, and order B increases the within-block number of cards in pile \(i\) by one relative to order A.

*Proof.* Every outside-band value below \(\ell\) is assigned to a pile strictly left of \(i\), because the upstream guard guarantees \(T_{i-1}\ge\ell\). Values exactly at the boundary may be ignored and do not arise almost surely. Every outside-band value above \(t_0\) cannot modify pile \(i\) or any earlier pile, because their top values are at most \(t_0\).

Until the first two designated cards \(e,f\) have arrived, the two histories are identical. The first of these sets pile \(i\)'s top to \(e\), and the second sets pile \(i+1\)'s top to \(f\): before \(e\), there is no eligible outside value between \(t_-\) and \(t_0\), the upstream guard blocks jumps to \(i\) from below \(\ell\), and any value above \(t_0\) cannot modify \(i\). The same facts and \(f>e\) ensure the second goes to \(i+1\); that pile's top immediately before \(f\) exceeds \(t_0\), since all intervening outside values are either below \(\ell\) (left of \(i\)) or above \(t_0\). Now the tops of both \(i,i+1\) lie below \(t_0\). In either subsequent history, outside-band cards above \(t_0\) enter some higher pile, and those below \(\ell\) enter some lower pile. These assignments, including their effects on all higher and lower top cards, are identical in the two histories: for the high cards, both \(i,i+1\) are ineligible, and for the low cards the first eligible pile lies left of \(i\) in the common upstream history.

After the common first two cards, the four remaining designated cards have values below \(e<f\), above the upstream tops. In order A, \(b,a\) enter pile \(i\), and \(d,c\) enter pile \(i+1\), ending with tops \((a,c)\). In order B, \(d,b,a\) enter pile \(i\), and \(c\) enters pile \(i+1\), also ending with tops \((a,c)\). Hence all final pile tops and their presence/absence coincide, but the selected pile's count in order B is one larger. \(\square\)

The common two-card prefix \(e,f\) matters. It makes both affected piles ineligible for card values above the original \(t_0\), so interspersed higher values cannot transport the discrepancy into other piles. The guard is equally necessary: interspersed lower values cannot affect the target pile after its upstream neighbor has moved. We enforce the guard probabilistically below.

## 6. Uniformly many guarded blocks

Fix \(\theta\) and choose fixed \(s_0,s_1\) satisfying
\[
          \theta^2/4<s_0<s_1<1 .
\]
We will use consecutive blocks of \(L=\lfloor\varepsilon\sqrt n\rfloor\) cards, for a small constant \(\varepsilon>0\), starting near \(s_0 n\) and ending by \(s_1 n\). Constants below depend on \(\theta,s_0,s_1\), not on \(n\) or the time of the block. The rank \(i=i_n\) is fixed for the entire input of size \(n\). For all sufficiently large \(n\) it is at least two.

For every block start \(m\) in this interval, (13) and the uniform positive branch of (26) imply constants \(C_0<\infty,c_0>0\) such that
\[
       E[\sqrt n G_i(m)]\ge c_0,\qquad
       E[n G_j(m)^2]\le C_0\quad(j=i-1,i).
 \tag{30}
\]
The second bound also holds for every time step within these blocks, since their scaled times stay bounded away from zero. We can take \(c_0=\theta/(4s_1)\) for large \(n\).

Choose \(a_0>0\) small and \(b_0<\infty\) large so that
\[
 a_0\le c_0/4,\qquad C_0/b_0\le c_0/4 .
\]
For the nonnegative random variable \(Y=\sqrt n G_i(m)\), (30) gives
\[
 E[Y1_{\{a_0\le Y\le b_0\}}]\ge c_0-a_0-C_0/b_0
                                      \ge c_0/2.
\]
Since \(Y\le b_0\) on this event, its probability is at least \(c_0/(2b_0)\), uniformly in block starts. We may in addition require \(T_{i-1}(m)\ge r_0>0\) for some fixed \(r_0\), and \(T_{i+1}(m)<1\), with only an \(o(1)\) probability loss. Here is the justification of these two extra conditions. For any fixed \(x\in(0,1)\), the event \(T_j(m)\le x\) is the event that there is an increasing subsequence of length \(j\) among those cards at most \(x\). Their number is \(\operatorname{Bin}(m,x)\), and conditioned on that number their relative order is uniform. Hence if \(j/\sqrt n\to\theta\) and \(m/n\to s\in[s_0,s_1]\), the LIS LLN and the binomial LLN imply
\[
                  T_j(m)\ \longrightarrow\ \theta^2/(4s)
                                      \quad\text{in probability}.
 \tag{31}
\]
The limit lies strictly between zero and one. The condition that pile \(i+1\) exists itself has probability tending to one because \(L_m/\sqrt m\to2\) and \(i/\sqrt m<2\) in the limit. All these convergence statements are uniform on the time interval by compactness: any failing time subsequence has a further scaled-time limit \(s\in[s_0,s_1]\), to which the same argument applies. Taking \(r_0<\theta^2/(4s_1)\) gives the assertion.

Thus the following good initial event has uniformly positive probability \(g_0>0\) at every selected block start for large \(n\):
\[
 {\cal G}=\bigl\{
 T_{i-1}(m)\ge r_0,\quad T_{i+1}(m)<1,\quad
       a_0/\sqrt n\le G_i(m)\le b_0/\sqrt n
         \bigr\}.
 \tag{32}
\]
We fix, for example, \(g_0=c_0/(4b_0)\) after increasing the dimension threshold.

For a configuration on \({\cal G}\), choose a positive guard margin \(h_0=a_0/10\), and put
\[
 \ell=t_--h_0/\sqrt n,\qquad I=(\ell,t_0).
\]
For large \(n\) its endpoints lie in \((0,1)\), and its length is at most \((b_0+h_0)/\sqrt n\). In the interval \((t_-,t_-+a_0/\sqrt n)\), choose six adjacent ordered subintervals of common length \(a_0/(8\sqrt n)\); their rightmost endpoint is strictly below \(t_-+a_0/\sqrt n\le t_0\). Denote their respective random selected card values by \(a,b,c,d,e,f\).

Let \({\cal B}\) be the block event that exactly one of the \(L\) cards lies in each of these six subintervals and every other card lies outside the entire band \(I\). Conditional on the starting configuration, all \(L\) cards are independent uniform, so
\[
 \Pr({\cal B}\mid x)
 = (L)_6\left(\frac{a_0}{8\sqrt n}\right)^6
                (1-|I|)^{L-6},
 \tag{33}
\]
where \((L)_6=L(L-1)\cdots(L-5)\). For each fixed \(\varepsilon>0\), this quantity has a strictly positive lower bound \(p_\varepsilon>0\) uniformly in large \(n\) and good configurations: use \(L-5\ge\varepsilon\sqrt n/2\) and
\((1-|I|)^L\ge\exp[-2\varepsilon(b_0+h_0)]\) for large \(n\). The six values lie in (28). Conditional on \({\cal B}\), the relative temporal order of their subinterval labels is uniform among \(6!\) permutations, and is independent of the six occurrence positions, the selected values within the six subintervals, and the ordered list of the remaining \(L-6\) outside-band cards. These statements follow either from the product density of the \(L\) cards or by first sampling the six distinct labeled slots uniformly and then sampling each independent value in its prescribed interval or complement. In particular the probability of either of the two designated orders (29), jointly, is \(2/6!\).

It remains to ensure that the upstream guard is often satisfied *conditional on the rare event \({\cal B}\)*. An unconditioned union bound subtracting a merely \(O(\varepsilon)\) probability from (33), which may be of order \(\varepsilon^6\), would not suffice. The following conditional-law comparison corrects this issue.

Given the start \(x\in{\cal G}\) and \({\cal B}\), the ordered list of the \(L-6\) outside-band cards is iid uniform on \((0,1)\setminus I\). This law has density with respect to \(L-6\) unrestricted iid uniforms bounded above by
\[
 (1-|I|)^{-(L-6)}\le \exp[2\varepsilon(b_0+h_0)] .
 \tag{34}
\]
The upstream guard depends only on the start and that ordered list; it holds iff \(T_{i-1}\), driven by that list, has decreased by at most \(h_0/\sqrt n\) by its end, since the top card is nonincreasing. The six inside-band points never affect any pile before \(i\), regardless of their temporal order, because they all exceed the initial \(t_-\). Therefore this is precisely the guard needed for Lemma 3.

For the unrestricted auxiliary list, conditional on the start \(x\), let \(q(x)\) be the probability that pile \(i-1\)'s top decreases by more than \(h_0/\sqrt n\) in \(L-6\) fresh unrestricted iid uniform cards. The actual random starting configuration at time \(m\) is independent of such fresh cards and has its original law. By (6),(30), its unconditional expected decrease over these future cards is at most
\[
             \frac12 \sum_{j=0}^{L-7} E G_{i-1}(m+j)^2
                         \le \frac{C_0 L}{2n}.
\]
Markov's inequality gives
\[
 E q(x)\le \frac{C_0 \varepsilon}{2h_0}.
 \tag{35}
\]
By (34), if \(q_{\rm out}(x)\) denotes the conditional guard-failure probability under the outside-band law, then
\[
 E[1_{\cal G}\,q_{\rm out}(x)]
   \le e^{2\varepsilon(b_0+h_0)}
           \frac{C_0\varepsilon}{2h_0}.
 \tag{36}
\]
Choose the fixed \(\varepsilon>0\) so small that the right-hand side is at most \(g_0/2\). This bound is taken *before* multiplying by the common strictly positive lower probability of \({\cal B}\), so there is no competition with an \(\varepsilon^6\) small event. More explicitly, because the guard probability conditional on \({\cal B}\) depends only on the start and on the outside list, and the relative order event has conditional probability \(2/6!\) independently of both, the probability of a block satisfying all the following conditions:
\[
 {\cal G},\quad {\cal B},\quad \text{upstream guard},\quad
                   \text{order A or order B}
 \tag{37}
\]
is at least
\[
 \frac{2p_\varepsilon}{6!}\,
     E[1_{\cal G}(1-q_{\rm out}(x))]
 \ \ge\ \frac{p_\varepsilon g_0}{6!}
                  =:p_*>0 .
 \tag{38}
\]
This holds uniformly for every selected block start. We call a block satisfying (37) switchable. Its definition includes the two-order event but does not privilege either of the two equally likely orders.

## 7. Conditional skeleton and independent hidden bits

Take consecutive disjoint blocks with the common length \(L\) starting at card index \(\lceil s_0 n\rceil+1\), continuing while their end index is at most \(\lfloor s_1 n\rfloor\). Their number \(M_n\) is asymptotic to \((s_1-s_0)\sqrt n/\varepsilon\). We construct a partial exposure, called a skeleton, of the original full iid sequence. Its purpose is to leave precisely one fair bit hidden in each switchable block, even after all future input has been exposed.

First expose all cards before the first block. At the start of each block the full vector of pile top cards is thereby known from previous exposure; for subsequent blocks this will be true inductively because every hidden interchange preserves the entire terminal top vector.

If the start is not good, expose the block fully. If it is good, expose whether \({\cal B}\) occurs, and if it does not, expose the full block. On \({\cal B}\), expose the time positions of the six distinct inside-band values as an unordered six-element set, the sorted six actual values, and the outside cards with their full chronological information. These data determine the upstream guard without knowing the order of the six designated values. If the guard fails, expose that order as well. If it holds, expose only whether the order belongs to the two designated permutations (29). If not, expose the full order. If it does, leave which of the two orders occurred hidden.

Conditional on all the exposed data of this block and its starting top configuration, in a switchable block the remaining order is an exactly fair bit. This follows from the uniform order law after (33), since the guard is a function of the outside data and both choices are permitted by the order event. Lemma 3 says the entire ending top configuration of this block is independent of the choice of that bit. Thus the starting top configuration of the next block is again determined by the skeleton, without access to previous bits. Moreover all later raw cards are independent of the past raw cards, since the block boundaries were fixed before seeing any cards. Hence conditioning on all subsequent skeleton data cannot alter the conditional fairness or independence of the hidden bit.

For precision, this last assertion can also be phrased as an induction of conditional probability kernels. Conditional on the previous skeleton and all its hidden bits, a fresh block's raw \(L\)-card law is the original independent uniform law, and its exposure rule depends on the previous input only through the top configuration, which is already determined by the previous skeleton. Given the new skeleton part the new hidden bit, if any, is fair and independent of all previous bits. The new top configuration is again a deterministic function of the expanded skeleton by Lemma 3. This induction shows that, given the completed skeleton, the hidden bits for all switchable blocks are independent fair Bernoulli variables. This is a conditional independence statement, not an assertion that the indicators of switchability of different blocks are unconditionally independent. They need not be.

Expose all cards after the selected blocks as well, using the same initial-top observation. The skeleton now determines the entire terminal top-card vector \({\cal T}_n\), and all contributions to \(S_n(i)\) except the one-card differences from the switchable blocks. Indeed in a non-switchable block its full order was revealed; in a switchable block its start and exposed data determine the count for either order, whose difference is exactly one by Lemma 3. No difference can propagate to subsequent card assignments because the complete top configuration at its end is the same. Hence
\[
 S_n(i)=A(\mathrm{skeleton})+
       \sum_{\substack{\text{switchable}\\\text{selected blocks}}}
                                             \xi_j,\qquad
 \xi_j\mid\mathrm{skeleton}\ \text{independent Ber}(1/2),
 \tag{39}
\]
where \(A\) is a deterministic function of the skeleton choosing the order-A count as baseline in every switchable block.

Write \(Z_n\) for the number of switchable blocks. It is measurable with respect to the skeleton. Equation (39) gives the exact identity
\[
 \operatorname{Var}(S_n(i)\mid\mathrm{skeleton})=\frac{Z_n}{4}.
 \tag{40}
\]
Every block has probability at least \(p_*\) of being switchable by (38), with the original marginal law of its start, since the skeleton construction exposes rather than changes the raw distribution. Thus \(E Z_n\ge p_* M_n\). By the total variance formula,
\[
 \operatorname{Var}(S_n(i))\ge
                      E\operatorname{Var}(S_n(i)\mid\mathrm{skeleton})
          \ge \frac{p_* M_n}{4}.
 \tag{41}
\]
The same lower bound holds for \(E\operatorname{Var}(S_n(i)\mid{\cal T}_n)\), by applying the conditional total variance formula to the nested sigma-fields, because \({\cal T}_n\) is determined by the skeleton. Dividing by \(\sqrt n\) and using the number of blocks gives a strictly positive lower bound, for instance \(c_\theta=p_*(s_1-s_0)/(8\varepsilon)\) for a conservative dimension threshold. This proves (3)–(4) and the negative variance conclusion.

An exact diagnostic accompanies the paper: it generates many finite integer-valued analogues of the guarded interchange with distinct outside card values, arbitrary interleavings of the six designated cards, and pre-existing higher piles; it rejects cases in which the upstream guard fails and verifies exact equality of the complete terminal top vectors together with the one-card selected-pile count difference in every retained case. This is a sanity check of Lemma 3 only, not experimental evidence for the asymptotic variance theorem.

## 8. A weaker but elementary variance disproof without the edge expansion

We include a helpful strengthening of the independence of the negative result from modern inputs. Even without Bornemann's 2024 expansion, the variance clause of [AD99, Conjecture 11] is false, for a sequence approaching every prescribed central ratio \(\theta\). This follows from the same six-card switch and just the coarse LIS law of large numbers and the hook second-moment bound (13).

Fix \(\theta\in(0,2)\) and a small \(\delta_0>0\) with \(0<\theta-\delta_0<\theta+\delta_0<2\). Choose \(s_0>(\theta+\delta_0)^2/4\) and \(s_0<s_1<1\). For any fixed \(0<\delta\le\delta_0\), take the integer rank band \(J_n=(\lfloor(\theta-\delta)\sqrt n\rfloor,\lfloor(\theta+\delta)\sqrt n\rfloor]\) and its two extreme indices \(l_n,u_n\). At every selected block start time \(m\),
\[
 \sum_{i\in J_n} E G_i(m)=E(T_{u_n}(m)-T_{l_n}(m)).
\]
By (31) and boundedness of the tops, for \(m/n\to s\in[s_0,s_1]\) the right side tends to
\[
                 \frac{(\theta+\delta)^2-(\theta-\delta)^2}{4s}
                                =\frac{\theta\delta}{s}.
\]
For each fixed \(\delta\), uniformly over the time interval (by the compactness argument used for (31)), the mean of \(\sqrt n\,EG_i(m)\) over the ranks \(J_n\) is therefore bounded below by a fixed positive constant, for example \(\theta/(4s_1)\). Importantly this limiting bound is independent of \(\delta\) (the dimension threshold may depend on it), because \(|J_n|\sim2\delta\sqrt n\). The second moments (13) are bounded in rescaled units uniformly over the entire broad band of width \(\delta_0\). The existence and positive-position conditions for the neighboring piles follow uniformly in the broad band from the coarse LLN, by bounding with the extreme ranks and times. Consequently the same elementary argument proving (32) gives a positive lower bound on the **average** good-initial probability over \(i\in J_n\), with constants independent of fixed \(\delta\).

The upstream guard comparison (34)–(36) depends solely on the uniform second-moment bound and is valid for every rank in this band, with the same small \(\varepsilon\). Thus averaging (38) over ranks now yields that the average switchability probability is bounded below by a common positive constant. For each rank one performs its own separate skeleton construction (no simultaneous independence between ranks is asserted). Averaging (41) over the ranks yields
\[
 \frac{1}{|J_n|}\sum_{i\in J_n}\operatorname{Var}(S_n(i))
                                 \ge c\sqrt n
\]
for a constant \(c>0\) independent of fixed \(\delta\in(0,\delta_0]\), for sufficiently large \(n\) depending on \(\delta\). It follows that for each such fixed band there is an index with variance at least \(c\sqrt n\). Letting \(\delta\downarrow0\) along a deterministic sequence sufficiently slowly with \(n\), and choosing such an index for each sufficiently large \(n\), gives a sequence \(i_n/\sqrt n\to\theta\) along which the lower bound holds. Precisely, take \(\delta_j=\delta_0/j\), choose increasing dimension thresholds \(n_j\to\infty\) large enough for the bound at \(\delta_j\), and use that band when \(n_j\le n<n_{j+1}\). This shows the universal little-\(o\) assertion in (1) fails independently of any quantitative edge expansion. The main proof of Theorem 1 upgrades this to every central-rank sequence, including one prescribed in advance, by the unconditional input (19).

## References and scope

[AD99] David Aldous and Persi Diaconis, *Longest increasing subsequences: from patience sorting to the Baik–Deift–Johansson theorem*, Bulletin of the American Mathematical Society **36** (1999), 413–432, https://www.stat.berkeley.edu/users/aldous/Papers/me86.pdf . Actual Conjecture 11 p.427 asserts both clauses of (1). Proposition 9 p.427 is the exact finite mean identity (14), giving fixed-index logarithmic asymptotics; Proposition 10 concerns fixed-index fluctuation limits. Theorem 12 p.428 gives the integrated central-pile shape law. We do not claim these existing results as new.

[AD93] David Aldous and Persi Diaconis, *Patience Sorting, Longest Increasing Subsequences and a Continuous Space Analog of the Simple Asymmetric Exclusion Process*, unpublished notes (July 8, 1993), https://www.stat.berkeley.edu/~aldous/Research/OP/patience.pdf . Section 4.1, equations (41)–(42), contains the fixed-rank representation (15). The classical RSK, Young-tableau and hook-length framework is prior. We use that framework to derive a uniform gap bound, a different central-rank problem.

[Mean24] B. Stone, *The local mean profile of central patience-sorting piles: the expectation in Aldous–Diaconis Conjecture 11*, December 24, 2026. Immutable actual manuscript: https://github.com/blakestone-x/math/blob/5b47c3264f7249dc30b4d7d57bd3b64813e02031/Probability/Aldous-Diaconis-Conjecture11-Central-Pile-Expectation-20261224/paper.tex . It establishes (2), deriving the stationary mean-gap asymptotic from the separate monotonicity companion and applying Talagrand localization. We do not use that companion or claim this previous mean theorem as new.

[Var24] B. Stone, *Central patience-sorting pile sizes have variance at least of order square root of the deck size: a negative answer to the second assertion of Aldous–Diaconis Conjecture 11*, December 24, 2026. Immutable actual manuscript: https://github.com/blakestone-x/math/blob/5b47c3264f7249dc30b4d7d57bd3b64813e02031/Probability/Aldous-Diaconis-Conjecture11-Central-Pile-Variance-Disproof-20261224/paper.tex . It establishes (3) via the separately obtained adjacent local exponential-gap law, an exact four-card switch and its adaptive conditional fair-bit transcript. Its endpoint preservation also directly gives (4). The present proof reduces the gap requirements and proves the needed bounds independently.

[BDJ] Jinho Baik, Percy Deift and Kurt Johansson, *On the distribution of the length of the longest increasing subsequence of random permutations*, Journal of the American Mathematical Society **12** (1999), 1119–1178, arXiv:math/9810105, https://arxiv.org/pdf/math/9810105 . The Poissonized and deterministic-size Tracy–Widom convergence, and hence the coarse LLN, are classical inputs.

[B24] Folkmar Bornemann, *Asymptotic expansions relating to the distribution of the length of longest increasing subsequences*, Forum of Mathematics, Sigma **12** (2024), e36, DOI 10.1017/fms.2024.13, arXiv:2301.02022, https://arxiv.org/abs/2301.02022 . Actual published Theorem 4.1 and Eq. (4.6) give the Poissonized expansion with remainder \(u^{-(m+1)/3}O(e^{-t})\) for \(t\) bounded below and in the specified upper range, in particular uniformly on every compact real \(t\)-interval. We use it only at \(m=0\). In contrast, his Theorem 5.1 and further precise de-Poissonized expansions invoke a separate tameness hypothesis, and his §7 discusses an additional Uniform Tails Hypothesis. Neither is assumed or invoked here. The hook-moment occupation argument (22) avoids the need for a uniform expansion in the tails.

[PL] Mikołaj Marciniak, Łukasz Maślanka and Piotr Śniady, *Poisson limit theorems for the Robinson–Schensted correspondence and for the multi-line Hammersley process*, Advances in Applied Mathematics **145** (2023), 102478, arXiv:2005.13824, https://arxiv.org/abs/2005.13824 . Their local bulk Poisson limits concern the Hammersley particle configuration or Plancherel-growth increments in a different limiting regime; we do not identify those local limits with central-pile-size fluctuations.

The exact recent reported proofs of Chen's fixed-size LIS log-concavity conjecture (Yupeng Li, arXiv:2610.36483v1, and Ernest X. W. Xia, arXiv:2610.18235v1, the latter for sufficiently large size) are mathematically adjacent. Neither is a hypothesis of the present paper: the direct unconditional Poissonized expansion, hook bound, and exact capped order-statistic transfer suffice. No claimed solution of the general Chen conjecture is needed.

The already published conclusions in Theorem 1 are re-established by a distinct proof with fewer specialized dependencies, not claimed as newly solved conjectures. The conditional-top bound (4) also follows from the transcript in [Var24]. The distinct results here are the independent analytic proof of the large-rank mean gap (17), the elementary uniform geometric rank-gap moment estimate (9)–(13), the corresponding simplified single-gap route to the variance lower bound, and the broad-band elementary disproof in Section 8. The all-rank stationary joint density/infinite spatial-memory and sharp temporal-mixing results for the separate fixed-rank drift-jump process are not needed here. The conjectured \(o(\sqrt n)\) variance is negated by a rigorous lower bound; we do not claim an exact variance asymptotic. No simulation, numerical approximation, or conditional unpublished asymptotic theorem is used to establish the main theorem.

The targeted comparison recovered both December 24 proofs [Mean24, Var24], the original central-pile question, its cumulative and fixed-rank antecedents, and related local Plancherel/Hammersley results. We make no first proof claim for either central-pile conclusion, and specifically credit the previously established endpoint-preserving switch and conditional-guard mechanism. These claims are restricted to the exact iid-uniform-card (uniform-permutation) model.
