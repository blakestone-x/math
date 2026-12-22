# Weighted-gap terminal packet convergence and first angular correction

Dec22. Use bounded critical twins and unselected terminal-occupation theorem 4351 (pinned e9a1f300dfab060da5861ae1ab87f502c4863842), with exact-threshold packet \(P_h(d)\) measured from h, parity aligned, normalized occupation mass \(2^{-h}V_h\); \(V_h\to D>0,\ V_r-D=O((r+1)2^{-r})\). Original theorem gives bounded weighted-ℓ¹ Wasserstein in raw \(\sum2^{-d}\) weights. We strengthen metric by first absolute gap:
\[
\|P\|_{1,\mathrm{gap}}=\sum_{d\in\mathbb Z}2^{-d}(1+|d|)P(d),\qquad
d_{\mathrm{gap}}(P,Q)=\min(1,\|P-Q\|_{1,\mathrm{gap}})
\]
with absolute coordinate differences in the norm.

**Theorem.** For every fixed \(q\in(0,1)\) the laws of \(P_h\) converge in bounded Wasserstein for this stronger metric to the SAME terminal occupation packet as 4351, and
\[
\mathcal W_{\mathrm{gap}}(\mathcal L(P_h),\mathcal L(P_r))\le C_q[(1+r)2^{-r}+(1+r)^q2^{-q r}],\qquad h>r\ge1.
\tag{1}
\]
In particular the tip-centered packet \(\mu_i\) has finite first weighted gap almost surely, and its stronger norm has a power probability tail (e.g. \(C(1+\ln y)y^{-1/16}\) for \(y\ge2\)). All its logarithmic moments are therefore finite; no finite ordinary first moment claim. The exact geometric overshoot independence persists. The same absolute-gap norm can replace raw weighted norm in recent quantitative adaptive Palm comparisons at all submacroscopic adaptive scales in their proven parameter ranges, with arbitrary fixed polylogarithmic rates.

This supplies the first angular correction of the actual winner projection in probability and in bounded tests on compact stronger-packet support. It does not alone justify integrating unbounded first-gap-sensitive tests over the entire stationary rare measure to compute a finite speed coefficient.

## 1. Uniform fractional moment of unrestricted weighted displacement

Let ordinary unselected root start at zero and for every deterministic generation n put
\(W_n=\sum_{|v|=n}2^{X_v}\), \(Z_n=\sum_{|v|=n}2^{X_v}|X_v|\).
Then
\[
\sup_{n\ge0}E W_n^q\le1,\qquad
\sup_{n\ge0}E Z_n^q\le C_q,\qquad 0<q<1.
\tag{2}
\]
The first is Jensen from EM=1. For the second, take integer upper barrier H≥1, first global contact any lineage probability ≤\(2^{-H}\) by the unrestricted additive martingale and Ville. Without such contact by n the actual raw displacement equals the corresponding upper-killed sum. Tilted many-to-one turns the expected upper-killed displacement into \(E[|S_n|1_{\tau_H>n}]\) for centered simple walk. Optional stopping at bounded \(\tau_H\wedge n\) gives \(E[(H-S_n)1_{\tau_H>n}]=H\), because contact at H by ±1 has zero harmonic weight. On survivors \(|S_n|\le H+(H-S_n)\), so expected killed displacement ≤2H. Hence
\[
P(Z_n>y)\le2^{-H}+2H/y\le C(1+\ln y)/y
\]
for y≥2 on choosing \(H=\lceil\log_2y\rceil\). Integrate \(q y^{q-1}\) times this tail to prove (2), uniformly n. This elementary fractional estimate avoids invoking a first displacement moment of the unrestricted process.

A fresh sibling tree starting at position \(x'\) with normalized threshold h thus has, at every remaining duration m, absolute-gap sum
\[
Z^*_{m,h,x'}=\sum_{\rm descendants}2^{X-h}(1+|X-h|)
 \le 2^{x'-h}\big[(1+|x'-h|)W_m+Z_m\big]
\]
in distribution, by translating root zero. Subadditivity of \(q\) powers and (2) give
\[
\sup_m E[(Z^*_{m,h,x'})^q]\le C_q\,2^{q(x'-h)}(1+|x'-h|)^q .
\tag{3}
\]
Unlike the unrestricted first absolute moment, this bound does not grow with delay.

## 2. Strengthen the terminal occupation seam coupling

Use precisely the 4351 stopped seam \(h-r\), successful seam marks, and counting-mark occupation comparison. The mark law on its entire descendant packet has normalized distribution \(P_r\), and difference between count and hit occupations / multiple-mark exceptional events bounded by \(C(r+1)2^{-r}\), independent of packet norm. On unique successful mark event choose one successful path; omitted contemporaneous siblings split at parents \(x=h-r-z,\ z\ge1\) below seam. As in 4351, overcount all ordered pairs of distinct children, one terminal-success event at specified final time and the other's entire unrestricted descendant contribution. These future trees independent conditional on family.

The total omitted **absolute-gap weighted mass** to power q is at most sum of the q powers of these sibling charges, since q<1. At any branch point the success probability summed over all aligned remaining delays is ≤\(C2^{x+1-h}\) by bounded V for threshold ≥r. Independently the second child's gap norm q-moment is uniformly ≤\(C_q 2^{q(x+1-h)}(1+h-x)^q\) by (3), after adjusting bounded ±1 shifts. Expected integrated parent visits in the seam-stopped tree at x are ≤\(2^{-x}2z\) by tilted half-line Green. Hence sum over generations and all aligned terminal success times of expected qth power of omitted gap norm on unique marks is ≤
\[
 C_q\sum_{z\ge1} 2^{-x}z\,2^{x+1-h}\,
        2^{q(x+1-h)}(1+h-x)^q
 \le C'_q\,2^{-h}2^{-qr}(1+r)^q.
\]
Dropping the unique restriction only increases the nonnegative ordered-branch overcount, just as raw proof. Divide by occupied mass \(2^{-h}V_h\) (V_h uniformly bounded below), and use \(\min(1,x)\le x^q\). This yields (1) together with counting-mark exceptional error.

The stronger weighted-ℓ¹ integer sequence space is Polish exactly as in 4351: weighted ℓ¹ complete separable, each integer coordinate closed and finite-support truncations dense. Bounded metric preserves completeness. Therefore laws Cauchy in bounded Wasserstein converge; continuous embedding into old raw weighted space identifies the same packet. Overshoot events remain clopen (any changed negative gap costs norm≥1), integer shifts are continuous (weight ratio and 1+|d| ratio bounded for fixed shift). Thus all overshoot law, conditioning at overshoot zero and independence arguments of 4351 transfer. In particular exact-tip-h occupation law converges to \(\mu_i\) also in weighted-gap bounded Wasserstein at the same rate, using uniformly positive zero-overshoot probability and its clopen indicator.

## 3. Power tail of stronger packet norm

For finite threshold r, terminal occupation sampling restricted to delays n≤M, use (3) with initial x'=0, h=r. Markov and sum probabilities ignoring success only for this nonnegative bound gives
\[
P_{\Pi_r}(\|P_r\|_{1,\mathrm{gap}}>y,\ n\le M)
 \le C_q (M+1) 2^{(1-q)r}(1+r)^q y^{-q},
\]
after dividing by \(2^{-r}V_r\). The omitted delay probability n>M is ≤\(C(1+r+\ln(M+1))/\sqrt{M+1}\) by Mallein terminal bound (as 4351). For y sufficiently large choose q=1/2, r=floor((1/4)log₂y)≥1 and M=floor(y^{1/8}). The first bound is \(O((1+\ln y)y^{-1/4})\); delay tail \(O((1+\ln y)y^{-1/16})\). Couple the limiting packet to P_r using (1), with probability of stronger norm distance exceeding 1/2 at most twice the bounded-Wasserstein estimate, \(O((1+\ln y)y^{-1/8})\) (an approximating coupling suffices). Then the limiting stronger norm tail at y is bounded by finite-r tail at y−1/2 plus coupling failure. Adjust constants to get \(C(1+\ln y)y^{-1/16}\) for all y≥2. Conditioning on overshoot zero costs only 4/3 in the limit, at which threshold gap equals tip gap. Thus the same tail applies to \(\mu_i\). It implies integrability of every finite power of \(\ln(1+\|P\|_{1,\mathrm{gap}})\), but no first-moment bound is implied or used.

## 4. Quantitative actual adaptive packet coupling in stronger metric

The proof in [4380 §3](../4380-quantitative-adaptive-kernel/theorem.md) already makes all marked-count and union-law errors O(l^-p) for any chosen fixed p, with bulk parameter δ=l^{-B}, seam r=ceil(C log₂ l), short delay M=l^{B'} and uniform early Green / late pointwise bound. The sole raw packet-metric-dependent estimate is omitted sibling norm. Replace there by same fractional norm charge (3):
bulk initial root −j, parent \(x=u-z=K-r-z\), expected count at time s \(2^{-j-x}p_s(-j,x)\). For z≤δ L/4 the uniform kernel upper is \(C\delta^{-2} z/L^2\). Summing success event probability over remaining delays ≤C2^{x-K}, independent sibling norm q-moment bound \(C_q2^{q(x-K)}(1+K-x)^q\) holding every delay, and summing over j normalized by \(S=W2^{-K}/L^2\), yields
\[
 C_q\delta^{-2}(1+r)^q2^{-q r}.
\]
For z>δL/4 use trivial point bound 1; normalized extra L² factor is killed by geometric \(2^{-q z}\), so negligible all powers of l. Chosen unique short marked subtree genuinely retained in the selected cloud; omitted selected siblings are subsets of unrestricted siblings, so same q norm bound holds. Nonunique and other exceptional events use bounded metric. Choosing C large relative B,p makes this error O(l^-p). Mark recording test may now be bounded Lipschitz for the stronger metric, since exact zero-overshoot restriction clopen and the limiting law comparison uses (1). No change in threshold probability or background transfer estimates is required.

In particular quantitative adaptive rare law on compact u supports can include the first weighted gap statistic after bounded Lipschitz truncation (map P→weighted gap sum Lipschitz in stronger norm on bounded tests). Fresh marks multiplication by ≤4 also preserves weighted-gap approximation after coupling common particles at each depth. This makes first angular expansion accessible without assuming an unproved integrable raw weighted-distance law.

## 5. First angular correction on compact strong-packet support

At deepest adaptive d_N=a, exact terminal height F_T=K and actual current relative mass \(w=W_T^{rel}\), the winner's fixed narrow-frame sine numerator in tip units is precisely
\[
\sum_{d\ge0}2^{-d}P_N^{win}(d)
 \sin\!\left(\theta_n[(\alpha-2)l+\log_2(C_0 w)+d]\right).
\]
Put \(A_N=\sum2^{-d}P_N^{win}(d)\), \(A_{1,N}=\sum d\,2^{-d}P_N^{win}(d)\). With \(\epsilon=\pi(\alpha-2)l/L\), weighted-gap convergence, \(w\Rightarrow A\), and tightness in the stronger norm, we obtain under the compact adaptive exact-height law
\[
 L\left(\sum_{\rm win}2^{-d}P_N^{win}(d)\sin[\theta_n(X-h_n)]
                 -\epsilon A_N\right)
 \Rightarrow \pi\big(A\log_2(C_0 A)+A_1\big),
 \quad A_1=\sum d\,2^{-d}P(d).
\tag{4}
\]
The sign is from the right-angle slack exactly as above. For finitely many gaps d, Taylor expansion gives the limit since \(L\theta_n\to\pi\) and \(L[\theta_n(\alpha-2)l-\epsilon]=O(l^2/L)\to0\). For arbitrary gaps, the absolute scaled difference after subtracting ε is bounded by \(C_{\alpha}(1+|\log_2 w|+d+l^2/L)\) using global sine Lipschitz relative to its value at \(\theta_n(\alpha-2)l\). Stronger-norm tightness and tight log w therefore control the omitted weighted tails in probability; finite-coordinate expansion proves (4) jointly with the packet norm. Compact restriction on stronger packet norm/shape permits bounded test integration; fresh marked version follows coupling each particle mark and adding the signed ±1 jump term at order θ, not discarding it at this finer order. In particular the signed first jump mark multiplies \(\cos\) near tip −1, so its scaled contribution is \(-\pi\sum 2^{-d} Z_{d,j}\) for the fresh one-step weighted sine expansion. This term matters at constant order even though it was negligible at leading ε scale.

The proof does not assert unrestricted expectation convergence for the RHS of (4); it may need additional entropy-weighted moment estimates, since finite first weighted gap a.s. and logarithmic moments alone do not imply its mean finite. Quantitative background kernel plus this actual angle first correction give a concrete route to compact rare finite-order residual tests, with tail control still needed for full speed. Prior-art context: elementary killed centered-walk harmonic argument, earlier 4351/4361 and Mallein terminal upper. No priority or full speed claim; Independent cold reconstruction verified the upper-killed harmonic fractional-moment estimate, stronger weighted metric coupling, first-gap tail and actual angle signs.