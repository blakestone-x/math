# A fourth-logarithmic upper bound for Erdős's prime residue multicovering problem by stratified one-hit sieving

## Abstract

For each prime \(p\leq N\) choose one residue class \(a_p\bmod p\), and let \(f(N)\) be the largest achievable minimum number of chosen classes containing every integer in \([1,N]\). This is the higher-multiplicity function introduced by Erdős in 1980, after asking in 1979 for double and arbitrary \(r\)-fold coverings; Green's Problem 45 asks for ten-fold covering. The recently solved two-fold case is credited. We prove the unconditional, uniform upper bound
\[
f(N)\leq\left(\frac1{\log 2}+o(1)\right)\log_4 N,
\]
where \(\log_4 N=\log\log\log\log N\). This is two iterated logarithms smaller than the elementary averaging upper bound. The mechanism is to average over integers having *exactly one* hit in each of a decreasing sequence of prime bands. Their reciprocal masses are chosen backwards from the largest primes, with successive cumulative products approximately squaring. A second, truncated dimension-one sieve in every large-prime congruence class bounds its intersection with these carefully conditioned survivors. The selected-hit count grows extremely slowly, while the sieve dimension remains one. We explicitly control the growing number of selected primes and all CRT remainder sums. The result does not decide eventual \(r\)-fold covering for any fixed \(r\geq3\), or whether \(f(N)\to\infty\).

## 1. Historical statement and theorem

For each positive integer \(N\) and arbitrary residues \(a=(a_p\bmod p)_{p\leq N}\), define
\[
C_a(m)=\sum_{p\leq N}{\bf1}_{m\equiv a_p\pmod p},\quad
f(N)=\max_a\min_{1\leq m\leq N}C_a(m).
\tag{1}
\]
All logarithms are natural except an explicitly written base-2 logarithm. Write \(\log_j N\) for the \(j\)-fold iterated natural logarithm, for sufficiently large \(N\).

The exact historical statements are [1, printed p.79 §3 last sentence] and [2, printed p.108 §6 item 6]. The latter introduces \(f(x)\) using \(1\leq m<x\) and primes up to \(x\), and asks whether it tends to infinity. Our argument applies equally to \(1\leq m<N\), since it uses interval lengths \(N+O(1)\). Green [3, Problem 45 p.23] asks about multiplicity ten. The current sufficiently-large-\(N\) formulation of Erdős Problem 689 concerns multiplicity two, affirmatively answered by Chojecki [4] and formalized by Xu [5]. The source-linked catalogue [6] records the exact two-fold theorem as solved, with higher multiplicity unresolved, and attributes the elementary \(f(N)\leq\log_2 N+O(1)\) averaging upper bound to the discussion. Our theorem gives new quantitative upper control on the general function, not another proof of the two-fold result and not a resolution of those higher fixed-multiplicity questions.

**Theorem 1.** Uniformly over every assignment of one residue modulo each prime up to \(N\), there is an integer \(m\in[1,N]\) satisfying
\[
C_a(m)\leq\left(\frac1{\log 2}+o(1)\right)\log_4 N,
\tag{2}
\]
where the \(o(1)\) is independent of the assignment. More strongly, there is a set \(S\) of integers on which the mean of \(C_a\) is at most the right-hand side, with \(|S|\gg N\log_4N/\log N\), and the proportion of \(S\) satisfying
\[
C_a(m)\leq\left(\frac1{\log 2}+\varepsilon\right)\log_4N
\]
tends to one for every fixed \(\varepsilon>0\). The same statements hold for any interval of \(N\) or \(N-1\) consecutive integers with prime cutoff \(N\).

The earlier elementary double-sieve bound in our separate companion [8] was \(f(N)\leq\log_3N+O(1)\). Here we change the conditioning from zero hits in all primes below one cutoff to a sequence of prime bands with one hit in each. No strong lower bound on \(f(N)\) is claimed.

## 2. A uniform sieve counting lemma with selected prime tuples

For \(t\geq2\), put
\[
V(t)=\prod_{q\leq t}(1-1/q),
\qquad W(t)=\sum_{q\leq t}\frac1{q-1}.
\]
Mertens' theorems give
\[
V(t)\sim e^{-\gamma}/\log t,\quad
V(t)\asymp1/\log t,\quad
W(t)=\log\log t+O(1)
\tag{3}
\]
uniformly for \(t\geq2\). In the last identity, the difference between \(1/(q-1)\) and \(1/q\) is summable. We also use the more precise \(W(t)=\log\log t+c_0+o(1)\), but the bounded-error estimate suffices for all harmonic band lengths below.

Let \(J\) be a consecutive integer interval of length \(H\), and give each prime \(q\leq t\) one designated residue. A set of distinct selected primes \(E\subseteq\{q\leq t\}\) prescribes that the variable belongs to their designated classes and avoids the designated class at every other prime \(q\leq t\). Set \(d=\prod_{q\in E}q\). The selected classes give exactly one residue modulo \(d\) by CRT. In that progression the variable has integer interval length \(H'=H/d+O(1)\). Each remaining \(q\leq t\) is coprime to \(d\), and invertibility of \(d\) transforms its designated class into one forbidden class in the new variable.

Consequently, for squarefree \(v\) composed of remaining primes, the joint forbidden-class count is \(H'/v+O(1)\), with remainder at most one. The sieve density \(g(v)=1/v\) and dimension-one product hypothesis hold with universal constants, even after the omission of *any* selected primes, because the Euler product over a subset of primes is bounded by the full product on every prime interval. Specifically Mertens yields
\[
\prod_{w\leq q\leq t,\,q\notin E}(1-1/q)^{-1}
\leq \frac{\log t}{\log w}\left(1+\frac{K}{\log w}\right),
\quad 2\leq w\leq t.
\]
Here the fixed \(K\) is independent of \(E\), even if \(|E|\to\infty\). The ordinary dimension-one fundamental lemma [7, Theorem 4] gives
\[
\#J_E=
H' V(t)\prod_{q\in E}(1-1/q)^{-1}
\{1+O(e^{-c s})\}+O((H')^{1/2}),
\tag{4}
\]
where the level is \(D'=(H')^{1/2}\), \(s=\log D'/\log t\), and \(s\) is sufficiently large. The exponential error can be weakened from the usual fundamental-lemma error, and the remainder \(\sum_{v\leq D'}|r_v|\leq D'\) follows from the bounded sieve weights. For all uses we have \(s\to\infty\); no fixed-small-\(s\) formula is needed.

We shall apply (4) in a regime with integer parameters \(R\to\infty,\ D=100(R+10)\), a real \(h\geq2^D\), interval length \(H=h+O(1)\) with absolute rounding, cutoff \(2\leq t\leq h^{1/D}\), and at most \(R+3\) selected primes. Here
\[
d\leq t^{R+3}\leq h^{(R+3)/D}\leq h^{1/100}.
\]
Thus \(H'=h/d+O(1)\geq \tfrac12 h^{99/100}\) for sufficiently large \(R\). The sieve parameter obeys
\[
s\geq \frac{(99/200)\log h-O(1)}{(\log h)/D}\geq D/3.
\]
The rounding \(H'\) relative to \(h/d\) is \(O(h^{-99/100})\). The fundamental lemma's absolute remainder divided by the main term of (4) is at most
\[
\frac{C(H')^{1/2}}{H' V(t)\prod_{q\in E}(1-1/q)^{-1}}
\leq C\log t\, h^{-99/200}
\leq C(\log h)h^{-99/200}=o_R(1).
\]
The final limit is uniform in every \(h\geq2^D\); for example the right side is decreasing for large \(h\), and its value at \(2^D\) goes to zero. Together with the uniform exponential error in (4), this proves
\[
\#J_E=(1+O(\eta_R))\,h V(t)\prod_{q\in E}\frac1{q-1},
\quad \eta_R\longrightarrow0,
\tag{5}
\]
with absolute uniformity in all intervals, assignments, \(h,t,E\) satisfying the stated bounds. The empty product is one.

Crucially, (5) also controls *sums over growing families of selected tuples* with no combinatorial loss in the relative error. To see this explicitly, for any collection \(\mathcal E\) of distinct possible selected-prime sets, their events are disjoint since each specifies the exact hit set up to \(t\). Each term has a nonnegative main term \(M_E=h V(t)\prod_{q\in E}(q-1)^{-1}\), and the absolute CRT remainder and all other errors in that term are bounded by \(\eta_R M_E\), with the *same* \(\eta_R\) independent of \(E\). Therefore
\[
\left|\sum_{E\in\mathcal E}\#J_E-\sum_{E\in\mathcal E}M_E\right|
\leq\eta_R\sum_{E\in\mathcal E}M_E.
\tag{6}
\]
In particular the number of tuples can be arbitrarily large; the total CRT remainders are bounded relative to the total main term, not by an unverified assertion that a fixed-\(r\) formula holds uniformly for growing \(r\).

If the original variable is already restricted to a prime congruence \(m\equiv a_p\bmod p\) with \(p>t\), first write \(m=a_p+pj\). The variable \(j\) runs through an interval of length \(h+O(1)\), \(h=N/p\), and transforms all designated classes for \(q\leq t\) by invertibility of \(p\). Applying (5)–(6) to \(j\) is legitimate with no extra sieve dimension or constants. This is the precise source of the conditional estimates below.

## 3. Backwards construction of prime bands

Put
\[
L=\log_2N,\qquad R=\left\lceil\frac{\log\log L}{\log 2}\right\rceil,
\quad D=100(R+10),\quad y=N^{1/(2D)}.
\tag{7}
\]
For large \(N\) these tend to infinity, and \(R\sim\log_4N/\log2\). Furthermore
\[
W(y)=\log\log y+O(1)=L-\log(2D)+O(1)=L+O(\log D).
\tag{8}
\]

We partition the primes \(\leq y\), in their increasing order, into \(r\) nonempty consecutive bands \(B_1,\ldots,B_r\), with masses
\[
\lambda_i=\sum_{q\in B_i}\frac1{q-1},
\quad
P_i=\prod_{j=i}^r\lambda_j,\quad P_{r+1}=1,\quad P=P_1.
\]
Let \(A=\sqrt R\) and \(\epsilon=R^{-1/4}\). The construction below guarantees
\[
1\leq \lambda_i,\qquad
r\leq R+3,\qquad
\sum_{i=1}^r\frac{\lambda_i}{P_{i+1}}
\leq A+1+(R+3)\epsilon=o(R).
\tag{9}
\]
This is possible despite the total mass (8) being huge compared with \(R\).

Start from the right (largest primes). Take the longest terminal block whose mass does not exceed \(A\); its mass \(\lambda_r\) lies in \([A-1,A]\), since every individual weight \(1/(q-1)\leq1\). Equation (8) ensures that there are still primes left. Having chosen the terminal bands with product \(P_{i+1}\), let the target for the next band be \(b=\epsilon P_{i+1}\).
- If the remaining total mass is larger than \(b\), take its longest terminal block of mass at most \(b\); its new mass lies in \([b-1,b]\).
- If the remaining mass lies in \([1,b]\), take all remaining primes as the final leftmost band.
- If the remaining mass is in \((0,1)\), merge all those primes into the immediately adjacent band to their right and stop. If no primes remain, stop.

The first target \(b\geq\epsilon(A-1)\to\infty\); each complete later mass is at least \(b-1\geq b/2\geq1\), so the products and the targets never decrease. Thus every formed mass is \(\geq1\), also in the terminal cases. Each full nonlast band has \(\lambda_i/P_{i+1}\leq\epsilon\), as does the final all-remaining band in the second case. A merge in the third case increases at most one band's contribution by at most \(1/P_{i+1}\leq1\), changes no contribution of bands strictly to its right, and there are no bands to its left. The last band's contribution is at most \(A\), or \(A+1\) if it is merged. This proves the sum bound once we bound \(r\).

For every complete step (first case), define \(Q_i=(\epsilon/2)P_i\). Then
\[
\lambda_i\geq(\epsilon/2)P_{i+1}=Q_{i+1},\qquad
Q_i=Q_{i+1}\lambda_i\geq Q_{i+1}^2.
\tag{10}
\]
The starting \(Q_r=(\epsilon/2)\lambda_r\to\infty\), and is at least two for sufficiently large \(N\). After \(k\) complete steps, \(Q\geq2^{2^k}\). By definition \(2^R\geq\log L\), so after \(R+1\) complete steps this lower bound satisfies
\[
Q\geq \exp\{(\log2)2^{R+1}\}\geq L^{2\log2}>2L
\]
for large \(N\). Then the next target \(b=2Q\) exceeds the entire total mass (8). Thus there can be no further complete step, only a terminal band or a merge (or no remaining primes). Including the initial band, at most \(R+1\) complete steps, and at most one additional band, gives \(r\leq R+3\). This completes (9). The construction uses only prime weights, not the residue assignment.

## 4. Exactly one hit in each band

Given any assignment \(a\), let
\[
S=\{m\in[1,N]: m\text{ belongs to exactly one designated class in each }B_i\}.
\tag{11}
\]
Thus \(C_a(m)\) counts exactly \(r\) hits from primes \(q\leq y\), for every \(m\in S\). We now estimate its size, and its intersections with every large-prime designated class.

Apply (5)–(6) with \(h=N\), \(t=y\leq N^{1/D}\), and exactly one chosen prime in each band, so \(|E|=r\leq R+3\). The corresponding events are disjoint and their union is precisely \(S\). The weighted main terms factor:
\[
|S|=(1+O(\eta_R))N V(y)\prod_{i=1}^r\lambda_i
=(1+o(1))N V(y)P
\asymp \frac{ND}{\log N}P.
\tag{12}
\]
The last equality uses \(V(y)\asymp1/\log y=2D/\log N\), with absolute constants. In particular \(P\geq1\) and \(S\) is nonempty for all large \(N\), with \(|S|\gg N\log_4N/\log N\).

For every prime \(p>y\), write
\[
H_p=\#\{m\in S:m\equiv a_p\pmod p\},\qquad h=N/p.
\]
The mean contribution of the primes \(p>y\) on \(S\) is
\[
\mathcal A=\frac1{|S|}\sum_{y<p\leq N}H_p.
\tag{13}
\]
We shall prove \(\mathcal A=o(R)\) uniformly.

### 4.1. Medium primes \(y<p\leq\sqrt N\)

Here \(h\geq\sqrt N\) and \(y=N^{1/(2D)}\leq h^{1/D}\). For large \(N\), \(h\geq2^D\), so by (5)–(6) in the designated progression modulo \(p\), keeping cutoff \(t=y\) and the same exact-one-hit requirements,
\[
H_p=(1+O(\eta_R))hV(y)P.
\]
Combining with (12),
\[
\frac1{|S|}\sum_{y<p\leq\sqrt N}H_p
\ll \sum_{y<p\leq\sqrt N}\frac1p
=\log D+O(1)=o(R).
\tag{14}
\]
We used Mertens' identity since \(\log y=(\log N)/(2D)\). The estimates are exact up to the same uniform relative error as (5).

### 4.2. Large primes \(p>\sqrt N\) with \(h\geq2^D\)

Now choose the shorter sieve cutoff
\[
t=h^{1/D}\in[2,y].
\]
This is the largest cutoff that preserves the uniform growing-selected-tuple estimate (5) in our argument; any smaller one would also work. Let \(i=i(t)\) be the index of the band containing the cutoff, with the endpoint convention that a band whose last prime is the cutoff is still considered the current band. Every fully preceding band has exactly one hit for a point in \(S\), and the truncated band up to \(t\) has at most one hit. If the cutoff lies between primes, the same statement holds with the appropriate partial band (possibly empty). Requirements on later primes are dropped for an upper bound.

Apply (5)–(6) in the progression modulo \(p\) with this cutoff, exactly one chosen prime from each of \(B_1,\ldots,B_{i-1}\), and zero or one from \(B_i\cap[2,t]\). The events are disjoint; their union includes all points counted by \(H_p\). The allowed selected sets have size at most \(i\leq r\). Their weighted sum is exactly
\[
\prod_{j<i}\lambda_j\left(1+\sum_{\substack{q\in B_i\\q\leq t}}\frac1{q-1}\right)
\leq 2\prod_{j\leq i}\lambda_j
\tag{15}
\]
because \(\lambda_i\geq1\). If \(t\) reaches the last prime of the final band, this at-most-one convention still gives a valid upper bound. Likewise, when \(t=2\) the first band causes no ambiguity. Combining (5), (6), (3) and (15),
\[
H_p\ll \frac{hD}{\log h}\prod_{j\leq i(t)}\lambda_j,
\qquad 2^D\leq h\leq\sqrt N.
\tag{16}
\]
All constants are absolute, including the factor from the partial band. There is no factor exponential in the growing number of bands.

### 4.3. Dyadic summation and the backwards products

For \(p>\sqrt N\), group according to \(2^k\leq h<2^{k+1}\), \(k\geq0\), and restrict to the actual range \(h\leq\sqrt N\). The number of such primes is at most \(\pi(N/2^k)\ll N/(2^k\log N)\), by Chebyshev or the prime number theorem (since \(N/2^k\geq\sqrt N\)). This is an upper count whether or not the end bands are truncated.

For \(k<D\), the elementary progression bound \(H_p\leq h+1\ll2^k\) suffices. Summing these \(D\) bands gives at most \(CND/\log N\). By (12) their contribution to \(\mathcal A\) is \(O(1/P)\leq O(1)\).

For each \(k\geq D\) up to the last dyadic band, put \(t_k=\min(y,2^{(k+1)/D})\). For any prime in that band, the actual \(t\leq t_k\). The factor \(\prod_{j\leq i(t)}\lambda_j\) is nondecreasing in \(t\), since all \(\lambda_j\geq1\). Thus (16) and the prime count imply that the contribution of that band to \(\sum H_p\) is at most
\[
\frac{CND}{(k+1)\log N}\prod_{j\leq i(t_k)}\lambda_j.
\]
Dividing by (12), the corresponding contribution to \(\mathcal A\) is
\[
\frac{C}{(k+1)P_{i(t_k)+1}}.
\tag{17}
\]

It remains to bound the sum of \(1/(k+1)\) over all \(k\geq D\) assigned to a given band by \(C\lambda_i\), with an absolute constant. Let \(b_i\) be the largest prime of \(B_i\), except that for the last band take \(b_r=y\), and set \(b_0=2\). Band \(i\) corresponds to \(b_{i-1}<t_k\leq b_i\), with harmless endpoint conventions and first-band inclusion of equality at 2. For all but possibly the last truncated dyadic band, this means
\[
D\log b_{i-1}/\log2 < k+1\leq D\log b_i/\log2.
\]
The harmonic sum on this integer interval is at most
\[
C+\log\frac{\log b_i}{\log b_{i-1}}.
\]
The bounded additive constant covers endpoints, empty intervals, and the possible extra truncated last band at \(t_k=y\). By (3),
\[
\log\frac{\log b_i}{\log b_{i-1}}
\leq W(b_i)-W(b_{i-1})+C
\leq \lambda_i+C.
\]
For \(i=1\) the weight of the prime 2 excluded by \(W(b_0)\) only reduces the difference, and for the final band replacing the last prime by \(y\) adds no prime weight. Since \(\lambda_i\geq1\), the harmonic sum is \(O(\lambda_i)\) with one universal constant.

We may now group (17) by band and use (9). The total contribution of large primes is
\[
\frac1{|S|}\sum_{\sqrt N<p\leq N}H_p
\ll 1/P+\sum_{i=1}^r\frac{\lambda_i}{P_{i+1}}
\ll 1+A+1+(R+3)\epsilon=o(R).
\tag{18}
\]
The main gain is the denominator \(P_{i+1}\) in the earlier bands: the small-cutoff progression cannot enforce the later one-hit conditions, but their factors remain in the *global* size of \(S\), so the loss of those conditions is harmless when the band masses are chosen backwards as in (10). The factor \(D\) in the shorter sieve and the \(D\) in the global density (12) cancel exactly.

Together (14) and (18) prove the uniform \(\mathcal A=o(R)\).

## 5. Conclusion and abundance

For \(m\in S\) the small-prime hit count is exactly \(r\), so by (12)–(14), (18),
\[
\frac1{|S|}\sum_{m\in S}C_a(m)=r+\mathcal A
\leq R+3+o(R)=(1+o(1))R.
\]
Taking the minimum on \(S\), then the maximum over the arbitrary assignments \(a\), proves (2) by (7).

For the proportion assertion, on \(S\) the excess \(C_a(m)-r\) is nonnegative, and its mean is \(\mathcal A=o(R)\); hence by Markov the fraction for which \(C_a(m)-r>\delta R\) tends to zero for any fixed \(\delta>0\). Since \(r\leq R+3\) and \(R\sim\log_4N/\log2\), this proves the claimed almost-all proportion within \(S\) for every fixed \(\varepsilon>0\). Its cardinality lower bound was established in (12).

The result holds just as stated for an arbitrary interval of \(N\) or \(N-1\) consecutive integers: every CRT progression length remains \(N/d+O(1)\) or \(N/(pd)+O(1)\), and all residue-count remainder bounds and dimension-one sieve hypotheses were independent of interval location. Thus the modern closed endpoint \([1,N]\) and the historical open endpoint \(1\leq m<N\) are both covered. For real \(x\), the floor of the prime cutoff and the interval length differ by at most one, so the same asymptotic follows.

## 6. Scope and priority

Our proof uses the classical dimension-one sieve, Mertens, Chebyshev, and CRT. Its new mechanism is the backwards product choice of prime bands combined with a growing exact-selected-hit decomposition and a second progression-specific sieve. Every constituent sieve is dimension one and its error was kept uniform in §2. In particular the proof does not assert any new higher-dimensional sieve estimate or require distribution of primes in progressions.

The constant \(1/\log 2\) in (2) arises from the squaring recurrence (10); it is an upper coefficient, not an assertion that the true function has that asymptotic or is unbounded. In fact the entire fixed-multiplicity problem \(r\geq3\), including Green's ten-fold question, remains undecided by this theorem. The two-fold positive case is already established by Chojecki–Xu and is not claimed. The unrestricted-modulus \(F(x)\), the single-cover minimal prime cutoff, and random sieve models are separate questions.

Targeted current searches for Erdős #689, Green 45, prime residue multicovering, maximum minimum multiplicity, and iterated-logarithmic upper bounds gave the source-linked double-cover proof, the elementary averaging upper bound, and adjacent one-fold problems #279 and #688, but no matching stratified or fourth-logarithmic estimate in the retrieved records. Raw WRS 14,045 and live AIRR 5,249 full-record searches found only unrelated results, including numerical GREEN identifiers. The fresh untruncated own-repository tree at d6c0f419 (87,393 paths, Jan 1 2027) gave no exact result. Independent internal cold reviews reconstructed all steps, including the growing-tuple uniform sieve remainder, backward prime-band construction, and harmonic band summation. No first-priority assertion beyond this scoped literature comparison or external peer review is intended.

## References

[1] P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, actual printed p.79 §3. [Author archive PDF](https://static.renyi.hu/~p_erdos/1979-23.pdf#page=9).

[2] P. Erdős, *A survey of problems in combinatorial number theory*, Annals of Discrete Mathematics 6 (1980), 89–115, actual p.108 §6 item 6 (the displayed congruences numbered (7) are referred to as (1) in the following sentence). [Author archive PDF](https://static.renyi.hu/~p_erdos/1980-03.pdf#page=20).

[3] B. Green, *100 Open Problems*, version dated 30 January 2026, Problem 45 p.23. [Author PDF](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#page=23).

[4] P. Chojecki, *A greedy matching proof of Erdős's two-fold residue-class problem*, 27 April 2026, Theorem 1.1. [Primary manuscript](https://www.ulam.ai/research/erdos689.pdf).

[5] L. Xu, *Erdős 689: eventual double covering by prime residue classes*, Lean development, Palomar registration 20 September 2026. [Immutable source](https://github.com/linrock/math-proofs/tree/54f272582dd71321ab9d458663d675edd3d0a463/erdos-689). See also M. Zribi and P. Chojecki's July 2026 joint proof claim credited by the problem catalogue.

[6] [Erdős Problem 689](https://erdosproblems.ai/wiki/problems/integer_sequences/E0689), current source-linked catalogue snapshot updated Dec22, accessed Jan1 2027; [original problem and discussion](https://www.erdosproblems.com/689). It records the elementary averaging upper bound, the October 2025 discussion, and the formalized affirmative two-fold result, not the higher-multiplicity question.

[7] H. Iwaniec, *Rosser's sieve*, Acta Arith. 36 (1980), 171–202, Theorem 4 (fundamental lemma) and conditions (1.2), (1.3). [Primary PDF](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf). Standard Mertens estimates supply the dimension-one product inequality used in §2.

[8] Companion, *An unconditional triple-logarithmic upper bound for Erdős's prime residue multicovering function* (2027), exact double-sieve proof. [Companion paper](../ErdosGreen-PrimeResidueMulticovering-UniformTripleLogUpper-DoubleSieve-689-20270101/paper.md).