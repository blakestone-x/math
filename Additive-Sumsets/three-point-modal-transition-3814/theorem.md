# The exact three-point labels: prime-scale modes and onset of the largest label

December 18, 2026. Independently cold audited. As usual q≥3 for three-element sampling.

Let \(A\) be uniform among three-element subsets of \([q]\), let \(h\ge2\), and let the frequency of a cardinality be the number of such \(A\) giving that size of \(hA\). Let \(D_h=\binom{h+2}{2}\) be the maximum possible size; a *mode* is a cardinality with maximum frequency (ties allowed). As \(h\to\infty\), the first integer \(q\) at which \(D_h\) is a mode, and the first integer \(q\) from which it remains a mode, both equal
\[
 h+\sqrt{\zeta(2)h}+O(\log h).
\]
In fact for all sufficiently large \(h\) these two onset integers coincide: as \(q\) grows the maximum cardinality enters the modes exactly once, thereafter staying the unique mode except possibly at that entry. In contrast, the unordered list of all \(h\) intended cardinalities is already realized at \(q=h+2\), as in 3808; their ordering by frequency was not part of that threshold.

More precisely, uniformly in integer \(h\ge 2\sqrt q\) as \(q\to\infty\), the most frequent *nonmaximal* label has frequency
\[
 \frac{q^2}{2}-q^{3/2}+o(q^{3/2}).
\]
Every maximizer among the nonmaximal labels comes from a prime normalized diameter \(b\sim \sqrt q\).

## Exact labels and their counting formula

Every three-set uniquely has the form \(s+g\{0,a,b\}\) with \(0<a<b\), \(\gcd(a,b)=1\), and integers \(s,g\ge1\). Its weak-composition fiber relation has primitive displacement \((b,-a)\) in the two nonzero coordinates (interchanging their names if needed); its degree is \(b\). The edges joining two compositions a primitive step apart number \(\binom{h-b+2}{2}\) when \(b\le h\), and zero otherwise, by padding the two disjoint-support endpoint vectors. Each fiber is an interval along the primitive line and these edges are a path, so the deficit from \(D_h\) is exactly that number. Equivalently this is the classical three-point rank-one formula, also in [Shin, Theorem 11.9](https://arxiv.org/html/2609.01690v1). In particular distinct \(2\le b\le h\) give distinct nonmaximum cardinalities.

There are \(\varphi(b)\) choices for \(a\), and for each \(g\) exactly \((q-gb)_+\) choices for \(s\). Thus the frequencies of the exact nonmaximal label for \(b\le h\) and the maximum label are respectively
\[
 f_b(q)=\varphi(b)\sum_{g\ge1}(q-gb)_+,\qquad
 A_h(q)=\sum_{b>h} f_b(q).
\]
Awan et al., Remark 5.2, already use the normalized-span enumeration for aggregate \(B_h\) frequency. We use it here to compare individual modes.

## The nonmaximum mode is supported at a prime near \(\sqrt q\)

Let \(\theta=\{q/b\}\) and \(W_b=q^2/2-qb/2+b^2\theta(1-\theta)/2\). Summing the arithmetic progression gives \(f_b=(\varphi(b)/b)W_b\). For \(2\le b\le q\), \(W_b\le q^2/2-3qb/8\), as \(b^2\theta(1-\theta)/2\le qb/8\). Also \(f_b\le(1-1/b)q^2/2\) since every \(b\ge2\) has a prime divisor at most \(b\). By Bertrand's postulate there is a prime \(b\in[\sqrt q,2\sqrt q]\) for all sufficiently large \(q\) (taking an integer floor in the postulate if necessary and using \(b>\lfloor\sqrt q\rfloor\)). For \(h\ge2\sqrt q\) it is admissible, and directly \(f_b=q^2/2-O(q^{3/2})\). The two upper bounds imply each maximizing \(b\) is between positive constant multiples of \(\sqrt q\). A composite \(b\) has a prime divisor at most \(\sqrt b\), so \(f_b\le(1-1/\sqrt b)q^2/2\), which loses \(\gg q^{7/4}\) in that range. Thus the maximizing label comes from a prime.

In the comparable range \(b\asymp\sqrt q\) a prime has
\[
 f_b=\frac{q^2}{2}-\frac{q^2}{2b}-\frac{qb}{2}+O(q)
 =\frac{q^2}{2}-\frac{q^{3/2}}{2}\left(\frac{\sqrt q}{b}+\frac b{\sqrt q}\right)+O(q).
\]
The prime number theorem ensures an available prime \(b=(1+o(1))\sqrt q\). Indeed for every fixed \(\epsilon>0\) a prime occurs between \(\sqrt q\) and \((1+\epsilon)\sqrt q\) eventually, so the least one above \(\sqrt q\) has the claimed ratio. The elementary inequality \(u+u^{-1}\ge2\) and its strictness away from \(u=1\) prove both asymptotics. The estimates just used are uniform across all \(h\ge2\sqrt q\), since the upper bounds do not use \(h\) and the same prime benchmark is admissible for all such \(h\).

## Sharp modal onset and permanence

Near onset \(q=h+L<2(h+1)\), so only dilation \(g=1\) is possible for \(b>h\), yielding \(A_h(q)=\sum_{h<b<q}\varphi(b)(q-b)\). For real \(q\) use the same formula with \((q-b)_+\). The elementary estimates, uniformly for \(1\le L\le q/2\), are
\[
 A_h(q)=\frac{qL^2}{2\zeta(2)}+O(q L\log(2q)+L^3),\qquad
 \sum_{h<b<q}\varphi(b)=\frac{qL}{\zeta(2)}+O(q\log(2q)+L^2).
\]
For completeness, insert \(\varphi(b)=b\sum_{d\mid b}\mu(d)/d\). For weight \(w(b)=b(q-b)\), the count along one residue class modulo \(d\) differs from \(d^{-1}\) times the total integer sum by \(O(qL)\): the discrepancy of the residue count on any initial segment of integers is \(\le1\), and summation by parts bounds the weighted error by the endpoint weight plus its total variation, both \(O(qL)\). (The weight is nonnegative and decreasing in this window.) With weight \(w(b)=b\) the error is \(O(q)\). Summing after multiplication by \(1/d\) gives the displayed logarithmic errors. Replacing the truncated sum \(\sum_{d\le q}\mu(d)/d^2\) by \(1/\zeta(2)\) changes each main term by \(O(1/q)\) times the total weight. Finally the elementary unrestricted weighted sums are \(qL^2/2+O(qL+L^3)\) and \(qL+O(q+L^2)\).

At \(L=\sqrt{\zeta(2)h}\pm C\log h\), taking fixed sufficiently large \(C\), these estimates give
\[
 A_h(q)\gtrless q^2/2\ \text{by at least a constant times }q^{3/2}\log q
\]
with the corresponding upper/lower sign. The conclusion follows by writing the main gap as \(\frac{q}{2\zeta(2)}(L^2-\zeta(2)q)\), noting \(q-h=O(\sqrt h)\). At the upper benchmark \(A_h\) beats all competitors, since \(f_b\le q^2/2\). At the lower benchmark it loses to the prime benchmark. Integer rounding of the benchmarks is harmless.

There is no later loss or earlier appearance outside the benchmark interval. For fixed \(b\), \(f_b(q)/q^2\) is nondecreasing for all real \(q>0\) and, wherever differentiable,
\[
 0\le\frac{d}{dq}\frac{f_b(q)}{q^2}
   =\frac{\varphi(b)\lfloor q/b\rfloor\big(b(\lfloor q/b\rfloor+1)-q\big)}{q^3}
 \le\frac1q .
\]
The last inequality follows from \(\lfloor q/b\rfloor b\le q\) and \(\varphi(b)\le b\le q\) whenever the derivative is nonzero. Its continuous pieces join at multiples of \(b\). The same monotonicity holds for \(A_h(q)/q^2\), as a locally finite sum. Thus it stays above \(1/2\) beyond the upper benchmark. Below the lower benchmark its normalized value is at most \(1/2-c\log h/\sqrt h\). For \(h<q\) in this lower region the prime benchmark yields a competitor at least \(1/2-O(h^{-1/2})\) in normalized frequency, uniformly, since \(q\sim h\). For \(q\le h\) no maximum label occurs.

Inside the benchmark interval, at all noninteger \(q\),
\[
 (A_h/q^2)'=q^{-2}\sum_{h<b<q}\varphi(b)-2 A_h/q^3 \gg q^{-1/2}.
\]
For large \(h\) this exceeds \(1/q\) throughout the interval. By the piecewise derivative bounds the gap between the normalized maximum label and the maximum over all competitor labels is strictly increasing there. In detail, partition any interval at the finitely many breakpoint integers, where all functions are continuous, and apply the common upper derivative bound to every competitor and the strict common lower bound to \(A_h/q^2\). Thus the gap crosses zero once on the real interval. This proves the assertion for integer \(q\) including possible equality at one integer only. No complete ordering among the remaining exact labels is asserted.

## Context

Source check 18 December 2026: [Awan et al., arXiv:2611.07303v2, Remark 5.2 and Question 1](https://arxiv.org/html/2611.07303v2) derive the three-point aggregate failure constant and study the unordered popular values. [Shin, §11](https://arxiv.org/html/2609.01690v1) has the fixed-order label coefficients and rank-one deficits. These are prior and do not supply the moving-order exact mode comparison above. No priority or external-review claim. Nothing here determines a four-point frequency ranking.

Run `node check.cjs` for exact direct comparison through q=40 and eight finite onset replays as large as h=40,000. The proof, not the replay, supplies the asymptotic and eventual permanence.
