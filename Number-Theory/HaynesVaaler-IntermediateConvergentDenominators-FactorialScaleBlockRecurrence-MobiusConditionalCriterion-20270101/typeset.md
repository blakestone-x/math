# A corrected recurrence theorem for factorially separated blocks of intermediate-convergent denominators

Blake Stone — January 1, 2027

## Abstract

We sharpen the corrected lacunary-block metric theorem for principal and intermediate continued-fraction convergent denominators. Its preceding version assumes \(N_{i+1}\ge N_i^{4+\epsilon}\); here it suffices that the successive ratio satisfies \(N_i/N_{i-1}\ge i^{2+\epsilon}\). This is a factorial-scale, rather than power-scale, separation. More generally we prove a divergence theorem for any subcollection of blocks whose relative width times a fixed power less than one half of the preceding scale ratio tends to infinity. The argument conditions on the previous Farey gap in normalized fractional-linear coordinates. In those coordinates a local block of denominator hits transfers exactly through the unimodular Farey map. Gaps with highly unbalanced endpoints need not be discarded with summable probabilities: a deterministic weighted Fatou argument combined with conditional Borel–Cantelli permits an arbitrary fixed balance cutoff, subsequently sent to infinity. This retains the sharp explicit block weight and does not assume independence of denominator hits.

## 1. Statements and antecedents

For an irrational \(x\in(0,1)\), denote its principal and intermediate convergent denominators by \(D(x)\), in the convention of Haynes–Vaaler [1] and Haynes [2]. For integers \(N\ge3,0\le H\le N-2\) set
\[
 E(N,H)=\{x\in(0,1)\setminus\mathbb Q:D(x)\cap[N,N+H]\ne\varnothing\},
\]
\[
 W(N,H)=\sum_{j=0}^H\frac{\varphi(N+j)}{(N+j)^2}
              \left(1+\log\frac{N}{j+1}\right) .
\]
Lebesgue probability is \(\mu\). The companion first-hit disproof [3] refutes the original arbitrary-\(Q\) divergence conjecture. The subsequent local-mass theorem [4, Theorem 1] proves
\[
 c W(N,H)\le \mu(E(N,H))\le C W(N,H)
\tag{1}
\]
with absolute constants, and for every fixed \(0<a<1/2\),
\[
 \mu(E(N,H)\cap I)\ge c_a |I|W(N,H)
 \quad\text{if } |I|\ge N^{-a},\ N\ge N_a,
\tag{2}
\]
uniformly over all intervals \(I\subset(0,1)\) and all block widths, including \(H=0\). The latter is a consequence of the exact Farey first-hit formula and the classical fixed-rectangle estimate for modular inverses. Both results are used here as proven antecedents.

Let \(N_1<N_2<\cdots\) be integer scales tending to infinity, \(0\le H_i\le N_i-2\), and write
\[
 h_i=H_i/N_i,\quad W_i=W(N_i,H_i),
 \quad R_i=N_i/N_{i-1}\quad(i\ge2),\qquad
 Q=\bigcup_i([N_i,N_i+H_i]\cap\mathbb N).
\]

**Theorem 1 (general width-ratio criterion).** Suppose there exist a fixed \(0<a<1/2\) and a deterministic index set \({\cal J}\subset\{2,3,\ldots\}\) such that
\[
 \sum_{i\in{\cal J}}W_i=\infty,\qquad
 h_i R_i^a\longrightarrow\infty\quad(i\to\infty,\ i\in{\cal J}).
\tag{3}
\]
Then \(|D(x)\cap Q|=\infty\) for almost every \(x\). For arbitrary scales as above, \(\sum_i W_i<\infty\) always implies \(|D(x)\cap Q|<\infty\) almost surely.

**Theorem 2 (sharp factorial block criterion).** For each fixed \(\epsilon>0\), suppose
\[
 N_i/N_{i-1}\ge i^{2+\epsilon}
\tag{4}
\]
for all sufficiently large \(i\). Then
\[
 |D(x)\cap Q|=\infty\ \text{for a.e. }x
   \quad\Longleftrightarrow\quad \sum_i W_i=\infty .
\tag{5}
\]
When the series converges, the intersection is finite almost surely. Condition (4) is sufficient, not a claimed optimal separation threshold.

The assertions concern the indicated denominator-block regime; neither claims a universal sufficiency criterion for an arbitrary \(Q\), nor a theorem at merely geometric scale separation.

## 2. Two elementary weight estimates

Writing \(L=H+1\), the inequality \(\varphi(q)\le q\) and monotonic integral comparison imply
\[
 W(N,H)\le\frac1N\sum_{k=1}^{L}\left(1+\log\frac Nk\right)
 \le\frac LN\left(2+\log\frac NL\right).
\tag{6}
\]
Indeed \(\sum_{k=1}^L-\log k\le-\int_1^L\log t\,dt=-L\log L+L-1\).
In particular \(W(N,H)\) is uniformly bounded, and when \(H\ge1\) this is \(O(h(1+\log(1/h)))\) for \(h=H/N\). To see the latter directly use \(h\le L/N\le2h\) and the logarithm bound \(\log(N/L)\le\log(1/h)\).

The second estimate will apply to freshly induced blocks. Take \(0<h\le1,\ M\to\infty\), and an integer \(H'\) satisfying
\[
 c_1 hM\le H'\le c_2 hM,\qquad 0\le H'\le M-2,
 \qquad \frac{hM}{\log M}\longrightarrow\infty ,
\tag{7}
\]
where \(c_1,c_2>0\) are fixed. Then, uniformly over these choices,
\[
 W(M,H')\ge c\,h(1+\log(1/h)).
\tag{8}
\]
For completeness, the classical summatory totient estimate
\(\sum_{q\le X}\varphi(q)=3X^2/\pi^2+O(X\log(2X))\) gives
\(\sum_{q=M}^{M+H'}\varphi(q)\gg M H'\) for large enough \(M\) under (7). In this sum the denominator squares \((M+j)^2\) are at most \(4M^2\). Also \(1+\log(M/(H'+1))\) is bounded below by a constant multiple of \(1+\log(1/h)\): if \(h\) is bounded below this follows from \(H'+1\le M\), while otherwise \(H'+1\le 2c_2hM\) for large enough \(M\) and the logarithms differ only by a fixed additive constant. Multiplying these estimates proves (8). The summatory totient estimate itself follows from Möbius inversion and the sum of an arithmetic progression, as recalled in [3].

## 3. Farey-gap change of coordinates

At Farey order \(m-1\), let \(I_0=(b/r,c/s)\) be one of its open gaps, so
\[
 cr-bs=1,\quad 1\le r,s\le m-1,\quad r+s\ge m,\quad
 |I_0|=1/(rs).
\]
The increasing fractional-linear map
\[
 F(t)=\frac{b(1-t)+ct}{r(1-t)+st},\qquad
 A(t)=r(1-t)+st,\qquad t\in(0,1),
\tag{9}
\]
maps \((0,1)\) bijectively onto \(I_0\). Its derivative is \(1/A(t)^2\). Thus normalized Lebesgue probability on \(I_0\) pulls back to the exact density
\[
 \omega(t)=\frac{rs}{A(t)^2},\qquad\int_0^1\omega(t)\,dt=1.
\tag{10}
\]
The numerator and denominator of a reduced rational \(t'=p'/q'\in(0,1)\) are transformed to
\[
 \widetilde p=b(q'-p')+cp',\qquad
 \widetilde q=r(q'-p')+sp'=A(t')q'.
\tag{11}
\]
The determinant-one matrix with respective columns \((b,r)\) and \((c,s)\), up to the choice of ordering of numerator and denominator, is unimodular. Hence (11) gives a reduced rational, not merely a fraction before cancellation. It also preserves determinant-one adjacency of rational pairs, and it preserves mediants because the numerator-denominator column transformation is linear.

We need the following exact compatibility with principal/intermediate convergent indicators. For a reduced \(t'=p'/q'\in(0,1)\), its two Farey parents \(b_1/r_1,c_1/s_1\) have determinant one, denominator sum \(q'\), and mediant \(t'\). The open interval between the parents is exactly the indicator interval on which \(q'\) is a convergent denominator by means of that rational, in the Haynes–Vaaler characterization [1, Theorem 5; 2, equation (1)]. Apply (11) separately to the two parent fractions, also allowing endpoints 0 and 1. Their transformed fractions have determinant one, positive denominators and transformed mediant \(\widetilde p/\widetilde q\) by linearity. Their denominators sum to \(\widetilde q\), and therefore each transformed parent has denominator strictly less than \(\widetilde q\). At Farey order \(\widetilde q\) they are the two immediate neighbors of the transformed mediant: each adjacent determinant is one and the sum of those two adjacent denominators is larger than \(\widetilde q\). Thus they are exactly its Farey parents. By monotonicity of \(F\) and the same indicator theorem, whenever \(t\) is in the parent interval of \(t'\), \(\widetilde q\in D(F(t))\).

This proves the following implication for any \(q'\ge2\):
\[
 \begin{gathered}
 t\text{ has a principal or intermediate convergent }p'/q'\in(0,1)
 \ \Longrightarrow\ A(p'/q')q'\in D(F(t)),\\
 |p'/q'-t|\le 1/q'.
 \end{gathered}
\tag{12}
\]
The distance estimate follows directly because the distances from the mediant to its two parents are \(1/(q' r_1)\) and \(1/(q's_1)\). A convergent with \(q'\ge2\) cannot equal 0 or 1 in reduced form, so the interior hypothesis causes no restriction for the large fresh blocks below. The transformed denominator in (12) depends on the rational \(p'/q'\), not on the irrational observation \(t\); this distinction is important and is accounted for in the next estimates.

## 4. Uniform conditional lower on balanced gaps

Fix \(K\ge2\). Call a Farey gap at order \(m-1\) balanced at cutoff \(K\) if \(\max(r,s)/\min(r,s)\le K\). We show that for any fixed \(a<1/2\), scales \(N>m\) and block relative width \(h=H/N\in(0,1]\) with
\[
 h(N/m)^a\longrightarrow\infty,
\tag{13}
\]
the conditional hit probability on every such balanced gap satisfies
\[
 \frac{\mu(E(N,H)\cap I_0)}{|I_0|}
       \ge c_a' h(1+\log(1/h))\ge c_a'' W(N,H)
\tag{14}
\]
for all sufficiently large pairs of scales in (13). The constants can be chosen independent of the balanced gap and \(N,m,h\); the sufficiently-large threshold may depend on fixed \(K\) and \(a\). It is sufficient for the main argument if the constants additionally depend on \(K\).

Let \(J\) range over the equal cells of a partition of \((0,1)\) into
\[
 B=\lceil 100 K/h\rceil
\]
open intervals, ignoring their endpoints. Each has length \(\lambda=1/B\) between \(h/(101K)\) and \(h/(100K)\). Let \(t_0\) be its midpoint and put \(A_0=A(t_0)\). Since both \(r,s<m\), \(A_0<m\); because the gap is balanced, \(|s-r|/A_0\le K\). Select the fresh denominator block whose lower and upper endpoints are
\[
 M=\left\lceil(1+h/4)\frac N{A_0}\right\rceil,\qquad
 M+H'=\left\lfloor(1+h/2)\frac N{A_0}\right\rfloor .
\tag{15}
\]
Uniformly over all balanced gaps and cells, \(M\ge N/m\), and (13) implies \(hM\to\infty\) and \(M\to\infty\). The interval integer rounding in (15) is therefore negligible relative to its length: \(H'\) lies between fixed positive multiples of \(hM\) and \(H'\le M-2\) for all sufficiently large scales. For example the real pre-rounded length is \(hN/(4A_0)\), the integer difference loses at most two, and \(N/A_0\le M\le (3/2)N/A_0+1\). The ratio \(H'/M\le h/4\le1/4\) also holds. Further,
\[
 \frac{hM}{\log M}\to\infty,\qquad
 \lambda M^a\ge\frac{h(N/m)^a}{101K}\to\infty .
\tag{16}
\]
For the first, write \(R=N/m\); since \(M\ge R\to\infty\), monotonicity of \(x/\log x\) for \(x>e\) gives \(hM/\log M\ge hR/\log R=(hR^a)R^{1-a}/\log R\to\infty\). The second is explicit. Hence (7)–(8) and the local mass estimate (2) apply uniformly for these integer fresh blocks and cells and give
\[
 |J\cap E(M,H')|\ge c_a\lambda h(1+\log(1/h)).
\tag{17}
\]

We now verify that all those hits transfer to the original block, not just approximate hits. If \(t\in J\cap E(M,H')\), choose a rational \(p'/q'\) which is a principal or intermediate convergent to \(t\) and \(M\le q'\le M+H'\). Then (12) and \(|t-t_0|\le\lambda/2\) give
\[
 \left|\frac{A(p'/q')}{A_0}-1\right|
 \le K\left(\frac\lambda2+\frac1{q'}\right)
 \le\frac h{200}+\frac K{N/m}\le\frac h{20}
\tag{18}
\]
for large scales in (13), because \(h(N/m)\to\infty\) and \(K\) is fixed. Equation (15), in the directions of rounding used there, gives
\[
 (1+h/4)\frac N{A_0}\le q'\le(1+h/2)\frac N{A_0}.
\]
Thus the integer transformed denominator \(\widetilde q=A(p'/q')q'\) satisfies
\[
 (1-h/20)(1+h/4)N\le\widetilde q
 \le (1+h/20)(1+h/2)N,
\]
which lies inside \([N,N+H]\) for \(0<h\le1\): the left product is \(1+h/5-h^2/80\ge1\), and the right is \(1+11h/20+h^2/40\le1+h\). By (12), \(F(t)\in E(N,H)\).

Finally, within the cell \(J\) itself we have \(|A(t)/A_0-1|\le h/200\) without using any hit condition. Therefore the maximum and minimum of the density \(\omega(t)=rs/A(t)^2\) on that cell differ by at most a factor of two. Apply this to (17), which is an ordinary Lebesgue mass in the tail coordinate, to obtain
\[
 \begin{split}
 \int_{J}\mathbf1_{E(N,H)}(F(t))\omega(t)\,dt
 &\ge \inf_{t\in J}\omega(t)\,|J\cap E(M,H')|\\
 &\ge c_a h(1+\log(1/h))\int_J\omega(t)\,dt .
 \end{split}
\tag{19}
\]
The constant absorbs the factor of two. Summing the disjoint cells and using (10) gives the first estimate in (14). The last one follows from (6) since \(H\ge1\). This proves the conditional lower, including exact integer denominator transfer and the correct weighted measure on the original gap.

## 5. Unbalanced previous atoms have uniformly small mass

For \(K\ge2\), the total Lebesgue mass of Farey gaps at order \(m-1\) with endpoint-denominator ratio exceeding \(K\) is at most \(4/K\), uniformly in \(m\ge3\). Indeed if the left denominator \(r\) is the smaller one and \(s/r>K\), then \(1\le r<(m-1)/K\) and \(m-r\le s\le m-1\). For each \(r\) there are at most \(r\) possible \(s\), and exactly one gap for each coprime ordered pair as in [3]. Each has length \(1/(rs)\le 2/(rm)\) since \(r\le m/2\). Summing the lengths is at most \(2/m\) per \(r\) and hence at most \(2/K\). The case with the right denominator smaller is symmetric, giving \(4/K\). This estimate concerns actual gap lengths, not the unweighted distribution of denominator pairs.

## 6. Weighted Fatou and conditional Borel–Cantelli

Let \(\mathcal F_i\) be the finite sigma algebra of the Farey partition at order \(N_i-1\), completed modulo rational null sets. It is an increasing filtration since the scales are strictly increasing. The first-hit identity in [3] gives \(E_i=E(N_i,H_i)\in\mathcal F_i\).

Suppose (3) holds. Fix a constant \(K\ge2\) and let \(G_i\) denote the event that the \(\mathcal F_{i-1}\) atom containing \(x\) is balanced at cutoff \(K\). Thus \(G_i\in\mathcal F_{i-1}\), and Section 5 gives \(\mu(G_i^c)\le4/K\) for every \(i\). For all large \(i\in{\cal J}\), apply (14) with \(m=N_{i-1},N=N_i,h=h_i\), uniformly on those balanced atoms. Consequently
\[
 p_i(x):=\mu(E_i\mid\mathcal F_{i-1})(x)
       \ge c_{a,K}W_i\mathbf1_{G_i}(x).
\tag{20}
\]
Here \(c_{a,K}>0\) is independent of \(i,x\). For other indices simply use \(p_i\ge0\).

We do not need eventual balance or a summable probability of unbalanced atoms. Put \(D_n=\sum_{i\le n,\ i\in{\cal J}}W_i\), which diverges. For large \(n\) with \(D_n>0\), let
\[
 B_n(x)=D_n^{-1}\sum_{\substack{i\le n\\i\in{\cal J}}}W_i\mathbf1_{G_i^c}(x).
\]
Then \(0\le B_n\le1\) and \(EB_n\le4/K\). On the event \(\sum_{i\in{\cal J}}W_i\mathbf1_{G_i}<\infty\), the complementary weighted fraction \(B_n\) tends to one. Fatou's lemma therefore shows
\[
 \mu\left(\sum_{i\in{\cal J}}W_i\mathbf1_{G_i}<\infty\right)
 \le E[\liminf_n B_n]\le\liminf_n E B_n\le4/K.
\tag{21}
\]
By (20), outside a set of probability at most \(4/K\), the series \(\sum_i p_i(x)\) diverges.

We recall a direct conditional Borel–Cantelli argument for clarity. Given a fixed \(m\), the nonnegative adapted variables
\[
 Z_n=\mathbf1_{\bigcap_{i=m}^n E_i^c}\exp\left(\sum_{i=m}^n p_i\right),
        \qquad n\ge m,
\]
satisfy \(E[Z_n\mid\mathcal F_{n-1}]=Z_{n-1}e^{p_n}(1-p_n)\le Z_{n-1}\), with \(Z_{m-1}=1\). Hence \(E Z_n\le1\). On the event that no \(E_i\) occurs for \(i\ge m\) and \(\sum_i p_i=\infty\), one has \(Z_n\to\infty\), which has probability zero by Fatou. Taking the countable union over \(m\) proves that almost surely infinitely many \(E_i\) occur whenever \(\sum_i p_i=\infty\). This uses only adapted events, not independence.

It follows by (21) that the probability of seeing only finitely many block hits is at most \(4/K\) for each fixed \(K\ge2\). Let \(K\to\infty\) to make that probability zero. Because \(N_i\) increases to infinity, any one finite denominator can belong to only finitely many blocks, even if they overlap. Thus infinitely many hits give infinitely many distinct denominators in \(Q\). Conversely if \(\sum_i W_i<\infty\), the upper estimate (1) and ordinary first Borel–Cantelli give at most finitely many hits, and each block is finite. This proves Theorem 1.

## 7. Deduction at factorial scale

Assume (4) for some \(\epsilon>0\). Choose \(a<1/2\) and \(\alpha>0\) such that
\[
 1+\alpha<a(2+\epsilon),
\tag{22}
\]
possible since \((2+\epsilon)/2>1\). If the total weight sum diverges, keep precisely the indices \(i\ge2\) with \(h_i\ge i^{-1-\alpha}\), ignoring finitely many initial indices. All discarded indices have summable total weight: condition (4) implies \(N_i\) eventually grows faster than any fixed power of \(i\), so
\[
 (H_i+1)/N_i=h_i+1/N_i\le 2i^{-1-\alpha}
\]
on those discarded indices for large \(i\). By (6) and monotonicity of \(t(2+\log(1/t))\) on \((0,1]\), their weights are at most \(C i^{-1-\alpha}(1+\log i)\), a summable sequence. Thus the retained set \({\cal J}\) has divergent weight sum, and for its indices
\[
 h_i R_i^a\ge i^{a(2+\epsilon)-1-\alpha}\longrightarrow\infty
\]
by (22). Apply Theorem 1 to obtain infinitely many hits almost surely. The convergence side of Theorem 1 needs no spacing. This proves (5).

## Supplementary exact diagnostic

The standalone Python standard-library script `FareyBlockMobiusTransferDiagnostic.py` enumerates 41064 Farey gaps at orders up to 73, checks 2700 exact first-hit block-sum identities, and checks 39520 unimodular parent-gap transfers using reduced fractions and exact integer denominators. The replay output is:

```
Farey gaps: 41064
first-hit block identities: 2700
unimodular parent transfers: 39520
PASS
```

These are finite regression checks of the exact rational geometry, not a proof of the asymptotic or probabilistic assertions.

## References and scope

[1] A. K. Haynes and J. D. Vaaler, *Martingale differences and the metric theory of continued fractions*, arXiv:0906.5428, https://arxiv.org/pdf/0906.5428. Theorem 5 is the exact Farey indicator characterization; Conjecture 1 is the original metric question.

[2] A. K. Haynes, *Intermediate convergents and a metric theorem of Khinchin*, arXiv:0907.0161, https://arxiv.org/pdf/0907.0161. Equation (1) is that same characterization and equations (13)–(14) repeat the conjecture.

[3] B. Stone, *Haynes–Vaaler's intermediate-convergent denominator conjecture is false: exact Farey first-hit formula and the sharp universal multiplier threshold*, January 1, 2027, https://github.com/blakestone-x/math/blob/7d926c84f5a28db89a6c80915a8f38103951dcd1/Number-Theory/HaynesVaaler-IntermediateConvergentDenominators-Conjecture1-FareyFirstHitCounterexample-20270101/paper.md. Exact first-hit formula and counterexample.

[4] B. Stone, *A sharp corrected metric criterion for blocks of intermediate-convergent denominators*, January 1, 2027, companion manuscript, https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Number-Theory/HaynesVaaler-IntermediateConvergentDenominators-SharpLacunaryBlockCriterion-LocalFareyMass-20270101/paper.md. Its Theorem 1 supplies the uniform totient-weighted local estimate (2), derived from the classical complete-Kloosterman bound, and its Theorem 2 handles the more widely separated regime \(N_i\ge N_{i-1}^{4+\epsilon}\). The present proof uses its local estimate in normalized preceding-Farey-gap coordinates.

The known Farey fractional-linear transformations and indicator theorem are explicitly credited; conditional Borel–Cantelli and Fatou's lemma are classical. The new claim is their combination with the exact block-weight local theorem to yield (3) and the substantially less separated (4). Current targeted prior searches for the Haynes–Vaaler block criterion returned the original conjecture, classical metric continued fractions and general modular-inverse discrepancy, not this corrected criterion; the parent manuscript records that scoped search. No criterion for arbitrary \(Q\), no asymptotic independence, and no optimality of the factorial separation rate are asserted. Independent internal mathematical audits of the complete proof passed.
