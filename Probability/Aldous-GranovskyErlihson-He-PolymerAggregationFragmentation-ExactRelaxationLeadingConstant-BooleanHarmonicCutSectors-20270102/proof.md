# Sharp relaxation asymptotics for the polymer aggregation–fragmentation chain

January 2, 2027. Exact theorem and proof; novelty limited to sharp leading constant and extended intermediate regime, not the already reported order at \(\beta\asymp1/n\).

## 1. Source and theorem

David Aldous, *A special aggregation-fragmentation process*, Section 1, PDF p. 4, Remarks following Proposition 1, https://www.stat.berkeley.edu/~aldous/Research/OP/coag_frag_mix.pdf , asks whether the polymer partition chain has relaxation time of order \(\sqrt n\) when \(\beta_n\sim b/n\). Proposition 1 gives bounds using the cluster-count test and a cycle-cut construction. Zixuan He, *Square-root relaxation in the low-fragmentation polymer partition chain*, December 7, 2026, WRS-P004178-v1, https://worldresearchstate.com/research/papers/WRS-P004178/v/1/ , Theorem 1 already answers the order question affirmatively, uniformly when \(n\beta_n\) lies in a compact positive interval. His Proposition 2 proves an exact stationary cut-chain comparison of variances and Dirichlet forms. We reproduce the comparison for completeness and explicitly credit it. He also identifies the antecedent Granovsky–Erlihson equilibrium and count reduction, and discusses why their asserted equality of full and count gaps does not follow simply from the conditional-Gibbs law (p. 2). We checked the actual Boris L. Granovsky and Michael M. Erlihson, *On time dynamics of coagulation-fragmentation processes*, arXiv:0711.0503, https://arxiv.org/pdf/0711.0503 , §2.3 pp. 26–27, which indeed asserts the equality and gives the Zeifman positive-test count-gap method in (2.63)–(2.64). Their displayed general bounds, specialized to our rates, are β+2/n and β+2(n−1)/n, not the sharp intermediate asymptotic. We do not assume the asserted equality; our count derivative test is an instance of this credited method. The related count central limit theorem in Erlihson–Granovsky, arXiv:math/0212170, has polynomial-growth parameter assumptions; here a direct moving-parameter estimate supplies all needed moments.

Let \(M_n\) be the chain of partitions of mass \(n\): each unordered pair of clusters merges at rate \(2/n\), each internal split position at rate \(\beta_n>0\). Its smallest positive eigenvalue of minus the generator is \(\lambda_n\); relaxation is \(1/\lambda_n\).

**Theorem.** Along any sequence \(n\to\infty\) with \(0<\beta=\beta_n\le B<\infty\) and \(n\sqrt\beta\to\infty\),
\[
\lambda_n=(1+o(1))\sqrt{\beta^2+4\beta}.
\tag{1}
\]
In particular, if \(\beta_n\sim b/n\), then \(\tau_{\rm rel}\sim\sqrt n/(2\sqrt b)\). This covers also every fixed positive \(\beta\) and all intermediate sequences down to \(\beta\gg n^{-2}\). More precisely, the lower bound in (1) holds with additive error \(O_B(1/n)\) once \(n\sqrt\beta\) is sufficiently large. The cluster-count gap and full partition gap are asymptotically equal throughout this regime, without assuming exact finite-\(n\) equality.

The principal new step is a Boolean-lattice harmonic decomposition of the cut generator, followed by positive scalar tests in all relevant sectors. Shape observables are invariant under cyclic rotations, so the degree-one harmonic sector of the cut chain is absent. The count-sector lower bound is obtained by a discrete derivative intertwining and a positive reciprocal-square test.

## 2. Stationary cut comparison (He Proposition 2)

Put a labelled oriented cycle on \(n\ge3\) vertices. A nonempty subset \(S\) of its edges gives cuts into clusters of cyclic consecutive lengths, and \(F(S)\) is their unordered partition. In the auxiliary chain \(B_n\), each absent edge enters \(S\) at rate \(\beta\); each present edge exits at rate \((|S|-1)/n\). The last cut cannot exit. Both chains are finite and irreducible.

The weight per \(s\)-element cut set is proportional to
\[
w_s=\frac{(n\beta)^s}{(s-1)!},
\]
by detailed balance for adjacent sizes. The number of cut sets producing a partition with multiplicities \(m_j\) and \(s=\sum_jm_j\) is \(n(s-1)!/\prod_jm_j!\): distinguish one of the \(s\) cuts and read its cyclic list; there are \(n\) positions and \(s!/\prod_jm_j!\) lists, and each set is counted \(s\) times. Thus the pushforward weights are \((n\beta)^s/\prod_jm_j!\), up to normalization. These are the stationary partition weights: for each split and reverse merge, direct detailed balance follows by the factorial ratio, including equal-size splits.

Conditional on the partition, the distinguished list is a uniformly ordered permutation of its multiset of lengths. A split-position rate already agrees with the partition generator. At \(s\ge2\), the expected number of cyclic adjacencies between sizes \(i\ne j\) is \(2m_im_j/(s-1)\); for identical sizes \(i\) it is \(m_i(m_i-1)/(s-1)\). Multiplying by \((s-1)/n\) reproduces exactly the merge rates for unordered distinct clusters. Therefore for every real function \(f\) of the partition,
\[
\operatorname{Var}_{B_n}(f\circ F)=\operatorname{Var}_{M_n}f,\qquad
\mathcal E_{B_n}(f\circ F,f\circ F)=\mathcal E_{M_n}(f,f).
\tag{2}
\]
This is a stationary Dirichlet comparison, not an assertion that \(F(S_t)\) is strongly lumpable. Since \(F\) is invariant under rotations of the cycle, every such lifted function lies in the rotation-invariant subspace of \(B_n\). The lowest positive eigenvalue of \(-B_n\) on that subspace therefore bounds \(\lambda_n\) from below.

The count \(s\) itself is Markov for both chains, with birth rate \(\lambda(s)=\beta(n-s)\) and death rate \(\mu(s)=s(s-1)/n\). Its gap is an upper bound on the full partition gap because count test functions are allowed in (2).

## 3. Orthogonal harmonic decomposition of the cut chain

Identify the edges with \([n]\). On the real vector space of functions on \(k\)-subsets with counting inner product, define \(U_kf(T)=\sum_{S\subset T,\ |S|=k}f(S)\) for \(|T|=k+1\); let \(D_{k+1}=U_k^*\). A direct expansion of both sides yields
\[
D_{k+1}U_k-U_{k-1}D_k=(n-2k)I.
\tag{3}
\]
Indeed the terms replacing one element agree, while the diagonal terms are respectively \(n-k\) and \(k\).

For \(0\le j\le\lfloor n/2\rfloor\), call \(h\) on \(j\)-subsets harmonic when \(D_jh=0\) (all constants at \(j=0\)). Write \(U^rh=U_{j+r-1}\cdots U_jh\). Equation (3) gives by induction
\[
D_{j+r}U^rh=r(n-2j-r+1)U^{r-1}h.
\tag{4}
\]
Taking inner products shows nonzero lifts through \(r=n-2j\) for nonzero \(h\), and a zero lift at \(r=n-2j+1\); all further lifts vanish. Define
\[
F_h(S)=\sum_{A\subset S,\ |A|=j}h(A).
\]
At size \(s=j+r\) this is \(U^rh/r!\). A lift vanishes below \(j\) and above \(n-j\). Distinct harmonic degrees are orthogonal at each level: for \(j<k\), move all up operators on the degree-\(k\) lift to the other side, using (4); the remaining degree-\(k\) vector from degree \(j\) belongs to \(\operatorname{im}U_{k-1}\), perpendicular to \(\ker D_k\). Within a degree, orthogonal harmonic vectors have orthogonal lifts, again by (4).

For \(k<n/2\), (3) yields \(\|U_k f\|^2=\|D_kf\|^2+(n-2k)\|f\|^2\), hence injectivity. Thus for \(j\le n/2\) the harmonic dimension is \(\binom nj-\binom n{j-1}\), with \(\binom n{-1}=0\). At level \(s\) the dimensions through \(j=\min(s,n-s)\) telescope to \(\binom ns\); they fill the level. The same orthogonality holds under stationary weights, which are constant per level.

Fix a harmonic basis element \(h\). Its sector consists of all \(g(s)F_h(S)\) supported at \(j\le s\le n-j\), with the size-zero level omitted when \(j=0\). The generator preserves this sector. To see it, when \(j>0\), use harmonicity to sum all new \(j\)-sets formed by adding one outside element. For each \((j-1)\)-subset \(A\subset S\), the sum over outside elements equals minus the sum over the elements of \(S\setminus A\). Each \(j\)-subset of \(S\) is counted \(j\) times. Thus
\[
\sum_{i\notin S}F_h(S+i)=(n-s-j)F_h(S),
\qquad
\sum_{i\in S}F_h(S-i)=(s-j)F_h(S).
\tag{5}
\]
The identities also hold at \(j=0\) directly. Consequently, for \(j\ge1\) the scalar sector operator is
\[
\begin{split}
L_jg(s)={}&\beta(n-s-j)[g(s+1)-g(s)]\\
&+\frac{(s-1)(s-j)}n[g(s-1)-g(s)]\\
&-j\left(\beta+\frac{s-1}{n}\right)g(s),
\end{split}
\tag{6}
\]
on \(j\le s\le n-j\). The boundary birth or death coefficient vanishes; no value outside the interval is needed. For \(j=0\) the count operator has the same formula on \(1\le s\le n\) with no killing. The formulas on levels just outside the support follow as well: sums of lifted values are zero there by harmonicity or (4). All sectors are self-adjoint after inserting their inherited positive scalar level weights.

The degree-one sector is absent from rotation-invariant functions. Indeed, orthogonal projection onto the levelwise degree-one space commutes with every permutation of edges, by its invariant defining subspace. At each level \(1\le s\le n-1\) the degree-one lift is injective by (4). If its lift is invariant under one-step cycle rotation, the coefficient function on singleton sets is invariant under that transitive permutation. All coefficients are equal; their sum is zero by harmonicity, so they vanish. Thus the rotation-invariant subspace contains the count sector and possibly sectors of degrees at least two, but never degree one.

## 4. Uniform lower bound on the higher sectors

For a finite self-adjoint scalar tridiagonal operator \(L=Q-V\), with \(Q\) a birth-death generator and real killing \(V\), a positive function \(g\) with \((-Lg)(s)/g(s)\ge c\) everywhere implies every eigenvalue of \(-L\) is at least \(c\). One elementary proof chooses a real eigenvector \(u\) and a coordinate maximizing \(|u(s)|/g(s)\); replace \(u\) by its negative if necessary and use the nonpositive off-diagonal entries of \(-L\) to bound its eigenvalue there from below by \((-Lg)(s)/g(s)\). No probabilistic regularity is needed.

For \(2\le j\le n/2\), take
\[
g_j(s)=\left(\prod_{a=0}^{j-1}(s-a)\right)^{-1/2}.
\]
Its successive ratios are \(g_j(s+1)/g_j(s)=\sqrt{1-j/(s+1)}\) and, away from the left boundary, \(g_j(s-1)/g_j(s)=\sqrt{1+j/(s-j)}\). By \(\sqrt{1+u}\le1+u/2\),
\[
\begin{split}
\frac{-L_jg_j(s)}{g_j(s)}
&\ge j\left(\beta+\frac{s-1}{n}\right)
+\frac{\beta j(n-s-j)}{2(s+1)}
-\frac{j(s-1)}{2n}\\
&=\frac j2\left[\beta+\frac{\beta(n-j+1)}{s+1}+\frac{s-1}{n}\right]\\
&\ge \frac j2\left[\beta-\frac2n+
 2\sqrt{\frac{\beta(n-j+1)}n}\right].
\end{split}
\tag{7}
\]
At \(s=j\) the death term actually vanishes; subtracting its displayed upper bound is harmless. The final inequality is arithmetic–geometric mean using \(s-1=(s+1)-2\).

For \(j=2\), the last line equals \(\beta-2/n+2\sqrt{\beta(1-1/n)}\). Since \(\sqrt{\beta^2+4\beta}\le\beta+2\sqrt\beta\), this is at least \(\sqrt{\beta^2+4\beta}-O_B(1/n)\). For \(j\ge3\), \(n-j+1\ge n/2\), and the common bracket \(\beta-2/n+\sqrt{2\beta}\) is positive for sufficiently large \(n\sqrt\beta\). Multiplying it by \(j/2\ge3/2\) gives at least
\[
\frac32\beta+3\sqrt{\beta/2}-3/n
\ge\sqrt{\beta^2+4\beta}-3/n.
\tag{8}
\]
Thus all higher sectors simultaneously satisfy the claimed uniform lower bound.

## 5. Count-sector lower bound

Write \(L_0\) for the count generator on \(1,\ldots,n\). Define the discrete derivative \(Df(s)=f(s+1)-f(s)\), \(1\le s\le n-1\). Direct subtraction gives
\[
D L_0 f=(Q'-V)Df,
\quad
Q' h(s)=\beta(n-s-1)[h(s+1)-h(s)]
+\frac{s(s-1)}n[h(s-1)-h(s)],
\quad V(s)=\beta+\frac{2s}{n}.
\tag{9}
\]
Here the boundary rates vanish, and \(D\) is an isomorphism from functions modulo constants onto the derivative space. Thus all nonzero eigenvalues of \(-L_0\) are the eigenvalues of \(-Q'+V\). The latter is self-adjoint with respect to the reversible weights for \(Q'\) (exist by elementary positive detailed balance).

Let \(u>0\) be the root of \(u^2=\beta(1-u)\):
\[
u=\frac{\sqrt{\beta^2+4\beta}-\beta}{2}\in(0,1).
\]
Set \(x=s/n\), \(d=s+n(\beta+u)\), and \(g(s)=d^{-2}\). We have \(\beta+u=\{\beta+\sqrt{\beta^2+4\beta}\}/2\ge\sqrt\beta\). For sufficiently large \(n\sqrt\beta\), \(d\ge2\), and
\[
\frac{g(s+1)}{g(s)}=1-\frac2d+O(d^{-2}),\quad
\frac{g(s-1)}{g(s)}=1+\frac2d+O(d^{-2}).
\]
The implied constants are absolute, by Taylor's theorem on \(|1/d|\le1/2\). Uniformly over the derivative interval, the total rates divided by \(d^2\) are bounded by
\[
\frac{n(\beta+x^2)}{n^2(x+\beta+u)^2}\le C/n.
\]
The difference of birth and death rates equals
\[
\beta(n-s-1)-s(s-1)/n
=n(u-x)(\beta+u+x)+x-\beta.
\]
Since \(|x-\beta|/d\le1/n\), the positive-function ratio in (9) is therefore
\[
\frac{(-Q'+V)g(s)}{g(s)}
=\beta+2x+\frac2d\{n(u-x)(\beta+u+x)+x-\beta\}+O(1/n)
=\beta+2u+O(1/n).
\tag{10}
\]
At a boundary the omitted rate is zero and the same calculation applies. The positive-function argument gives the count gap lower bound \(\beta+2u-O(1/n)=\sqrt{\beta^2+4\beta}-O(1/n)\). Combining Sections 2–5, the full partition gap has this lower bound.

## 6. Sharp count-test upper bound

We prove the stationary count variance asymptotic uniformly in the stated regime. The count mass \(p_s\) is proportional to \(\binom ns w_s\), so for \(1\le s<n\)
\[
R_s=\frac{p_{s+1}}{p_s}=\frac{\beta n(n-s)}{s(s+1)}.
\tag{11}
\]
Let \(a=nu\), \(b=n(1-u)\), and \(\sigma^2=(2/a+1/b)^{-1}\). For \(\beta\le B\), \(b\ge c_B n\), while \(a\to\infty\) under our assumptions, and \(\sigma^2\asymp_B a\). The defining equation gives \(\beta nb=a^2\). At \(s=a+k\) (with \(s\) integer and \(k\) possibly noninteger),
\[
\log R_s=\log(1-k/b)-\log(1+k/a)-\log(1+(k+1)/a).
\]
For each fixed \(K\), uniformly on \(|k|\le K\sqrt a\), Taylor expansion gives
\[
\log R_s=-k/\sigma^2-1/a+O_B((k^2+1)/a^2).
\tag{12}
\]
Summation from \(s_0=\lfloor a\rfloor\) to \(s\), reversing the sum for \(s<s_0\), gives
\[
\frac{p_s}{p_{s_0}}=\exp\left[-\frac{(s-a)^2}{2\sigma^2}+o(1)\right]
\tag{13}
\]
uniformly on each fixed compact interval of \((s-a)/\sigma\). The constant shift from integer rounding, the linear term, and the Riemann-sum endpoint cost are all \(O_B(a^{-1/2})\) on such an interval, and the sum of quadratic Taylor errors is \(O_B(a^{-1/2})\) too.

For completeness, domination for the global Gaussian moments follows directly from (11). For \(k\ge0\), \(\log R_s\le-2\log(1+k/a)\); this is at most \(-c k/a\) for \(k\le a/2\), and a strictly negative constant thereafter. For \(k\le-2\), the numerator's log is nonnegative and both denominator logs are at most the corresponding increments, so \(\log R_s\ge 2(a-s-1)/a\). Summing these inequalities yields absolute constants in
\[
p_s/p_{s_0}\le C\exp[-c(s-a)^2/a]
\quad (|s-a|\le a/2)
\]
and outside the interval
\[
p_s/p_{s_0}\le C\exp[-c a-c(|s-a|-a/2)].
\tag{14}
\]
The bounded number of ratios near \(a\) is absorbed into \(C\). The estimate is used only where \(1\le s\le n\), so it applies even if the upper interval truncates at \(n\).

Equations (13) and (14), Riemann summation with mesh \(1/\sigma\), and the Gaussian tail domination prove
\[
\frac{s-a}{\sigma}\Longrightarrow N(0,1),\qquad
\mathbb E s=a+o(\sigma),\qquad \operatorname{Var}(s)\sim\sigma^2.
\tag{15}
\]
For the moment statement, divide numerator and denominator of the expected rescaled first or second power by \(p_{s_0}\sigma\); (14) bounds their tails uniformly by integrable Gaussian bounds plus a vanishing geometrically decaying tail. This also proves the normalization claimed implicitly by (13).

The reversible Dirichlet energy for the test \(f(s)=s\) is exactly \(\mathbb E\lambda(s)=\beta(n-\mathbb E s)\), pairing each upward and downward transition by detailed balance. By (15) and \(b\ge c_Bn\),
\[
\frac{\mathcal E(f,f)}{\operatorname{Var}(s)}
=(1+o(1))\frac{\beta b}{\sigma^2}
=(1+o(1))\left(\frac{2\beta b}{a}+\beta\right)
=(1+o(1))(\beta+2u).
\tag{16}
\]
The last equality uses \(\beta nb=a^2\). Because \(\beta+2u=\sqrt{\beta^2+4\beta}\ge2\sqrt\beta\) and \(n\sqrt\beta\to\infty\), the additive \(O_B(1/n)\) lower error is relatively negligible. Equations (2), (7)–(10), and (16) prove (1).

The finite-mass critical regime \(n\sqrt\beta=O(1)\), and exact equality of the count and full gaps at finite \(n\), are not asserted.

## 7. Prior scope and screening

Aldous's actual source is the above Section 1, Proposition 1 and Remarks p. 4. The exact order question in \(\beta\sim b/n\) is already answered by He, Theorem 1, as verified in actual v1 pp. 1–2. His Proposition 2 pp. 2–3 gives the exact cut stationary comparison and his proof uses discrepancy coupling rather than the harmonic sector decomposition. We credit both the order result and this comparison. The sharp asymptotic coefficient \(1/(2\sqrt b)\), general bounded \(\beta\) with \(n\sqrt\beta\to\infty\), and asymptotic count/full gap equality without postulating exact equality are the scoped contributions.

Independent statement-only native WRS/AIRR searches January 2, 2027, approximately 15:02 UTC, normalized title/abstract ranking over WRS 14,045 and AIRR 5,395 records, returned He WRS-P004178 as the exact-order nearest record; actual body checked at https://worldresearchstate.com/research/papers/WRS-P004178/v/1/text.txt . The other generic absorbed birth–death spectral and aggregation/fragmentation records did not state this coefficient. Direct current search plus separate recent Hexagon search recovered Aldous's notes and adjacent generic polymer dynamics, not this sharper asymptotic. Own canonical full repository tree and OpenAI catalogue scope checked by root and no duplicate located. This is a scoped prior assessment, not absolute priority certification.

## Independent mathematical receipts
Root, discovery and comb independently reconstructed the complete 16,802-byte mathematical version on January 2, 2027, with no mathematical gap reported. They checked stationary Dirichlet averaging, Boolean incidence operators and harmonic support boundaries, cyclic degree-one exclusion, the positive reciprocal tests for every sector, count drift cancellation and Gaussian variance normalization. Subsequent edits only expand the exact prior references and this receipt. No Lean formalization or independent journal peer review is asserted.
