# A sharp corrected metric criterion for blocks of intermediate-convergent denominators

Blake Stone — January 1, 2027

## Abstract

Haynes and Vaaler's 2009 proposed metric divergence criterion for intermediate-convergent denominators fails for widely separated contiguous blocks, as shown by the exact Farey first-hit calculation in a companion paper. We give a sharp positive replacement for such clustered sets. For any fixed \(\epsilon>0\), take blocks \([N_i,N_i+H_i]\) with \(0\le H_i\le N_i-2\) and \(N_{i+1}\ge N_i^{4+\epsilon}\). Define
\[
 w_i=\sum_{j=0}^{H_i}\frac{\varphi(N_i+j)}{(N_i+j)^2}
                 \left(1+\log\frac{N_i}{j+1}\right).
\]
Almost every irrational has infinitely many intermediate or principal convergent denominators in their union if and only if \(\sum_i w_i=\infty\). If the series converges, the intersection is finite almost surely. The proof is based on a uniform local lower bound for the mass of a Farey first-hit event in every interval of length at least \(N^{-a}\), for any fixed \(a<1/2\). This is proved using the classical square-root discrepancy of inverse residues in two fixed intervals, with care for individual highly composite denominators. It remains valid for singleton blocks. We do not assert a universal criterion for arbitrary denominator sets or for blocks with only geometric separation.

## 1. Statement

Write \(D(x)\) for the set of all principal and intermediate convergent denominators of an irrational \(x\in(0,1)\), with exactly the convention of Haynes–Vaaler [1] and Haynes [2]. For integers \(N\ge3\) and \(0\le H\le N-2\), let
\[
 E(N,H)=\{x\in(0,1)\setminus\mathbb Q:D(x)\cap[N,N+H]\ne\varnothing\},
\]
and define
\[
 W(N,H)=\sum_{j=0}^H\frac{\varphi(N+j)}{(N+j)^2}
                         \left(1+\log\frac{N}{j+1}\right).
\tag{1}
\]
Lebesgue probability on \((0,1)\) is denoted by \(\mu\). The logarithm is natural.

**Theorem 1 (block weight and local mass).** There are absolute positive constants \(c,C\) such that for all such \(N,H\),
\[
 cW(N,H)\le\mu(E(N,H))\le CW(N,H).
\tag{2}
\]
Furthermore, for each fixed \(0<a<1/2\) there are \(c_a>0\) and \(N_a\) such that whenever \(N\ge N_a,\ |I|\ge N^{-a}\), and \(I\subset(0,1)\) is any interval,
\[
 \mu(E(N,H)\cap I)\ge c_a |I|W(N,H)
                         \ge (c_a/C)|I|\mu(E(N,H)).
\tag{3}
\]
The width \(H\) can depend arbitrarily on \(N\), including \(H=0\).

**Theorem 2 (exact lacunary block criterion).** Let \(\epsilon>0\) and suppose integers \(N_i\ge3,\ 0\le H_i\le N_i-2\) satisfy \(N_{i+1}\ge N_i^{4+\epsilon}\). Put \(Q=\bigcup_i([N_i,N_i+H_i]\cap\mathbb N)\). Then
\[
 \begin{cases}
 |D(x)\cap Q|<\infty\quad\text{almost surely},&
                 \sum_i W(N_i,H_i)<\infty,\\
 |D(x)\cap Q|=\infty\quad\text{almost surely},&
                 \sum_i W(N_i,H_i)=\infty .
 \end{cases}
\tag{4}
\]
Changing finitely many blocks has no effect. The separation exponent is a sufficient condition, not an assertion of optimality.

Two illustrative special cases are as follows.

* For singleton blocks \(H_i=0\), the criterion is exactly the original Haynes–Vaaler sum \(\sum_i\varphi(N_i)\log(N_i)/N_i^2\), up to absolute constants. In fact this sum always converges under the very strong separation in Theorem 2; the uniform singleton mass comparison is nevertheless useful as the endpoint of (2)–(3).
* If \(H_i=o(N_i)\) and \(H_i\gg\log^3 N_i\), the first-hit asymptotic in the companion [3] says that \(W(N_i,H_i)\) is comparable to \((H_i+1)N_i^{-1}\log(N_i/(H_i+1))\). Thus these familiar elementary block weights give the exact criterion in that range. This is strictly smaller than the sum of the individual proposed weights on a wide block, which is of order \((H_i+1)N_i^{-1}\log N_i\).

The second assertion, including the full explicit arithmetic weight (1) for every width, is the corrected positive result. Haynes–Vaaler's original equivalence for arbitrary \(Q\) remains false; [3] supplies its counterexample and exact union probabilities, rather than an independence assumption.

## 2. Farey first-hit representation

We recall the exact calculation, with the source indicator theorem credited. For an irrational \(x\), the least member of \(D(x)\) which is at least \(N\) is the sum \(r+s\) of the denominators of the two adjacent fractions \(b/r<c/s\) enclosing \(x\) in the Farey sequence of order \(N-1\). Indeed every reduced fraction strictly between the two old neighbors has its numerator-denominator vector a positive integral combination of theirs, so its denominator is at least \(r+s\), with equality only for their mediant. The mediant is an intermediate or principal convergent throughout this old gap by the exact indicator characterization [1, Theorem 5; 2, equation (1)]. No fraction outside that gap at denominator at least \(N\) can be such a convergent, since old endpoints remain present at all later Farey levels and an intermediate/principal indicator interval is the union of the two adjacent gaps at the fraction's own level. These facts give the first-hit identity in [3].

Consequently \(E(N,H)\), up to rational endpoints, is the disjoint union of all open gaps in the Farey partition of order \(N-1\) which have \(N\le q=r+s\le N+H\). For \(q=N+j\), their ordered left denominators range over exactly
\[
  j+1\le r\le N-1,\qquad (r,q)=1,\qquad s=q-r.
\tag{5}
\]
For each such \(r\) one gap occurs, of length \(1/(rs)\). To see its location, the reduced mediant \(p/q\) of the gap satisfies
\[
 pr\equiv 1\pmod q,\qquad 1\le p\le q-1,
\tag{6}
\]
because \(cr-bs=1\) and \(p=b+c\). Conversely the inverse in (6), together with (5), determines that unique gap: its left endpoint is \(((pr-1)/q)/r\), and its right endpoint is \(((ps+1)/q)/s\), where \(ps\equiv-1\pmod q\). Both lie in \([0,1]\), their determinant is one, and their denominators at most \(N-1\) have sum \(q\ge N\), giving adjacency in that Farey sequence. The mediant-to-endpoint distances are \(1/(qr)\) and \(1/(qs)\). The exact total over a particular \(j\) is therefore
\[
 L_{N,j}
 :=\sum_{\substack{j+1\le r\le N-1\\(r,q)=1}}\frac1{r(q-r)}
 =\frac2q\sum_{\substack{j+1\le r\le N-1\\(r,q)=1}}\frac1r,
 \qquad q=N+j,
\tag{7}
\]
using symmetry under \(r\leftrightarrow q-r\). Summing over \(j\) is the exact probability from [3]. For local estimates we use (5)–(6), not merely the total mass formula.

## 3. Classical inverse-residue estimate

We record the precise arithmetic input. For \(q\ge2\), let \(R,P\) each be an interval of consecutive integer representatives in \([1,q-1]\). The fixed-rectangle modular hyperbola estimate is
\[
 \#\{(r,p)\in R\times P:rp\equiv1\pmod q\}
 =\frac{\varphi(q)}{q^2}|R||P|+O_\xi(q^{1/2+\xi})
 \quad(\xi>0),
\tag{8}
\]
uniformly over both intervals and every modulus \(q\). This is classical; see, for example, Shparlinski [4, §3.1, fixed-interval form of Theorem 13]. We spell out the fixed-rectangle argument, so the exact required uniformity and treatment of composite moduli are explicit.

Use the complete Kloosterman sum \(S(u,v;q)=\sum_{r\bmod q,(r,q)=1}e_q(ur+vr^{-1})\), where \(e_q(t)=\exp(2\pi it/q)\). The classical Weil–Estermann bound is \(|S(u,v;q)|\le\tau(q) q^{1/2}(u,v,q)^{1/2}\); this includes frequencies with one coordinate zero by the Ramanujan-sum formula. For a fixed interval \(J\) let \(\widehat{1_J}(u)=q^{-1}\sum_{x\in J}e_q(-ux)\). The discrete geometric series yields \(|\widehat{1_J}(u)|\le\min(1,C/\|u\|_q)\) for \(u\ne0\bmod q\), where \(\|u\|_q\) is the least positive absolute residue. For \(d|q\),
\[
 \sum_{\substack{u\bmod q\\u\ne0,\ d|u}}|\widehat{1_J}(u)|
 \le C\log(2q)/d .
\]
Fourier expansion gives (8)'s stated main term from \(u=v=0\). For all other frequency pairs, use
\((u,v,q)^{1/2}\le\sum_{d|(u,v,q)}\sqrt d\).
When both are nonzero, their coefficient-weighted sum is at most \(C\log^2(2q)\sum_{d|q}d^{-3/2}\), which is \(O(\log^2(2q))\). If one is zero, the two cases together contribute at most \(C\log(2q)\sum_{d|q}d^{-1/2}\le C\tau(q)\log(2q)\). Multiplying by \(\tau(q)\sqrt q\) and using the elementary fixed-\(\xi\) divisor estimate \(\tau(q)=O_\xi(q^\xi)\), with a smaller exponent for that estimate, gives (8). This proof uses no unproved distributional assertion about inverses in short rectangles.

We will also use the two elementary estimates
\[
 \frac{\varphi(q)}q\ge\frac1{\tau(q)},\qquad
 \sum_{\substack{r\le q\\(r,q)=1}}\frac1r
       \le C\,\frac{\varphi(q)}q\log(2q).
\tag{9}
\]
For the first, each \((1-1/p)\ge1/2\) and \(\tau(q)\ge2^{\omega(q)}\). For the second, bound the harmonic sum by the absolutely finite product over primes at most \(q\) which do not divide \(q\):
\[
 \sum_{\substack{r\le q\\(r,q)=1}}\frac1r
 \le\prod_{\substack{p\le q\\p\nmid q}}(1-1/p)^{-1}
 =\frac{\varphi(q)}q\prod_{p\le q}(1-1/p)^{-1}
 \le C\frac{\varphi(q)}q\log(2q).
\]
The first product is over finitely many primes with each geometric series summed to infinity. The final inequality is classical Mertens' product upper bound. Finally, by elementary Möbius inversion, the number of integers in any interval of \(R\) consecutive integers coprime to \(q\) is
\[
 R\,\frac{\varphi(q)}q+O(\tau(q)).
\tag{10}
\]

## 4. Local estimate for each near-left sum level

For fixed \(0<a<1/2\), choose
\[
 1/2+a<\theta<1 .
\tag{11}
\]
All constants below may depend on these two fixed exponents. We first consider \(0\le j\le \lfloor N/8\rfloor\), with \(q=N+j\), and \(I\subset(0,1)\) an interval of length at least \(N^{-a}\).

Let \(I'\) be the middle half of \(I\), and let \(P=\{p:1\le p\le q-1,\ p/q\in I'\}\); this is an interval with cardinality at least \(q|I|/3\) for large enough \(N\). Set
\[
 R_0=\max(j+1,\lceil N^\theta\rceil).
\]
For sufficiently large \(N\) one has \(R_0\le N/8+1\), and hence \(R_0\le N/4\). Consider the nonoverlapping full dyadic bands
\[
 R=2^h R_0,\qquad [R,2R-1]\quad
      \text{for all \(h\ge0\) with \(2R\le N/2\)} .
\tag{12}
\]
If \(N\) is odd the inequality in (12) simply uses the real bound \(N/2\). Every \(r\) in these bands obeys \(j+1\le r\le N-1\) and \(s=q-r\in[N/2,N-1]\), since \(r\ge j+1\) and \(r<N/2\). Their number \(B\) satisfies
\[
 B\asymp 1+\log(N/R_0)\asymp_{\theta}1+\log(N/(j+1)).
\tag{13}
\]
To verify the second comparison, if \(j+1\ge\lceil N^\theta\rceil\) it is direct. Otherwise \(\log(N/R_0)=(1-\theta)\log N+O(1)\), and \(\log(N/(j+1))\) is between \((1-\theta)\log N-O(1)\) and \(\log N\). The first follows by counting full doublings; there is at least one for large \(N\) because \(R_0\le N/8+1<N/4\).

Apply (8) to any of the bands of (12) and \(P\). The main term is at least \(c |I| R\varphi(q)/q\), and the error is \(O_\xi(N^{1/2+\xi})\). By (9) and the divisor estimate, for any \(\xi'>0\) it is at least \(c_{\xi'} N^{\theta-a-\xi'}\). In view of (11), choose \(\xi,\xi'>0\) sufficiently small that \(\theta-a-\xi'>1/2+\xi\). The error is then at most half the main term for all sufficiently large \(N\), uniformly in \(j,R,I\). We obtain at least
\[
 c |I|R\,\frac{\varphi(q)}q
\tag{14}
\]
inverse pairs in each band, with the stated fixed choices of \(\theta,a\).

Each inverse pair selects the distinct Farey gap of (5)–(6). That gap lies wholly inside \(I\): its mediant lies in \(I'\), and its endpoint distances from the mediant are at most \(1/(q\min(r,s))\le C N^{-1-\theta}\), less than \(|I|/4\) for sufficiently large \(N\). Its length satisfies \(1/(rs)\ge 1/(2Rq)\) because \(r<2R\) and \(s\le q\). Multiplying (14) by this length and summing the \(B\) disjoint bands proves the uniform local lower estimate at each such level:
\[
 \mu\big(I\cap\!\!\!\bigcup_{\substack{\text{Farey gaps}\\r+s=N+j}}\!\!\!\text{gap}\big)
 \ge c_a |I|\frac{\varphi(N+j)}{(N+j)^2}
                          \left(1+\log\frac{N}{j+1}\right).
\tag{15}
\]

The matching upper bound on the **total** mass at this level is
\[
 L_{N,j}\le C_\theta\frac{\varphi(N+j)}{(N+j)^2}
                        \left(1+\log\frac{N}{j+1}\right)
 \quad(0\le j\le N/8).
\tag{16}
\]
Indeed, if \(j+1\le\lceil N^\theta\rceil\), the right logarithm is comparable to \(\log N\), and the second estimate in (9) bounds the harmonic sum in (7). If \(j+1>\lceil N^\theta\rceil\), cover \([j+1,N-1]\) by the successive full or final truncated dyadic bands beginning at \(j+1\). In a band with starting point \(R\ge N^\theta\), (10) bounds the number of its coprime elements by \(R\varphi(q)/q+O(\tau(q))\) (a partial band can be enlarged to the full length \(R\) for this upper bound). Since \(\varphi(q)/q\ge1/\tau(q)\), the error is at most the main term for large \(N\), using \(\tau(q)^2=o(R)\). Dividing by the lower endpoint \(R\) shows that the harmonic sum in each such band is \(O(\varphi(q)/q)\). There are \(O(1+\log(N/(j+1)))\) bands; (7) proves (16). For absolute constants in (2) one may fix, for example, \(a=1/8,\theta=3/4\) throughout this proof. Constants in (3) may depend on the general \(a,\theta\) chosen in (11).

We emphasize that (15) is uniform even for one level \(j=0\) and a modulus with abnormally small \(\varphi(q)/q\). The totient factor has not been replaced by a uniform positive lower bound. Summing (15) and (16) gives (2)–(3) for \(0\le H\le \lfloor N/8\rfloor\) and large \(N\); all gaps counted at different levels in the same \(E(N,H)\) are disjoint.

## 5. Broad widths

For \(H>\lfloor N/8\rfloor\), set \(H_0=\lfloor N/8\rfloor\). The weight \(W(N,H_0)\) is bounded below by an absolute positive constant for large \(N\). Indeed its sum of totients on \(N,\ldots,N+H_0\) is \(\gg N^2\) by the classical summatory totient asymptotic \(3X^2/\pi^2+O(X\log(2X))\), and every weight factor \((1+\log(N/(j+1)))/(N+j)^2\) is at least \(1/(4N^2)\). On the other hand for all \(H\le N-2\),
\[
 W(N,H)\le\frac1N\sum_{k=1}^{N}\left(1+\log\frac Nk\right)\le C
\tag{17}
\]
by \(\varphi(q)\le q\) and a simple integral comparison for the decreasing logarithm. Thus \(W(N,H)\asymp1\) in the present broad-width range. The mass is at most one, and the local lower estimate already proved for \(H_0\), together with \(E(N,H_0)\subset E(N,H)\), gives
\[
 \mu(E(N,H)\cap I)\ge c_a|I|W(N,H_0)\ge c'_a |I|W(N,H).
\]
This proves (2)–(3) for broad widths. Finitely many small \(N\) may be absorbed into the absolute constants in (2), since there are finitely many corresponding \(H\), the weights are positive and the gap sums are positive. We do not require (3) at these small \(N\). Theorem 1 is proved.

## 6. Conditional Borel–Cantelli

Fix \(\epsilon>0\), and choose \(a\) such that
\[
  \frac{2}{4+\epsilon}<a<\frac12 .
\tag{18}
\]
Let \(E_i=E(N_i,H_i)\). Denote by \(\mathcal F_i\) the finite sigma algebra (completed modulo rational endpoints) generated by the open gaps of the Farey partition of order \(N_i-1\). These partitions are nested, so \((\mathcal F_i)\) is increasing. By the first-hit representation, \(E_i\in\mathcal F_i\); in particular this measurability does not require refining up to the upper block endpoint. Each atom of \(\mathcal F_{i-1}\) has Lebesgue length \(1/(rs)\ge (N_{i-1}-1)^{-2}\). By the separation and (18), this exceeds \(N_i^{-a}\) for every \(i\ge2\). Atoms adjacent to 0 or 1 are open subintervals of \((0,1)\), so (3) applies without any endpoint exception.

Therefore, for all sufficiently large \(i\),
\[
 \mu(E_i\mid\mathcal F_{i-1})\ge c_a W(N_i,H_i)
\tag{19}
\]
almost surely on every atom. Decrease \(c_a\) if necessary so that the deterministic lower bound is at most \(1/2\), using (17). For \(m\le n\) sufficiently large, iterating conditional expectation (with \(\bigcap_{i=m}^{n-1} E_i^c\in\mathcal F_{n-1}\)) gives
\[
 \mu\!\left(\bigcap_{i=m}^n E_i^c\right)
 \le\prod_{i=m}^n(1-c_a W(N_i,H_i))
 \le\exp\!\left(-c_a\sum_{i=m}^n W(N_i,H_i)\right).
\]
If the series diverges, this tends to zero for every fixed \(m\), showing that almost surely \(E_i\) occurs infinitely often. If it converges, (2) and the first Borel–Cantelli lemma yield at most finitely many hits almost surely. Under the separation condition the denominator blocks are disjoint, and every block is finite. Thus infinitely many block hits are equivalent to infinitely many distinct denominators in \(Q\), proving (4). No independence of the Farey events was assumed.

## 7. Further scope

The first-hit formula is the relevant object because all denominators in one contiguous block can be hit on a comparatively small event. The local arithmetic estimate shows how that clustered probability still produces genuine recurrence across sufficiently separated scales. The explicit exponent \(4+\epsilon\) arises from two scales in this proof: a previous Farey gap can have length of order \(N_{i-1}^{-2}\), and the inverse-residue estimate guarantees a positive fraction of block mass in all intervals of length at least \(N_i^{-a}\) for every \(a<1/2\). We do not claim this lacunarity exponent is required, or that the same simple weight applies to arbitrary noncontiguous subsets within one block.

## References and priority scope

[1] A. K. Haynes and J. D. Vaaler, *Martingale differences and the metric theory of continued fractions*, arXiv:0906.5428, https://arxiv.org/pdf/0906.5428. Actual Theorem 5 gives the exact Farey indicator characterization; Conjecture 1 after equation (47) is the original general divergence question.

[2] A. K. Haynes, *Intermediate convergents and a metric theorem of Khinchin*, arXiv:0907.0161, https://arxiv.org/pdf/0907.0161. Equation (1) and the question at equations (13)–(14) use the same convention and criterion.

[3] B. Stone, *Haynes–Vaaler's intermediate-convergent denominator conjecture is false: exact Farey first-hit formula and the sharp universal multiplier threshold*, January 1, 2027, companion manuscript, https://github.com/blakestone-x/math/blob/7d926c84f5a28db89a6c80915a8f38103951dcd1/Number-Theory/HaynesVaaler-IntermediateConvergentDenominators-Conjecture1-FareyFirstHitCounterexample-20270101/paper.md. Its exact first-hit formula and counterexamples are antecedents here.

[4] I. E. Shparlinski, *Modular hyperbolas*, Japan J. Math. 7 (2012), 235–294, arXiv:1103.2879, https://arxiv.org/pdf/1103.2879. The classical fixed-rectangle modular-inverse discrepancy used in (8) is the fixed-interval case of Theorem 13 and follows by the standard complete Kloosterman bound and Fourier expansion, as reproduced above. No new Kloosterman estimate is claimed.

The source conjecture has already been disproved in [3]; this is a separate positive replacement for a stated class of denominator sets. The companion's prior search found the original conjecture and classical continued-fraction literature, but no prior corrected block criterion. Targeted current queries on the first-hit block formulation, lacunary denominator intervals and conditional Farey equidistribution returned general modular-hyperbola discrepancy results rather than this metric criterion. This is a scoped claim; independent internal mathematical audits of the complete proof passed.
