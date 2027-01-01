# Sharp sparsity thresholds for all real moments of gaps in arbitrary divisor sieves

Blake Stone and Fathom Research, 1 January 2027. Independently audited research manuscript.

## Abstract

Erdős's 1961 question about the second moment of gaps between integers free of an arbitrary thin forbidden set was answered affirmatively in 2026 by Colin Snyder's divisor-pair strategy, with an independently registered Lean implementation by Xiru An. We extend this theorem to **every real moment order \(r>1\)**, with the sharp universal counting condition \(\#(A\cap[1,x])=o(x^{1/r})\). The proof for nonintegral orders below two requires a new moving rank cutoff: charge a long gap either to pairs of low-rank forbidden divisors using primitive-ray packing, or to single high-rank multiples. For every \(r>1\), the critical big-O hypothesis \(A(x)=O(x^{1/r})\) still implies uniformly bounded empirical \(r\)-th moments and that the limiting local gap frequencies have finite moments of **all positive real orders**, but does not imply convergence of the empirical \(r\)-th moment. A lacunary block example has different subsequential limits, although its local limiting \(r\)-th moment is finite. The little-o threshold is sharp in this exact universal sense. No new solution claim is made for the already solved second-moment problem.

## 1. Statements and sources

Let \(A=\{a_1<a_2<\cdots\}\subset\{2,3,\ldots\}\) be finite or infinite and let \(A(x)=\#\{a\in A:a\le x\}\). Write the positive integers divisible by none of \(A\) as \(b_1<b_2<\cdots\), and \(G_j=b_{j+1}-b_j\). Set \(M_s(X)=X^{-1}\sum_{b_j<X}G_j^s\), with the next survivor included even if it is above the cutoff. In all hypotheses below positive survivor density follows, and thus no additional infinitude assumption is needed.

**Theorem A.** For every real \(r>1\), if \(A(x)=o(x^{1/r})\), then there exist limiting frequencies
\[
 \rho_g=\lim_{X\to\infty}X^{-1}\#\{j:b_j<X,\ G_j=g\}\quad(g=1,2,\ldots),
\]
and \(M_r(X)\to \sum_{g\ge1}g^r\rho_g<\infty\). The uniform integrability assertion is
\[
 \lim_{H\to\infty}\limsup_{X\to\infty}
 \frac1X\sum_{b_j<X,\ G_j\ge H}G_j^r=0. \qquad \text{(1)}
\]
The same value is obtained by periodic truncation of the forbidden set.

**Theorem B.** For every \(r>1\), under only \(A(x)=O(x^{1/r})\) the empirical \(r\)-th moments are uniformly bounded and the local frequencies exist. For every real \(s>0\) and every fixed \(B>0\),
\[
 \sum_{g\ge H}g^s\rho_g\ll_{A,r,s,B}H^{-B}\qquad(H\ge2). \qquad \text{(2)}
\]
If \(A\) is truncated to any finite initial segment, the same bound holds with constants independent of the truncation. In particular the limiting stationary moments of **every finite positive order** of the periodic truncations converge to the exact local moment of \(A\), even if \(s=r\) and the empirical moment does not converge. All empirical moments of order \(0<s<r\) converge to the corresponding local moments.

**Theorem C.** For every \(r>1\) and every prescribed \(c>0\) there exists an infinite \(A\subset\{2,3,\ldots\}\) with \(A(x)=O(x^{1/r})\), positive survivor density, and
\[
 \liminf_{X\to\infty}M_r(X)=L:=\sum_{g\ge1}g^r\rho_g<\infty,
 \qquad \limsup_{X\to\infty}M_r(X)\ge L+c^r. \qquad \text{(3)}
\]
Thus replacing little-o by big-O in Theorem A is false, even when the local \(r\)-moment is finite. This is a universal sufficient-condition sharpness statement, not an iff for each individual set \(A\).

**Historical scope.** Erdős, *Some problems and results in elementary number theory*, Publ. Math. Debrecen 2 (1951–52), 103–109, https://users.renyi.hu/~p_erdos/1951-13.pdf#page=7, asked related high-moment questions for squarefree gaps. His closing remarks on the actual rendered printed p.109 credit Davenport–Erdős for local fixed-gap density existence, establish first-moment tightness under positive density, and give blocks around \(2^k\) of length \(\asymp2^k/k^2\) showing summability alone cannot ensure higher empirical moments. Erdős, *Some unsolved problems*, Magyar Tud. Akad. Mat. Kutató Int. Közl. 6 (1961), 221–254, actual rendered printed p.237, item I.28.3, https://users.renyi.hu/~p_erdos/1961-22.pdf#page=17, posed the arbitrary-sieve square-moment question with \(a_k/k^2\to\infty\), strict left endpoint cutoff, now Erdős Problems #489. The very next printed sentence asserts failure in general under the opposite bound \(a_k<ck^2\), rather than the critical count bound \(A(x)=O(\sqrt{x})\) isolated here. We credit the old block mechanism and the source's negative observation; we do not claim the first critical square counterexample. Colin Snyder's July 2026 strategy uses coprime witness pairs and a primitive-ray area bound; a pinned actual Lean presentation is https://github.com/williamjblair/lean-proofs/tree/4f915a323443bfb1709a6805a013812016dca88a/starfleet/erdos-489/F061. Xiru An's separate formal implementation, indexed 24 December 2026, aiXiv:2612.09798, https://aixiv.online/abs/2612.09798, explicitly credits Snyder and GPT-5.6 and proves the exact second-moment statement as `solve489`; registered at Palomar PALOMAR-2026-12-23-000085, source commit 8dae3f20c2474957a4e68baaf27565388c53e937. We directly read the pinned Lean files `OccurrenceRayCapacity.lean`, `GlobalGapCharging.lean`, `CoprimePairSupply.lean` and `RayCapacity.lean`; our Lemmas 1–2 below reprove their elementary ingredients self-containedly. The new contribution is the all-real \(r>1\) threshold, moving rank cutoff, stationary higher moment control, and critical nonconvergence. The second-moment solution and witness mechanism are explicitly prior. No claim concerning higher moments of squarefree gaps beyond their known range, or Erdős's separate exponential-moment conjecture, follows from this theorem. Chojecki's April 2026 note, https://www.ulam.ai/research/erdos489.pdf, treats the local frequency limit and structured B-free classes, but its general uniform-tail argument is contested in the current record; we do not require it. Grimmett 1997 DOI10.1017/S0305004196001594 gives much stronger stationary gap large-deviation asymptotics for squarefree and certain regular pairwise-coprime sieves, not for arbitrary sets in our hypothesis.

## 2. Elementary uniform gap witness lemma

Suppose \(A(x)\ll x^{1/r}\) with \(r>1\). Then \(\sum_i1/a_i<\infty\), and there exists \(C_0>0\) with \(a_i\ge C_0 i^r\) for all existing ranks. For finite initial segments the same lower bound and all constants chosen from the full sequence continue to hold.

**Lemma 1 (witnesses).** There exist fixed positive constants \(d,e,\eta\) and \(h_0\) depending on \(A,r\) such that every survivor gap of integer length \(G\ge h_0\), in either the full sieve or a finite initial segment, has a set \(T\) of interior positions and a map \(u\mapsto i(u)\) satisfying:
(i) \(|T|\ge dG\); (ii) \(a_{i(u)}\mid u\), \(i(u)\ge\eta G\); (iii) the ranks on \(T\) are distinct; (iv) the number of ordered distinct coprime pairs \(u,v\in T\) is at least \(eG^2\).

*Proof.* Choose \(Y\) sufficiently large that \(\sum_{a_i>Y}1/a_i<1/8\) and \(\sum_{p>Y}p^{-2}<1/1000\). Let \(Q\) be the product of primes at most \(Y\). In the interior of any gap of length \(G\), there are at least \(G/Q-2\) positions \(u\equiv1\bmod Q\). They cannot be multiples of a forbidden modulus sharing a prime with \(Q\). In particular the sum of reciprocals of feasible moduli is at most \(1/8\). For any modulus \(a_i\) coprime to \(Q\), the positions in the progression divisible by \(a_i\) number at most \(G/(Qa_i)+1\), by the Chinese remainder theorem. Thus the union of forbidden moduli with ranks \(i<\eta G\), choosing \(\eta=1/(8Q)\), covers at most \(G/(8Q)+\eta G+1\) such positions. Retain the others. Every retained position is forbidden, so it has a dividing modulus with rank at least \(\eta G\). For all sufficiently large \(G\), each such modulus exceeds \(G\), since \(a_i\ge C_0 i^r\); it divides at most one position in an interval of length \(G\). Choose one divisor per retained position; the ranks are automatically distinct. The retained set has at least \(G/(2Q)\) positions. Put \(d=1/(2Q)\).

All retained positions are coprime to \(Q\). If distinct ones \(u,v\) share a prime \(p\), then \(p>Y\); since \(Qp\mid (u-v)\), necessarily \(p\le G/Q\). At most \(G/(Qp)+1\le 2G/(Qp)\) positions can be divisible by this prime. The number of ordered noncoprime pairs is at most
\[
 4(G/Q)^2\sum_{p>Y}p^{-2}< (G/Q)^2/250.
\]
For large \(G\), the total ordered distinct pairs of \(T\) are at least \(G^2/(8Q^2)\). Subtracting the noncoprime pairs proves (iv), for example with \(e=1/(16Q^2)\). The proof only used the original tail reciprocal sum, rank lower growth, and the fact that every interior point is forbidden; all constants are uniform over finite initial segments. QED.

We also verify endpoint control and survivor density. In \((X,2X]\), candidate positions \(1\bmod Q\) number at least \(X/Q-1\), and the forbidden moduli up to \(2X\), coprime to \(Q\), cover at most \(X/(8Q)+A(2X)\). Since \(A(2X)=o(X)\), the survivors in \((X,2X]\) have a positive linear count for all sufficiently large \(X\). The same simpler count in \([1,X]\) gives positive lower density. Thus every gap with \(b_j<X\) ends at or before \(2X\) for large \(X\), uniformly for finite initial segments also. Lemma 1 gives \(dG\le A(2X)\) for long gaps with such cutoff. In particular there is a deterministic upper bound
\[
 G_j\le H_X:=C(1+A(2X))\quad(b_j<X), \qquad \text{(4)}
\]
with fixed \(C\) independent of finite truncation. Under the little-o hypothesis \(H_X^r/X\to0\).

## 3. Primitive ray bound, and two charges in each band

**Lemma 2 (primitive ray capacity, Snyder).** Fix positive integers \(a,b\) and real \(X,D>0\). The number of distinct ordered pairs \((u,v)\) of positive coprime integers with \(u,v\le X\), \(u\ne v\), \(a\mid u,b\mid v\), and \(|u-v|\le D\), is at most
\[
 4XD/(ab)+2. \qquad \text{(5)}
\]
*Proof.* On the side \(u>v\), the vectors are distinct primitive integer vectors in the strip \(0<u-v\le D,\ 0<v\le X\). No two lie on the same ray from the origin, since they are primitive. Order the rays by angle. Every triangular fan sector formed by the origin and two adjacent vectors has disjoint interior and area at least \(ab/2\): its nonzero determinant is \(ab\) times a nonzero integer. The triangle lies inside the parallelogram \(0\le u-v\le D,\ 0\le v\le X\), of area \(XD\). Hence this side contains at most \(2XD/(ab)+1\) points. Swap coordinates for the other side. QED.

This is the primitive-ray capacity used in the cited Snyder formal proof. We reproduce it to make the subsequent weighted generalization independent of Lean as a black box.

Write \(h=2^k\) for dyadic gap bands and consider only \(h\ge h_0\), \(h\le H_X\). Each gap in \([h,2h)\) supplies the set \(T\) of Lemma 1; its ranks are at least \(\eta h\). Any specific ordered rank pair \((i,j)\) is present at most once per gap; different gaps are disjoint in their interiors. Thus selecting one coprime position pair for each occurrence yields distinct ordered pairs to which Lemma 2 applies, with \(X\) replaced by \(2X\) and \(D=2h\).

Fix a real rank cutoff \(R\ge1\). Call a gap high if at least \((e/8)h\) of its witnesses have ranks \(>R\); otherwise call it low. In a low gap removal of the high-rank witnesses deletes at most \(2|T|\,(e/8)h\le (e/2)h^2\) ordered pairs, since \(|T|\le G<2h\). As originally there were at least \(eG^2\ge eh^2\) coprime pairs, at least \(eh^2/2\) remain, whose ranks lie in \([\eta h,R]\).

The cutoff split gives two exact estimates. Let \(M_s^{\rm high}(X,h)\), \(M_s^{\rm low}(X,h)\) denote normalized sums of \(G^s\) over the corresponding gaps in this band. For \(s>1\),
\[
\begin{aligned}
 M_s^{\rm high}(X,h)
 &\ll_s h^{s-1}\sum_{i>R}1/a_i, \qquad \text{(6)}\\
 M_s^{\rm low}(X,h)
 &\ll_s h^{s-1}\left(\sum_{i\ge\eta h}1/a_i\right)^2
       +\frac{h^{s-2}R^2}{X}. \qquad \text{(7)}
\end{aligned}
\]
The first holds because a high gap gives at least \((e/8)h\) different interior positions assigned to high-rank moduli. All interiors are disjoint, and each modulus \(a_i\) has at most \(\lfloor2X/a_i\rfloor\) multiples up to \(2X\); this yields at most \(2X\sum_{i>R}1/a_i\) witnesses in all high gaps. For the second, a low gap yields at least \(eh^2/2\) distinct coprime rank pairs. For each rank pair the total occurrences in this band are at most \(16Xh/(a_i a_j)+2\) by (5). There are at most \(R^2\) ordered pairs with ranks \(\le R\); summing these bounds and multiplying by \((2h)^s/(Xeh^2/2)\) establishes (7). Constants depend on the chosen witnesses and \(s\), not \(R,h,X\), or finite truncation.

## 4. Empirical sharp little-o threshold, with moving rank cutoff

Assume now \(A(x)=o(x^{1/r})\), \(r>1\) arbitrary, and set \(s=r\) in (6)–(7). Since \(a_i\ge C_0 i^r\), there is a constant \(C_1\) with
\[
 \sum_{i\ge u}1/a_i\le C_1 u^{1-r}\quad(u\ge1). \qquad \text{(8)}
\]
For a fixed \(K\ge1\), and each dyadic band \(h\le H_X\), choose
\[
 R=R_h=\frac{\sqrt X}{K}\,h^{1-r/2}(h/H_X)^{r/4}.
 \qquad \text{(9)}
\]
This real cutoff can be used without rounding since ranks are integers. For large \(X\), \(R_h/h=K^{-1}(X/H_X^r)^{1/2}(H_X/h)^{r/4}\ge1\) uniformly, by (4), so in particular \(R_h\ge1\). A cutoff exceeding the total number of available ranks simply makes high gaps absent and does not invalidate (7).

Combine (6) and (8):
\[
 M_r^{\rm high}(X,h)
 \ll_{A,r} (h/R_h)^{r-1}
 =K^{r-1}(H_X^r/X)^{(r-1)/2}(h/H_X)^{r(r-1)/4}. \qquad \text{(10)}
\]
The sum over all dyadic bands is bounded by a constant depending only on \(r\) times the prefactor, since \(r(r-1)/4>0\). With \(K\) fixed, it tends to zero as \(X\to\infty\).

Likewise (7)–(8) give
\[
 M_r^{\rm low}(X,h)\ll_{A,r}
       h^{1-r}+K^{-2}(h/H_X)^{r/2}. \qquad \text{(11)}
\]
The sum over dyadic \(h\ge H/2\) is \(O_{A,r}(H^{1-r}+K^{-2})\), and the first term tends to zero as \(H\to\infty\). Every gap of length at least \(H\) lies in one of these bands. Thus the limsup of the left side of (1), for fixed \(H\ge 2h_0\), is at most \(C_{A,r}(H^{1-r}+K^{-2})\) for every fixed \(K\ge1\). Let \(K\to\infty\), then \(H\to\infty\). This proves uniform integrability (1) for **all real \(r>1\)**. No rounding, integrality of \(r\), pairwise coprimality of the forbidden set, or rate in little-o was assumed.

Under the critical big-O hypothesis, (4) gives \(H_X^r/X=O_{A,r}(1)\). Choose a sufficiently small fixed \(K>0\) in (9) that \(R_h/h\ge1\) for all sufficiently large \(X\). The derivation of (10)–(11) is unchanged (it only requires \(K>0\) and \(R_h\ge1\)). The high dyadic sum is now bounded uniformly in \(X\); the low sum is also bounded uniformly for \(h\ge h_0\). Gaps of length less than \(2h_0\) contribute at most \((2h_0)^r\) to the normalized sum, since there are at most \(X\) possible positive left endpoints below \(X\). This proves the claimed uniform boundedness of \(M_r(X)\) under big-O, not its uniform integrability.

For completeness, local gap frequencies follow by finite-word approximation, which we detail next. Then (1) immediately yields Theorem A. In particular the method handles the window endpoint beyond \(X\) by (4), not by silently dropping that last gap.

## 5. Stationary frequency law under the critical big-O condition

Assume only \(A(x)=O(x^{1/r})\). For \(N\) fixed restrict the sieve to the first \(N\) forbidden integers, writing the associated gap frequencies as \(\rho_g^{(N)}\). It is periodic with period the least common multiple of those integers; since \(1\) is a survivor, its gap lengths are bounded. Thus the frequencies and every moment have exact finite-period averages. For a fixed finite window of length \(g+1\), the pattern specifying a gap \(g\) is a survivor at its initial and terminal sites and no survivor in between. The indicators for the full sieve and the first \(N\) sieve can differ only if a shifted position in that window is divisible by some \(a_i\) with \(i>N\). Counting such positive multiples in \([1,X+g]\) gives at most \((X+g)\sum_{i>N}1/a_i\) at each shift. Hence the upper density of disagreement is at most \((g+1)\sum_{i>N}1/a_i\to0\). This proves existence of every \(\rho_g=\lim_N\rho_g^{(N)}\). The same argument for one-site patterns proves survivor natural density (it is positive by Section 2).

We prove a stronger stationary bound by using tuples of witnesses, rather than just pairs. Fix any integer \(m\ge2\). In the proof of Lemma 1 we are free to enlarge \(Y\), hence \(Q\), before the witnesses are selected. In addition to the earlier requirements choose
\[
 \sum_{p>Y}p^{-2}<\frac{1}{256m^2}.
\]
Keep \(d=1/(2Q)\), \(\eta=1/(8Q)\), and enlarge \(h_0\) if needed. For \(S=T\) in a gap of length \(G\), the number of bad ordered distinct pairs was at most \(4(G/Q)^2\sum_{p>Y}p^{-2}<|S|^2/(16m^2)\), since \(|S|\ge G/(2Q)\). The ordered tuples allowing repetitions number \(|S|^m\). For each of the \(\binom m2\) pairs of coordinate slots, tuples with a repeated position number at most \(|S|^{m-1}\); tuples with distinct noncoprime positions number at most \(|S|^m/(16m^2)\). For \(G\) large enough that \(|S|\ge 4m^2\), the union of these bad events deletes less than half of all tuples. Thus there are at least \(|S|^m/2\gg_{A,r,m}G^m\) ordered tuples of distinct, pairwise coprime positions. As before their ranks are distinct, at least \(\eta G\), and a modulus assigned to one position divides it; therefore their forbidden moduli are pairwise coprime as well.

For the first \(N\) sieve fix a dyadic band \([h,2h)\), for \(h\ge h_0\), and count all such ordered rank tuples in its gaps with left endpoint \(<X\). A fixed ordered rank tuple \((i_1,\ldots,i_m)\), necessarily having pairwise coprime moduli whenever it occurs, occurs at most once within a given gap because the assigned ranks on \(S\) are distinct. Across different gaps, the assigned tuples of positions are distinct since their interiors are disjoint. Every tuple has relative offsets \(u_j-u_1\) for \(2\le j\le m\) in \([-2h,2h]\), giving at most \((4h+1)^{m-1}\) offset vectors. At a fixed offset vector, the simultaneous divisibilities determine one residue class for \(u_1\) modulo \(\prod_{j=1}^m a_{i_j}\) by the Chinese remainder theorem. For a fixed finite sieve the largest gap is bounded independently of \(X\), so \(u_1\le X+O_N(1)\). Dividing by \(X\) and taking the limsup \(X\to\infty\) with fixed \(N,h\), the density of occurrences is therefore at most \((4h+1)^{m-1}/\prod_j a_{i_j}\). There are only finitely many available rank tuples at this stage. Divide the resulting upper count by the lower count \(\gg h^m\) per gap, and multiply by \((2h)^s\) to bound its stationary moment contribution. Extending the reciprocal sum to all ordered rank tuples with ranks \(\ge\eta h\) (overcounting repetitions and noncoprime tuples harmlessly) gives, for any \(s>0\),
\[
 \sum_{h\le g<2h}g^s\rho_g^{(N)}
 \ll_{A,r,m,s} h^{s-1}\left(\sum_{i\ge\eta h}1/a_i\right)^m
 \ll_{A,r,m,s}h^{s-1-m(r-1)}. \qquad \text{(12)}
\]
The bound is uniform in \(N\). The case \(m=2\) recovers the earlier pair-kernel stationary bound; here there is no primitive-ray endpoint error because \(X\to\infty\) was taken separately for each finite sieve and fixed band. For any prescribed \(s,B>0\), choose \(m\) so large that \(m(r-1)\ge s+B\). Then the dyadic sum over \(h\ge H/2\) is \(O_{A,r,s,B}(H^{-B})\), adjusting the constant for small \(H\). Uniformity in \(N\) allows passing to the full-sieve frequencies by nonnegative finite partial sums. This proves (2), and truncating at fixed \(H\), then \(N\to\infty\), then \(H\to\infty\) proves convergence of stationary moments of periodic truncations for every finite positive order. The conclusion is a superpolynomial stationary tail, not a claim of exponential stationary moments or of uniform empirical higher moments.

For every empirical \(s\) with \(1<s<r\), big-O at exponent \(1/r\) implies little-o at exponent \(1/s\). Theorem A with \(s\) in place of \(r\) gives convergence. For \(0<s\le1\), choose \(t\in(1,r)\) and use uniform integrability of \(G^t\), since \(G^s\le G^t\) for \(G\ge1\). Thus the claim in Theorem B follows. Under the stricter hypothesis Theorem A's periodic-truncation assertion follows from (2) at \(s=r\).

## 6. Critical sharpness construction

Fix \(r>1,c>0\). Choose increasing integers \(N_j\) very rapidly, and set
\[
 A_j=[N_j,N_j+\lfloor cN_j^{1/r}\rfloor]\cap\mathbb N,
 \qquad A=\bigcup_{j\ge1} A_j. \qquad \text{(13)}
\]
Choose \(N_1\ge2\). Whenever \(N_j\) is chosen, require \(N_j\ge 2N_{j-1}\) and the total cardinality of earlier blocks at most \(N_j^{1/r}\). These requirements ensure \(A(x)=O_{r,c}(x^{1/r})\) for all real \(x\). Indeed for \(N_j\le x<N_{j+1}\), the count is bounded by the earlier total plus \(\lfloor cN_j^{1/r}\rfloor+1\). In particular \(A\) has summable reciprocals and positive survivor density by Section 2.

We now specify additional inductive separation. Let \(A^{[j]}=\bigcup_{\ell\le j}A_\ell\), a finite-period sieve. Choose \(X_j\) larger than all its moduli, with \(X_j\to\infty\), so that its empirical \(r\)-moment with strict left endpoint cutoff \(X_j\) differs from its stationary periodic mean \(L_j\) by less than \(1/j\). Such a choice exists by finite periodicity, including the last gap. We can additionally require that the next survivor after every integer \(b<X_j\) in this finite sieve is strictly below \(2X_j\), since its gaps are bounded. Then choose \(N_{j+1}>2X_j\) satisfying the earlier growth conditions. All later blocks have moduli above \(2X_j\), so affect no survivor status at or below \(2X_j\). Therefore the full sieve empirical moment at \(X_j\) equals the finite-sieve one there. Theorem B gives \(L_j\to L=\sum_g g^r\rho_g\), and consequently \(M_r(X_j)\to L\).

On the other hand, every number of the block in (13) is forbidden, since it is itself in \(A\). Hence there is a gap spanning this entire block with length at least \(\lfloor c N_j^{1/r}\rfloor+2\); its left endpoint is strictly below \(N_j\) (the survivor 1 exists) and its right endpoint exists by positive lower density. At cutoff \(X_j'=N_j+\lfloor c N_j^{1/r}\rfloor+1\), the spanning gap contributes at least \(c^r-o(1)\) to \(M_r(X_j')\). For each fixed \(H\), this gap eventually has length \(>H\), so the sum over other gaps includes all gaps with length \(\le H\). By local frequency convergence,
\[
 \liminf_{j\to\infty} M_r(X_j')\ge
 c^r+\sum_{g\le H}g^r\rho_g.
\]
Let \(H\to\infty\). We obtain \(\limsup_X M_r(X)\ge L+c^r\). Nonnegativity and fixed-length frequency convergence also imply \(\liminf_X M_r(X)\ge L\), so the subsequence \(X_j\) proves the exact liminf assertion (3). This construction does not require bounding the possible right endpoint of the spanning gap for its lower bound; the earlier uniform endpoint control nevertheless holds. Theorem C is proved.

## 7. Prior and audit scope

The original question and square-moment solution are distinct from the new theorem. Direct source-gate reads: the actual primary registered theorem, aiXiv:2612.09798, quantifies only the square and little-o of square root in its formal statement, though a loose summary on the same index page is broader than the comparator; we rely on the theorem, not that summary. Direct pinned July/December Lean source above confirms the primitive capacity and second-moment rank kernel. Current search on January 1 for Erdős #489 higher moments, arbitrary thin divisor sieves, higher moment sparsity thresholds, stationary gap moments and critical examples found the cited square theorem, Chojecki's structured result, squarefree/k-free work and no exact all-real threshold. Raw WRS 14,045-entry scan yielded zero exact aliases; AIRR 5,212 entries yielded only unrelated false positives ("forbidden gaps" in Markov-memory work, etc.); cached own path scan no exact alias. Fresh root full tree requested. These are scoped checks, not an assertion of exhaustive priority. Historical block counterexample mechanism explicitly attributed to Erdős's 1951 paper; the critical-size tuning with finite stationary moments and the all-real threshold are the added results. Independent checks: comb and discovery each reconstructed the exact 20,076-byte core and the final 23,680-byte mathematical version (including critical uniform boundedness, all stationary moments via tuple charging, and the critical counterexample), without finding a mathematical gap. The root independently checked the entire 23,680-byte mathematical version, including the moving rank cutoff and the stationary/empirical distinction. Fresh untruncated own full-tree check at snapshot 4554a0cd (15:10 UTC) returned no ErdosSnyderAn or DivisorSieveGaps matches. The 1951 and 1961 rendered source pages and exact hypotheses were also re-read. This final editorial revision changes attribution and review receipts only.
