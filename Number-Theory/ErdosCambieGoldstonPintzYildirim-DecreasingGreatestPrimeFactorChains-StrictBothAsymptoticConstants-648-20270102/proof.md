# Strict improvement of both limiting constants for Erdős's decreasing greatest-prime-factor chains

**Status.** Candidate independent proof, 2027-01-02. Unconditional strict improvements to both bounds of Cambie's 2025 theorem for Erdős problem 648. The order of growth was already solved by Cambie. The existence and precise value of an asymptotic constant remain open; we make neither claim. The prime-gap inputs are classical Goldston–Pintz–Yıldırım (GPY).

## 1. Statement and sources

For an integer \(n\ge3\), let \(g(n)\) denote the maximum length of a sequence of integers \(2\le a_1<\cdots<a_t<n\) with strictly decreasing greatest prime factors \(P(a_i)\).

**Theorem.** There exist absolute constants \(\delta_-,\delta_+>0\) such that
\[
2+\delta_-\le \liminf_{n\to\infty}\frac{g(n)}{\sqrt{n/\log n}}
\le \limsup_{n\to\infty}\frac{g(n)}{\sqrt{n/\log n}}
\le 2\sqrt2-\delta_+ .
\tag{1}
\]
The same result holds with the weak endpoint \(a_t\le n\).

Erdős posed the problem in *Some problems in number theory*, Octogon Mathematical Magazine 3(2) (1995), 3–5. Cambie, *On Erdős problem #648*, Proc. Amer. Math. Soc. 153 (2025), 3315–3317, arXiv:2503.22691v1, Theorem 1, established the bounds \(2\) and \(2\sqrt2\) in (1). His Remark 2, printed manuscript p. 2, asks for the existence and value of the precise constant, anticipates strictness at both endpoints, and specifically notes that large savings are possible in the greedy construction and that upper saturation would force near-central terms to lie near \(n\). We prove these anticipations uniformly in \(n\), by exploiting the positive density of small normalized gaps between consecutive primes.

The actual Cambie paper was read at https://arxiv.org/pdf/2503.22691 (Theorem 1 and Remark 2). The exact GPY source is D. A. Goldston, J. Pintz and C. Y. Yıldırım, *Primes in tuples IV: density of small gaps between consecutive primes*, arXiv:1103.5886v1, https://real.mtak.hu/10064/1/pintz.pdf. In §3, equation (3.1) with (3.2), the proof gives the dyadic statement
\[
 \#\{j:X<p_j\le 2X,\quad p_{j+1}-p_j\le\eta\log X\}
 \gg_\eta X/\log X
 \tag{2}
\]
for every fixed sufficiently small \(\eta>0\). In particular, their Theorem 2 (3.26), p. 10, is an explicit dyadic lower estimate with an exponentially small constant depending on \(\eta\). Their Theorem 3 (4.1), same page, gives the uniform upper estimate
\[
 \#\{j:p_j\le Y,\quad p_{j+1}-p_j\le h\}
 \ll \min\{h/\log Y,1\}\pi(Y)
 \tag{3}
\]
for \(h>2\) as \(Y\to\infty\). We only require fixed tiny normalized gap thresholds, and the implicit constant here is absolute. Both statements were checked in the actual primary PDF: printed pp. 6 and 10. We also use the classical prime number theorem, including its elementary partial-summation consequence \(\sum_{p\le x}p\sim x^2/(2\log x)\).

## 2. A dyadic annulus of short gaps

Fix once and for all a sufficiently small constant \(0<\eta\le1/16\) to which (2) applies. There is \(c_0>0\) such that for all sufficiently large \(X\),
\[
 \#\{j:X<p_j<p_{j+1}\le2X,\quad \Delta_j:=p_{j+1}-p_j\le \eta\log X\}
 \ge c_0 X/\log X.
 \tag{4}
\]
Only at most one gap crossing \(2X\) was removed from (2); decreasing the constant absorbs this. By (3) and PNT, for any fixed \(0<\varepsilon<\eta\), the number of gaps counted in (4) which also satisfy \(\Delta_j<\varepsilon\log X\) is at most \(C\varepsilon X/\log X\) for large \(X\), with absolute \(C\). Choose \(\varepsilon>0\) so small that \(C\varepsilon<c_0/2\). Thus all sufficiently large \(X\) have at least
\[
 c_1 X/\log X,\qquad c_1=c_0/2>0 ,
 \tag{5}
\]
consecutive-prime pairs with both endpoints in \((X,2X]\) and
\[
 \varepsilon\log X\le\Delta_j\le\eta\log X.
 \tag{6}
\]
These are actual consecutive primes globally, not just an arbitrary pair within a dyadic interval. All constants are independent of \(X,n\).

## 3. Upper bound, using loss of near-saturation

Write
\[
 P_*=\sqrt{n\log n/2},\qquad Q_*=\sqrt{2n/\log n},\qquad P_*Q_*=n.
\]
By PNT \(\pi(P_*)=(1+o(1))Q_*\), and \(Q_*\log P_*=(1+o(1))P_*\).

For any admissible chain \(a_i=q_i p_i\), \(p_i=P(a_i)\), the positive integer cofactors \(q_i\) strictly increase: \(a_{i+1}>a_i\) and \(p_{i+1}<p_i\) imply \(q_{i+1}>q_i\). Separate the chain into the initial block with \(p_i>P_*\) (size \(H\)) and final block with \(p_i\le P_*\) (size \(L\)). Since a high prime gives \(q_i<n/p_i<Q_*\) for either endpoint convention, \(H\le Q_*\), and \(L\le\pi(P_*)\).

Let \(\tau>0\) be fixed, small, and suppose \(H+L\ge(2-\tau)Q_*\). Then
\[
 H\ge (1-\tau-o(1))Q_*,
 \quad L\ge(1-\tau)Q_*.
 \tag{7}
\]
In particular \(H>0\) and \(a_H=q_Hp_H\ge H P_*\ge(1-\tau-o(1))n\). The entire remaining chain has total increment at most
\[
 a_t-a_H\le(\tau+o(1))n .
 \tag{8}
\]
Moreover, the number \(M\) of prime labels at most \(P_*\) not used in the chain satisfies
\[
 M=\pi(P_*)-L\le(\tau+o(1))Q_* .
 \tag{9}
\]

Apply (4) with \(X=P_*/2\). Its qualifying pairs are both in \((P_*/2,P_*]\); their number is at least \(c_2 Q_*\) for all sufficiently large \(n\), with a fixed \(c_2>0\) (e.g. \(c_0/3\)). Each omitted prime spoils at most two consecutive-prime pairs. Thus at least
\[
 (c_2-2\tau-o(1))Q_*
 \tag{10}
\]
of these pairs have both endpoints used. When used they occur contiguously in the chain, in descending order, because no prime lies strictly between them. For such an adjacent pair let the earlier, larger prime be \(p\), and the later smaller prime \(p'\). Then \(q\le n/p<2Q_*\), and \(q'\ge q+1\). Therefore the increment obeys
\[
 a'-a=q'p'-qp\ge p'-q(p-p')
 \ge P_*/2-2Q_*\eta\log(P_*/2)
 \ge P_*/3
 \tag{11}
\]
for large \(n\), since \(2\eta\le1/8\) and \(Q_*\log(P_*/2)\sim P_*\). These are distinct adjacent transitions, all after step \(H\); even if they share one endpoint their positive increments are separate summands of the telescoping total.

Choose, for example, \(\tau=\min\{1/10,c_2/10\}\). Equations (8), (10), (11) imply
\[
 \tau+o(1)\ge (c_2-2\tau-o(1))/3,
\]
hence \(5\tau\ge c_2-o(1)\), contradiction. No such chain exists for all sufficiently large \(n\). Consequently
\[
 \limsup_{n\to\infty}g(n)/\sqrt{n/\log n}
 \le \sqrt 2(2-\tau)<2\sqrt2.
 \tag{12}
\]
This holds for even the weak endpoint \(a_t\le n\), regardless of smoothness of cofactors.

## 4. Lower bound, a uniform saving in Cambie's greedy construction

Let \(B=b\sqrt{n\log n}\), where a constant \(b>1\), close to one, will be selected after obtaining an absolute saving. Enumerate all primes in \((\sqrt n,B]\) in descending order as \(r_1>r_2>\cdots>r_s\). Ignore for now whether the constructed numbers exceed \(n\) or have largest prime factor equal to their assigned prime. Define the integer cofactor greedily and unconditionally by
\[
 a_1=r_1,\quad q_1=1,\qquad
 q_i=\left\lfloor a_{i-1}/r_i\right\rfloor+1,\quad a_i=q_ir_i
 \quad(2\le i\le s).
 \tag{13}
\]
Then \(a_i>a_{i-1}\), \(q_i>q_{i-1}\), and \(a_i-a_{i-1}\le r_i\) (including equality when \(r_i\mid a_{i-1}\)). With \(a_0=0\), this gives
\[
 a_i\le\sum_{j=1}^i r_j\le \sum_{p\le B}p
   =(1+o(1))B^2/(2\log B).
 \tag{14}
\]
The estimate is valid for every \(i\), before we know \(a_i<n\). The argument below uses \(B\) as a scale and is uniform for any fixed \(b\) in, say, \([1,2]\).

Consider all consecutive-prime pairs in \((B/3,2B/3]\) satisfying (6) with \(X=B/3\). For large \(n\), the entire interval lies inside \((\sqrt n,B]\). These pairs are adjacent steps in the descending greedy list, and their number is at least
\[
 c_1 (B/3)/\log(B/3)\ge(c_1/4)B/\log B.
 \tag{15}
\]
Write the larger endpoint \(p=r_{i-1}\), the smaller \(p'=r_i\), \(\Delta=p-p'\), and \(q=q_{i-1}\). Since \(p\le2B/3\), the number of preceding primes in \((2B/3,B]\) is a lower bound for \(q\), because the integer cofactors strictly increase from 1. PNT gives this number \((1/3+o(1))B/\log B\). Since \(p>B/3\), (14) gives an unconditional upper bound for \(q=a_{i-1}/p\). In particular, uniformly for all such pairs and all sufficiently large \(n\),
\[
 B/(4\log B)\le q\le 2B/\log B.
 \tag{16}
\]
The upper bound does not invoke the as-yet-unproved assertion \(a_{i-1}\le n\).

By the upper gap restriction and (16),
\[
 0<q\Delta\le 2\eta B < B/3<p'.
\]
Consequently
\[
 \frac{qp}{p'}=q+\frac{q\Delta}{p'}\in(q,q+1),
\]
and the exact greedy cofactor at the next step is \(q_i=q+1\). The increment and saving relative to the naive cost \(p'\) are then exactly
\[
 a_i-a_{i-1}=p'-q\Delta,\qquad
 p'-(a_i-a_{i-1})=q\Delta
 \ge \frac{B}{4\log B}\,\varepsilon\log(B/3)
 \ge\varepsilon B/5.
 \tag{17}
\]
All other increments have nonnegative savings compared with (14), by (13). Summing the distinct transitions in (15) yields
\[
 a_s\le \sum_{p\le B}p-\frac{c_1\varepsilon}{20}\frac{B^2}{\log B}
 \le (1-\gamma)\frac{B^2}{2\log B}
 \tag{18}
\]
for all sufficiently large \(n\), with \(\gamma=\min\{1/4,c_1\varepsilon/20\}>0\). Indeed the saving in units of \(B^2/(2\log B)\) is at least \(c_1\varepsilon/10\), and the PNT relative error tends to zero.

Choose \(b=(1-\gamma/2)^{-1/2}\); this lies strictly between 1 and 2. Since
\[
 \frac{B^2}{2\log B\,n}
 =\frac{b^2\log n}{\log n+\log\log n+2\log b}\longrightarrow b^2,
\]
equation (18) shows \(a_s/n\le(1-\gamma)b^2+o(1)<1\) for large \(n\). Thus all the greedily constructed integers are strictly below \(n\). Their assigned descending prime labels exceed \(\sqrt n\), so every cofactor \(q_i=a_i/r_i<n/r_i<\sqrt n<r_i\); consequently \(P(a_i)=r_i\). This verifies the admissibility that was deliberately deferred before (14).

The sequence has all \(s=\pi(B)-\pi(\sqrt n)\) primes in the chosen interval. PNT gives
\[
 \frac{s}{\sqrt{n/\log n}}\longrightarrow 2b>2
\]
because \(\pi(\sqrt n)=o(\sqrt{n/\log n})\). Hence \(\liminf g(n)/\sqrt{n/\log n}\ge 2b\), completing (1) with \(\delta_-=2(b-1)\), \(\delta_+=\sqrt2\tau\).

## 5. Scope

The proof is a transfer of classical *positive-density* prime-gap estimates to the two bounds in Cambie's original argument. No conjecture about prime gaps (Poisson law, Cramér, or Hardy–Littlewood) is required, and the proof applies to every sufficiently large endpoint. The available small-gap lower constants are very small; no numerical optimization is claimed. An asymptotic constant \(c\), if it exists as Cambie conjectures, must lie strictly between the two endpoints of his interval. This does not prove the existence of that limit or calculate it. The order-of-growth solution, its original constants, the greedy algorithm, and the anticipation of strict inequalities are due to Cambie.

## Audit and prior receipt (pending)

Actual primary Cambie and GPY PDFs verified as above. Current targeted searches for Cambie/#648 and strict improvements, greatest-prime-factor chains, Davis exact, Nistal, Grand Challenge and the current formal-conjectures entry found the order theorem and its original interval, but no matching strict-asymptotic-constant improvement. The related 2025 paper *Increasing sequences with decreasing prime factors* concerns the **smallest** rather than greatest prime factor. Full raw registry/own canonical checks and independent proof reviews pending. 

Independent Director cold audit HARD at 11,165 bytes: independently reconstructed the high-block saturation/short-transition cost and the lower greedy middle-annulus saving, unconditional cofactor bounds and strict admissibility. Director canonical own tree broad author/structural aliases found no relevant prior. Discovery cold HARD at the same mathematical version, including exact GPY hypotheses. At 04:54 UTC the live AIRR 5,340 full-record search for Cambie/#648/decreasing largest or greatest prime factor returned only unrelated Cambie graph-coloring-reconfiguration ARR-2026-7W24X61ZJK9ZJAV8. WRS live access returned 403; independent 04:49 full-record fetch of 14,045 records returned zero broad matches. Exact current web and direct primary sources as above. These are scoped searches, not an exhaustive priority guarantee.
