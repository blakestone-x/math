# Exact logarithmic saturation of the Poisson–Dirichlet neighborhood spectrum and critical gap energy

January 2, 2027. We strengthen the preceding exact annealed logarithmic moment exponent theorem for normalized Poisson–Dirichlet subsum sets. In the strict saturated moment regime the exact order has the additional factor \((\log(1/r))^{-3/2}\), obtained by using **all** intermediate GEM residual covers rather than only the terminal one and applying the two-ended centered random-walk ballot bound at a changed Poisson intensity. A matching lower bound uses exchangeable cyclic shifts at a negative terminal sum, a finite-prefix collision estimate conditional on a two-ended ballot event, and an exact finite-prefix change of intensity. For \(\theta=1\) this proves finiteness of the expected complementary-gap power sum exactly at the annealed critical exponent \(1-D\), where \(D=1-(1+\log\log2)/\log2\). At smaller parameters \(0<\theta\le1/(2\log2)\) the critical energy instead diverges, by a finite-prefix collision estimate, a second finite-prefix tilt, and at the transition a centered backward survival argument. The analogous classical \(-3/2\) logarithmic factor in Ford's discrete multiplication-table problem is fully credited; no new discrete arithmetic claim is made.

## 1. Statements and parent theorem

Use the definitions of the annealed-spectrum parent: independent exponential increments of rate \(\theta>0\), arrival times \(T_j\), residuals \(R_j=e^{-T_j}\), binary subsum set \(K_\theta\) of masses \(W_j=R_{j-1}-R_j\), and \(V_\theta(r)=|(K_\theta)_r|\) on the real line. Put \(b=\log2\) and \(a_*=1/b\). For \(\theta<a_*\) write
\[
 D_\theta=I_\theta(a_*)=a_*\log(a_*/\theta)-a_*+\theta>0,
 \qquad \kappa_\theta=\log(a_*/\theta)/b>0 .
\]
The parent proves the exact logarithmic exponent \(\Lambda_\theta(q)\) of \(\mathbb EV_\theta(r)^q\), equal to \(D_\theta\) for \(q\ge\kappa_\theta\), and equal to \(q-\theta(2^q-1)\) for \(0<q\le\kappa_\theta\). Its critical expected gap-power threshold for \(0<\theta<a_*\) is \(\alpha_\theta=1-\Lambda_\theta(1)\), with finiteness above and divergence below. It left equality undecided.

**Theorem 1 (exact saturated logarithmic order).** If \(0<\theta<a_*\), then, for all \(0<r<1/2\),
\[
 \mathbb E_\theta V_\theta(r)^q
 \asymp_{\theta,q} r^{D_\theta}(1+\log(1/r))^{-3/2}
   \qquad(q>\kappa_\theta), \tag{1}
\]
and at \(q=\kappa_\theta\) the upper bound holds with exponent \(-1/2\) on the logarithmic factor. The matching lower bound in (1) actually holds for every \(q>0\) (its power exponent is optimal only for saturated orders). No matching logarithmic estimate at \(q=\kappa_\theta\) is asserted.

**Theorem 2 (complete critical energy classification).** Let \((G_i)\) be the ranked lengths of complementary intervals of \(K_\theta\) inside \([0,1]\), which sum to one almost surely when \(\theta\le a_*\). Then
\[
 \begin{array}{ll}
 0<\theta\le a_*/2:\quad&
       \mathbb E_\theta\sum_i G_i^{\alpha_\theta}=\infty,
       \qquad \alpha_\theta=\theta;\\[1mm]
 a_*/2<\theta<a_*:\quad&
       \mathbb E_\theta\sum_i G_i^{\alpha_\theta}<\infty,
       \qquad \alpha_\theta=1-D_\theta .
 \end{array} \tag{2}
\]
At \(\theta=a_*\) the threshold is \(\alpha_\theta=1\) and the power sum is exactly 1, trivially. In particular for \(\theta=1\), the strict inequalities of the parent and the second line of (2) give the complete criterion
\[
 \mathbb E_1\sum_i G_i^\alpha<\infty
 \quad\Longleftrightarrow\quad
 \alpha\ge 1-D
 \qquad(\alpha>0), \tag{3}
\]
where \(D=0.08607133\ldots\). The previously credited almost sure dimension \(\log2\) is not the critical value for the expectation.

## 2. A maximal covering bound over intermediate times

Let \(t=\log(1/r)>0\) and \(N(s)=\#\{j:T_j\le s\}\), a rate-\(\theta\) Poisson process. For every \(0\le s\le t\), choose \(m=N(s)+1\), so \(R_m<e^{-s}\). (At the exceptional equality times the strict next-arrival convention still gives \(T_m>s\).) The \(2^m\) labelled sums over the first \(m\) bits cover \(K_\theta\) after adjoining intervals of length \(R_m\). Therefore, since \(r\le e^{-s}\),
\[
 V_\theta(r)\le 2^m(R_m+2r)\le 6\,e^{-s+bN(s)}.
\]
This is true pathwise for **every** \(s\le t\) simultaneously. Although the cover can use a first arrival beyond \(s\), its size bound depends only on \(N(s)\), and so is determined up to the deterministic horizon \(t\). Thus
\[
 V_\theta(r)\le6e^{-M_t},
 \qquad M_t=\sup_{0\le s\le t}\{s-bN(s)\}. \tag{4}
\]
Since \(s=0\) gives zero, \(M_t\ge0\). This all-times minimum cover is stronger than the single terminal stop of the parent.

## 3. Centered Poisson walk ballot estimate and tilted expectation

It suffices first to take \(t=bn\), \(n\) a positive integer. Under the auxiliary rate \(a_*=1/b\), the increments \(N(bj)-N(b(j-1))\) are iid \(\operatorname{Poisson}(1)\). Set
\[
 S_j=j-N(bj),\quad M_n^d=\max_{0\le j\le n} S_j,\quad H_n=M_n^d-S_n.
\]
This is a centered integer random walk with variance 1 and iid increments; \(M_n^d,H_n\) are nonnegative integers. Equation (4) gives \(V_\theta(e^{-bn})^q\le6^q e^{-bqM_n^d}\). All quantities on the right are functions of the Poisson process on \([0,bn]\). On this finite time interval the likelihood ratio between rate \(\theta\) and rate \(a_*\) is
\[
 \frac{d\mathbb P_\theta}{d\mathbb P_{a_*}}
 =(\theta/a_*)^{N(t)} e^{-(\theta-a_*)t}
 =e^{-D_\theta t+\kappa_\theta b S_n}. \tag{5}
\]
The ratio follows from the Poisson count density, since conditional on the count the ordered arrival times in the interval have identical uniform-order-statistic law at each rate. The identity in the last expression uses \(N(t)=n-S_n\) and the definitions in §1. We apply this change of measure only to the finite-horizon upper bound, not to the infinite subsum set itself. Combining (4)–(5),
\[
 \mathbb E_\theta V_\theta(e^{-bn})^q
 \le 6^q e^{-D_\theta bn}
 \mathbb E_{a_*}\exp[-b(q-\kappa_\theta)M_n^d-b\kappa_\theta H_n].
 \tag{6}
\]

We recall the classical uniform one-sided survival estimate for a centered finite-variance nondegenerate random walk \(Z_j\):
\[
 \mathbb P\{\min_{j\le \ell} Z_j\ge-h\}
       \le C(1+h)/\sqrt{\ell}\qquad(h\ge0,\ \ell\ge1). \tag{7}
\]
One direct primary source is Addario-Berry and Reed, *Ballot theorems for random walks with finite variance*, arXiv:0802.2491v2, printed p.3 Lemma 3(iii): for \(T_h=\min\{j:Z_j<-h\}\), \(\mathbb P(T_h\ge \ell)\le C\max(h,1)/\sqrt{\ell}\). Their Lemma 3 credits Pemantle–Peres (1995). Apply it also to the reflected walk, which has the same centered finite-variance hypotheses. The shift between \(T_h>\ell\) and \(T_h\ge\ell\) can only strengthen the stated upper bound. Only this classical survival estimate is imported.

For clarity we prove the exact two-sided refinement needed, including its uniform dependence on heights. For integers \(u,v\ge0\), the event \(\{M_n^d=u,\ H_n=v\}\) implies
\(S_n=u-v,\ S_j\le u\) for every \(j\). Divide the increments into three consecutive disjoint blocks whose lengths differ by at most 1, assuming \(n\ge6\). On the first block the walk \(S_j\) starts at zero and stays at most \(u\), an event of probability \(\ll(1+u)n^{-1/2}\) by (7) applied to \(-S\). On the last block, read its increments backwards, giving the centered walk \(S_n-S_{n-j}\); it starts at zero and stays at least \(-v\) because \(S_{n-j}\le u,\ S_n=u-v\). This costs at most \(C(1+v)n^{-1/2}\) by (7). These two events depend on disjoint increment blocks and are independent. Conditional on all increments of both these blocks, the middle block sum must take a specific integer value in order that \(S_n=u-v\). Its distribution is the block length minus an independent Poisson variable of that mean. Every point mass of \(\operatorname{Poisson}(\ell)\) is \(O(\ell^{-1/2})\), by the ratio of consecutive point masses (maximum at \(\lfloor\ell\rfloor\)) and Stirling's lower factorial estimate. Thus this last requirement costs \(O(n^{-1/2})\), uniformly in the conditioned block sums. Dropping other global constraints only enlarges the event. We have proved
\[
 \mathbb P_{a_*}\{M_n^d=u,\ H_n=v\}
   \le C(1+u)(1+v)n^{-3/2}\qquad(u,v\ge0).
 \tag{8}
\]
The same bound after increasing \(C\) holds for the finitely many small \(n\). No nonlattice ballot theorem or exact bridge independence is required.

For \(q>\kappa_\theta>0\), insert (8) and sum the two convergent geometric-polynomial series:
\[
 \mathbb E_{a_*}e^{-b(q-\kappa_\theta)M_n^d-b\kappa_\theta H_n}
 \le Cn^{-3/2}
 \sum_{u\ge0}(1+u)e^{-b(q-\kappa_\theta)u}
 \sum_{v\ge0}(1+v)e^{-b\kappa_\theta v}
 \ll_{\theta,q} n^{-3/2}. \tag{9}
\]
If \(q=\kappa_\theta\), only the drawdown factor remains. The drawdown \(H_n=\max_{0\le j\le n}(S_j-S_n)\) has the law of \(\max_{0\le j\le n}(-S_j)\) by reversing all increments. Thus \(\mathbb P(H_n\le v)\le C(1+v)n^{-1/2}\) by (7). Bounding individual point probabilities by this cumulative bound and summing the geometric weight yields \(O_\theta(n^{-1/2})\) in (6).

Finally for arbitrary \(t\) sufficiently large, take \(n=\lfloor t/b\rfloor\). Since neighborhood volume is nondecreasing in radius, \(V(e^{-t})\le V(e^{-bn})\). The difference \(t-bn\) lies in \([0,b)\), so \(e^{-D_\theta bn}\ll_\theta e^{-D_\theta t}\) and \(n\asymp1+t\). Bounded small \(t\) follows from \(V(r)\le1+2r\), after increasing constants. This proves the upper half of (1) including its boundary variant. The matching lower estimate follows in §7.

## 4. Finiteness at the strict saturated critical gap exponent

When \(a_*/2<\theta<a_*\) we have \(1>\kappa_\theta\), and \(0<D_\theta<1\). The parent identifies the energy
\[
 Z_\alpha=\sum_iG_i^\alpha
\]
as finite in expectation if and only if \(\int_0^{1/2}r^{\alpha-2}\mathbb E V_\theta(r)\,dr<\infty\), for \(0<\alpha<1\). Explicitly \(V(r)=2r+\sum_i\min(2r,G_i)\) almost surely, and each integral of the latter minimum is comparable to \(G_i^\alpha\) by direct integration. The exterior term is harmless. At \(\alpha=1-D_\theta\) use (1) with \(q=1\); the integral near zero is bounded by
\[
 C\int_0^{1/2}\frac{dr}{r(1+\log(1/r))^{3/2}}<\infty.
\]
This proves the second line of (2). Notice why merely knowing a logarithmic exponent, or just the single terminal Poisson bound, cannot establish this endpoint convergence.

## 5. Divergence at the critical energy in the strict nonsaturated regime

Now assume \(0<\theta<a_*/2\), and set \(\alpha=\alpha_\theta=\theta\), \(a=\theta+\alpha=2\theta<a_*\). In particular \(0<\alpha<1\). We require a finite-prefix separation estimate under rate \(a\), which we prove directly instead of assuming independent random subset sums.

Let \(U_i=e^{-E_i}\) have density \(a u^{a-1}\) on \(0<u<1\) under \(\mathbb P_a\); thus \(R_m=\prod_{i=1}^m U_i\), \(W_i=R_{i-1}(1-U_i)\). For binary labels \(\epsilon\in\{0,1\}^m\) denote their finite sums by \(x_\epsilon=\sum_{i=1}^m\epsilon_i W_i\), allowing any accidental equal values to be counted with their labels. Define
\[
 C_m=2^{-m}\#\{(\epsilon,\eta)\in(\{0,1\}^m)^2:
       |x_\epsilon-x_\eta|\le2R_m\}.
 \tag{10}
\]
It is at least one due to identical labels. We claim there exist \(s\in(0,1)\) and \(B_a<\infty\) such that \(\sup_m\mathbb E_a C_m^s\le B_a\).

For a pair first differing at \(h\), \(1\le h\le m\), let \(k=m-h\), \(R'_k=\prod_{i=h+1}^mU_i\) (empty product 1), and normalize the contribution after \(h\) relative to \(R_h\). Conditional on all multipliers other than \(U_h\), the normalized difference (after swapping the two labels if necessary) divided by \(R_{h-1}\) equals
\(1-U_h+U_h D\), where \(D\in[-1,1]\) depends only on the tail multipliers and tail bits. The pair is counted precisely if
\[
 |1/U_h-(1-D)|\le2R'_k. \tag{11}
\]
If this holds then \(1/U_h\le (1-D)+2R'_k\le4\), so \(U_h\ge1/4\). On \([1/4,1]\) the density \(a u^{a-1}\) is bounded by a constant depending on \(a\). The map \(u\mapsto1/u\) has derivative of absolute value at least 1 there, so the preimage of the interval in (11) has length at most \(4R'_k\). For each pair of tail bit strings the conditional chance over \(U_h\) is therefore at most \(C(a)R'_k\), uniformly in everything else. Define \(A_h\) as the fraction of the \(2^{2k}\) tail bit pairs satisfying (11) with the leading sign chosen positive. The identical average for the opposite leading sign follows by swapping the tail labels. Then
\[
 \mathbb E_a[A_h\mid U_i,\ i\ne h]\le C(a)R'_k .
\]
The prefix labels provide \(2^{h-1}\) choices, and the first difference provides two orientations. Thus normalization by \(2^m\) gives exactly
\[
 C_m=1+\sum_{h=1}^m 2^{m-h} A_h . \tag{12}
\]
For \(0<s<1\), Jensen conditional on the other multipliers gives
\[
 \mathbb E_a[(2^kA_h)^s]\le C(a)^s 2^{ks}\mathbb E_a(R'_k)^s
    =C(a)^s\left(\frac{2^s a}{a+s}\right)^k. \tag{13}
\]
The ratio in parentheses is less than 1 for sufficiently small \(s>0\): its logarithm is \(sb-\log(1+s/a)\) with strictly negative derivative \(b-1/a<0\) at zero. Choose such an \(s<1\). Since \((\sum x_i)^s\le\sum x_i^s\) for nonnegative \(x_i\), (12)–(13) give the claimed bounded fractional moment and hence uniform tightness. This proof does not require independence of the \(A_h\)'s.

Let \(F_m\) be the finite subsum set and \(f_m=\sum_\epsilon \mathbf1_{[x_\epsilon-R_m,x_\epsilon+R_m]}\). Then
\(\int f_m=2R_m 2^m\) and \(\int f_m^2\le 2R_m 2^m C_m\), by (10). Cauchy–Schwarz on its support, which is exactly \((F_m)_{R_m}\), gives
\[
 V_a(R_m)\ge |(F_m)_{R_m}|
       \ge \frac{2R_m\,2^m}{C_m}. \tag{14}
\]
More importantly the deterministic inequality holds for any rate and realization, using only \(F_m\subset K\).

Fix \(u_0\in(0,1)\), for instance \(u_0=1/2\). Under \(\mathbb P_a\), \(\mathbb P_a(U_m\le u_0)=u_0^a>0\) uniformly \(m\). Choose \(H\) finite so large that \(B_a/H^s\le u_0^a/2\). Then for the prefix-measurable event
\(B_m=\{C_m\le H,\ U_m\le u_0\}\) we have
\[
 \mathbb P_a(B_m)\ge u_0^a/2. \tag{15}
\]
No independence between the last increment and collision count is presumed.

For a realization under rate \(\theta\), integrate over the disjoint intervals \([R_m,R_{m-1}]\) (overlap only at endpoints), which partition \((0,1]\) because \(R_m\to0\) almost surely. By monotonicity of \(V_\theta\) in its radius and (14),
\[
 \begin{split}
 \int_{R_m}^{R_{m-1}} r^{\alpha-2}V_\theta(r)\,dr
 &\ge \frac{2R_m2^m}{C_m}
       \frac{R_m^{\alpha-1}-R_{m-1}^{\alpha-1}}{1-\alpha}\\
 &=\frac{2}{1-\alpha}\,R_m^\alpha 2^m
             \frac{1-U_m^{1-\alpha}}{C_m}\\
 &\ge c_{\theta,H,u_0}\, R_m^\alpha 2^m\,\mathbf1_{B_m},
 \end{split} \tag{16}
\]
with a strictly positive constant. Now the finite density of the first \(m\) increments under rate \(a=\theta+\alpha\) divided by the corresponding density under \(\theta\) is
\[
 (a/\theta)^m e^{-\alpha T_m}=2^m R_m^\alpha
\]
because \(\alpha=\theta\). Hence for the prefix-measurable event in (15),
\[
 \mathbb E_\theta[R_m^\alpha 2^m\mathbf1_{B_m}]
       =\mathbb P_a(B_m)\ge u_0^a/2. \tag{17}
\]
Taking expectations in (16) and summing over all \(m\) by Tonelli shows that the expected integral \(\int_0^1 r^{\alpha-2}V_\theta(r)\,dr\) is infinite. The portion \(r\in[1/2,1]\) is bounded deterministically using \(V\le1+2r\). Thus the parent's exact energy equivalence proves \(\mathbb E_\theta Z_\alpha=\infty\), the first line of (2). The strict assumption \(a<a_*\) is used exactly in (13); at \(a=a_*\) it fails for every \(s>0\). The following separate critical argument handles that case.

## 6. The transition endpoint \(\theta=a_*/2\): centered backward survival

Let now \(\theta=a_*/2\), \(\alpha=\theta\), and \(a=2\theta=a_*\). The exact density identity (17), radial integral bound (16), finite collision identity (12), and conditional expectation
\[
 \mathbb E_a[A_h\mid U_i,\ i\ne h]\le C(a)R'_k,\qquad
 A_h>0\ \Longrightarrow U_h\ge 1/4
 \tag{18}
\]
remain valid, without requiring the fractional ratio in (13) to be less than 1.

For a fixed prefix length \(m\), under \(\mathbb P_a\) read its multipliers in reverse order and put
\[
 Z_j=\sum_{\ell=1}^{j}(b+\log U_{m+1-\ell}),\quad 0\le j\le m.
\]
This is a centered nondegenerate finite-variance real random walk: \(-\log U\) is exponential of rate \(a_*=1/b\), so each increment has mean zero and variance \(b^2\). For \(k=m-h\), \(e^{Z_k}=2^kR'_k\).

Choose constants \(0<u_1<u_0<1/2\), and define the finite-prefix event
\[
 E_m=\{u_1\le U_m\le u_0,\ \max_{0\le j\le m}Z_j\le0\}.
\]
On the first multiplier condition, the initial step lies in the fixed strictly negative interval \([b+\log u_1,b+\log u_0]\). The remaining \(m-1\) increments are independent centered increments. By the classical one-sided survival lower bound, applied to their reflected walk starting at zero and requiring its minimum to be nonnegative, their probability of staying nonpositive is \(\gg_a m^{-1/2}\). This is Addario-Berry–Reed, actual Lemma 3(i) of the same cited paper, with \(h=0\) (apply their \(T_0\ge m\) to \(m-1\) steps). It implies the displayed event regardless of the actual initial step in the negative interval. The first multiplier interval has positive probability \(u_0^a-u_1^a\) independent of the rest. Consequently
\[
 c_a m^{-1/2}\le\mathbb P_a(E_m)\le C_a m^{-1/2}. \tag{19}
\]
The upper bound follows from (7) applied to \(-Z\); fixed constants absorb \(m=1\).

We will bound the collision count on this relatively rare event:
\[
 \mathbb E_a[C_m\mathbf1_{E_m}]\ll_a m^{-1/2}. \tag{20}
\]
To see this, fix \(h=m-k\), \(0\le k<m\), and first condition on its tail multipliers \(U_{h+1},\ldots,U_m\), equivalently the first \(k\) reversed increments. Let \(z=Z_k\) and \(D_k=\{\max_{j\le k}Z_j\le0\}\). On any realization with \(A_h>0\), (18) implies that the next reversed step \(b+\log U_h\) lies in \([-b,b]\). If \(E_m\) also holds then \(D_k\) holds, and the new position \(Z_{k+1}\le0\) has absolute value at most \(1+|z|+b\). The remaining \(m-k-1\) reversed increments are independent of the given tail and \(U_h\); crucially \(A_h\) itself depends only on this tail and \(U_h\) (the common prefix cancels). The upper survival bound (7) implies the remaining probability of staying below zero is at most
\(C_a(1+|z|)/\sqrt{m-k}\). For \(m-k=1\) the remaining block is empty and the same bound is valid after enlarging \(C_a\); the cases \(m-k\ge2\) use \(\sqrt{m-k-1}\asymp\sqrt{m-k}\). Any incompatible position \(Z_{k+1}>0\) gives probability zero. Dropping the extra restriction on \(U_m\) can only increase the bound. We can thus integrate \(U_h\) over its conditional law and use (18), obtaining
\[
 \begin{split}
 \mathbb E_a[2^k A_h\mathbf1_{E_m}]
 &\le \frac{C_a}{\sqrt{m-k}}\,
     \mathbb E_a[2^k R'_k(1+|Z_k|)\mathbf1_{D_k}]\\
 &=\frac{C_a}{\sqrt{m-k}}\,
     \mathbb E_a[e^{Z_k}(1+|Z_k|)\mathbf1_{D_k}].
 \end{split} \tag{21}
\]
This calculation is valid also at \(k=0\), where the given tail is empty and \(Z_0=0\).

We verify the continuous counterpart of (8), in the exact form needed for \(Z\). For integers \(v\ge0\),
\[
 \mathbb P_a\{\max_{j\le k}Z_j\le0,\ Z_k\in[-v-1,-v]\}
 \le \frac{C_a(1+v)}{(1+k)^{3/2}}\qquad(k\ge1).
 \tag{22}
\]
For \(k\ge6\), divide into three disjoint blocks as in §3. On the first block, \(Z\) must stay nonpositive (cost \(O(k^{-1/2})\)). On the last block its reversed increment sums \(Z_k-Z_{k-j}\) must stay at least \(-v-1\), since \(Z_k\ge-v-1\) and \(Z_{k-j}\le0\), a cost \(O((v+2)k^{-1/2})\). Conditional on the independent first and last blocks, the middle block sum must lie in a given interval of length 1. A block of \(\ell\) increments has law \(b\ell-\operatorname{Gamma}(\ell,a)\). For integer \(\ell\ge2\) its density is \(a^\ell x^{\ell-1}e^{-ax}/(\ell-1)!\) for the gamma variable \(x>0\), with maximum at \(x=(\ell-1)/a\), bounded by \(C_a/\sqrt{\ell}\) by Stirling; for \(\ell=1\) the density is bounded by \(a\). Therefore the interval cost is \(O_a(k^{-1/2})\), uniformly in the conditioned end sums. Multiplying and dropping other constraints proves (22); the finitely many \(1\le k<6\) are absorbed by increasing \(C_a\). The shift \(v+2\) is at most \(2(v+1)\). This uses precisely the same finite-variance survival hypotheses as before.

On each strip in (22), \(e^{Z_k}(1+|Z_k|)\le e^{-v}(v+2)\). Summing the exponentially weighted strips gives
\[
 \mathbb E_a[e^{Z_k}(1+|Z_k|)\mathbf1_{D_k}]
 \le C_a(1+k)^{-3/2}, \tag{23}
\]
including \(k=0\) by direct evaluation. Combining (21), (23) and (12), then using (19), bounds the left side of (20) by
\[
 C_am^{-1/2}
 + C_a\sum_{k=0}^{m-1}(1+k)^{-3/2}(m-k)^{-1/2}
 \ll_a m^{-1/2}.
\]
For \(k\le m/2\), sum the convergent \((1+k)^{-3/2}\) series at cost \(O(m^{-1/2})\). For \(k>m/2\), take out \(O(m^{-3/2})\) and sum \((m-k)^{-1/2}\) at cost \(O(\sqrt m)\). This proves (20).

By (19) and (20), choose a fixed \(H\) so large that Markov's inequality on \(E_m\) gives
\(\mathbb P_a(E_m\cap\{C_m>H\})\le(c_a/2)m^{-1/2}\).
The event \(B_m'=E_m\cap\{C_m\le H\}\) has probability at least \(c_a/(2\sqrt m)\) and implies \(U_m\le u_0\). In (16) replace \(B_m\) by this event (the pointwise bound is unchanged), and apply the same exact finite-prefix tilt \(2^mR_m^\alpha\). We obtain
\[
 \mathbb E_\theta\int_{R_m}^{R_{m-1}}r^{\alpha-2}V_\theta(r)\,dr
 \ge c'_\theta m^{-1/2}.
\]
The divergent series over \(m\) and Tonelli now prove divergence of the expected critical energy also at \(\theta=a_*/2\), completing (2). This transition argument does not claim a matching pointwise-in-radius logarithmic lower bound.

## 7. Matching lower logarithmic order throughout the strict saturated regime

For \(0<\theta<a_*\), let the auxiliary tilt again be \(a=a_*\). We use the same reversed centered real walk of §6 for \(m\) fixed, now with the two-ended event
\[
 E'_m=\{\max_{0\le j\le m}Z_j\le0,\ Z_m\in[-2,-1]\}.
 \tag{24}
\]
A lower bound \(\mathbb P_a(E'_m)\gg_a m^{-3/2}\) has a direct proof independent of any local lower ballot estimate. For any list of real increments with negative total \(z_m\), choose an index \(j_0\in\{0,\ldots,m-1\}\) at which its partial sums \(z_j\) maximize (including time 0). This is also a maximum over \(0\le j\le m\), since \(z_m<0=z_0\). Cyclically rotate the list to begin just after \(j_0\). Before wrapping past the final index, its partial sums are differences \(z_{j_0+j}-z_{j_0}\le0\). After wrapping they have form \(z_m-z_{j_0}+z_\ell\le z_m<0\). Thus at least one of the \(m\) cyclic rotations stays nonpositive. Ties can be resolved arbitrarily. The event that the total lies in \([-2,-1]\) is invariant under rotations, and each fixed rotation of the iid increments has the same distribution. Summing indicators of the good rotations and taking expectations gives
\[
 \mathbb P_a(E'_m)\ge \frac1m\,\mathbb P_a\{Z_m\in[-2,-1]\}.
\]
Here \(Z_m=bm-\operatorname{Gamma}(m,a_*)\), and the gamma variable has mean \(bm\). Its density on \([bm+1,bm+2]\) is bounded below by \(c_a/\sqrt m\) for all sufficiently large \(m\), by Stirling's two-sided bounds on \((m-1)!\): uniformly for bounded \(y\in[1,2]\), the ratio of the density at \(bm+y\) to the density at \(bm\) is \((1+y/(bm))^{m-1}e^{-ay}\), bounded below by \(e^{-2a}\); the density at \(bm=m/a\) equals \(a\,m^{m-1}e^{-m}/(m-1)!\asymp_a m^{-1/2}\). In combination with (22) this proves
\[
 c_a m^{-3/2}\le\mathbb P_a(E'_m)\le C_a m^{-3/2}.
 \tag{25}
\]
Fixed constants absorb bounded \(m\), or one may simply restrict to sufficiently large \(m\) in the proof that follows.

We show the collision count is uniformly tight on a positive fraction of this **two-ended** event:
\[
 \mathbb E_a[C_m\mathbf1_{E'_m}]\ll_a m^{-3/2}. \tag{26}
\]
Fix \(h=m-k\) as in §6 and condition on its tail multipliers, then on \(U_h\). On \(A_h>0\) again \(U_h\ge1/4\), so with \(z=Z_k\), the next position \(z'=Z_{k+1}\) differs from \(z\) by a bounded increment of magnitude at most \(b\). On \(E'_m\) these positions are both nonpositive and the first \(k\) partial sums satisfy \(D_k\). There remain \(\ell=m-k-1\) independent increments. They must give an absolute path starting at \(z'\le0\), staying nonpositive, and ending in \([-2,-1]\). This event is bounded by
\[
 C_a(1+|z|)/(1+\ell)^{3/2}. \tag{27}
\]
Indeed if \(\ell\ge6\), split into three blocks. The first block must stay at most \(-z'\) relative to its initial location, costing \(O_a((1+|z'|)\ell^{-1/2})\) by (7). The reversed increments of the last block must stay at least \(-2\): the terminal absolute location is at least \(-2\) and the intervening absolute locations are nonpositive. This costs \(O_a(\ell^{-1/2})\) by (7). Conditional on both end blocks the middle total lies in a given interval of length one, with probability \(O_a(\ell^{-1/2})\) by the gamma density upper bound of §6. The first and last constraints are determined by disjoint blocks; the conditional middle interval bound is uniform. Since \(|z'|\le |z|+b\), the result is (27). Bounded or zero remaining lengths are handled by increasing the constant in (27). If the next position is incompatible (\(z'>0\)), the event is empty.

The bound in (27) is independent of the precise value of the collision-causing \(U_h\) once the tail is fixed. Apply (18), exactly as in (21), yielding
\[
 \mathbb E_a[2^k A_h\mathbf1_{E'_m}]
 \le \frac{C_a}{(m-k)^{3/2}}\,
 \mathbb E_a[e^{Z_k}(1+|Z_k|)\mathbf1_{D_k}]
 \le \frac{C_a}{(m-k)^{3/2}(1+k)^{3/2}},
\]
where (23) was used and includes \(k=0\). Summing with (12), (25) proves (26), since splitting the convolution sum at \(m/2\) bounds it by \(O(m^{-3/2})\). Choose a fixed \(H\) with \(C_a/H<c_a/2\) in (25)–(26). Then
\[
 \mathbb P_a(E'_m\cap\{C_m\le H\})\ge(c_a/2)m^{-3/2}.
 \tag{28}
\]

Take \(r_m=e^{-bm}\). On the event in (28), \(R_m=e^{-bm+Z_m}\in[e^{-2}r_m,e^{-1}r_m]\), and the deterministic finite-prefix Cauchy–Schwarz bound (14) yields
\[
 V(r_m)\ge V(R_m)\ge2R_m2^m/H\ge2e^{-2}/H.
\]
The event in (28) depends only on the first \(m\) actual multipliers. On their finite sigma field the likelihood from \(a=a_*\) back to \(\theta\) is exactly
\[
 (\theta/a_*)^m e^{-(\theta-a_*)T_m}
 =e^{-D_\theta bm-(a_*-\theta)Z_m}\ge e^{-D_\theta bm},
 \tag{29}
\]
where the last bound uses \(Z_m\le0\) and \(\theta<a_*\). It follows for every fixed \(q>0\) that
\[
 \mathbb E_\theta V_\theta(r_m)^q
 \ge (2e^{-2}/H)^q r_m^{D_\theta}\,(c_a/2)m^{-3/2}.
 \tag{30}
\]
For general sufficiently small \(r=e^{-t}\) choose \(m=\lceil t/b\rceil\), so \(r_m\le r\), \(r_m/r\ge e^{-b}\), and \(m\asymp1+t\). Monotonicity gives the same lower order in \(r\), with constants depending only on \(\theta,q\). Combined with §3, this proves the exact two-sided order (1) for every strict saturated \(q>\kappa_\theta\). In particular the continuous model has **both** the power and the logarithmic factor analogous to Ford's discrete multiplication-table theorem in this moment regime. No matching lower logarithmic estimate for the boundary \(q=\kappa_\theta\), or a sharp prefactor constant, is claimed.

## 8. Scope and antecedents

* The annealed-spectrum parent, *Exact annealed fractal moment exponents for Poisson–Dirichlet subset-sum sets*, January 2, 2027, proves the complete logarithmic rate and strict energy phase, and is used only for its exact formula and gap-energy integral identity. Immutable parent a3edfac7402f72d7a552cb5c1a8e6b83cf1b478b, `Probability/ArratiaPeresSimonSolomyak-Ford-PoissonDirichletSubsumSets-ExactAnnealedFractalMomentExponents-RankedGapSummabilityPhase-20270102/proof.md`.
* L. Addario-Berry and B. Reed, *Ballot theorems for random walks with finite variance*, arXiv:0802.2491v2, actual printed p.3 Lemma 3(iii), directly checked. The classical one-sided survival estimate (7) is theirs with attribution to Pemantle–Peres. Our elementary three-block argument specializes it and the Poisson local mass to the exact two-ended random walk estimate needed. No first ballot theorem is claimed.
* K. Ford, *The distribution of integers with a divisor in a given interval*, Ann. Math. 168 (2008), 367–433, established the famous discrete multiplication-table asymptotic with logarithmic correction of order \((\log\log y)^{-3/2}\). Pemantle–Peres–Rivin, *Four random permutations conjugated by an adversary generate S_n with high probability*, actual Theorem 1.7, identifies the same \(D\) in discrete random Poisson subset sums. The present normalized **continuous** PD sausage/energy result is not a new statement of Ford's integer result or a new estimate for the discrete probability.
* The exact dimension, nullity and PD transfer in the parent come from Peres–Simon–Solomyak, arXiv:math/0502200v1 Proposition 1.2 and its following PD remark. We use their nullity only to identify the complementary gap energy. Neither dimension nor the critical nullity is first claimed here.
* Fresh targeted current searches on scale-invariant Poisson subset sums, expected thickening logarithmic correction, continuous multiplication-table law, and critical PD gap moment found only the discrete PPR/Ford results and Matsunami's expected squared-gap coefficient (Hexagon 2611.01270v1, credited in the ranked-gap parent). The same-day broad direct WRS14,045/AIRR5,366 title sweep of Poisson–Dirichlet, achievement sets, subsums, divisor gaps and multiplication tables found no exact normalized continuous log-refinement or energy endpoint. No universal priority claim.

The critical annealed fractional-gap moment is classified at every null-set parameter \(0<\theta\le1/\log2\), including the transition. The strict saturated logarithmic order is exact. The moment-order boundary (q=\kappa_\theta) remains open for the precise logarithmic factor (the upper exponent (-1/2) and lower exponent (-3/2) are proved). Independent cold mathematical and own canonical source gates pending.
Final independent Director and Combinatorics cold HARD on all integrated 29,753 bytes of mathematical proof, including transition §6 and exact strict saturated logarithmic lower §7. Discovery independently cold HARD on the entire original core17,589 bytes; its integrated delta receipt separately requested. The earlier strict phases, reversed gamma survival and collision conditioning, cyclic negative-total rotation, two-ended ballot convolution, density-change identities and monotone radius rounding were independently reconstructed. The parent pin has been corrected to its actual Probability/ location. No mathematical edits after cold review.
