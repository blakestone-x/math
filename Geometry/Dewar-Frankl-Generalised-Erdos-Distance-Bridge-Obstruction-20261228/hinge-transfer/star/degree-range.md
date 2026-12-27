# Letting the degree vary in the box iteration

**Conditional audit · 27 December 2026.** We track the field degree in [log doubling](log-doubling.md), using the proofs of the indicated estimates in [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the same other inputs, including [Zou v1, Corollary 1.2](https://www.proofforum.org/abs/PF:2026.000053). References above §10 are to Price. This is an extension of the parameter range by inspection of the proofs. The cited preprints and the underlying repository arguments have not been independently certified.

## 1. Uniform conclusion

Let $P$ have size $n\ge2$, $L=\log(2n)$ and $\kappa=1+\log(|P-P|/n)$. Suppose $P$ is in a [box](../terminal-hinges.md) up to similarity, using the fractional ideal, denominators, conjugate radii, volume and discriminant inequalities there. Allow
$$
                       T\le L^{1/300},\qquad d\le L^{1/10}.
$$
We propose, with absolute constants including the implied constant,
$$
               \sum_{x\in P} D_x(P)\gg
                     \frac{n^2}{\sqrt L\,(2+\kappa)^C}.           \tag{1}
$$
Thus the first box can have growing degree even when no initial bound for that degree in terms of $\kappa$ is known. A fixed positive fraction in such a box also suffices, applying (1) on that fraction with its own size and increasing the log doubling by at most the log of the inverse fraction. No ordinary-distance upper bound is assumed inside the box.

Use $a,\sigma,\nu,c_0,R,Q,Z$ as in [log doubling §2](log-doubling.md), in particular $a=10^{-4}$, $\sigma=1/(200(4+C_{\rm p}))$, $\nu=a\sigma/10^8$, $c_0=\nu/10^6$. We check the one-step argument for sufficiently large $T$ whenever
$$
            T^{120}\le\sqrt L,\qquad \kappa,d\le T^{c_0}.          \tag{2}
$$
The bound on $d$ here is a small **fixed power**. An estimate requiring only $d=T^{o(1)}$ would need an additional argument at a polynomial stopping threshold.

## 2. The initial dimension and the stopping parameter

If $\kappa>L^{c_0/10000}$ the polylogarithmic input immediately implies (1) with $C\ge10000 C_{\rm p}/c_0$. Otherwise apply (5.3) to get a proper progression $B\subset2(P-P)$ of rank $r$ with
$$
               r+|\log(|B|/n)|\ll \kappa^6\log(2+\kappa).
$$
Already $d\le r$ for large $n$. To see this use only the packing part of §31.1. Each generator of $B$ is a sum of four signed points. A common integer $m$ with $\log m\le4rT$ sends all generators into the box ideal $\mathfrak a$. In Minkowski space scale $mB$ by the radii $4mR_\sigma$. The points lie in a ball of radius $\sqrt d$. Distinct ones are separated by at least
$$
                    \big(n e^T(4m)^d\big)^{-1/d}
$$
by the norm lower bound for a nonzero element of $\mathfrak a$. If their real span had dimension at most $d-1$, packing within the span would give
$$
             |B|\le n^{1-1/d}\exp(O(drT+T+d\log(2d))).
$$
This contradicts the size bound, since $L/d\gg L^{0.9}$ dominates the displayed log costs and the size loss. The span has dimension at most $r$, proving the assertion. This initial estimate does not use the restrictions of (2).

Thus a sufficient terminal parameter is
$$
         T_0=C_0\big((2+\kappa)^8\big)^{1/c_0}                  \tag{3}
$$
for a large absolute $C_0$. It dominates $d^{1/c_0}$ as well as $(\kappa+\log 2)^{1/c_0}$. Under the present assumption on $\kappa$, $T_0\le L^{1/1000}$ for large $n$, which suffices even on half-size restrictions.

## 3. High tests and localization

Under (2) the needed estimates of §§26.1–26.5 and 27.1–27.2 work with the same absolute constants. Here are the degree costs.

* In (26.1)–(26.2) the log packing loss is $O(d\log(2d))$, and the log covering-radius loss over the inverse $d$th root of the scaled volume is $O(T+d\log(2d))$. The margin $L/d$ absorbs these losses and $O(dT)$, including the boundary thickening, at all joint moduli used there. The $4d$-fold convolution in §26.2 still turns the error $O(n^{-1/(2d)})$ into $n^{-2}\exp(O(d))$. The number of translates in that proof costs $n\exp(O(dT+d\log(2d)))\le ne^{T^2}$, including fixed enlargements of the box as in [the displacement estimate](box-four.md). Thus (26.3) holds.
* For high tests starting at log prime $Y\ge T^5$, (23.1) has an absolute error since $d+\log D_K\le T^{c_0}+T$. The block and coefficient estimates in §26.3 are unchanged. The ideal count uses the factor $\zeta(2)^d=\exp(O(d))=n^{o(1)}$, fitting the spare powers of $n$ in the character counts. The extra log costs in (26.5)–(26.7) are $O(T^2+d\log(2Y))=o(Y)$ uniformly. Thus the same high-test error $\ll\Omega e^{-Y/2}\sqrt{ab}$ applies, including the additional congruences.
* At $X=T^{100}$ the cell loss $O(dT+d\log(2d))$ is $o(T^3)$ in §27.1. Its partial divisor has log norm at most $T^{105}+dX=o(L)$, and $2T^2+O(d\log X)=o(T^5)$ in the reciprocal bound. The higher-degree sum $O(d e^{2T^2-X})$ is negligible. In §27.2 the high allocation count stays absolute since $dX=o(L)$ and the cleared log norm is at most $L+O(dT+d)$. The log cost at a fixed ideal is $O(d\log T+d^2)$ by the stated polynomial count. The full ratio list fits $\exp(T^{108})$.

These checks suffice also for [box localization §§1–2](box-local.md) with $d\le T^{c_0}$. Indeed $dT^{110}=o(L)$, the log errors $O(dT^3+d\log(2d))$ are absorbed by $T^{106}$, and the extra prime factor above log prime $T^{110}$ still cannot occur in a completed class. Consequently the terminal estimate (5) of that note is uniform. No assertion from §§28–30 is needed.

## 4. Lower primes and large discriminant

For each scale $P_*\in\{R,Q,Z\}$, put $a_*=\log P_*/\log T$. We have $a_*\ge0.02a\sigma$ and, uniformly for large $T$,
$$
 d\le T^{c_0},\quad r+\kappa+\log(2|A|)+|\log(|B|/n)|\le T^{\nu/100},
 \quad T^{\nu/100}\le P_*^{10^{-7}},\quad
 b'=\lceil T^{\nu/16}\rceil\le P_*^{10^{-6}}.
$$
The progression is supplied afresh by (5.3) in each step. In §§31.1–31.3 these inequalities give the following bounds.

* The index proof of (31.2) loses $O(drT+d\log(2d))$ in the exponent besides the $T^{111}$ cost for short variables, still $o(L/d)$ by (2). Thus the index log fits $T^{113}$. With the offset denominators this gives $|S_0|\le\exp(P_*^{0.01})$. The long-variable estimates use $r\exp(T^{105}-T^{110})=o(1)$.
* The factorial in (31.4) absorbs both $O(d\log T)$ per selected prime and the representation cost $\exp(O(T^{\nu/100}))$. Indeed with either $b=\lceil P_*^{0.015}\rceil$ or $b'$ above, $b/(d\log T)$ or $b'/(d\log T)$ grows as a positive power of $T$ and the count exceeds $T^{\nu/100}$ by a power. The matched-class errors in §31.2 are still absorbed by $\exp(-X/2)$. The log list in (31.5) is at most
$$
 O\big(P_*^{0.05}T^{\nu/100}+b(P_*^{0.01}+d\log T)\big)=o(P_*^{0.09}).
$$
* In §31.3 we have $db'X,2dX\le T^{105}$. Thus (26.7) still transfers all exclusions. In (31.6) the quantity $J=(d+2)^{10}\lceil\log R\rceil$ satisfies $J\log R\le P_*^{0.001}$ for large $T$ by the choice of $c_0$. Counting at most $b'$ prime names and $d$ orders of size $O(T^{106})$ per prime thus gives log size $o(P_*^{0.09})$ at $p\le R^J$. Through log prime $P_*^{0.1}$ or $P_*$ the bounds are $P_*^{0.13}$ or $P_*^{1.03}$ respectively.

For §32.3 use the main interval only when $\log D_K<R^{0.8}$ and the extra band only when $\log D_K\le Q^{0.1}$. Hence the lower endpoints in (23.1) dominate $d+\log D_K$ up to a fixed constant. The reciprocal sum for the additional tests is $O(\log T)$, even for the full band. The conductor bound (32.4) has exponent at most $-P_*^{0.1}+O(\log T)$. The log number of characters is $\le4T^{105}$ after paying $O(d)$ in the ideal count. Thus the Gram argument, with the $T^{110}$ widths, absorbs the representation and subset costs $\exp(O(T^{\nu/100}+P_*^{0.02}))$ in the rectangle estimate. This gives the product bounds used in [log doubling §2](log-doubling.md).

For §32.2 we also check the proof of (23.3), which states a subpower degree condition in its original form. Set $H=\log D_K\ge R^{0.8}$, so $H\le T=R^{1/a}$. The number of ramified places in §23.3 is $O(d\sqrt H+H/\log H)=o(H)$. The support count $b_0\le b'\le R^{0.005}$ and $d\le R^{10^{-7}}$ give
$$
           O(d^2)+O(b_0\log R)=o(R^{0.01})
$$
in the reciprocal mass bound for denominators involving a prescribed prime. Here $\log Q(u)\le T^{105}$ for the denominator norm $Q(u)$ of that section. In a bin with left end $x\ge R-1$, the multiplier count parameter $k=\lceil30d(H+d^2+1)/x\rceil$ has $\log k=O(\log R)$. Thus forbidding repetitions above log prime $R^{0.65}$ still removes negligible mass per choice compared with $e^{-2R^{0.5}}$. Reassigning the prime factors and counting the smaller factors and unit choices costs at most
$$
             O\big(k b_0(\log k+R^{0.65}+\log(2d))+k d^2\big)
                      =o(kR^{0.68})
$$
in log count. Moreover $dkR^{0.68}=O(dR^{0.68}+d^2 H R^{-0.32})=o(H)$. This covers the archimedean width cost in (23.2) and the product counting error. Its other error $O(d\log(2+H+d))$ is $o(H)$. The contradiction in §23.3 and summation over a polynomial number of bins therefore still give the saving $e^{-R^{0.5}}$. It absorbs $O(R^{0.13}+d\log T+T^{\nu/100})$ in log cost in §32.2. The remaining rotation lists of log size $R^{1.1}$ in §§32.1–32.3 are dominated by the overlap saving of order $R^2/d$.

## 5. Lifts, completion and iteration

We record the remaining degree costs in [log doubling §§3–5](log-doubling.md), with the changed lower height $P_*^{0.2}$ and small-prime log count $\le P_*^{0.1}$.

* The nonsignificant rotations cost $O(d^2(R^2+1))=o(R^4)$ in log count. In §22.3 the log index and log discriminant bound $O((d+2)^5(R^2+1))$ is $o(R^3)$, so the rounding radius is still at most $e^{R^3}$. The sumset and covering losses $O((d+2)^4R^4+drR^6)$ are $o(R^7)$. There are at most $r+1$ trials for the stable relation space, and $(r+1)2R^3=o(R^5)$. The projected-coordinate determinants cost $O(dr(R^8+\log(2r)))=o(R^{10})$ after norm clearing. The two-witness lifts in §22.4 cost $O((d+2)^3(R^2+1))=o(R^3)$.
* In §22.5 the prescribed-prime product is controlled by $dR^{12}(R^J)^{-c/(8d)}=o(1)$ for every fixed $c>0$. At the other primes $(1+dj)^d\le(1+d)^{dj}\le p^{j/8}$ for $p>R^J$, $j\ge1$, giving the same summable product after (22.11). The log costs $O(P_*^{0.1}+d^2+d\log(2+R)+r+\kappa+T^{\nu/100})$ are $o(P_*^{0.2}/d)$. The homogeneous displacement groups in [the four-leaf note §2](box-four.md) thus retain total size at most $ne^{-P_*^{0.17}}$. Their number remains $\le\exp(O(R^{11}))$ by the short widths and the height count. The high-test transfer there uses §3 above and unchanged error margins.
* The small field in the $P_*=Z$ case is proper since $O(d^2 Z^{0.2}+d\log(2d))=o(Z^5)$. In both cases the unit-bin log cost $O(d^2+d\log T)$ and the order lists still fit the scalar list of log size $P_*^{0.15}$. The scalar overlap saving of order $P_*^{0.25}/d$ absorbs this list. The height bounds for inheritance and lifting use $P_*^{0.25}+d\log 2<P_*^{0.6}$ and the local set log sizes fit $Q$. All weighted counts are consequently unchanged.
* The enlarged relation still has at most $\exp(O(R^{11}))$ parts with $\exp(O(T^{\nu/100}))$ partners per part. The transfer from passing mass uses only the product bounds and these counts. In §22.7 the added log volume costs $O(d\log(2d)+dR^4)$ fit the $R^{20}$ parameter together with the preceding discriminant and lattice bounds.

This proves the uniform one-step alternative of [log doubling §1](log-doubling.md) under (2). Iterate while the current parameter exceeds (3), retaining at least a half throughout by the same summable-loss calculation as in §6 there. The fields only decrease in degree. On any such restriction the current log doubling is at most $\kappa+\log2$. The size condition of (2) continues to hold by $T\le L^{1/300}$ initially and the square-root recurrence. If a strong pin alternative occurs it implies (1). Otherwise enlarge the final box parameter to $T_0$ if needed and use the terminal estimate of §3 above. This gives (1), for example with
$$
 C=\max\{10000C_{\rm p}/c_0,\ 8(11+111C_{\rm p})/c_0\}.
$$
The conclusion concerns the arithmetic-box part of the argument. Entry into such a box on an arbitrary planar set requires a separate argument.

## 6. Trimming a list of exceptional vectors

There is a useful sharpening when applying (1) through [the popular-vector argument](popular-vectors.md). Suppose a list $V$ of vectors of size $O(nL^{1/2-\epsilon})$ accounts for all but $O(n^2 L^{-\epsilon})$ ordered differences, $\epsilon>0$ fixed. Remove every $x$ with more than $n/4$ exceptional differences $x-z$. The remaining set $A$ has size $n-O(nL^{-\epsilon})$. For every $x,y\in A$ there are at least $n/2$ choices of $z\in P$ with both $x-z,y-z\in V$. Those choices yield distinct ordered representations of $x-y$ as a difference of two members of $V$. Therefore
$$
                 |A-A|\le 2|V|^2/n=O(n L^{1-2\epsilon}).
$$
The vector-list hypothesis still holds on $A$. Thus the pin conclusion of that argument, applied on $A$ with its own log doubling, gives $S(P)\gg_\epsilon n^2/(\sqrt L\,(1+\log L)^C)$ even if the discarded pairs originally produced many additional vectors. Constants here can also depend on the list constants. Applying this together with the original estimate permits the smaller of $2+\kappa$ and $1+\log L$ in that conclusion.

[Exact checks](check_degree_range.py) · [Recorded output](degree-range-results.txt). The checks cover selected exponent margins and the common-neighbor inequality on small grids. They do not certify the asymptotic arguments.
