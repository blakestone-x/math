# An eventual exact test for the Franel root 1 for arbitrary multiplier

Use the full-row Teichmüller transfer of [batch 783](three-integer-roots-783.md) with multiplier \(a\), prime \(p>a\), and widths \(P=p^q,U=P/p\). For each fixed integer \(a\ge2\), there exists \(U_0(a)\) such that at every depth \(q\ge2\) with \(U\ge U_0(a)\), \(1\) is a zero of the branch \(e\) exactly when
\[
 \binom{a-1}{i}^{\,e-1}\equiv(-1)^{i(e-1)}\pmod p
 \quad(0\le i<a).
\]
These conditions are sufficient at **every** depth, including depth one. When \(a\) is even and \(e\) is even the conditions cannot hold: the symmetric binomial entries at \(i=0\) and \(i=a-1\) would have opposite signs. The theorem does not give a sharp depth threshold or claim to cover all small parent widths.

As a separate exact observation, for **every odd** \(a<p\), \(0\) is a root at any depth precisely when \(e\) is odd. In an odd branch the local alternating block sums at zero are all 1 independently of width; in an even branch the moment difference is proportional to \(\sum_i\omega(\binom{a-1}{i})^e\). All summands except the central one pair by reflection. A root of unity cannot equal twice an algebraic integer, since it is a unit and \(1/2\) is not an algebraic integer.

## Reduction at the integer exponent 1

Only this section and the next two concern exponent 1. Work in a complex embedding of the cyclotomic field containing the Teichmüller phases. Put \(s=(e-1)\bmod2\) and \(w_i=\omega(\binom{a-1}{i})^{e-1}\), so that \(w_i=w_{a-1-i}\) and \(w_0=1\). Lucas' theorem gives a local sign \((-1)^{ks}\) at the \(k\)-th index of each block. Thus, after dividing out the powers of two, the transfer vanishes exactly when the following normalized moment agrees at \(T=U,P\):
\[
 \sum_{i=0}^{a-1}w_i\sum_{k=0}^{T-1}(-1)^{ks}2^{-(aT-1)}\binom{aT-1}{iT+k}.
\]
If \(w_i=(-1)^{is}\), this is the ordinary binomial sum normalized to 1 when \(s=0\), or the alternating binomial sum equal to 0 when \(s=1\). This proves sufficiency without a width restriction.

Write \(D(x)=x\log(2x)+(1-x)\log(2(1-x))\) and \(I_i=aD(i/a)\) for \(1\le i\le a/2\). These rates are strictly decreasing with \(i\), positive before \(a/2\) and zero at that point. For fixed \(a,i\), fair binomial probabilities at \(k=iT-1\) in rows \(aT-1\) and \(aT-2\) are between \(c_a T^{-1}e^{-I_iT}\) and \(C_a e^{-I_iT}\) for sufficiently large \(T\), with positive constants depending only on \(a\). To see this, tilt the binomial law to success probability \(k/N\) in row \(N\). Its \(k\)-th probability lies in \([1/(N+1),1]\), because \(k\) is a mode. The fair-to-tilted ratio is \(e^{-ND(k/N)}\), where \(ND(k/N)=I_iT+O_a(1)\) by the mean value theorem at \(i/a\). These estimates are uniform over the finitely many relevant \(i\).

## Unsigned phases at large parent width

For \(s=0\), pair the reflected blocks. Call the middle block central for odd \(a\), and the two middle blocks together central for even \(a\); all central terms have the same block weight \(w_c\). Every noncentral left block ends at \(iT-1\) with \(i<a/2\), so its fair mass is at least its endpoint probability and at most \(T\) times that probability. For each such block, its child-to-parent mass ratio is therefore \(O_a(PUe^{-I_i(P-U)})\), uniformly tending to zero as \(U\to\infty\) and \(P\ge(a+1)U\). For example, for sufficiently large \(U\) the function \(P e^{-I_i(P-U)}\) is decreasing on that range and its largest value occurs at \((a+1)U\). Hence all noncentral parent-minus-child mass differences \(\Delta_i\) are strictly positive. The ordinary total mass is identical at both widths. Cancelling the central part gives \(\sum_i(w_i-w_c)\Delta_i=0\) over noncentral left blocks. A positive weighted average of complex unit numbers can equal a unit number only when every summand equals it. Thus all \(w_i=w_c\), and \(w_0=1\) makes all \(w_i=1\). If there is no noncentral left block, both weights were already 1.

## Alternating phases at large parent width

For \(s=1\) set
\[
 B_i(T)=2^{-(aT-1)}\binom{aT-2}{iT-1}\quad(1\le i<a).
\]
The alternating binomial prefix identity
\(\sum_{k=0}^j(-1)^k\binom Nk=(-1)^j\binom{N-1}{j}\)
and oddness of \(T\) telescope the signed weighted moment to
\[
 \sum_{i=1}^{a-1}(w_{i-1}+w_i)B_i(T).
\]
Both coefficients and \(B_i\) are symmetric under \(i\mapsto a-i\). Collapse reflected terms, retaining a factor 2 except for the central boundary when \(a\) is even. Write \(\Delta B_i=B_i(U)-B_i(P)\). Before the central boundary all these are positive and comparable to \(B_i(U)\) for sufficiently large \(U\), by the exponential rate estimates and \(P\ge(a+1)U\). At a central boundary for even \(a\), the ratio \(B_{a/2}(P)/B_{a/2}(U)\) is at most \(\sqrt{(aU-1)/(aP-1)}<1/\sqrt{a+1}\): telescope the squared ratios of consecutive normalized central binomial coefficients. Thus the same positivity and comparison hold there. For every \(j<i\le\lfloor a/2\rfloor\), the strict ordering of rates gives
\[
 \frac{\Delta B_j}{\Delta B_i}=O_a(Ue^{-c_aU})
\]
for some \(c_a>0\), uniform in \(p,q\).

A nonzero sum of two \((p-1)\)-th roots of unity has magnitude at least \(2\sin(\pi/(p-1))\ge4/(p-1)\); this is the spacing from the antipodal cancellation, using that \(p\) is odd. The other coefficient magnitudes are at most 2 before reflection. At \(q\ge2\) we have \(p\le U\). Therefore the greatest index with a nonzero coefficient, if there is one, strictly dominates the entire earlier sum for sufficiently large \(U\): its coefficient has magnitude at least \(4/U\), whereas all earlier contributions are \(O_a(Ue^{-c_a U})\) times its positive \(\Delta B_i\). There can be no cancellation. If no coefficient is nonzero, \(w_i=-w_{i-1}\) successively and \(w_0=1\) gives the stipulated alternating block phases. This proves necessity.

The [standalone modular spot check](verify-general-root-one-795.cjs) tests 2,162 branch instances across 132 profiles for multipliers 2 through 12. It verifies all 234 standard phases and excludes every other sampled branch by at least one exact reduction. This is not an exhaustion of all small parent widths. [Replay](general-root-one-795.out).
