# Complete sharp annealed moment orders for Poisson–Dirichlet subset-sum neighborhoods

January 2, 2027. The preceding logarithmic-spectrum and saturation papers determine the exact power exponent of every positive moment of the neighborhood of a Poisson–Dirichlet binary subsum set, and the exact additional logarithmic factor in the strict saturated moment range. We complete the remaining regimes. In the nonsaturated range there is no additional logarithmic loss. At the moment transition the exact logarithmic factor is \((\log(1/r))^{-1/2}\). At the critical Poisson–Dirichlet intensity itself every positive moment has this same logarithmic order; above it the moments tend to a strictly positive limit. The proof uses exact finite crossing events of the GEM residual process, weighted collision estimates, and the classical two-ended random walk ballot theorem. This is a continuous normalized Poisson–Dirichlet result; the discrete multiplication-table problem and its classical logarithmic factor are credited, not newly claimed.

## 1. Exact statement

Use the GEM construction with independent exponential increments \(E_i\) of rate \(\theta>0\), residuals \(R_j=\exp(-\sum_{i\le j} E_i)\), masses \(W_j=R_{j-1}-R_j\), \(R_0=1\). Their subsum set is \(K_\theta=\{\sum_i\epsilon_i W_i:\epsilon_i\in\{0,1\}\}\), a compact subset of \([0,1]\), and \(V_\theta(r)=|(K_\theta)_r|\) is the length of its closed \(r\)-neighborhood on the real line. Write \(b=\log2\), \(a_*=1/b\). For \(0<\theta<a_*\), put
\[
 D_\theta=a_*\log(a_*/\theta)-a_*+\theta,\qquad
 \kappa_\theta=\log(a_*/\theta)/b.
\]
For every fixed \(\theta>0,q>0\) one has, as \(r\downarrow0\) and \(t=\log(1/r)\to\infty\),
\[
 \mathbb E_\theta V_\theta(r)^q\asymp_{\theta,q}
 \begin{cases}
 r^{q-\theta(2^q-1)},&0<\theta<a_*,\ 0<q<\kappa_\theta,\\
 r^{D_\theta}t^{-1/2},&0<\theta<a_*,\ q=\kappa_\theta,\\
 r^{D_\theta}t^{-3/2},&0<\theta<a_*,\ q>\kappa_\theta,\\
 t^{-1/2},&\theta=a_*,\\
 1,&\theta>a_* .
 \end{cases} \tag{1}
\]
In the last case the moment converges to \(\mathbb E|K_\theta|^q>0\).
Here \(\asymp\) means upper and lower bounds by positive finite constants, not an assertion of a limiting prefactor.

The strict saturated third line is already proved in [S], the preceding saturation parent, and is imported with full credit. The supercritical fifth line follows directly from Peres–Simon–Solomyak, Proposition 1.2(a) and following PD remark, credited in [P], the logarithmic-spectrum parent; their result states positive Lebesgue measure almost surely, and monotone neighborhood convergence and bounded convergence give the assertion. We prove the first, second, and fourth lines. No additional theorem about the arithmetic convergence rate or integer divisor counts is asserted.

## 2. Prefix estimates and exact crossing events

We recall from [S] a deterministic finite-prefix inequality and its exact collision calculation. For \(U_i=e^{-E_i}\), let \(F_m\) be the finite labelled subsum set of the first \(m\) masses, and put
\[
 C_m=2^{-m}\#\{(\epsilon,\eta)\in(\{0,1\}^m)^2:
                |x_\epsilon-x_\eta|\le2R_m\},
 \qquad x_\epsilon=\sum_{i\le m}\epsilon_iW_i .
\]
The labels are counted even if some sums coincide. Since \(F_m\subset K_\theta\), applying Cauchy–Schwarz to the sum of interval indicators with centers \(x_\epsilon\) and radius \(R_m\) gives
\[
 V_\theta(R_m)\ge 2R_m 2^m/C_m. \tag{2}
\]
For each first differing location \(h=m-k\), \(0\le k<m\), put \(R'_k=\prod_{i=h+1}^mU_i\). The collision condition for each fixed pair of the trailing bits, after orienting the first difference positively, is
\[
 |1/U_h-(1-D)|\le2R'_k,\qquad -1\le D\le1, \tag{3}
\]
where \(D\) depends only on the trailing bits and multipliers. Let \(A_h\) be the fraction of the \(2^{2k}\) trailing bit pairs satisfying (3). All common prefix bits cancel; swapping the trailing labels handles the opposite first-difference orientation. Therefore exactly
\[
 C_m=1+\sum_{h=1}^m 2^{m-h}A_h.
 \tag{4}
\]
Under any auxiliary rate \(a>0\), \(U_i\) has density \(a u^{a-1}\) on \((0,1)\). Equation (3) forces \(U_h\ge1/4\); there its density is bounded, and \(u\mapsto1/u\) has absolute derivative at least 1. Integrating \(U_h\) conditional on the tail multipliers yields
\[
 A_h>0\implies U_h\ge1/4,\qquad
 \mathbb E_a[A_h\mid U_{h+1},\ldots,U_m]\le C_a R'_k . \tag{5}
\]
The conditional expectation is unaffected by earlier multipliers, since \(A_h\) depends only on \(U_h,\ldots,U_m\).

When \(a<a_*\), choose \(s\in(0,1)\) small so that \(\rho=2^s a/(a+s)<1\), which is possible because the derivative at zero of its logarithm is \(b-1/a<0\). Conditional Jensen and (5) give the uniform level estimate
\[
 \mathbb E_a(2^k A_h)^s \le C_a^s \rho^k. \tag{6}
\]
We will need this estimate on rare finite crossing events, not merely the unconditional bounded fractional moment.

Let \(t>0\), \(r=e^{-t}\), fix \(\delta=1/2\), and write \(T_m=\sum_{i\le m} E_i\). Define for each \(m\)
\[
 B_m=\{1\le E_m\le2,\quad t\le T_m\le t+\delta\}.
 \tag{7}
\]
These are pairwise disjoint events on the infinite sequence: if \(B_m\) holds then \(T_{m-1}\le t+\delta-1<t\) and \(T_m\ge t\), and almost surely no \(T_j=t\). Thus \(m\) is uniquely the first arrival after \(t\). We will restrict (7) further, preserving disjointness. On (7) one has
\[
 e^{-\delta}r\le R_m\le r,\qquad
 V_\theta(r)\ge 2e^{-\delta}r\,2^m/C_m. \tag{8}
\]
The exact likelihood ratio on the first \(m\) increments, from auxiliary rate \(a\) back to rate \(\theta\), is
\[
 L_{m,a,\theta}=(\theta/a)^m e^{(a-\theta)T_m}. \tag{9}
\]
We use it separately on prefix-measurable good-event restrictions of (7). Even if a bound concerns the infinite subsum set, its lower proxy (8) depends only on the selected prefix; neither an infinite product likelihood nor independence of collision and crossing events is presumed.

The following elementary gamma estimates will be used. For a fixed rate \(a\), the sum of \(\ell\) exponential increments has density \(a^\ell x^{\ell-1}e^{-ax}/(\ell-1)!\), \(x>0\). Its supremum is \(O_a((1+\ell)^{-1/2})\) for \(\ell\ge1\), by evaluating the mode at \((\ell-1)/a\), using Stirling (the \(\ell=1\) density is bounded by \(a\)). Also uniformly when \(|x-\ell/a|\le C\sqrt\ell\), for each fixed \(C\), the density is \(\asymp_{a,C}\ell^{-1/2}\) for large \(\ell\). Indeed its ratio to the density at \(\ell/a\) is \((1+a(x-\ell/a)/\ell)^{\ell-1}e^{-a(x-\ell/a)}\); the logarithm stays bounded uniformly in that range by the Taylor bound for \(\log(1+y)-y\) with \(|y|\ll\ell^{-1/2}\). The density at \(\ell/a\) is comparable to \(\ell^{-1/2}\) by the two-sided Stirling estimate. Thus the probability of a fixed interval of positive length whose whole interior lies in this central range is bounded below and above by constants times \(\ell^{-1/2}\).

## 3. Strict nonsaturated moments

Assume \(0<\theta<a_*\) and \(0<q<\kappa_\theta\). Put \(a=\theta2^q<a_*\). Let \(\mathcal M_t\) be all positive integers \(m\) with \(|m-at|\le\sqrt t\). For large \(t\), this set has \(\asymp\sqrt t\) elements, all \(m\asymp_a t\). Under rate \(a\), the final increment condition \(1\le E_m\le2\) has fixed positive probability. Conditional on its value, the other \(m-1\) exponential increments have unchanged gamma-sum distribution, and the window \(t\le T_m\le t+\delta\) is at distance \(O_a(\sqrt m)\) from their mean. The gamma bounds just proved imply
\[
 c_a m^{-1/2}\le\mathbb P_a(B_m)\le C_a m^{-1/2}
 \qquad(m\in\mathcal M_t). \tag{10}
\]
All constants are uniform over this window of \(m\).

We claim
\[
 \mathbb E_a[C_m^s\mathbf1_{B_m}]\ll_a m^{-1/2} \tag{11}
\]
with \(s,\rho\) from (6). For each level \(k=m-h\le m/2\), condition on \(U_h,\ldots,U_m\). The other \(h-1=m-k-1\) increments are independent exponentials and, for large \(m\), number at least \(m/2-1\). In order that \(B_m\) hold their sum must lie in a specified interval of length \(\delta\). The conditional probability is \(O_a(m^{-1/2})\), uniformly in the fixed multipliers, by the gamma density bound (if the interval has no positive part the probability is zero). Since \(A_h\) is determined by the fixed multipliers, (6) gives
\[
 \mathbb E_a[(2^kA_h)^s\mathbf1_{B_m}]
       \ll_a m^{-1/2}\rho^k \quad(k\le m/2).
\]
For \(k>m/2\), drop \(B_m\) and use (6), giving \(O_a(\rho^k)\). Subadditivity of \(x^s\) on sums of nonnegative terms and (4),(10) now imply (11), after summing a geometric series and its exponentially small tail. This proves a bound on the conditional collision count without any assumption that the sumset and its stopping event are independent.

Choose \(H\) fixed and sufficiently large by (10)–(11) and Markov, so
\[
 \mathbb P_a(B_m\cap\{C_m\le H\})\ge c'_a m^{-1/2}
 \qquad(m\in\mathcal M_t).
 \tag{12}
\]
On this good event (8) gives a lower bound \(c_Hr2^m\) for \(V(r)\). As \(a/\theta=2^q\), multiplying its \(q\)-power by (9) cancels the bit-count factor exactly:
\[
 (c_Hr2^m)^q L_{m,a,\theta}
 =c_H^q r^q e^{(a-\theta)T_m}
 \ge c_H^q r^{q-(a-\theta)}, \tag{13}
\]
since \(a>\theta\) and \(T_m\ge t\). Summing the expectations of these finite-prefix lower bounds over the disjoint events (12), using \(\#\mathcal M_t\asymp\sqrt t\) and \(m\asymp t\), yields \(\mathbb E_\theta V_\theta(r)^q\gg_{\theta,q}r^{q-(a-\theta)}\). For the upper bound the single crossing cover of [P] gives pathwise \(V_\theta(r)\le6r 2^{N(t)}\), where \(N(t)\sim\operatorname{Poisson}(\theta t)\). Its \(q\)-moment is at most \(6^q r^q e^{\theta t(2^q-1)}\). Since \(a-\theta=\theta(2^q-1)\), this proves the first line of (1).

## 4. A uniform bridge bound for the centered exponential walk

In the next two regimes the auxiliary rate is \(a=a_*=1/b\). For fixed \(m\), use the reversed centered walk
\[
 Z_j=\sum_{\ell=1}^j(b-E_{m+1-\ell}),\quad 0\le j\le m .
\]
Its increments have mean zero, variance \(b^2\in(0,\infty)\), and a continuous nonlattice density. For \(k=m-h\) one has \(e^{Z_k}=2^kR'_k\) exactly.

The classical one-sided survival bound (7) of [S] follows from Addario-Berry and Reed, actual author PDF https://problab.ca/louigi/papers/ballot.pdf , printed p.3 Lemma 3(iii): for a centered finite-variance nondegenerate walk the chance of staying above \(-h\) for \(\ell\) steps is \(O((1+h)/\sqrt\ell)\), uniformly \(h\ge0\). It applies equally to the reflected increments. We also use their actual Theorem 1 (same author PDF printed p.3, denominator \(n^{3/2}\)) in its nonlattice lower-bound case:
\[
 \mathbb P\{x\le S_n<x+A,\ S_i>0\ (1\le i<n)\}
       \ge c_{A,X}\,\max(x,1)/n^{3/2}
       \quad(0<x\le\sqrt n), \tag{14}
\]
for any fixed \(A>0\). The source's assumptions are exactly centered finite positive variance and acceptable window \(A\), which for nonlattice means any \(A>0\). In our uses \(A=\delta=1/2\), \(x\asymp\sqrt n\) and the upper numerical condition \(x\le\sqrt n\) is ensured below by choosing a sufficiently small fixed window. The one-sided survival is due to the cited earlier Pemantle–Peres work; no first ballot theorem is claimed. We cite the author-hosted version for (14), since the extracted February 2008 arXiv text may omit the numeral 3 in the denominator.

We give an elementary upper bridge estimate with both initial and terminal barriers variable. If the walk starts at \(z\le L\), must stay at most \(L\) for \(\ell\) steps, and must end in a fixed interval \([y,y+A]\) with \(y+A\le L\), then
\[
 \mathbb P(\text{these requirements})
 \le C_{a,A}(1+L-z)(1+L-y)/(1+\ell)^{3/2}.
 \tag{15}
\]
For \(\ell\ge6\), split increments into three consecutive blocks of comparable lengths. The first block stays below barrier \(L-z\) relative to zero, costing \(O((1+L-z)\ell^{-1/2})\) by the reflected survival bound. The last block reversed stays above \(y-L\), since the terminal position is at least \(y\) and every prior position at most \(L\); it costs \(O((1+L-y)\ell^{-1/2})\). These block constraints are independent. Given their full increments, the middle sum must lie in a specified interval of length \(A\), costing \(O_{a,A}(\ell^{-1/2})\) by the gamma density upper bound in §2 (a sum of centered increments has a translated reflected gamma density). This proves (15) after dropping other constraints. Bounded \(\ell\) including zero is covered by enlarging \(C\). All bounds are uniform in \(z,L,y\).

Two consequences used below follow by partitioning the possible position \(Z_k\) into strips \([L-j-1,L-j]\), \(j\ge0\), and applying (15) with start zero, barrier \(L\ge0\), fixed strip width 1. For \(k\ge1\) the probability of each strip and \(\max_{i\le k}Z_i\le L\) is at most \(C(1+L)(2+j)/(1+k)^{3/2}\). Multiplying by the bound \(e^{-j}(2+j)\) on \(e^{Z_k-L}(1+L-Z_k)\) in that strip and summing yields
\[
 \mathbb E_a[e^{Z_k-L}(1+L-Z_k)\mathbf1_{\{\max_{i\le k} Z_i\le L\}}]
 \le C(1+L)/(1+k)^{3/2} . \tag{16}
\]
For \(k=0\) this holds directly, since \(Z_0=0\). In particular for \(L=0\) the bound is \(C(1+k)^{-3/2}\).

## 5. The moment transition \(q=\kappa_\theta\)

Suppose \(0<\theta<a_*\), \(q=\kappa_\theta>0\), and use \(a=a_*=\theta2^q\). Fix \(0<c_1<c_2\) sufficiently small that \(c_2<\sqrt a/4\), for example \(c_2=\min(1,\sqrt a)/8,\ c_1=c_2/2\). Let \(\mathcal M_t^-\) be all positive integers \(m\) with
\[
 v=t-bm\in[c_1\sqrt t,c_2\sqrt t].
\]
It has \(\asymp\sqrt t\) elements, \(m\asymp_a t\), \(v\asymp\sqrt m\). In addition for sufficiently large \(t\), \(v+C\le\sqrt{m-1}\) for any fixed \(C\), since \(v\le c_2\sqrt t\) and \(m/t\to a\). Define the prefix restrictions
\[
 B_m^-=\{1\le E_m\le2,\ Z_m\in[-v-\delta,-v],\
                           \max_{j\le m}Z_j\le0\}.
\]
These imply \(B_m\) because \(Z_m=bm-T_m\) and \(v=t-bm\). They are pairwise disjoint over \(m\).

We show
\[
 \mathbb P_a(B_m^-)\gg_a (1+v)m^{-3/2}\asymp_a m^{-1}
 \tag{17}
\]
uniformly in the indicated window. Condition on the first reversed increment \(E_m\in[1,2]\), so \(z_1=b-E_m\) belongs to a fixed negative interval. The reflected walk of the remaining \(m-1\) independent increments must be positive at all intermediate times and end in \([v+z_1,v+z_1+\delta]\); such an event puts the actual reversed walk no higher than \(z_1<0\) before its specified negative endpoint. The starting point of that terminal interval is positive, comparable to \(v\), and at most \(\sqrt{m-1}\) for all sufficiently large \(t\) uniformly in \(E_m\). The lower ballot bound (14) therefore gives \(\gg_a (1+v)m^{-3/2}\). The first-increment interval itself has a fixed positive probability; integration proves (17). Endpoint conventions do not matter because all these finite sums have continuous distributions.

We need the corresponding collision estimate
\[
 \mathbb E_a[C_m\mathbf1_{B_m^-}]\ll_a (1+v)m^{-3/2}.
 \tag{18}
\]
The identical label term 1 in (4) contributes at most this order by (15), starting at zero, barrier \(0\) and terminal interval \([-v-\delta,-v]\). For the level \(h=m-k\), condition on its tail multipliers, so the reversed walk up to \(k\) is given, and call \(z=Z_k\). If \(A_h>0\) then \(U_h\ge1/4\), and the next increment \(b+\log U_h\) lies in \([-b,b]\). On \(B_m^-\) the position \(z'\) after it is nonpositive; \(|z'|\le|z|+b\). The remaining \(m-k-1\) increments are independent of the conditioned data and \(U_h\). By (15) the probability that this tail stays below zero and ends in the specified absolute terminal interval is at most \(C(1+|z|)(1+v)/(m-k)^{3/2}\). Incompatible current positions give zero. Dropping the extra restriction on \(E_m\) only helps this upper bound. Integrate \(U_h\) using (5), and use (16) with \(L=0\):
\[
 \begin{split}
 \mathbb E_a[2^k A_h\mathbf1_{B_m^-}]
 &\le \frac{C(1+v)}{(m-k)^{3/2}}\,
     \mathbb E_a[e^{Z_k}(1+|Z_k|)\mathbf1_{\{\max_{i\le k}Z_i\le0\}}]\\
 &\le \frac{C(1+v)}{(m-k)^{3/2}(1+k)^{3/2}} .
 \end{split}
\]
This includes \(k=0\) and an empty remaining block at \(k=m-1\) by the bounded cases of (15),(16). The convolution sum over \(0\le k<m\) is \(O(m^{-3/2})\): split at \(m/2\), take out the large-denominator factor, and sum the remaining convergent \(j^{-3/2}\) series. Together with (4) this proves (18).

Choose \(H\) sufficiently large, independently of \(m\) and \(t\), so (17)–(18) and Markov imply
\(\mathbb P_a(B_m^-\cap\{C_m\le H\})\gg_a (1+v)m^{-3/2}\).
On this event, (13) applies unchanged because \(a=\theta2^q\). At the boundary \(q-(a-\theta)=D_\theta\) by \(q=\log(a_*/\theta)/b\) and \(a_*=1/b\). Summing over the \(\asymp\sqrt t\) disjoint \(m\), each good event has probability \(\gg t^{-1}\), hence
\[
 \mathbb E_\theta V_\theta(r)^q\gg_{\theta,q} r^{D_\theta}t^{-1/2}.
\]
The matching upper order is already proved in [S] using the reverse drawdown survival bound at the exact threshold \(q=\kappa_\theta\). This proves the second line of (1).

## 6. Critical intensity \(\theta=a_*\)

For the critical case no intensity change is needed. Keep \(a=\theta=a_*\) and the same \(c_1,c_2,\delta\) as in §5. Let \(\mathcal M_t^+\) be all positive integers \(m\) satisfying
\(v=bm-t\in[c_1\sqrt t,c_2\sqrt t]\).
Again it has \(\asymp\sqrt t\) elements with \(m\asymp t,\ v\asymp\sqrt m\), and \(v+C\le\sqrt{m-1}\) for all large \(t\) and any fixed \(C\). Define
\[
 B_m^+=\{1\le E_m\le2,\ Z_m\in[v-\delta,v],\
                              \max_{j\le m}Z_j\le v\}.
\]
These imply (7) and are disjoint in \(m\).

Their probabilities obey
\[
 \mathbb P_a(B_m^+)\gg_a(1+v)m^{-3/2}\asymp_a m^{-1}.
 \tag{19}
\]
To verify this, condition again on the negative first reversed position \(z_1=b-E_m\) belonging to a fixed negative interval. Read the remaining \(m-1\) increments in their **opposite** order and require their partial sums to be strictly positive at each intermediate time, with terminal sum in \([v-\delta-z_1,v-z_1]\). This is a positively ending nonlattice walk with terminal interval start comparable to \(v\) and at most \(\sqrt{m-1}\); hence by (14) the chance is \(\gg_a (1+v)m^{-3/2}\), uniformly in the first increment. Translating this event back into the original reversed order, each partial sum of the remaining increments is at most their total (subtract the corresponding positive suffix sum). The full path after its first negative position thus stays at most its terminal position \(Z_m\le v\), and \(0\le v\) covers the initial zero as well. Its terminal position is in \([v-\delta,v]\) by construction. The fixed first increment interval again has positive probability, proving (19).

The required collision variable here is **rescaled** by \(e^{-Z_m}\):
\[
 \mathbb E_a[C_m e^{-Z_m}\mathbf1_{B_m^+}]
       \ll_a (1+v)m^{-3/2}. \tag{20}
\]
On \(B_m^+\), \(e^{-Z_m}\le e^{\delta-v}\). The identical-label term is bounded by (15) as in the preceding case, even before multiplication by this factor (which is at most one for large \(t\)). For a first-difference level \(k=m-h\), conditioned on its tail, put \(z=Z_k\) and \(w=v-z\) on the event that the path so far remains below \(v\). Then \(w\ge0\). On \(A_h>0\) the next step has size at most \(b\); for any compatible new position \(z'\le v\) its barrier distance \(v-z'\le w+b\). The remaining path must stay below \(v\) and end in \([v-\delta,v]\). By (15) its conditional probability is at most \(C(1+w)/(m-k)^{3/2}\), since its terminal barrier distance is bounded by \(\delta\). Integrating \(U_h\) by (5) therefore bounds
\[
 \mathbb E_a[2^k A_h e^{-Z_m}\mathbf1_{B_m^+}]
 \le\frac{C}{(m-k)^{3/2}}\,
 \mathbb E_a[e^{Z_k-v}(1+v-Z_k)\mathbf1_{\{\max_{i\le k}Z_i\le v\}}]
 \le \frac{C(1+v)}{(m-k)^{3/2}(1+k)^{3/2}},
\]
where we absorbed \(e^\delta\) into the constant and used (16) at \(L=v\). The same estimates cover \(k=0,m-1\). Summing using (4) and the same convolution bound proves (20).

By (19)–(20) choose a fixed \(H\) so that
\[
 \mathbb P_a(B_m^+\cap\{C_m e^{-Z_m}\le H\})
      \gg_a(1+v)m^{-3/2}\asymp_a m^{-1}.
\]
On this event, \(R_m\le r\) from (7) and (2) give
\[
 V_a(r)\ge 2R_m2^m/C_m=2e^{Z_m}/C_m\ge2/H .
\]
Consequently for every fixed \(q>0\), summing these disjoint good events over \(\mathcal M_t^+\) gives \(\mathbb E_a V_a(r)^q\gg_{a,q}t^{-1/2}\). This shows why the critical intensity differs from the strictly subcritical saturated intensity: the ending height can be a positive order-\(\sqrt t\) fluctuation, and the correct collision scale is correspondingly exponential in that height.

For the upper estimate use the all-intermediate-times cover (4) of [S] at \(t=bn\). The centered integer walk \(S_j=j-N(bj)\) has iid increments \(1-\operatorname{Poisson}(1)\), and
\[
 V_a(e^{-bn})^q\le6^q e^{-qb\max_{0\le j\le n}S_j}.
\]
Its maximum \(M\) is a nonnegative integer. The one-sided survival bound gives \(\mathbb P(M\le u)\le C(1+u)n^{-1/2}\) for integers \(u\ge0\). Summing the bound for point probabilities against \(e^{-qbu}\) yields \(\mathbb E V_a(e^{-bn})^q\ll_q n^{-1/2}\). Arbitrary large \(t\) follows by \(n=\lfloor t/b\rfloor\) and radius monotonicity, exactly as in [S]. This proves the fourth line of (1) and completes the entire moment-order classification.

## 7. References and scope

[P] *Exact annealed fractal moment exponents for Poisson–Dirichlet subset-sum sets*, January 2, 2027, immutable a3edfac7402f72d7a552cb5c1a8e6b83cf1b478b, Probability/ArratiaPeresSimonSolomyak-Ford-PoissonDirichletSubsumSets-ExactAnnealedFractalMomentExponents-RankedGapSummabilityPhase-20270102/proof.md. The exact logarithmic exponent, PSS dimension and nullity transfer are imported and credited, not claimed anew.

[S] *Exact logarithmic saturation of the Poisson–Dirichlet neighborhood spectrum and critical gap energy*, January 2, 2027. Immutable 78438ca5fdf4b2370c32d6e7c5b08c27d85b33f0, Probability/ArratiaPeresSimonSolomyak-Ford-AddarioBerryReed-PoissonDirichletSubsumSets-LogarithmicBallotRefinement-CriticalGapEnergy-20270102/proof.md; the strict saturated third line of (1), all critical expected gap sums, and exact finite-prefix collision formula are imported. The present proof completes the missing sharp **moment-order** and critical-intensity neighborhood regimes, not another claim of the already published gap-energy endpoints.

L. Addario-Berry and B. Reed, *Ballot theorems for random walks with finite variance*, actual author-hosted PDF https://problab.ca/louigi/papers/ballot.pdf , printed p.3 Theorem 1 and Lemma 3, arXiv:0802.2491. The nonlattice lower bound (14) has factor \(\max(x,1)/n^{3/2}\) uniformly \(0<x\le\sqrt n\), window \(A>0\); both this and the classical one-sided survival upper bound are fully credited. The February 2008 arXiv extraction appears to lack the numeral 3 in the denominator; the actual author-hosted PDF prints it correctly and is our source. Our upper bridge estimate (15) is the direct elementary three-block specialization with gamma density.

Peres–Simon–Solomyak, arXiv:math/0502200v1, Proposition 1.2 and immediately following Poisson–Dirichlet remark: exact almost sure dimension and threshold, especially positive measure for \(\theta>a_*\). Ford, Ann. Math. 168 (2008), 367–433, and Pemantle–Peres–Rivin, *Four random permutations conjugated by an adversary generate S_n with high probability*, Theorem 1.7, are fully credited for the analogous discrete exponent and multiplication-table logarithmic behavior.

Current direct targeted literature and broad WRS/AIRR screening as in [P],[S] found classical adjacent results and discrete analogues, not this normalized continuous all-\(\theta,q\) moment-order classification. Fresh own tree and direct scope receipts pending. No first ballot, PSS dimension, or discrete multiplication-table claim. The statement is sharp order, not an asymptotic leading prefactor.

Independent cold mathematical verification pending.
Final Director and Combinatorics independently cold HARD on the full 23,545-byte mathematical manuscript; both directly reopened the author-hosted Addario–Berry–Reed Theorem 1, printed p. 3, verifying the nonlattice acceptable window and exact n^{3/2} denominator. They independently reconstructed the disjoint first crossing, conditional central gamma and fractional collision estimates, both shifted endpoint ballot selections, variable-barrier future convolution, rescaled critical collision and positive sausage, finite prefix tilt and all upper bounds. Director also independently checked current canonical tree 78438ca5fdf4b2370c32d6e7c5b08c27d85b33f0, broad Poisson–Dirichlet/subsum/annealed/moment/fractal aliases: the two exact pinned parents are the only matching paths; no exact missing-regime duplicate. Fresh 08:38 UTC direct raw WRS14,045/AIRR5,368 both HTTP200 title sweep of Poisson–Dirichlet, subsums, achievement sets found unrelated Gibbs cluster, integer prescribed subsum and Cantor constructions only. No mathematical edits after cold audits.
