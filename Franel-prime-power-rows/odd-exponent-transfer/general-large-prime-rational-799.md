# Every fixed Franel multiplier has its standard rational roots at all depths for large primes

Fix an integer \(a\ge2\). For every sufficiently large prime \(p>a\) (the threshold may depend on \(a\) only), at every depth \(q\ge1\), the only possible rational zeros of the full-row transfer \(\Delta_e\) of [batch 775](all-full-row-prime-isolation-775.md) in \(\mathbb Z_p\) are \(0,1\). Their exact tests are:
- \(0\) if \(e\) is odd; for even \(e\), exactly when \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e=0\) in the cyclotomic field (which cannot occur for odd \(a\)).
- \(1\) exactly when \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\) for all \(0\le i<a\).

In particular, for each fixed \(a\), exceptions to this classification can occur in only finitely many pairs \((p,q)\). This theorem makes no assertion about irrational roots or whether any exceptional pairs actually exist.

## 1. A uniform exponent cutoff at depth one

The new case is \(q=1\), where the parent width is 1 and the child width is \(p\). Set \(N_T=aT-1\) and \(b_T(k)=2^{-N_T}\binom{N_T}{k}\). For integer exponent \(m\ge1\) let \(s=e-m\bmod2\) and \(w_i=\omega(\binom{a-1}{i-1})^{e-m}\), \(1\le i\le a\). By Lucas, after normalization the transfer is zero exactly when the parent and child weighted moments (weights \(w_i(-1)^{ks}\), with \(k\) local to block \(i\)) are equal. Their reflection symmetry \(w_i=w_{a+1-i}\) holds since the block length \(T\) is odd.

Write \(x_T=\max b_T(k)\). In the parent, the sole central term when \(a\) is odd (or the two equal central terms of identical weight when \(a\) is even) cannot be cancelled by the others at large \(m\). Indeed all noncentral parent probabilities are at most \((1-1/a)x_1\) by the adjacent binomial ratios. Thus, for \(m\ge M_a=a\lceil\log_2(2a)\rceil+2\), the parent magnitude is at least \(x_1^m/2\), using \((1-1/a)^a<1/2\) and \(x_1\ge1/a\). The child magnitude is at most \(x_p^{m-1}\). For even row index \(2h\) the central probability is \(\binom{2h}{h}2^{-2h}\); for odd index \(2h-1\) it equals the same expression. The squared successive ratio is \(((2h+1)/(2h+2))^2\le(2h+1)/(2h+3)\); telescoping yields \(x_p/x_1\le1/\sqrt p\) for odd \(a\) and \(x_p/x_1\le\sqrt{(a+1)/(ap+1)}\le1/\sqrt a\) for even \(a\). Since \(a^{-(m-1)/2}<1/(2a)\) on this range, the child magnitude is less than \(x_1^m/2\). This excludes these exponents for all \(p>a\).

## 2. A bounded-order reduction for the remaining exponents

Fix \(1\le m<M_a\) and the parity \(s\). Pair reflected blocks, leaving \(h=\lceil a/2\rceil\) terms, of multiplicity 2 each except the unpaired center for odd \(a\). At a zero consider a minimal vanishing subrelation containing the central term, where each rational coefficient is its paired parent-minus-child block moment. If the central coefficient is zero, take its singleton. Otherwise the selected relation is irreducible: a proper zero subset containing the center contradicts minimality, and a proper zero subset not containing it leaves a shorter zero subset containing it.

Divide by the central root of unity. By [Mann's theorem](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/S0025579300005210), all selected ratios lie in \(\mu_{D_a}\) where \(D_a=\prod_{\ell\text{ prime},\ell\le h}\ell\). The singleton satisfies this trivially. Insert a weight of zero for all omitted blocks and extend by reflection; write \(t_i\in\{0\}\cup\mu_{D_a}\) for the resulting weights, with central weight 1. The equality of the chosen subsums is \(Z_1=Z_p\), where
\[
 Z_T=\sum_{i=1}^a t_i \sum_{k=0}^{T-1}(-1)^{ks}b_T((i-1)T+k)^m.
\]
There are only finitely many weight vectors \(t\), depending on \(a\), not on \(p\). For the fixed \(a,m,s\), all nonzero parent values are therefore bounded away from zero. Quantitatively, \(2^{m(a-1)}Z_1\) is an algebraic integer in \(\mathbb Q(\mu_{D_a})\) and the normalized value at every conjugate has magnitude at most 1; the field norm bounds every nonzero \(|Z_1|\) below by \(2^{-m(a-1)\varphi(D_a)}\).

For \(m\ge2\), \(|Z_p|\le x_p^{m-1}\to0\); hence any equality at large \(p\) must have \(Z_1=Z_p=0\). It remains to show that the child moment, under these bounded-order weights with central coefficient 1, cannot vanish. We treat \(m=1\) afterward.

## 3. Child nonvanishing for \(m\ge2\)

The relevant estimates are those in [batch 798](general-eventual-rational-798.md), but here we compare child blocks alone rather than parent-minus-child differences. If \(j<a/2\) is a left-block number, its tip \(c_{T,j}=b_T(jT-1)\) has bounds
\[
 c_a T^{-1}R_j^{N_T}\le c_{T,j}\le C_a R_j^{N_T},
 \qquad R_j=\frac{1}{2(j/a)^{j/a}(1-j/a)^{1-j/a}},
\]
with strictly increasing \(R_j<1\). The unsigned block moment is at most \(T c_{T,j}^m\). Its alternating local moment is positive and between \((1-j/(a-j))c_{T,j}^m\) and \(c_{T,j}^m\), by pairing the increasing odd-length sequence and using the adjacent tip ratio. These estimates hold for all sufficiently large \(T\).

**Unsigned parity.** The central block or pair of blocks contains a central term of size \(x_T^m\ge(aT)^{-m}\), with coefficient 1 and all other central terms nonnegative. All noncentral blocks combined are exponentially smaller. Thus \(Z_p\ne0\) for large \(p\).

**Even multiplier, alternating parity.** Pair reflection and take the left half. Its center-adjacent block has positive alternating sum at least \(x_T^m(1-r^m)\), where \(r=(aT/2-1)/(aT/2+1)\) is the previous-to-last probability ratio. This follows from the last-two-terms lower bound on the local alternating sum. Since \(1-r^m\ge1-r\) is bounded below by a positive multiple of \(1/T\), this central contribution is polynomially large compared with the exponentially small earlier blocks. It cannot cancel.

**Odd multiplier, alternating parity.** Write \(a=2b+1\). Compare \(Z_T\) to \((-1)^b\) times the ordinary globally alternating moment, so their center blocks agree. The discrepancy is a combination of left noncentral alternating block moments with coefficients \(2(t_j-(-1)^{b+j-1})\), \(1\le j\le b\). This is a fixed finite set of coefficient choices, hence each nonzero coefficient is bounded away from zero. The globally alternating moment has magnitude \(J_T\), the convolution at \(\pi\) of \(\cos(\theta/2)^{N_T}\) with itself \(m\) times, and
\[
 \left(\frac{\eta}{2\pi}\right)^{m-1}\cos((\pi/m+\eta)/2)^{mN_T}
 \ \le J_T\le G_m^{mN_T},\qquad G_m=\cos(\pi/(2m)).
\]
The upper bound uses concavity of the log half-angle cosine when the angles sum to \(\pi\) modulo \(2\pi\); the lower uses the restricted convolution from [batch 797](seven-complete-797.md) (any sufficiently small \(\eta>0\)). There is no equality \(R_j=G_m\): \(R_j^a\) is rational and every conjugate of \(G_m\) is real, so odd \(a\) would force \(G_m\) to be rational. But \(2G_m\) is an algebraic integer strictly between 1 and 2. If \(j\) is the last nonzero correction and \(R_j<G_m\), choose \(\eta\) so that the Fourier lower-bound cosine still exceeds \(R_j\); the ordinary alternating term dominates. If \(R_j>G_m\), the lower bound on that block dominates the Fourier upper bound and all earlier blocks because their rates are strictly smaller. If no corrections are present, \(J_T>0\). In each case \(Z_p\ne0\) at sufficiently large \(p\).

This contradicts \(Z_1=Z_p=0\) for \(2\le m<M_a\). All thresholds may be taken uniform over the finite exponent and phase possibilities.

## 4. Exact depth-one root test at \(m=1\)

Keep the reduction \(Z_1=Z_p\) from section 2.

If \(s=0\), noncentral masses tend to zero, so \(Z_p\to1\). The finite set of parent possibilities then forces \(Z_1=1\) at every sufficiently large prime admitting equality. Since \(Z_1\) is a positive weighted average of \(t_i\) in the closed unit disk, with total weight 1, all \(t_i=1\). Thus no block was omitted and all original weights agree; the first original weight is 1, so they are all 1.

If \(s=1\), each local alternating block sum tends to zero by the alternating binomial prefix identity: it is the sum or difference of two normalized row-\((aT-2)\) probabilities, each \(O_a(T^{-1/2})\) by the central ratio bound. Consequently \(Z_p\to0\); finite parent possibilities force \(Z_1=Z_p=0\) for large primes admitting equality. For even \(a\) this contradicts the center-adjacent block dominance from section 3, which also holds at \(m=1\). For odd \(a\) the exact prefix telescope gives
\[
 Z_T=\sum_{i=1}^{a-1}(t_i+t_{i+1})\,2^{-(aT-1)}\binom{aT-2}{iT-1}.
\]
Pair reflected boundary terms. The first \(b=(a-1)/2\) boundary rates strictly increase with \(i\) by the same tilted estimates (now for row \(aT-2\)). If any paired coefficient is nonzero, the last nonzero exponentially dominates all preceding ones, so \(Z_p\ne0\) for large \(p\). Thus consecutive weights satisfy \(t_i+t_{i+1}=0\) throughout. Since the center weight is 1, no block is omitted, and the original weights (whose first is 1) must be \(w_i=(-1)^{i-1}\).

The two necessary weight conclusions are exactly the stated congruences at \(m=1\). They are sufficient at any width: the normalized weighted moment is then the ordinary binomial mass 1 if unsigned, or its globally alternating sum 0 if signed.

## 5. Completion at all depths

For \(q\ge2\) we have \(U\ge p\), so the uniform parent-width theorems of batches [795](general-root-one-795.md) and [798](general-eventual-rational-798.md) apply once \(p\) is large in terms of \(a\). The exact test at zero from those batches holds for every \(p>a\), and [batch 783](three-integer-roots-783.md) excludes negative integers.

For nonintegral rationals, use the fixed-ratio prime windows of batches 775 and [760](full-row-rational-isolation-760.md). These arguments also apply uniformly at **all** \(q\) for sufficiently large \(p\) at fixed \(a\): the prime number theorem supplies primes in the indicated windows for every sufficiently large \(P\), and \(P\ge p\). The lower-prime windows lie above \(P/2\), so the prime \(\ell\) cannot divide \(p-1\): it would have to equal \(p-1\), which is composite for \(p>3\). The upper windows lie above \(P\). All these windows have fixed positive lower ratios to \(P\), so \(\ell^2>aP-1\) eventually. The parent exclusion and the signed support coefficient computations are unchanged. This rules out all nonintegral rationals and proves the theorem. Finally batch 798 already gives the classification at all sufficiently large depths for each fixed \(p,a\); combined with the all-depth large-prime theorem there are only finitely many possible exceptional pairs \((p,q)\) for fixed \(a\).


## 6. Effective finiteness of the exceptional parameter search

The cutoffs above are effective, though not optimized. For example, for the tilted comparisons use the elementary mode bound and bound \(|D'(x)|\le \log(2a)\) on \([1/(2a),1-1/(2a)]\), where \(D(x)=x\log(2x)+(1-x)\log(2(1-x))\). The shifted binomial indices in both rows differ from their target \(j/a\) by \(O_a(1/T)\) with an explicit bound: \(N|k/N-j/a|\le2\). Hence the tilted exponential prefactor is between \((2a)^{-2}\) and \((2a)^2\) once the indices lie in that interval. Lower bounds on the center can use \(x_T\ge1/(aT)\). The strict comparisons between \(R_j,G_m\) are of computable distinct real numbers (in fact algebraic); choose rational intermediates and a certified positive \(\eta\) where needed. Each required domination then reduces to an explicit inequality of exponential versus polynomial functions, with a computable eventual monotonicity cutoff. The Mann weight set is finite and explicitly bounded in order; when needed, norms likewise bound any nonzero difference \(1-Z_1\), or sum of two finite-order phase values, from zero. The same procedure gives effective choices for the large-width constants in batches 795 and 798 on which the proof relies.

For prime windows, replace the prime number theorem by [the explicit prime interval theorem cited in batch 787](centered-prime-isolation-787.md): for \(x>3275\) a prime exists in \((x,x(1+1/(2\log^2 x))]\). For any fixed window \((c_1P,c_2P)\) used in batches 760 and 775, its relative width \(c_2/c_1-1>0\) is explicit. Take \(c_1P\) large enough that \(1/(2\log^2(c_1P))\) is strictly smaller than that width, and large enough for the required square and parent bounds. This supplies a computable \(P_0(a)\) for the prime-isolation proof, uniform in \(p,q,e\). Combining the effective prime and width thresholds gives a finite computable set of exceptional parameter pairs to inspect. This is a reduction to a finite set of \((p,q)\), not a claim that the nonintegral rational roots on those profiles have all been decided.

Moreover for a given parent width \(U\), the reverse-triangle argument in section 1 works with \(aU\) in place of \(a\) in the parent term count and its adjacent-tip ratio. The bound \(x_P/x_U\le1/\sqrt a\) still holds by the same telescoped central ratios. Thus every positive integer root \(m\) necessarily satisfies \(m<aU\lceil\log_2(2aU)\rceil+2\). In particular the possible **integer** exceptions for fixed multiplier form an effectively enumerable finite search, including the exponent.

The [standalone spot checker](verify-depth-one-large-prime-799.cjs) uses exact Lucas reductions in auxiliary fields containing the requisite roots of unity. At depth one it tests 54,576 branch/exponent instances across 160 multiplier/prime pairs (multipliers 2 through 16, sampled primes through 127, exponents 1 through 8). All 414 standard phases at exponent 1 reduce to zero, and every other sampled case is ruled out by a nonzero reduction. [Replay](depth-one-large-prime-799.out). This sampling is supplementary and does not specify the theorem’s prime threshold.
