# Optimal early-versus-delayed observation in inverse heat-source recovery

Blake Stone — 1 January 2027

## 1. Sharp timing transition

Let $\Omega\subset\mathbb R^d$ be bounded, connected, and $C^2$, let $O\subset\Omega$ be nonempty open, and let $B=-a\Delta_D$, $a>0$. Subtract the known homogeneous initial-temperature evolution. Fix $\gamma>0$. Consider
\[
 w_f(t)=\int_0^t e^{-(t-r)B}e^{-\gamma r}f\,dr .
 \tag{1}
\]
Assume deterministic spectral prior $\|B^sf\|_2\le M$, $s\ge0$. Fix a final observation time $T>0$ and a margin $\epsilon\in(0,T]$. For $0\le\tau\le T-\epsilon$ let the local record be $w_f|_{O\times[\tau,T]}$. We use either the data norm $L^\infty([\tau,T];L^2(O))$ or $L^2([\tau,T];L^2(O))$; write $\delta$ for the discrepancy in the chosen norm. Constants may depend on the domain, region, rates, spectral exponent, $a,T,\epsilon$ but **not** on $\tau$, $M$, or $\delta$.

Define $L=\log(M/\delta)$ for $0<\delta/M$ sufficiently small. Set
\[
 D(L,\tau)=\frac{1+\tau L}{L^2}.
 \tag{2}
\]
Then the source and full physical temperature trajectory have sharp conditional moduli, respectively,
\[
 \|f\|_2\le C M D(L,\tau)^s,\qquad
 \sup_{t\ge0}\|w_f(t)\|_2\le C M D(L,\tau)^{s+1}.
 \tag{3}
\]
For every $\tau$ in the stated range and every sufficiently small $\delta/M$, both bounds have matching examples up to positive constants if $\Omega\setminus\overline O$ contains a nonempty open set. This also gives exact deterministic minimax orders. The order is unchanged if the upper estimate uses just two suitably chosen noise-scale-dependent snapshots for the sup-norm data version. It is important that the observation time can approach zero as the noise decreases; a fixed pair of positive times generally cannot attain the improved early-time rate.

Thus $\tau=0$ gives logarithmic powers $2s$ and $2(s+1)$; fixed $\tau>0$ gives powers $s$ and $s+1$. The transition scale for a noise-dependent $\tau$ is $\tau\asymp1/\log(M/\delta)$. The result concerns exact mathematical local profiles, not a finite number of point sensors or device accuracy.

The source [1] establishes two fixed positive local-time snapshots and known exponential rate, including $s=1$ upper powers one and two. Our first companion [2] gives the exact sharp fixed-time orders for general $s$ and the full-record null quotient for multi-exponential sources. The new result is the uniform onset-time transition, sharp at every sufficiently small noise level, and its extension to all identifiable components of a multi-rate model. Another recent source [3, Theorems 1.2, 1.3, 1.7] gives logarithmic estimates for full-time and double-logarithmic estimates for delayed boundary flux under general temporal factors and full-time thin-interior observations of the time derivative; our geometry, temporal factor, observed quantity and sharp uniform delay comparison differ.

## 2. Extension to every finite known rate set

For fixed distinct $\gamma_j>0$, $1\le j\le m$, let
\[
 w(t)=\int_0^t e^{-(t-r)B}\sum_j e^{-\gamma_jr}f_j\,dr,\qquad
 \sum_j\|B^sf_j\|_2\le M .
 \tag{4}
\]
We recall the exact quotient of [2]. Write $P_{\gamma_j}$ for the eigenspace projection at that rate, zero when not an eigenvalue. Put
\[
 g_j=P_{\gamma_j}f_j,\quad
 \psi_j=(B-\gamma_j)^{-1}_{\perp}(I-P_{\gamma_j})f_j,\quad H=\sum_j\psi_j ,
\]
\[
 H_0=(I-\sum_jP_{\gamma_j})H,\qquad
 \Psi_j=\psi_j-P_{\gamma_j}H.
 \tag{5}
\]
Here the reduced inverse is zero on its resonant eigenspace. Duhamel gives
\[
 w(t)=\sum_j e^{-\gamma_jt}\Psi_j+\sum_j t e^{-\gamma_jt}g_j-e^{-Bt}H_0.
 \tag{6}
\]
The full local record and any $m+1$ fixed strictly positive distinct local snapshots determine exactly the tuple
\[
 \mathcal Q=(H_0,(g_j)_j,(\Psi_j|_O)_j).
 \tag{7}
\]
Indeed [2] proves that this tuple vanishes if and only if the source has a null representation $f_j=(B-\gamma_j)\phi_j$ with $\sum_j\phi_j=0$ and all $\phi_j|_O=0$. Thus we can use
\[
 \|\mathcal Q\|=\|H_0\|_2+\sum_j\|g_j\|_2+\sum_j\|\Psi_j\|_{L^2(O)}
 \tag{8}
\]
as an identifiable quotient norm. For $m\ge2$ it does not purport to estimate each full-domain source or global temperature trajectory, which are not identifiable in general.

We prove the uniform sharp bound
\[
 \|\mathcal Q\|\le C M D(L,\tau)^{s+1}.
 \tag{9}
\]
This extends (3)'s extra smoothing power to the complete observable quotient for arbitrarily many known rates. All constants can depend on the fixed rate set; no uniformity for coalescing rates is asserted. For sup-norm observations the upper estimate can use $m+1$ early equally spaced snapshots and $m$ later fixed snapshots, instead of the full record. The lower bound against the full record is attained within the one-active-component subclass, regardless of $m$.

## 3. Common spectral preparation

The positive operator $B$ has compact resolvent, spectral eigenvalues $\lambda_n\to\infty$, and the interior Lebeau–Robbiano inequality [1, Lemma 2.3] for its spectral projector $Q_R$:
\[
 \|Q_R v\|_2\le C_{\rm sp}\exp(C_{\rm sp}\sqrt R)\|Q_R v\|_{L^2(O)}
 \quad(R\ge1).
 \tag{10}
\]
The coefficient $a$ can be absorbed into the constant. This is valid on the stated bounded $C^2$ domains. Also, because the fixed rate poles are removed in (5), there is $C$ such that
\[
 \|B^{s+1}H_0\|_2+\sum_j(\|B^{s+1}\Psi_j\|_2+\|g_j\|_2)\le CM.
 \tag{11}
\]
For large $\lambda$, $\lambda/|\lambda-\gamma_j|$ is bounded, and away from any removed pole only finitely many smaller eigenvalues occur; the finite resonant corrections are bounded by the same prior. This proves (11).

For later estimates take a large free spectral scale $\Lambda$ and put $h=\Lambda^{-1/2}$. Choose a fixed constant $A_*>0$, to be specified, and times
\[
 t_i=t_*+i h,\quad 0\le i\le m,\qquad
 \tau+A_*h\le t_*\le \tau+(A_*+1)h .
 \tag{12}
\]
For every sufficiently large $\Lambda$ these lie in $[\tau,T]$ uniformly in the stated $\tau$ range. In the sup-norm data case always take the left endpoint $t_*=\tau+A_*h$. In the $L^2$ data case, integrating the sum $\sum_{i=0}^m\|w(r+ih)\|_O^2$ over the length-$h$ interval of allowed $r$ gives at most $\delta^2$, because the $m+1$ shifted intervals are disjoint up to endpoints. Hence some $t_*$ satisfies
\[
 \sum_{i=0}^m\|w(t_*+ih)\|_O\le \sqrt{m+1}\,\delta h^{-1/2}.
 \tag{13}
\]
The mild solution is continuous in $L^2(\Omega)$, so these time evaluations are valid. This argument is a conditional modulus proof on exact trajectories comparing their $L^2$ discrepancy; it does not assume a noisy $L^2$ representative has valid point values.

## 4. Equally spaced polynomial annihilator

Define
\[
 p_h(x)=\prod_{j=1}^m(x-e^{-\gamma_jh})=\sum_{i=0}^m c_i(h)x^i,\qquad
 b(\lambda)=e^{-\lambda t_*}p_h(e^{-\lambda h}).
 \tag{14}
\]
The coefficients satisfy $\sum_i|c_i(h)|\le2^m$. Summing (6) against these coefficients exactly annihilates every pure rate exponential:
\[
 z=\sum_i c_i(h)w(t_*+ih)
 =-b(B)H_0-\sum_j b'(\gamma_j)g_j .
 \tag{15}
\]
Uniformly in both data norms, from (13) and $h<1$,
\[
 \|z\|_O\le C\delta h^{-1/2}.
 \tag{16}
\]
The small denominator in annihilating close time samples costs only a power of $h$. More precisely there is $c>0$ such that for all non-rate eigenvalues,
\[
 |b(\lambda)|\ge c\,h^m e^{-\lambda t_*},\qquad
 |b'(\gamma_j)|\ge c h^m .
 \tag{17}
\]
To show the first inequality, the distances of all non-rate eigenvalues to the finite fixed rate set have a strictly positive infimum (only finitely many bounded eigenvalues and compact resolvent). For $h\le1$ each factor obeys
\[
 |e^{-\lambda h}-e^{-\gamma_j h}|\ge c_j\min(h|\lambda-\gamma_j|,1).
\]
For $\lambda\ge\gamma_j$ factor out $e^{-\gamma_jh}$ and use $1-e^{-u}\ge(1-e^{-1})\min(u,1)$; for $\lambda<\gamma_j$ factor out $e^{-\lambda h}\ge e^{-\gamma_j}$. Each factor is then bounded below by a fixed positive multiple of $h$. At the rate $\gamma_j$,
\[
 b'(\gamma_j)=-h e^{-\gamma_j(t_*+h)}
                  \prod_{k\ne j}(e^{-\gamma_jh}-e^{-\gamma_kh}).
\]
The fixed distinct rates, $t_*\le T$, and the same difference estimate prove the second inequality. Also $|b(\lambda)|\le 2^m e^{-\lambda t_*}$ for all positive $\lambda$. This proof gives exact resonance handling, not a nonresonance hypothesis.

Fix a spectral cutoff $R=2\Lambda$, large enough to include every resonant eigenspace. By (11), (15) and the upper bound on $b$,
\[
 \|(I-Q_{2\Lambda})z\|_2\le C M e^{-2\Lambda t_*}.
\]
Use (10), bounding the local projected norm by the local full norm plus the global tail:
\[
 \|z\|_2\le C e^{C\sqrt{2\Lambda}}\delta h^{-1/2}
            +CM(1+e^{C\sqrt{2\Lambda}})e^{-2\Lambda t_*}.
 \tag{18}
\]
On $\lambda\le\Lambda$ the lower multiplier bounds (17), orthogonality of $H_0$ to all resonant projections, and (15) imply
\[
 \|Q_\Lambda H_0\|_2+\sum_j\|g_j\|_2
 \le C h^{-m} e^{\Lambda t_*}\|z\|_2 .
 \tag{19}
\]
Choose the fixed $A_*$ in (12) so large that $A_*>2C\sqrt2+2$ for the exponent constant in (18). Combining (18),(19), using $h=\Lambda^{-1/2}$ and
\[
 \tau\Lambda+A_*\sqrt{\Lambda}\le t_*\Lambda
       \le\tau\Lambda+(A_*+1)\sqrt{\Lambda},
\]
gives constants $C_0,c_0>0$ with
\[
 \|Q_\Lambda H_0\|_2+\sum_j\|g_j\|_2
 \le C\Lambda^{m/2+1/4}
   \left(\delta e^{C_0(\tau\Lambda+\sqrt\Lambda)}
                 +M e^{-c_0(\tau\Lambda+\sqrt\Lambda)}\right).
 \tag{20}
\]
In particular, the term containing $M$ has a true negative exponent uniformly as $\tau\downarrow0$. This is the advantage of selecting the onset-scale $h$ and using a larger observation cutoff rather than a single fixed cutoff.

Choose $\Lambda$ by the strictly increasing equation
\[
 \tau\Lambda+\sqrt\Lambda=c_1L,\qquad
 0<c_1<1/(2C_0),\qquad L=\log(M/\delta).
 \tag{21}
\]
For all sufficiently large $L$, uniformly in $0\le\tau\le T-\epsilon$, $\Lambda\to\infty$ and $\Lambda\le C L^2$. Both terms in (20) are now exponentially small in $L$, even after multiplication by any fixed power of $\Lambda$. The omitted high frequencies of $H_0$ have norm at most $CM\Lambda^{-(s+1)}$ by (11). Thus
\[
 \|H_0\|_2+\sum_j\|g_j\|_2
 \le CM\Lambda^{-(s+1)} .
 \tag{22}
\]
To recover the local fields in (6), choose $m$ fixed disjoint nontrivial closed time intervals $I_\ell$ in $(T-\epsilon/2,T)$, in strictly increasing order. The matrix
\[
 \mathcal M_{\ell j}=\int_{I_\ell} e^{-\gamma_j t}\,dt
\]
is invertible: its determinant is the integral of the nonzero constant-sign exponential Chebyshev determinant over the ordered intervals, exactly as in [2]. Integrate (6) on each $I_\ell$, restrict to $O$, and invert this fixed matrix. In either data norm the observed integrals are bounded by $C\delta$ (Cauchy–Schwarz for the $L^2$ norm). The remaining terms are bounded by $C(\|H_0\|_2+\sum_j\|g_j\|_2)$ by the heat-semigroup contraction and bounded fixed-time weights. Therefore
\[
 \sum_j\|\Psi_j\|_O\le C(\delta+\|H_0\|_2+\sum_j\|g_j\|_2)
                    \le CM\Lambda^{-(s+1)} .
 \tag{23}
\]
For sup-norm noise one can instead use one fixed time in each interval and invert the ordinary exponential value matrix.

Solving (21) for $\sqrt\Lambda$ gives the continuous expression
\[
 \sqrt\Lambda=\frac{2c_1L}{1+\sqrt{1+4\tau c_1L}},
 \tag{24}
\]
including $\tau=0$. Hence $\Lambda^{-1}\asymp (1+\tau L)/L^2$ with constants depending only on $c_1$. This proves (9).

## 5. The known single-rate source and global solution

For $m=1$, $H_0=\Psi_1=\psi_1$, and $f=(B-\gamma)H_0+g_1$. We cannot directly apply $B$ to the full estimate (22) without losing control. Instead on the low cutoff the exponentially small estimate (20) controls
\[
 \|Q_\Lambda f\|_2\le C(1+\Lambda)\|Q_\Lambda H_0\|_2+\|g_1\|_2,
\]
which remains smaller than $CM\Lambda^{-s}$ by (21). Off the cutoff the prior gives $\|(I-Q_\Lambda)f\|_2\le M\Lambda^{-s}$. This proves the source bound in (3).

For the temperature, (6) at $m=1$ gives
\[
 \sup_{t\ge0}\|w_f(t)\|_2
 \le 2\|H_0\|_2+(\gamma e)^{-1}\|g_1\|_2,
\]
by contraction and $\sup_{t\ge0}t e^{-\gamma t}=1/(\gamma e)$. Then (22) proves the second bound in (3). No later fixed time samples are required for these single-rate estimates: the two early times in (12) already suffice. At $s=0$ the source upper bound is a prior bound and the temperature still has a vanishing modulus.

## 6. Sharp lower bound uniformly in the onset

Choose a ball with closure contained in $\Omega\setminus\overline O$ and a cube inside the ball, at positive distance $d_*>0$ from $O$. For every sufficiently large $\Lambda$, select $\chi_\Lambda\in C_c^\infty$ of the cube with
\[
 \|\chi_\Lambda\|_2=1,\qquad Q_\Lambda\chi_\Lambda=0,\qquad
 \|B^r\chi_\Lambda\|_2\le C_r\Lambda^r,\quad r\ge0.
 \tag{25}
\]
Here the cube and separation are fixed independent of $\Lambda$. This is precisely the disjoint bump packing construction of [2]: a grid of balls of radius $\varepsilon'\Lambda^{-1/2}$ has more sites than the eigenvalue counting upper bound $C_\Omega\Lambda^{d/2}$ if the fixed $\varepsilon'$ is small; the normalized disjoint bumps span a subspace containing a unit vector orthogonal to $Q_\Lambda$. Integer power norms follow from the rescaled derivatives and disjointness; intermediate real powers by spectral interpolation. All constants for fixed $r$ are uniform.

For one selected rate $\gamma$ from the given set, put
\[
 f_\Lambda=c_s M\Lambda^{-(s+1)}(B-\gamma)\chi_\Lambda,\qquad
 A_\Lambda=c_s M\Lambda^{-(s+1)}
\]
and set all other source components zero. Taking $c_s>0$ sufficiently small gives the prescribed prior by (25). For large $\Lambda$ all rates lie below the cutoff. As in [2],
\[
 w_\Lambda(t)=A_\Lambda(e^{-\gamma t}-e^{-Bt})\chi_\Lambda,\qquad
 w_\Lambda(t)|_O=-A_\Lambda e^{-Bt}\chi_\Lambda|_O .
 \tag{26}
\]
There are now **two different exponential suppressions** for the same observed heat evolution:
\[
 \|e^{-Bt}\chi_\Lambda\|_O
 \le\min\{e^{-t\Lambda},\, e^{-d_*^2/(4at)}\}\quad(t>0).
 \tag{27}
\]
The first is spectral orthogonality. For completeness, the second is the standard Davies–Gaffney bound proved by a direct weighted-energy argument. Let $\xi(x)=\min(d_*,\operatorname{dist}(x,\operatorname{supp}\chi_\Lambda))$, a Lipschitz function with $|\nabla\xi|\le1$, zero on the source support and $d_*$ on $O$. For the heat semigroup $v(t)=e^{-Bt}\chi_\Lambda$, differentiate $\|e^{q\xi}v(t)\|_2^2$ using the Dirichlet form, and complete the gradient square:
\[
 \frac{d}{dt}\|e^{q\xi}v\|_2^2
 =-2a\|\nabla(e^{q\xi}v)\|_2^2+
      2aq^2\int |\nabla\xi|^2 e^{2q\xi}|v|^2
 \le 2aq^2\|e^{q\xi}v\|_2^2 .
\]
The bounded Lipschitz multiplier preserves the form domain; semigroup smoothing for positive times and the strong initial limit justify integration. Thus $\|v(t)\|_O\le\exp(-qd_*+aq^2t)$, optimized at $q=d_* /(2at)$. This proves (27) without a boundary kernel estimate.

For $t\ge\tau$ and $t>0$, the maximum of $t\Lambda$ and $d_*^2/(4at)$ is at least both $\tau\Lambda$ and $(d_*/(2\sqrt a))\sqrt\Lambda$, by the geometric mean. It is therefore at least $c_2(\tau\Lambda+\sqrt\Lambda)$ with $c_2>0$ fixed. Equations (26),(27) yield
\[
 \sup_{t\ge\tau}\|w_\Lambda(t)\|_O
 \le A_\Lambda e^{-c_2(\tau\Lambda+\sqrt\Lambda)} .
 \tag{28}
\]
At time zero the observation is zero as well. The $L^2([\tau,T];L^2(O))$ norm is at most $\sqrt T$ times (28). This reasoning uses the **minimum** of two available norm bounds, not their product; the resulting sum in the exponent is justified by the maximum and its two lower bounds.

Choose $\Lambda$ by $\tau\Lambda+\sqrt\Lambda=c_3L$, with fixed $c_3>2/c_2$. For every sufficiently large $L$, uniformly in $\tau$, both data norms are at most $\delta$. Formula (24) with $c_3$ gives again $\Lambda^{-1}\asymp D(L,\tau)$. On the other hand orthogonality in (25) gives
\[
 \|f_\Lambda\|_2\ge A_\Lambda(\Lambda-\gamma)
             \ge c M D(L,\tau)^s.
\]
At any one fixed positive $t_0\le T$, the global temperature norm is at least
\[
 A_\Lambda(e^{-\gamma t_0}-e^{-t_0\Lambda})
       \ge c M D(L,\tau)^{s+1}
\]
for all sufficiently large $L$. In the multirate model $H_0=A_\Lambda\chi_\Lambda$ and every $g_j$ and every local $\Psi_j$ is zero, because $\chi_\Lambda$ avoids every rate eigenspace and the observation region. Thus (8) is exactly $A_\Lambda$, giving the matching quotient lower bound in (9). The construction is valid for arbitrary noise-dependent $\tau$ in the allowed range, including identically zero and fixed positive onset, and every sufficiently small noise ratio. It exhibits the diagnostic mechanism: observing earlier removes the quadratic-in-frequency damping penalty, but the distance to the blind region still enforces linear-in-frequency exponential instability.

For deterministic minimax statements, compare this prior-admissible source with zero and use their midpoint data at tolerance $\delta$. Conversely choose any prior-admissible tuple whose record is consistent with the measured data to tolerance $\delta$; the difference from the truth has prior radius at most $2M$ and record discrepancy at most $2\delta$. Equations (3),(9) apply unchanged in order. At $s=0$ the source order is constant $M$, so uniform source recovery fails even with time-zero access. The estimates are mathematical information bounds; they do not construct an efficient reconstruction algorithm.

## 7. Relation to prior work and explicit limitations

[1] Ziying Yang and Ganghua Yuan, *Conditional logarithmic stability for an inverse heat source problem from two local measurements*, arXiv:2612.32065v1, 19 December 2026, https://arxiv.org/html/2612.32065v1 . Actual Eq. (1.1), Theorems 1.1–1.2, Lemma 2.3, Eq. (4.1) and Remark 4.3 fix the source and the two-cutoff antecedent.

[2] Blake Stone, *Exactly what local heat snapshots identify: finite exponential source quotients and sharp logarithmic stability*, 1 January 2027. Immutable proof: https://github.com/blakestone-x/math/blob/474decd4bac4ca89fde35f333cb35a03b3e5b864/Analysis/YangYuan-InverseHeatSource-ExactSnapshotQuotient-UnknownExponentialRates-SharpLogStability-20270101/paper.md . This same-series companion establishes exact quotient and sharp fixed positive-time source and solution powers, including the blind-region high-frequency bump construction. It is cited as antecedent for Sections 2 and 6; the present result does not claim these as new.

[3] Ze Li, Zhiyuan Li, and Zhi Zhou, *Inverse heat source problems from boundary flux and interior observations on sets of low Hausdorff dimension*, arXiv:2609.10071v1, https://arxiv.org/html/2609.10071v1 . Actual Theorems 1.2 and 1.3 give log and double-log stability in boundary flux derivative observations, respectively full and delayed time; Theorem 1.7 gives log power $1/2$ for an $H_0^1$ spatial source observed by full-time local temperature derivative on thin Hausdorff sets; Theorem 1.8 treats a spectral analytic prior and terminal observations. Their more general temporal factors, thin/boundary observation setting and corresponding estimates are explicitly distinct and are not contradicted by the present sharp uniform onset-time result on an open interior observation region with known exponential time dependence.

Recent and historical targeted searches also found Bourgeois' logarithmic lateral-Cauchy stability and Yu–Li–Zhang arXiv:2610.35014 on terminal data after a forcing-free waiting interval, different measured quantities and temporal setups. No matching exact early/delayed minimax transition for the stated exponential-source model was found in the scoped search. Classical spectral inequalities, exponential Vandermonde and Davies–Gaffney estimates are explicitly credited; the novelty scope is their combination into a uniform sharp timing law, not first use of these tools.

The lower result assumes an open spatial blind region of positive separation. The upper result only needs nonempty open $O$. There is no uniform claim as rates merge or as $O$ shrinks, and no claim regarding unknown-rate identification or arbitrary time-dependent source factors. All times in the early-sampling design are strictly positive, even when $\tau=0$; measurement at exactly zero contains no direct source information in (1).