# An unconditional triple-logarithmic upper bound for Erdős's prime residue multicovering function

## Abstract

For each positive integer \(N\), select one residue class modulo every prime \(p\leq N\). Let \(f(N)\) be the largest achievable minimum number of selected classes containing each integer in \([1,N]\). Erdős asked in 1979 for a two-fold or more generally an \(r\)-fold covering, and in 1980 explicitly asked whether \(f(N)\to\infty\). The two-fold statement has recently been proved by Chojecki and formalized by Xu. We prove the uniform unconditional upper bound
\[
f(N)\leq \log\log\log N+O(1).
\]
This improves the elementary averaging bound \(\log\log N+O(1)\). Moreover, for each fixed \(\varepsilon>0\), every assignment has \(\gg_\varepsilon N\log\log N/\log N\) points lying in at most \((1+\varepsilon)\log\log\log N\) selected classes. The mechanism is to average on a carefully sifted subset, not the whole interval, and to use a second, shorter sieve on *each* possible large-prime class. The result does not settle eventual three-fold or ten-fold covering, nor whether \(f(N)\to\infty\).

## 1. Definitions and historical scope

Let \(N\) be a positive integer. For an arbitrary assignment of residues \(a=(a_p\bmod p)_{p\leq N}\), put
\[
C_a(m)=\sum_{p\leq N}{\bf1}_{m\equiv a_p\pmod p},\qquad 1\leq m\leq N,
\quad
f(N)=\max_a\min_{1\leq m\leq N} C_a(m).
\]
For \(N\to\infty\) use \(L=\log\log N\), and all logarithms are natural.

The present theorem concerns exactly the finite assignment problem in Erdős's 1979 paper [1, p. 79, last sentence of §3], including his parenthetical arbitrary \(r\). The sufficiently-large-\(N\) quantifier is necessary even for \(r=2\). Erdős's 1980 survey [2, p. 108, §6 item 6] defines the corresponding \(f(x)\) using classes for primes not exceeding \(x\) and the interval \(1\leq m<x\), and explicitly asks whether it tends to infinity. Replacing the integer interval by \([1,N-1]\) with the same primes \(\leq N\) does not affect the theorem below: every estimate applies equally to an interval of \(N-1\) points, as explained at the end.

Green [3, Problem 45, p. 23] asks for a ten-fold cover. The recent two-fold result [4, Theorem 1.1] and Xu's Lean development [5] are genuine positive antecedents, not results of this paper. The problem catalogue [6] records the two-fold result as solved but not \(r\geq3\); in particular it records Tao's October 31, 2025 comment about the elementary upper bound and his surprise at not being able to improve it. Our theorem is an upper estimate in this remaining higher-multiplicity direction only.

**Theorem 1.** There is an absolute constant \(B\) such that for every sufficiently large \(N\) and every assignment \(a\), some \(m\in[1,N]\) has
\[
C_a(m)\leq \log L+B.
\]
More generally, for each fixed \(\varepsilon>0\), at least \(c_\varepsilon NL/\log N\) such integers have \(C_a(m)\leq(1+\varepsilon)\log L\). All constants are independent of the assignment.

## 2. A uniform elementary consequence of the dimension-one fundamental lemma

Write
\[
V(z)=\prod_{q\leq z}(1-1/q).
\]
For any integer interval \(J\) of length \(H\) (number of integers), and an arbitrary forbidden residue \(b_q\bmod q\) for every prime \(q\leq z\), let
\[
S(J,z)=\#\{t\in J:t\not\equiv b_q\bmod q\text{ for all }q\leq z\}.
\]
For real \(z\geq2\), every squarefree integer \(d\) composed of such primes has exactly one joint forbidden residue class by CRT. Its count in \(J\) is
\[
H/d+r_d,\qquad |r_d|\leq1.
\]
Thus \(g(d)=1/d\) is the dimension-one sieve density. Mertens' estimate gives the standard uniform product condition
\[
\prod_{w\leq q\leq z}(1-1/q)^{-1}
\leq \frac{\log z}{\log w}
\left(1+\frac{K}{\log w}\right),\qquad 2\leq w\leq z,
\]
with a fixed absolute constant \(K\) (enlarge \(K\) for small \(w\)). The same condition holds if any subset of primes is omitted. In particular the sieve dimension and constants do not depend on the chosen residues.

We use the classical dimension-one fundamental lemma [7] with level \(D\) and parameter \(s=\log D/\log z\). In its usual remainder form, for \(s\) sufficiently large,
\[
S(J,z)=H V(z)\{1+O_K(e^{-c s})\}+O(D),
\tag{1}
\]
where \(c>0\) is absolute. The remainder is bounded by \(\sum_{d\leq D}|r_d|\leq D\), using the upper and lower sieve weights bounded by one (or the equivalent bounded-remainder formulation). This application needs no distribution theorem for primes in arithmetic progressions. In particular when \(H\geq z^{s_0}\), \(s_0\to\infty\), take \(D=H^{1/2}\); then
\[
S(J,z)=H V(z)\{1+O(e^{-c' s_0})+O(H^{-1/2}\log z)\}.
\tag{2}
\]
The relative error uses \(V(z)\asymp1/\log z\). All estimates are uniform in the interval location, the forbidden classes, and all sufficiently large \(s_0\).

We also use the following upper bound, valid for every \(H\geq1\):
\[
S(J,z)\ll \frac{H}{\log(2H)}
\quad\text{if }z\geq H^{1/10}.
\tag{3}
\]
Indeed for \(H\) larger than an absolute constant, sieve only by primes up to \(H^{1/10}\), apply the upper dimension-one sieve with level \(H^{1/2}\) and fixed parameter \(s=5\), and absorb its \(O(H^{1/2})\) remainder into \(H/\log(2H)\). Equivalently one may use (1) at a larger fixed parameter, say by retaining only primes up to \(H^{1/100}\); this changes only the absolute implied constant and avoids any fixed-small-\(s\) convention. For bounded \(H\), the trivial count is sufficient.

This proves all uniformity needed in our two applications. In particular if \(p>z\) is prime and one restricts \(m\) to \(m\equiv a_p\pmod p\), write \(m=a_p+pt\). The variable \(t\) runs through a consecutive integer interval of length \(H\) with \(|H-N/p|\leq1\). For each \(q\leq z\), multiplication by \(p\) is invertible modulo \(q\), so avoidance becomes exactly one forbidden residue in \(t\). Equations (1)–(3) apply without any change in their constants or dimension.

## 3. The sifted set

Let
\[
z=\exp\{\log N/L\},\quad u=\sqrt L,\quad
S=\{m\in[1,N]:m\not\equiv a_q\pmod q\text{ for all }q\leq z\}.
\]
By (2), since \(N=z^L\),
\[
|S|=(1+O(e^{-c'L})+O(N^{-1/2}\log z))N V(z)
\asymp NL/\log N.
\tag{4}
\]
For \(m\in S\), the hits counted by \(C_a(m)\) come only from \(p>z\). Set
\[
H_p=\#\{m\in S:m\equiv a_p\pmod p\}.
\]
Then
\[
\frac1{|S|}\sum_{m\in S}C_a(m)=\frac1{|S|}\sum_{z<p\leq N}H_p.
\tag{5}
\]
Split the prime range into
\[
\begin{array}{ll}
{\rm I}:& z<p\leq N/z^u,\\
{\rm II}:&N/z^u<p\leq N/z^{10},\\
{\rm III}:&N/z^{10}<p\leq N.
\end{array}
\]
For large \(N\), \(u>10\) and the ranges are ordered. Empty ranges would simply contribute zero.

### I. Long progressions

For \(p\) in range I, the progression length \(H=N/p+O(1)\) is at least \(z^u-1\). By (2), uniformly therein,
\[
H_p=\frac Np V(z)(1+O(e^{-c''u})+O(z^{-u/3}\log z)).
\]
In obtaining this expression we absorb the rounding \(O(1)\) in \(H\), which is a relative \(O(z^{-u})\). Consequently (4) and Mertens' prime reciprocal estimate give
\[
\frac1{|S|}\sum_{\rm I}H_p
\leq(1+O(e^{-c'''u}))\sum_{z<p\leq N}\frac1p
=\log L+O(1).
\tag{6}
\]
The error is bounded absolutely because \(e^{-c'''\sqrt L}\log L\to0\). Here and below a positive constant in an exponent can be reduced to absorb harmless smaller errors.

### II. Transition progressions

For range II we have \(H\asymp N/p\geq z^{10}-1\). Apply the upper sieve at a fixed large parameter, by using primes up to \(z^{1/100}\) if necessary. It gives
\[
H_p\ll N/(p\log z).
\]
Partial summation and the prime-count upper bound \(\pi(t)\ll t/\log t\) imply, for \(N/z^u<p\leq N\),
\[
\sum\frac1p\ll \frac1{\log N}+\frac{u\log z}{\log N}\ll u/L.
\]
Indeed all these primes exceed \(\sqrt N\) for large \(N\), so \(\log t\geq \tfrac12\log N\) throughout the integral. Dividing by (4) therefore bounds the entire range II contribution by \(O(u/L)=o(1)\).

### III. Short progressions

In range III write \(h=N/p\in[1,z^{10})\). Its integer progression length \(H=h+O(1)\) satisfies \(H\asymp h\). Sieve in that progression only by primes up to \(\min(z,h^{1/100})\). For \(h\) above an absolute constant, this cutoff is \(h^{1/100}\leq z^{1/10}\) (and hence at most \(z\)); using the upper sieve with fixed large parameter gives
\[
H_p\ll \frac{h}{\log(2h)}.
\tag{7}
\]
For bounded \(h\) the trivial \(H\ll h\) gives the same bound with a larger constant. The progression may be very short but the expression remains valid, with no claim of an asymptotic in that case.

Partition by \(2^j\leq h<2^{j+1}\), \(j\geq0\), so \(p\in(N/2^{j+1},N/2^j]\). Since \(p>\sqrt N\) for large \(N\), the number of primes in this band is at most
\[
\pi(N/2^j)\ll N/(2^j\log N)
\]
even if the bottom or top band is truncated. Each contributes at most \(C2^j/(j+1)\) by (7), so the total in that band is \(O(N/((j+1)\log N))\). Summing through \(j\leq10\log z/\log 2\),
\[
\sum_{\rm III}H_p
\ll \frac N{\log N}\left(1+\log(2+\log z)\right)
\ll NL/\log N.
\tag{8}
\]
By (4), this contribution to (5) is \(O(1)\). The essential saving over merely bounding each \(H_p\) by \(h+1\) is the harmonic denominator \(j+1\). It comes from a second sieve, now inside the large-prime congruence class, and is uniform for all original residue choices.

Combining (5)–(8),
\[
\frac1{|S|}\sum_{m\in S}C_a(m)\leq \log L+B.
\tag{9}
\]
This proves the first assertion by taking the minimum on the nonempty set \(S\), and then the maximum over all assignments.

For the second assertion apply Markov's inequality to the nonnegative \(C_a(m)\) for uniformly sampled \(m\in S\): the fraction exceeding \((1+\varepsilon)\log L\) is at most
\[
\frac{\log L+B}{(1+\varepsilon)\log L}\leq 1-c'_\varepsilon
\]
for all large \(N\). Combining with (4) proves the claimed abundance. With threshold \(\log L+B+1\), the same argument gives at least \(\gg |S|/(\log L+B+1)\) low-hit points. No assertion is made that the chosen point is unique or that the upper bound is asymptotically sharp.

### Endpoint and translation

All estimates apply equally to an arbitrary interval of \(N\) or \(N-1\) consecutive integers, with the same prime cutoff \(N\), since all CRT block counts have remainder at most one and all progression lengths are \(N/p+O(1)\). In particular the original 1980 convention \(1\leq m<N\) and the modern closed endpoint \(1\leq m\leq N\) both satisfy the theorem. Real \(x\) can be reduced to an integer by replacing \(\lfloor x\rfloor\) and the interval length with quantities differing by at most one. The function \(F(x)\) over all integer moduli is not being bounded here.

## 4. Relation to prior work and limitations

The elementary upper bound follows immediately from averaging \(C_a(m)\) over all \(m\leq N\), since each class meets the interval in at most \(N/p+1\) points:
\[
f(N)\leq\sum_{p\leq N}(1/p+1/N)=L+O(1).
\]
The bound (9) replaces \(L\) by \(\log L\), which is an order-of-growth improvement. In contrast to constructions for long prime gaps, this is a uniform obstruction to *every* assignment, not a statement about a random assignment or about a specific zero-residue construction. It is not a disproof of eventual \(r\)-fold covering for any fixed \(r\). The positive two-fold result, the arbitrary-modulus variant, and the one-fold covering/Jacobsthal problem are different and remain fully credited.

Targeted current searches on Erdős #689, Green 45, minimal/maximum prime residue-class multiplicity, iterated logarithmic upper bounds and covering-system aliases found the two-fold construction/formalization, the classical averaging upper bound, and adjacent one-fold problems #279 and #688, but no exact matching triple-log estimate in the retrieved sources. Final raw WRS 14,045 and live AIRR 5,249 full-record searches gave only unrelated results, including numerical GREEN identifiers; the fresh untruncated own-repository tree at d6c0f419 (87,393 paths, Jan 1 2027) gave no exact result. Three independent internal cold mathematical reviews reconstructed all steps, including the progression-specific sieve, relative error estimates and dyadic summation. This is a scoped search and internal audit, not a comprehensive priority assertion or external peer review.

## References

[1] P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, actual printed p.79 §3 final sentence. [Author archive PDF](https://static.renyi.hu/~p_erdos/1979-23.pdf#page=9).

[2] P. Erdős, *A survey of problems in combinatorial number theory*, Annals of Discrete Mathematics 6 (1980), 89–115, actual printed p.108, §6 item 6. [Author archive PDF](https://static.renyi.hu/~p_erdos/1980-03.pdf#page=20). The print refers to its numbered (7) congruences as (1) in the following sentence; the meaning is explicit.

[3] B. Green, *100 Open Problems*, version dated 30 January 2026, Problem 45, printed p.23. [Author PDF](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=23).

[4] P. Chojecki, *A greedy matching proof of Erdős's two-fold residue-class problem*, dated 27 April 2026, Theorem 1.1. [Primary manuscript](https://www.ulam.ai/research/erdos689.pdf).

[5] L. Xu, *Erdős 689: eventual double covering by prime residue classes*, Lean development, Palomar registration 20 Sept 2026; [immutable source](https://github.com/linrock/math-proofs/tree/54f272582dd71321ab9d458663d675edd3d0a463/erdos-689). Also M. Zribi and P. Chojecki's July 2026 joint proof claim, recorded on the problem page.

[6] [Erdős Problem 689](https://erdosproblems.ai/wiki/problems/integer_sequences/E0689), current source-linked catalogue snapshot (updated Dec22, accessed Jan1 2027), original [problem page](https://www.erdosproblems.com/689), historical discussion and status. The catalogue explicitly distinguishes two-fold from higher multiplicities and records the trivial averaging bound.

[7] H. Iwaniec, *Rosser's sieve*, Acta Arith. 36 (1980), 171–202, classical fundamental lemma Theorem 4 and its preceding dimension-one hypotheses (1.2), (1.3); [primary PDF](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf). See also classical Mertens and Chebyshev estimates. We use no asserted new sieve theorem.