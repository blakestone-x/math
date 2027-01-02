# Exact denominator-prime phases and Gaussian critical windows for random factorial decompositions

Blake Stone — January 2, 2027

## Abstract

Erdős and Graham asked whether arbitrarily large logarithmic excess in a product of two factorials can be allowed by permitting only a fixed finite set of primes in the denominator of the resulting factorial ratio. The existence questions have already been answered, and Sothanaphan's 2026 theorem gives a density-one construction with two almost equal arguments. We study a genuinely different distributional problem for freely varying macroscopic splits, and determine the exact typically occurring set of denominator primes, all their first-order exponents, and the Gaussian critical inclusion probability, for any fixed number of factorials. The threshold for a prime \(p\) with \(r\) factorial arguments is \(c_p=(r-1)(p-1)/(2\log p)\). At an excess \(c\log n\), precisely the primes with \(c_p<c\) occur with probability tending to one, all primes with \(c_p>c\) are absent simultaneously with probability tending to one, and at the sole possible critical prime a moving \(\sqrt{\log n}\)-window has an explicit Gaussian positive-part law. Sampling the target first, we additionally identify the nondegenerate limiting distribution of the fraction of its macroscopic splits exhibiting the critical prime. No independent-prime assumption, prime number theorem, or unproved equidistribution conjecture is used. The covariance calculation is an elementary digit martingale; uniform larger-prime deletion is achieved separately. We do not claim a first existence proof, an exact maximal-excess result for optimal rather than random decompositions, or a joint Gaussian law at several different bases.

## 1. Statements and sampling convention

Fix an integer \(r\ge2\), real \(c>0\), and real \(t\). Write \(L=\log X\) and set
\[
 m=m_X=\lfloor cL+t\sqrt L\rfloor .
\]
Let \(a_1,\ldots,a_r\) be chosen independently uniformly from the integers in \([X,2X]\), and put \(T=\sum_i a_i\), \(n=T-m\). For large \(X\), \(n>0\), \(n\asymp_r X\), the excess is \(m=c\log n+t\sqrt{\log n}+O_{r,c,t}(1)\), and every \(a_i\) is macroscopic while \(a_i\le(1-\epsilon_r)n\) for some \(\epsilon_r>0\). Let \(D_X\) be the positive denominator in lowest terms of
\[
                 \frac{n!}{a_1!\cdots a_r!}.
\]
For each prime \(p\) put
\[
 c_p=\frac{(r-1)(p-1)}{2\log p},\qquad
 d_p(c)=\frac{c}{p-1}-\frac{r-1}{2\log p},\qquad
 \sigma_{r,p}^2=\frac{(r+1)(p+1)}{12(p-1)\log p}.
 \tag{1}
\]
The function \((u-1)/\log u\) is strictly increasing for \(u>1\): its derivative has positive numerator \(\log u-1+1/u\). Thus at most one prime has \(c_p=c\), and only finitely many have \(c_p\le c\).

**Theorem 1.** With probability tending to one as \(X\to\infty\), simultaneously every prime with \(c_p<c\) divides \(D_X\), and no prime with \(c_p>c\) divides \(D_X\). Moreover, for each fixed prime,
\[
                 \frac{v_p(D_X)}{L}\ \longrightarrow\ [d_p(c)]_+
                  \quad\text{in probability}.                  \tag{2}
\]
Consequently
\[
       \frac{\log D_X}{L}\ \longrightarrow\
             \sum_{p:\ c_p<c}d_p(c)\log p
                  \quad\text{in probability}.                  \tag{3}
\]
In particular, if \(c\) lies strictly between two successive prime thresholds, the entire denominator-prime set is eventually exactly the lower threshold set in probability. If \(0<c<c_2=(r-1)/(2\log2)\), the factorial ratio is an integer with probability tending to one; if \(c>c_2\), this probability tends to zero.

**Theorem 2.** For each fixed prime \(p\), let
\[
 W_p=v_p\left(\frac{T!}{(T-m)!}\right),\qquad
 K_p=v_p\binom{T}{a_1,\ldots,a_r}.
\]
Then
\[
 \frac{W_p-K_p-Ld_p(c)}{\sqrt L}
         \ \Rightarrow\ N\left(\frac{t}{p-1},\sigma_{r,p}^2\right).
 \tag{4}
\]
At \(c=c_p\),
\[
 \frac{v_p(D_X)}{\sqrt L}\ \Rightarrow\
       \left[\frac{t}{p-1}+\sigma_{r,p}Z\right]_+,\qquad
 \Pr(p\mid D_X)\longrightarrow
       \Phi\left(\frac{t}{(p-1)\sigma_{r,p}}\right),
 \tag{5}
\]
where \(Z\) is standard normal and \(\Phi\) its CDF. At \(c=c_2\), the exact limiting probability of integrality is
\(\Phi(-t/\sigma_{r,2})\). The probability statement in (5) is not deduced from convergence of the positive parts at their atom zero; it is deduced directly from the strict sign test in (4).

The same results hold if the joint sample is uniform over integer points in \(X\mathcal R\), where \(\mathcal R\) is any fixed bounded Jordan-measurable positive-volume region in the positive orthant, bounded away from every coordinate hyperplane. The normalization \(a_i/n\) then stays in a fixed compact macroscopic region. We prove this at the end. An exception probability \(o(1)\) for this ensemble is not a pointwise assertion about every tuple, nor does (4) claim a joint Gaussian law across different primes.

## 2. Exact arithmetic decomposition

By factorial valuation additivity,
\[
 v_p(D_X)=[W_p-K_p]_+,\qquad
 W_p=\sum_{j\ge1}\left(
       \left\lfloor\frac{T}{p^j}\right\rfloor
       -\left\lfloor\frac{T-m}{p^j}\right\rfloor\right).
 \tag{6}
\]
For a fixed prime, write \(s_p(u)\) for the sum of digits of \(u\) in base \(p\). Legendre's formula, or the multinomial version of Kummer's carry theorem, gives
\[
 K_p=\frac{\sum_i s_p(a_i)-s_p(T)}{p-1}
     =\sum_{j\ge1} C_j,                                      \tag{7}
\]
where the incoming carry \(C_0=0\) and the outgoing carry from position \(j-1\) is
\[
 C_j=\left\lfloor\frac{C_{j-1}+\sum_i D_{i,j}}p\right\rfloor
       \in\{0,\ldots,r-1\}.
 \tag{8}
\]
Here \(D_{i,j}\in\{0,\ldots,p-1\}\) is the digit of \(a_i\) in position \(j-1\); the output digit is
\(Z_j=C_{j-1}+\sum_iD_{i,j}-pC_j\).
In particular
\[
 \sum_{j=1}^d\left(\sum_iD_{i,j}-Z_j\right)
        =(p-1)\sum_{j=1}^dC_j+C_d.                           \tag{9}
\]
These equalities include incoming and outgoing carry multiplicities for \(r>2\). All digits vanish after the size of the arguments and the last remaining carry decays to zero in finitely many further steps.

## 3. Uniform small-prime denominator-window estimate

Let \(P=L^3\). Consider primes \(p\le P\) and let \(q_p\) be the least power of \(p\) exceeding \(L^{10}\). For each possible value of \(a_1,\ldots,a_{r-1}\), the remaining argument \(a_r\) ranges uniformly over \(\asymp X\) consecutive integers, so \(T\) is uniform on a translated interval of that cardinality. The probability that any \(T-j\), \(0\le j<m\), is divisible by \(q_p\) is bounded by
\[
 O\left(m(1/q_p+1/X)\right).
\]
Summing over \(p\le P\), the probability of any such rare event is
\[
 O\left(Pm(L^{-10}+X^{-1})\right)=o(1).
 \tag{10}
\]
Outside it there is no nonzero contribution to \(W_p\) from exponents \(j\ge \log q_p/\log p\). At every smaller level the number of window multiples is \(m/p^j+O(1)\). Also
\(\log q_p/\log p\le10\log L/\log p+1\), and the omitted geometric tail is \(O(m/L^{10})\). Uniformly for all \(p\le P\), it follows that
\[
             W_p=\frac{m}{p-1}
                +O\left(1+\frac{\log L}{\log p}\right).
 \tag{11}
\]
Thus for a fixed prime \(W_p=cL/(p-1)+t\sqrt L/(p-1)+o(\sqrt L)\) in probability. For growing primes this estimate will be used only for an upper bound.

## 4. One-base exact martingale variance and CLT

For \(p\le P\), set
\[
                 D=\left\lfloor\frac{\log(X/L^{10})}{\log p}\right\rfloor .
 \tag{12}
\]
For large \(X\), \(D\ge1\), \(D\asymp L/\log p\) uniformly. The distribution of each \(a_i\bmod p^D\) differs in total variation from uniform residues by \(O(p^D/X)=O(L^{-10})\), since every residue count differs from every other by at most one. Product total variation is \(O_r(L^{-10})\). Under the resulting idealized law the first \(D\) digit vectors \((D_{1,j},\ldots,D_{r,j})\) are independent uniform vectors, with independent components. The contribution to (7) of levels \(j>D\) is deterministically
\[
 O_r\left(1+\frac{\log L}{\log p}\right),                    \tag{13}
\]
because \(T\le2rX\), each carry is at most \(r-1\), and the number of levels between \(D\) and the highest possible digit of \(T\) is at most \(O_r(1+\log L/\log p)\).

Fix \(p\) for now. In the idealized law let \(\mathcal F_{j-1}\) be the sigma field generated by all prior digit vectors, and let
\[
 S_j=\sum_iD_{i,j}-Z_j,\qquad
 U_j=S_j-\frac{(r-1)(p-1)}2 .
\]
Conditional on the past, \(C_{j-1}\) is fixed. The digit
\(Z_j=(C_{j-1}+\sum_i D_{i,j})\bmod p\) is uniform, and is independent of each individual digit \(D_{i,j}\), because \(r\ge2\) leaves at least one other independent uniform digit. Also the input digits are mutually independent. Therefore their conditional means and variances give exactly
\[
 \mathbb E[U_j\mid\mathcal F_{j-1}]=0,\qquad
 \mathbb E[U_j^2\mid\mathcal F_{j-1}]
      =\frac{(r+1)(p^2-1)}{12}=:\nu^2,                      \tag{14}
\]
with no conditional covariance terms. This variance does not depend on the carry. The increments are bounded by a fixed constant depending on \(r,p\).

For clarity a standard martingale CLT here has a direct short characteristic-function proof. For fixed \(u\), conditional Taylor expansion using (14) and boundedness yields
\[
 \mathbb E[e^{iu U_j/(\nu\sqrt D)}\mid\mathcal F_{j-1}]
       =1-\frac{u^2}{2D}+O_{r,p,u}(D^{-3/2})
\]
with a deterministic uniform absolute error. Iteratively conditioning the product of the earlier bounded exponential factors and this last factor gives, by telescoping at most \(D\) errors, the characteristic function of \(\sum_{j\le D}U_j/(\nu\sqrt D)\) equal to
\((1-u^2/(2D))^D+O_{r,p,u}(D^{-1/2})\) for large \(D\). It therefore converges to \(e^{-u^2/2}\). The continuity theorem proves convergence to standard normal. This proof needs no independent outgoing-carry assumption.

By (9), \(0\le C_D\le r-1\), and (13), we obtain, after replacing the idealized residues by their actual law,
\[
 \frac{K_p-(r-1)L/(2\log p)}{\sqrt L}
       \ \Rightarrow\ N(0,\sigma_{r,p}^2).
 \tag{15}
\]
Indeed \(D=L/\log p+O_p(\log L)\), the latter error is \(o(\sqrt L)\), and \(\nu^2/((p-1)^2\log p)=\sigma_{r,p}^2\). The total variation error vanishes for every bounded test, and upper digits and terminal carry are deterministic \(o(\sqrt L)\) errors, so no independence of these errors from the lower digits is needed.

Combining (11) and (15) proves (4), by convergence in probability of the small remainder and symmetry of the centered normal. Dividing by \(L\) instead gives \( (W_p-K_p)/L\to d_p(c)\) in probability. Equation (6) and the continuous positive-part map yield (2), and the strict sign test gives the fixed-prime assertions away from criticality. At criticality the limiting normal in (4) is nondegenerate and has zero mass at zero. The open-half-line convergence therefore gives the inclusion probability in (5), while the continuous positive-part map gives the stated mass-at-zero law.

## 5. Simultaneous deletion of all larger primes

It remains essential to show that fixed-prime asymptotics have not missed any escaping denominator primes. We divide the primes into two ranges.

### 5.1. Medium primes

Choose a fixed integer \(p_0\ge16\) large enough, depending on \(r,c,t\), that for every \(p\ge p_0\)
\[
                  (c+1)\frac{\log p}{p-1}\le 1/512 .
 \tag{16}
\]
This is possible by elementary calculus; eventually \(m\le(c+1)L\). Increase \(p_0\) if necessary so that \(c_p>c\) for all \(p\ge p_0\). For \(p_0\le p\le P=L^3\), use the first \(D\) idealized digit vectors of §4. At any position, independently across positions, the event
\[
              D_{1,j},D_{2,j}\ \ge\ \lceil 3p/4\rceil
\]
has probability at least \(1/64\): each individual digit event has probability at least \(1/8\) for \(p\ge16\). Every such position forces an outgoing carry at least one, regardless of the remaining digits and incoming carry. By a binomial Chernoff lower-tail bound, except with probability \(e^{-\gamma D}\) for an absolute \(\gamma>0\), at least \(D/128\) of these events occur. Hence \(K_p\ge D/128\) on this event. The actual residue law adds probability \(O_r(L^{-10})\); by (12) summing these bounds over all at most \(P\) primes gives
\[
 O_r\left(L^3(e^{-\gamma' L/\log L}+L^{-10})\right)=o(1)
 \tag{17}
\]
with an absolute \(\gamma'>0\) after changing constants. Thus all medium prime carry lower bounds hold simultaneously with probability tending to one.

On the same high-probability event (10), (11) and (16) yield
\[
 W_p\le L/(512\log p)+O(1+\log L/\log p)<D/128
\]
uniformly for \(p_0\le p\le P\), because \(D=(L-O(\log L))/\log p+O(1)\) and \(\log p\le3\log L\). Hence \(W_p\le K_p\) for all medium primes on this event. This argument uses a deliberately weak two-digit forced-carry count; the exact finite-prime threshold is provided by (15), not by (16).

### 5.2. High primes

For primes \(p>P>m\), at most one integer in the length-\(m\) window \(T-m+1,\ldots,T\) is divisible by \(p\). With probability \(1-o(1)\), there is no pair \(p>P,0\le j<m\) with \(p^2\mid T-j\). To see this, condition on all arguments except \(a_r\) and use the same elementary residue count as above. Only \(p\le\sqrt{2rX}\) are relevant. Summing even over all integers in this range gives at most
\[
 O_r\left(m\sum_{p>P}p^{-2}
             +\frac{m\sqrt X}{X}\right)
       =O_r(m/P+m/\sqrt X)=o(1).                          \tag{18}
\]
Consequently, except on this event's vanishing-probability complement, whenever \(W_p>0\) for \(p>P\), it equals one.

If \(W_p=1\) and \(K_p=0\), in particular there is no first-position carry. Let \(u=a_1\bmod p\in[0,p-1]\) and \(v=T\bmod p\). Absence of the first carry means that the sum of the \(r\) first digits equals \(v<p\), and necessarily \(u\le v\). But \(W_p>0\) implies \(v\in\{0,\ldots,m-1\}\), since one \(T-j\), \(0\le j<m<p\), is divisible by \(p\). Thus a high-prime obstruction forces both
\[
       a_1\bmod p<m,\qquad T\bmod p<m .
 \tag{19}
\]
The probability of the first event is \(O(m(1/p+1/X))\). Since \(r\ge2\), conditional on \(a_1,\ldots,a_{r-1}\) the second event has the same bound via the independent uniform \(a_r\). Their joint probability is therefore \(O(m^2(1/p+1/X)^2)\), valid even for \(p\) comparable to \(X\). Primes \(p>2rX\) cannot occur in the factorial window. A union bound, again permitting all integers as an upper bound, gives
\[
 \begin{split}
 \sum_{P<p\le2rX}O(m^2(1/p+1/X)^2)
  &=O_r\left(m^2/P+m^2\log X/X+m^2/X\right)\\
  &=o(1).                                                   \tag{20}
 \end{split}
\]
Equations (18)–(20) prove simultaneous absence of every high denominator prime with probability \(1-o(1)\). We used no statistical independence among different primes, and did not invoke a short-interval prime distribution estimate.

Combining the medium and high ranges with the finitely many primes below \(p_0\), which obey their fixed-prime sign tests by (4), proves the entire prime-support assertion in Theorem 1. On this simultaneous event, the logarithm of the denominator is a sum over only a fixed finite set of possible primes. Therefore (2) implies (3), since the discarded event has probability tending to zero, and the critical contribution vanishes on division by \(L\). Similarly at \(c=c_2\) only \(2\) can occur, up to a vanishing-probability event. Its absence probability is the complementary sign probability in (5), giving the claimed integrality crossover.

## 6. Macroscopic ensemble invariance and relation to the historical problems

The proof applies unchanged on any fixed rectangular box \(\prod_i[\alpha_i X,\beta_i X]\) with \(0<\alpha_i<\beta_i<\infty\): the residue total variation and conditional probability bounds merely acquire constants depending on the respective positive interval lengths, and \(T\asymp X\) and upper-digit errors remain as stated. In particular the limiting laws, thresholds and simultaneous high-prime conclusion are independent of the box. For a general region \(\mathcal R\) in Theorem 1's extension, fix a sufficiently fine axis-parallel rectangular grid. Its interior contained cells and its cells meeting the boundary differ in total Euclidean volume by an arbitrarily small quantity, by Jordan measurability and boundedness. The integer counts in each fixed cell divided by \(X^r\) converge to its volume by elementary counting; boundary hyperplanes of the fixed grid contribute \(O(X^{r-1})\). Thus the probability of a point of \(X\mathcal R\) outside a finite disjoint union of contained cells can be made arbitrarily small in limsup. On each contained cell all probability and distribution assertions already hold with the identical limiting law. The finite mixture gives the same limit; send the leftover volume to zero. This proves ensemble invariance for the macroscopic sampling class stated. It does not include singular ensembles such as a prescribed equal-halves split, or an exact deterministic choice of a vector for each integer \(n\); those are different models.

For \(r=2\), take any desired \(C>0\) and choose \(c>C\). The denominator is supported, with probability tending to one, only on the finite set \(\{p:c_p\le c\}\), while \(a_1+a_2>n+C\log n\). Hence the earlier existence conclusion of Erdős Problems 729 and 401 is recovered, with the stronger precise random-split description. It is also possible to choose \(c\) off a threshold so the support set is exactly \(\{p:c_p<c\}\). The factorial ratio can be cleared by multiplying its numerator by \(p^n\) at each of the finitely many permitted primes, because (2) bounds their typical exponents by \(O_c(\log X)=o(n)\). Thus the old padding form of Problem 401 follows in this model too. These existence consequences are explicitly not claimed new. Nor does our typical-random threshold \(1/(2\log2)\) contradict the larger coefficient possible with optimizing splits; the two kinds of quantification are not the same.

## 7. Sources and priority scope

Erdős and Graham, *Old and new problems and results in combinatorial number theory* (1980), printed pp. 78 and the related EGRS 1975 discussion, ask the bounded-prime denominator and padded factorial excess questions now catalogued at https://www.erdosproblems.com/729 and https://www.erdosproblems.com/401 . The existence questions were answered in 2026 by Barreto and Leeham using ChatGPT and Aristotle, with modification of the #728 argument. The original-question standing and formal proof link are recorded at https://erdosproblems.ai/problems/729 ; the corresponding fixed-prime-padding result is also historical antecedent.

Nat Sothanaphan, *Resolution of Erdős Problem #728: a writeup of Aristotle's Lean proof*, arXiv:2601.07421v4, actual primary PDF https://arxiv.org/pdf/2601.07421v4 , January 20, 2026. Its Theorem 2 (printed pp. 13–14) gives a simultaneous positive valuation gap on a density-one set for \(\binom{2m}{m}/\binom{m+k}{m}\) for \(k\le \exp(c_1\sqrt{\log m})\); the following argument explicitly derives #729 and #401. That theorem uses equal midpoint arguments and an upper-factorial shift. Its density-one construction, including carry counts and valuation-spike exclusions, is credited. No claim of first logarithmic-excess existence, carry-rich counting, or scalar density-one phenomenon is made here.

Carl Pomerance, *Remarks on the middle binomial coefficient*, INTEGERS 26 (2026), Article A47, DOI 10.5281/zenodo.19403814, actual primary https://math.colgate.edu/~integers/aa47/aa47.pdf , Theorem 1 p. 1 proves \((m+k)!/m!\mid\binom{2m}{m}\) simultaneously for \(k\le\eta\log m\), \(\eta<1/\log4\), on a density-one set of equal-midpoint inputs; Theorem 2 gives the longer subexponential window with the binomial coefficient. His 2015 initial result is an earlier antecedent. Both control the same kind of large-prime obstruction in the equal-midpoint setting. We do not re-claim those theorems.

The directly indexed January 1, 2027 aiXiv preprint 2701.00558, https://aixiv.online/problems/erdos-729 , advertises a simplified Lean proof of #728, #729, #401 from one theorem giving infinitely many \(m,k\) in a prescribed fixed logarithmic window; only its indexed statement was accessible. This is further exact existence prior, not a claimed independent priority.

Davis, *Erdős and Graham's factorial excess: Two factors*, https://itsdavis.com/solved-conjectures/results/erdos-400-factorial-excess/two-factors/ , claims the density-one optimal coefficient \(1/\log2\) for freely optimized two-factor excess without denominator padding. This concerns a maximum over splits rather than their typical distribution and is not contradicted or reproved by our theorem.

John M. Holte, *Asymptotic prime-power divisibility of binomial, generalized binomial, and multinomial coefficients*, Transactions of the AMS 349 (1997), 3837–3873, studies asymptotic carry/valuation distributions over free integer arguments, including multinomials. Persi Diaconis and Jason Fulman, *Carries, shuffling, and symmetric functions*, arXiv:0902.0179v1, actual primary https://arxiv.org/pdf/0902.0179v1, Section 1.1, gives the classical Holte carry-chain formulation and Eulerian stationary law. We explicitly credit these antecedents, rather than claiming a first ordinary carry-distribution theorem.

Lukas Spiegelhofer and Michael Wallner, *Divisibility of binomial coefficients by powers of two*, Journal of Number Theory 192 (2018), 221–239, DOI 10.1016/j.jnt.2018.04.010, actual arXiv:1710.10884v1 PDF https://arxiv.org/pdf/1710.10884v1, Theorem 2.1 printed p. 3, proves that for all but \(O_\varepsilon(2^\lambda/\sqrt\lambda)\) targets in \([2^\lambda,2^{\lambda+1})\), the full binary Pascal row valuation CDF is uniformly close to a normal with mean \(\lambda-s_2(n)\) and variance \(\lambda\). This is the binary two-argument full-row antecedent of the conditional digit approximation in §8; their quantitative exceptional-set result is not superseded here. Our different result is the denominator-support classification and critical split-fraction law, with a direct arbitrary-prime, arbitrary-fixed-number-of-arguments macroscopic-simplex conditional proof. In particular, we do not claim the first binary row Gaussian or first ordinary carry CLT.

Legendre's formula and the multinomial carry relation are classical. The new scope is the exact full prime-support phase, the finite-prime coefficient and the Gaussian critical moving-window law for typical macroscopic arbitrary-\(r\) splits, with the simultaneous no-escaping-prime argument. Independent mathematical and current-prior receipts appear after §8.

## 8. Quenched critical law: fraction of valid macroscopic splits for a fixed target

The preceding statements describe the averaged experiment. A stronger critical phenomenon is visible if the target is sampled first, and the split is then selected uniformly at that target. We now prove an exact limit for the *fraction* of the admissible splits exhibiting the critical denominator prime, not merely its average over the target.

Fix \(0<\epsilon<1/r\). Take \(T\) uniform over the integers in \([X,2X]\), set \(n=T-m_X\) with \(m_X\) from §1, and conditionally on \(T\) choose \((a_1,\ldots,a_r)\) uniformly from
\[
 \mathcal A_T=\{(a_1,\ldots,a_r)\in\mathbb N^r:
         \ \sum_i a_i=T,\quad a_i\ge\lceil\epsilon T\rceil\}.
 \tag{21}
\]
All usual factorial conditions hold for sufficiently large \(X\), and this experiment differs from the independent-coordinate sampling model in §1.

For any fixed prime \(p\), write
\[
 \tau_p^2=\frac{p+1}{12(p-1)\log p},\quad
 D=\left\lfloor\frac{\log(X/L^{10})}{\log p}\right\rfloor,
 \qquad
 Z_X(T)=\frac{s_p(T\bmod p^D)-(p-1)D/2}{(p-1)\sqrt L}.
 \tag{22}
\]
In particular \(\sigma_{r,p}^2=(r+1)\tau_p^2\).

**Theorem 3 (exact conditional critical fraction).** In the experiment (21), with probability tending to one over the target \(T\), the fraction of splits for which the denominator-prime support differs from its strict threshold prescription away from a possible critical prime tends to zero. More precisely this exceptional fraction tends to zero in probability over \(T\).

Suppose \(c=c_p\), so \(p\) is the unique critical prime. Define
\[
 \pi_X(T)=\frac{\#\{a\in\mathcal A_T:p\mid D_X(T,a)\}}
                        {|\mathcal A_T|}.
\]
Then the *random fraction itself* obeys
\[
 \pi_X(T)-\Phi\left(
       \frac{t/(p-1)+Z_X(T)}{\sqrt r\,\tau_p}\right)
                 \longrightarrow0
                 \quad\text{in probability over }T,         \tag{23}
\]
and \(Z_X(T)\Rightarrow N(0,\tau_p^2)\). Consequently
\[
 \pi_X(T)\ \Rightarrow\
       \Phi\left(\frac{t/(p-1)+\tau_p Z}{\sqrt r\,\tau_p}\right).
 \tag{24}
\]
This law is nondegenerate. Its CDF at \(0<u<1\) is explicitly
\[
             \Phi\left(\sqrt r\,\Phi^{-1}(u)
                     -\frac{t}{(p-1)\tau_p}\right).          \tag{25}
\]
At the central threshold \(t=0\), in particular, it is
\(\Phi(\sqrt r\,\Phi^{-1}(u))\); although the average critical inclusion probability is \(1/2\), the typical target-dependent fraction does not converge to that constant. The average of (24) is
\(\Phi(t/((p-1)\sqrt{r+1}\tau_p))\), consistent with (5). At \(c=c_2\), the fraction of integral factorial ratios is, up to an error tending to zero in probability over \(T\), the complementary fraction \(1-\pi_X(T)\).

In fact the convergence behind (23) is a conditional Gaussian approximation, uniform in real thresholds:
\[
 \sup_{z\in\mathbb R}\left|
  \Pr\left(\left.
 \frac{ K_p-(r-1)L/(2\log p)}{\sqrt L}+Z_X(T)
                  \le z\right|T\right)
       -\Phi\left(\frac{z}{\sqrt r\,\tau_p}\right)\right|
             \longrightarrow0
             \quad\text{in probability over }T.             \tag{26}
\]
The sign and centering in (26) distinguish the target fluctuations from the fluctuations of splits given that target. We do not claim (26) for every deterministic target sequence, nor a joint law across bases.

### 8.1. Transfer of all-prime statements and exact conditional residue sampling

Let \(b_i=a_i-\lceil\epsilon T\rceil\ge0\), and put \(M=T-r\lceil\epsilon T\rceil\), \(d=r-1\). Then the first \(d\) variables \(b_i\) are uniform over the integer simplex \(\sum_{i\le d}b_i\le M\), with \(b_r\) uniquely determined. Its count is \(\binom{M+d}{d}\asymp_{r,\epsilon}X^d\). Thus each tuple in the joint experiment (21) has probability at most \(C_{r,\epsilon} X^{-r}\), and is contained in a fixed coordinate box \([\epsilon X,2X]^r\). Uniform sampling on that box assigns every point probability comparable to \(X^{-r}\). Consequently the joint law (21) is bounded by a fixed constant times the independent-coordinate box law, on every event (with \(T\) determined by the tuple). Theorem 1 and its box extension therefore transfer the exceptional-probability \(o(1)\) for the entire noncritical support, and indeed all first-order exponent statements. By averaging conditional probabilities, Markov's inequality implies that the conditional exceptional fraction given \(T\) itself tends to zero in probability over \(T\). This argument preserves the *simultaneous* exclusion of every high prime. It does not transfer an averaged Gaussian distribution to a conditional one; that requires the following new calculation.

Let \(q=p^D\). For any residue vector \(u=(u_1,\ldots,u_d)\in\{0,\ldots,q-1\}^d\) the number of points in the integer simplex with these residues is exactly
\[
 \binom{\lfloor(M-\sum_i u_i)/q\rfloor+d}{d},
\]
as follows by writing \(b_i=u_i+q v_i\), then counting nonnegative integral \(v_i\) with sum at most the stated bound. Uniformly in \(u\), the floor is \(M/q+O_r(1)\), and \(M/q\to\infty\) uniformly in \(T\). Expanding the fixed-degree binomial coefficient gives
\[
 \frac{\#\{\text{simplex points of residue }u\}}
                   {\binom{M+d}{d}}
       =q^{-d}(1+O_{r,\epsilon}(q/X)).
\]
Thus the conditional law of the first \(r-1\) residues of the \(a_i\) (adding the deterministic shift \(\lceil\epsilon T\rceil\) does not change uniformity) is within \(O_{r,\epsilon}(q/X)=O_{r,\epsilon}(L^{-10})\) in total variation of independent uniform residues, uniformly in the actual target. The last residue is determined by \(T\) minus their sum modulo \(q\). This is the idealized conditional experiment.

### 8.2. Conditional digit martingale, including two arguments

For fixed \(T\), let \(T_j\) be its digit at position \(j-1\). In the idealized conditional experiment, the first \(r-1\) input digits \(D_{i,j}\) are independent uniform digits at all positions \(j\le D\). The last digit is determined by the incoming carry and by the prescribed output digit:
\[
 D_{r,j}=\left(T_j-C_{j-1}-\sum_{i<r}D_{i,j}\right)\bmod p.
 \tag{27}
\]
The outgoing carry is then recomputed by (8). This sequential computation agrees exactly with subtraction modulo \(q=p^D\), by induction on the residue modulo \(p^j\); all earlier digits and carries have already been determined when selecting position \(j\). The last digit is uniform conditional on all past digits (there is at least one free uniform input digit). With
\[
 H_j=\sum_{i=1}^r D_{i,j}-r(p-1)/2,
\]
the conditional mean given all previous free input digits and the entire target is therefore zero. The increments are bounded by \(r(p-1)\).

For \(r\ge3\), given the past, all input digits are pairwise independent. Among the first \(r-1\) this is immediate; fixing any one of them still leaves another independent uniform digit in (27), proving its independence from the last digit. Hence the conditional variance of \(H_j\) is the constant \(r(p^2-1)/12\).

For \(r=2\), the two digits need not be independent. Put \(s=(T_j-C_{j-1})\bmod p\) in \(\{0,\ldots,p-1\}\). Given the past, the free first digit is uniform. Their sum is \(s\) if \(D_{1,j}\le s\), and \(s+p\) otherwise. Thus the conditional variance is exactly
\[
                         f(s)=(s+1)(p-1-s).                 \tag{28}
\]
It is crucial here that we did not replace this by a constant uniformly in \(T\). Instead put independent uniform digits on the target residue modulo \(q\), temporarily using its idealized law as well. They are independent of all the free input digits, and, given the past of both sequences, \(T_j\) is uniform. The incoming carry is already determined by previous positions, so \(s\) is uniform. The conditional mean of (28) in this combined past filtration is
\[
             \frac1p\sum_{u=1}^p u(p-u)=\frac{p^2-1}{6}.
\]
The centered values \(f(s)-(p^2-1)/6\) thus form bounded martingale differences in the combined experiment, whence their averaged square mean is \(O_p(D^{-1})\) by orthogonality. The actual uniform target \(T\in[X,2X]\) has residue law within \(O(q/X)\) of that idealized target, so the averaged absolute variance error still tends to zero. Equivalently, denoting conditional expectation over the free split digits by \(\mathbb E_T\), the random variable
\[
 \mathbb E_T\left|\,\frac1D\sum_{j\le D}
             \operatorname{Var}(H_j\mid T,\text{previous free digits})
             -\frac{r(p^2-1)}{12}\,\right|
                \ \longrightarrow0
                 \quad\text{in probability over }T          \tag{29}
\]
holds also for \(r=2\), by its vanishing unconditional expectation and Markov's inequality. For \(r\ge3\) the expression vanishes identically. This establishes the needed conditional variance control; an average of conditional variances without such control would not suffice.

### 8.3. Conditional normal approximation and uniform CDF convergence

Here are details of the martingale limit, including the case of the random predictable variance in (29). Fix \(u\in\mathbb R\), and in the idealized split experiment conditional on \(T\) set \(Y_j=H_j/((p-1)\sqrt L)\), \(v_j=\mathbb E_T[Y_j^2\mid\text{past}]\). The increments are bounded by \(O_{r,p}(L^{-1/2})\), \(v_j=O_{r,p}(L^{-1})\), and the sum of all \(v_j\) is bounded deterministically. Conditional Taylor expansion, now compensating also the quadratic term, gives
\[
 \mathbb E_T[e^{iuY_j+u^2v_j/2}\mid\text{past}]
                   =1+O_{r,p,u}(L^{-3/2}).
\]
Indeed the linear term has mean zero and the \(u^2\) terms cancel; the exponential of \(u^2v_j/2\) is past measurable. The products of preceding compensating factors have uniformly bounded modulus, since \(D=O_p(L)\) and \(\sum v_j=O_{r,p}(1)\). Iterative conditioning therefore gives
\[
 \mathbb E_T e^{iu\sum_{j\le D}Y_j+
                          u^2\sum_{j\le D}v_j/2}
                     =1+O_{r,p,u}(L^{-1/2}),
 \tag{30}
\]
uniformly in the target. From (29) and \(D/L\to1/\log p\),
\(\mathbb E_T|\sum_{j\le D}v_j-r\tau_p^2|\to0\) in probability over \(T\). Exponential Lipschitz continuity on the bounded variance range permits replacing the variance in (30) by \(r\tau_p^2\), with an error tending to zero in probability over the target. Hence each conditional characteristic function converges in probability to \(\exp(-u^2r\tau_p^2/2)\).

This implies uniform conditional CDF convergence in probability. For completeness, any subsequence has a further subsequence on which convergence holds almost surely for all rational \(u\) simultaneously (choose a diagonal extraction with summable error probabilities; uniform targets on different finite sets may be realized on a common probability space). The conditional second moments of \(\sum Y_j\) are uniformly bounded, by orthogonality and the deterministic bound on \(\sum v_j\). Thus their conditional characteristic functions have a common Lipschitz bound, by Cauchy–Schwarz, so rational convergence extends to every real \(u\). The continuity theorem then yields weak convergence along this further subsequence for almost every realized target sequence. A continuous limiting CDF upgrades weak convergence to uniform CDF convergence by a finite grid and monotonicity. As every subsequence has such a further subsequence, the conditional uniform CDF error must tend to zero in probability on the original sequence. Replacing the idealized split residues by the actual residue law preserves this conclusion, uniformly in \(T\), by §8.1.

Finally use (9), now with the prescribed output digits \(T_j\); (13) holds uniformly on (21) as well. The centered carry sum satisfies, for every realization up to a deterministic \(O_{r,p}(\log L/\sqrt L)=o(1)\) error,
\[
 \frac{K_p-(r-1)L/(2\log p)}{\sqrt L}
       =\sum_{j\le D}Y_j-Z_X(T)+o(1).
\]
The difference \(D-L/\log p=O_p(\log L)\) and terminal carry are included in this error. Uniform continuity of the limiting normal CDF then proves (26).

### 8.4. The random critical fraction

In the actual uniform target law, \(T\bmod p^D\) is within \(O(p^D/X)\) of uniform, so its lower digits are asymptotically independent uniform digits. The ordinary bounded-iid CLT (or the same elementary characteristic-function expansion) gives \(Z_X(T)\Rightarrow N(0,\tau_p^2)\) with the variance in (22). On a set of targets of probability \(1-o(1)\), (11) holds for the fixed prime, by the uniform target residue count directly. At \(c=c_p\) we therefore have, uniformly over all its splits,
\[
 \frac{W_p-K_p}{\sqrt L}
     =\frac{t}{p-1}+Z_X(T)-\sum_{j\le D}Y_j+o(1).
\]
By (26), the conditional probability that this strict inequality is positive differs by \(o_{\Pr}(1)\) from the right side of (23): the deterministic \(o(1)\) error can be squeezed by thresholds on either side and the normal CDF has a uniformly bounded derivative. The possible equality atom of the conditional split law vanishes in probability because of its uniform CDF approximation to a continuous CDF. Thus the inclusion test is correctly strict. This proves (23). The continuous mapping theorem and the preceding target CLT prove (24); solving the strictly increasing normal CDF inequality for its normal input proves (25). Its expectation follows by introducing an independent standard normal \(V\): \(\mathbb E\Phi((t/(p-1)+\tau_p Z)/(\sqrt r\,\tau_p))=\Pr(\sqrt r V-Z\le t/((p-1)\tau_p))\), equal to the stated averaged probability. All conclusions about integrality and noncritical support follow from §8.1.

The new quenched statement uses a full-dimensional conditional composition ensemble away from its boundary. It is not covered by the equality-constrained midpoint construction in the prior #729 proof and is not a statement about the optimum over all splits. The two-argument case is included by the explicitly nonconstant conditional variance (28) and its conditional-in-probability control (29), rather than by an unwarranted conditional independence of the two input digits.

## 9. Independent audits and current-prior receipt

The combinatorics and discovery reviewers independently reconstructed the full 34,744-byte integrated mathematical proof, including the two-argument nonconstant conditional variance, martingale compensation, conditional uniform CDF and critical split fractions; both report HARD. The fresh direct WRS research index (14,045 papers) and AIRR catalogue (5,322 full records) at 03:08 UTC on January 2 were queried for factorial/multinomial/binomial denominator-prime phases and carry Gaussian/critical central-limit aliases. The only WRS match, P005673 (Zixuan He, *Denominator-prime valuations of fractional factorial ratios*, actual PDF https://worldresearchstate.com/research/papers/WRS-P005673/v/1/paper.pdf), is about fixed fractional Gamma interpolation denominators, with exact OEIS integrality and cubic congruences; it does not study random integer-factorial split denominators. AIRR had no matching record. Current targeted searches and primary reads found the exact existence and classical carry/row Gaussian antecedents expressly credited above, but no matching all-prime random denominator support phase and conditional critical fraction law. The director's own-tree search at 7b5a7353619573a5eb26cb0b33e5a822d0d1a930 found no direct #729/#401, denominator-binomial, or related packet. These are scoped checks, not exhaustive priority claims.

The director independently cold-audited the restored 37,910-byte integrated version, including both valuation ranges, all digit covariance calculations, the macroscopic ensemble transfers, the exact fixed-target simplex residues and two-factor conditional variance martingale, compensated conditional normal approximation and random fraction formula. The director reports HARD. The mathematical proof is frozen; the final scope explicitly credits the earlier ordinary carry distribution, binary Pascal-row Gaussian and historical existence solutions.
