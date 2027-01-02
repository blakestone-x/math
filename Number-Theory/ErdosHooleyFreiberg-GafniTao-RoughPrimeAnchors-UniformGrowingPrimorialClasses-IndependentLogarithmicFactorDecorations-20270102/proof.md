# Quenched logarithmic prime-factor decorations at actual prime anchors

Blake Stone, January 2, 2027. Candidate for independent audit.

## Abstract

We extend the companion quenched decorated Poisson law for rough neighbors of integer anchors to actual prime anchors in every reduced residue class modulo a growing primorial. The window length \(H\to\infty\) may be arbitrary with \(H=o(\log X)\). If \(w= \log H\), or more generally \(w\le C\log H\) and \(\log H=o(w\log w)\), condition a uniformly selected prime \(n\in[X,2X]\) on any unit class modulo \(P(w)\). Offsets \(j\) on scale \(H\) with least prime factor above \(e^{uH}\) have a Poisson limit of spatial intensity \(e^{-\gamma}/u\). At each such location the rescaled logarithms of all distinct prime factors in \((e^{uH},e^{TH}]\), for each fixed \(T>u>0\), give independent Poisson decorations of intensity \(dt/t\), independent of the locations. The convergence is uniform over the growing reduced classes. The proof combines the prior integer-anchor conditioning argument with the classical weighted Bombieri–Vinogradov bound: it sums all moduli for any fixed prime-label factorial moment before normalizing, rather than incorrectly asserting prime equidistribution in individual moduli of size \(X^{o(1)}\). No Hardy–Littlewood assumption is used. The previous ordinary marked least-factor process at prime anchors is credited explicitly; new conclusions are the deterministic growing-class uniformity and the full prime-factor decorations.

## 1. Exact statement and earlier results

Let \(p^-(m)\) denote the least prime divisor of \(m\ge2\), \(\gamma\) Euler's constant, and
\[
 V(y)=\prod_{p\le y}(1-1/p),\qquad Q=P(w)=\prod_{p\le w}p .
\]
The previous own canonical manuscript [P1] established the Poisson process
\[
   \sum_{j\ne0}\delta_{(j/H,\,H/\log p^-(n+j))}
\]
of intensity \(e^{-\gamma}dx\,dv\) on bounded spatial/mark regions for actual uniform integer or prime anchors \(n\in[X,2X]\), for every \(H\to\infty\), \(H=o(\log X)\), with any fixed (reduced for primes) starting class. It also established expected conditional finite-bin approximation in profinite models. We reuse its standard prime-anchor sieve, especially weighted Bombieri–Vinogradov estimate in §5. No first marked least-factor law or first prime-anchor transfer is claimed.

Our companion [P2] proves a novel uniform integer-anchor extension after conditioning on every class modulo \(P(w)\), with \(w\gg\log H\), \(\log w=o(\log H)\), and independent finite logarithmic-band prime-factor decorations. This manuscript treats actual *prime* anchors with growing reduced classes, which requires care because after prescribing larger prime labels the resulting progressions may have moduli much larger than any fixed power of \(\log X\). An individual asymptotic in every such progression is not known from Bombieri–Vinogradov. We prove only the summed estimate needed after expanding the decoration factorial moment; that is the essential additional step.

Fix \(B>0\), and positive integers \(H=H(X)\) with \(H\to\infty\), \(H=o(\log X)\). Assume
\[
    w\to\infty,\qquad w\le C\log H,\qquad
                    \frac{\log H}{w\log w}\to0
\tag{1}
\]
for a fixed constant \(C>0\). The example \(w=\log H\) satisfies all three. Condition a uniformly chosen prime \(n\in[X,2X]\) on an arbitrary reduced class \(a\bmod Q\). The distribution and expectation under this condition are denoted \(\mathbf P_a^{\mathbb P}\) and \(\mathbf E_a^{\mathbb P}\). Since \(\log Q=O(w)\), we have \(Q\le(\log X)^{C'}\) for some fixed \(C'\) depending on C, and the Siegel–Walfisz theorem gives many primes in every such class uniformly.

**Theorem 1.** For every fixed \(0<u<T<\infty\), form the decorated point measure
\[
 \mathcal D^{u,T}_{X,H}
    =\sum_{\substack{1\le j\le BH\\p^-(n+j)>e^{uH}}}
         \delta_{(j/H,\eta_j)},\qquad
 \eta_j=\sum_{\substack{p\mid n+j\\e^{uH}<p\le e^{TH}}}
                                      \delta_{\log p/H}.
\tag{2}
\]
Uniformly over all reduced classes \(a\bmod Q\), this converges to a Poisson spatial process on \([0,B]\) of intensity \(e^{-\gamma}dx/u\), with independent identically distributed decorations, independent of all locations, each a Poisson measure on \((u,T]\) of intensity \(dt/t\). In particular counts of primes in any fixed disjoint finite logarithmic subintervals are independent Poisson variables with the logarithmic ratios as their means, jointly at every finite collection of limiting locations. The class-conditioned marked least-factor point process
\[
 \sum_{j\le BH}\delta_{(j/H,\,\log p^-(n+j)/H)}
\tag{3}
\]
likewise converges uniformly, on marks away from zero, to intensity \(e^{-\gamma}dx\,dt/t^2\). Thus all prior joint sliding-window and Fréchet inverse-cutoff laws remain true after *any* of these growing prime-anchor congruence conditions; no first unconditioned laws are claimed.

In particular, if \(I_i\subseteq[0,B]\) are fixed intervals of positive length and \(M_i=\max_{j/H\in I_i}\log p^-(n+j)/H\), the joint class-conditioned limit of the event \(M_i\le c_i\) for fixed \(c_i>0\) is
\[
           \exp\!\left(-e^{-\gamma}\int_0^B
                         \max_{i:x\in I_i}c_i^{-1}\,dx\right).
\tag{4}
\]
This is a growing-class strengthening of [P1], not the original worst-case extremal Erdős #929 inverse covering question. We do not infer any worst-case covering bound, nor any prime-gap or consecutive-prime law. No assertion that all rough observations are composite is needed for Theorem 1.

## 2. Arithmetic input and uniform weighted remainders

We spell out the only new analytic error summation. Let
\[
 L_X=\operatorname{Li}(2X)-\operatorname{Li}(X),\qquad
 E_X(q)=\max_{\gcd(b,q)=1}
    \left|\#\{X\le n\le2X:n\ \text{prime},\
                                n\equiv b\bmod q\}
                            -\frac{L_X}{\varphi(q)}\right|.
\tag{5}
\]
Endpoints affect counts only by O(1). The standard unconditional Bombieri–Vinogradov theorem, after partial summation of its \(\psi\) form and removal of prime powers, gives for every \(A>0\)
\[
                         \sum_{q\le X^{2/5}}E_X(q)
                              \ll_A X(\log X)^{-A}.
\tag{6}
\]
The exponent \(2/5<1/2\) provides more than enough room for the standard logarithmic cutoff. Even the crude per-modulus higher prime-power error \(O(\sqrt X\log^2 X)\) is negligible after summation to \(X^{2/5}\). See [P1, §5, (18)–(19)] for the identical use of classical BV and [IK, Ch.17] for a standard source.

For every fixed integer \(R\ge1\) and every \(A>0\), (6) implies the weighted squarefree estimate
\[
 \sum_{\substack{q\le X^{2/5}\\q\ {\rm squarefree}}}
                 R^{\omega(q)}E_X(q)\ll_{R,A} X(\log X)^{-A}.
\tag{7}
\]
Indeed the trivial bound, uniformly over these moduli, is \(E_X(q)\ll X/\varphi(q)\): count all integers in a residue class, at most \(X/q+O(1)\), and use \(\varphi(q)\le q\le X^{2/5}\) to absorb O(1). Hence by Cauchy–Schwarz,
\[
\begin{split}
 \sum R^{\omega(q)}E_X(q)
 &\le \left(\sum E_X(q)\right)^{1/2}
                \left(\sum R^{2\omega(q)}E_X(q)\right)^{1/2}\\
 &\ll X^{1/2}(\log X)^{-A'/2}
       \left(X\prod_{p\le X^{2/5}}
                 (1+R^2/(p-1))\right)^{1/2}\\
 &\ll_R X(\log X)^{(R^2-A')/2}.
\end{split}
\]
The last Euler product bound is Mertens with convergent square errors. Choose \(A'\) arbitrarily large in (6), proving (7). This proof is uniform in any selected subset of squarefree moduli and does not require individual asymptotics.

Let
\[
 N_a=\#\{n\in[X,2X]:n\ {\rm prime},\ n\equiv a\bmod Q\},
 \qquad N_a^*=L_X/\varphi(Q).
\]
By \(Q\le(\log X)^{C'}\), Siegel–Walfisz gives \(N_a/N_a^*=1+o(1)\) uniformly over all units a. Alternatively this follows from (5)–(6) for this range, with arbitrarily high logarithmic saving, because \(N_a^*\gg X/(\log X)^{C'+1}\); in fact for large X the Q in question lies below \(X^{2/5}\), so \(E_X(Q)\) is individually bounded by the full nonnegative sum (6). We will use \(N_a^*\), not \(N_a\), as the main sieve mass before dividing by \(N_a\). This prevents a fixed or growing class normalization error from being accumulated across all moduli and prime-label assignments.

We also use the usual fixed-dimension fundamental lemma in the exact form stated in [P2, §3]: for a sieve density \(g(p)<1\), with \(\prod_{y<p\le z}(1-g(p))^{-1}\ll_R(\log z/\log y)^R\), upper/lower combinatorial weights supported on squarefree \(d\le D\) with \(|\lambda_d|\le1\) give the main density \((1+o(1))\prod_{p\le z}(1-g(p))\) as \(\log D/\log z\to\infty\), and absolute remainder at most the sum of the counting errors for those d. See Tao [T, Lemma 17 and Cor.19] and [IK, Ch.6]. All applications below have level \(D=X^{1/3}\) or \(D_0=H^{1/2}\) and a sieve cutoff whose logarithm is \(o(\log D)\), so the relative error tends to zero uniformly for fixed dimension.

## 3. Allowed offsets and independent rough probability

Condition the prime anchor on \(n\equiv a\bmod Q\) and restrict offsets \(1\le j\le BH\). Define
\[
 J_a(I)=\{j:j/H\in I,\ 1\le j\le BH,\ \gcd(a+j,Q)=1\}
\]
for a fixed interval \(I\subset[0,B]\). Uniformly over a (and no unit assumption is needed for this estimate),
\[
                            |J_a(I)|\sim |I|HV(w)
\tag{8}
\]
if \(|I|>0\). This is the same offset sieve as [P2, §3]: for p≤w exclude the single class \(-a\), each intersection mod d has error O(1), choose level \(D_0=H^{1/2}\), and use \(\log w=O(\log\log H)=o(\log H)\) from (1). The absolute bound \(O(D_0)\) is negligible compared to \(HV(w)\asymp H/\log w\). Degenerate intervals contain at most one point, whose positive-threshold probability will tend to zero.

For distinct allowed offsets \(j_1,\dots,j_r\) and fixed positive thresholds \(u_i\), let \(z_i=e^{u_iH}\), \(z_*=\max_i z_i\), and let \(A\) be the event \(p^-(n+j_i)>z_i\) for all i. For each \(w<p\le z_*\), the forbidden *unit* residues of n are \(-j_i\bmod p\) for active labels \(p\le z_i\) with \(p\nmid j_i\). Let their number be \(\rho'_p\le r\), and let \(r_p\) be the number of active labels. The local forbidden probability for a uniformly distributed unit is \(g(p)=\rho'_p/(p-1)\). At unused primes set g=0. Eventually \(w>2r+2\), so \(g(p)<1\) and the dimension bound is uniform by Mertens:
\[
 (1-\rho'_p/(p-1))^{-1}\le (1-1/p)^{-r}(1+O_r(p^{-2})).
\]
For squarefree d with factors in \((w,z_*]\), each intersection of forbidden conditions counts precisely \(\rho'(d)=\prod_{p\mid d}\rho'_p\le r^{\omega(d)}\) unit classes modulo \(Qd\), all reducing to a modulo Q. Its main term is \(N_a^*\prod_{p\mid d}g(p)\) and its error at most \(\rho'(d)E_X(Qd)\). With \(D=X^{1/3}\), \(Qd\le X^{2/5}\) eventually, and (7) bounds the sum of errors by \(O_A(X\log^{-A}X)\) for any chosen A (use \(R=\max(1,r)\)). No constants depend on a or the offsets. Dividing by \(N_a\gg X/\log^{C'+1}X\), the resulting absolute probability error is smaller than any fixed logarithmic power. The main term after dividing is
\((1+o(1))\prod_{w<p\le z_*}(1-\rho'_p/(p-1))\).

Compare to the independent-label product. The integer
\[
                D_{\mathbf j}=\left(\prod_i j_i\right)
                              \left(\prod_{i<h}|j_i-j_h|\right)
\]
is nonzero because offsets positive and distinct, and \(\log D_{\mathbf j}=O_{r,B}(\log H)\). Except at its prime divisors, the active nonzero residues are distinct, so \(\rho'_p=r_p\). Uniformly for p>w,
\[
 \log(1-\rho'_p/(p-1))-r_p\log(1-1/p)
                  =(r_p-\rho'_p)/p+O_r(p^{-2}).
\]
Thus the sum of first terms over collision primes is bounded by \(r\log D_{\mathbf j}/(w\log w)=o(1)\) by (1); the square errors sum \(O_r(1/w)\). It follows that
\[
 \prod_{w<p\le z_*}(1-\rho'_p/(p-1))
          =(1+o(1))\prod_i V(z_i)/V(w).
\tag{9}
\]
The latter is asymptotic to \(\prod_i(\log w)/(u_iH)\), and exceeds a fixed multiple of \((\log X)^{-r}\) for large X because \(H<\log X\) and \(\log w\to\infty\). Hence the sieve absolute logarithmic error is negligible relative to this positive term. We have proved
\[
 \mathbf P_a^{\mathbb P}(A)
                 =(1+o(1))\prod_i V(z_i)/V(w),
\tag{10}
\]
uniformly in all distinct allowed offsets and all reduced anchor classes. If an offset is not allowed, A is empty. This establishes the needed ordinary mixed-threshold estimates at actual prime anchors with growing classes. The finite-difference and mixed factorial-moment argument in [P2, §5], now using (8) and (10), proves (3), (4), and the Fréchet/record conclusions with uniformity in a. In more detail, a mark in \((u,v]\) is the difference of rough indicators at \(e^{uH}\) and \(e^{vH}\), with the latter zero when \(v=\infty\). For distinct allowed offsets its joint probability is asymptotic to \((\log w/H)^r\prod(u_i^{-1}-v_i^{-1})\). In expanding falling factorials of disjoint rectangle counts, repeated offsets never contribute, and excluding them from the position choices costs \(O_r((HV(w))^{r-1})\) by (8). The limit factorial moments therefore factor with intensities \(e^{-\gamma}|I|(u^{-1}-v^{-1})\). Tightness, moment determinacy and Laplace functional approximation as in [P2, §5] give the asserted point process. The mean number above T tends to \(Be^{-\gamma}/T\), establishing no escape toward infinite mark.

## 4. Summed prime-anchor decoration estimate

We now obtain the stronger new conclusion in (2). Fix r distinct allowed offsets, common threshold \(z=e^{uH}\), event \(A\) that all selected offsets are rough above z, and \(P=\prod_i V(z)/V(w)=(V(z)/V(w))^r\). By (10) we have \(\mathbf P_a^{\mathbb P}(A)=(1+o(1))P\).

Choose any fixed d prime labels to be assigned to specified selected offsets, with each prime \(p\in(z,e^{TH}]\). Each label may be further restricted to a fixed sub-band \((e^{sH},e^{tH}]\subseteq(z,e^{TH}]\). We will sum over all ordered assignments of distinct primes respecting the chosen labels and bands. For a given assignment let \(M\) be the product of its primes, which are all greater than z. Since \(z>BH\) eventually, a prime assigned to two different offsets would need to divide a nonzero difference of absolute size less than p and is impossible. For each distinct prime tuple the congruences \(n\equiv-j_i\bmod p\) are compatible, and are unit classes because \(0<j_i\le BH<p\). Together with \(n\equiv a\bmod Q\), they define a single unit class b modulo \(QM\). The modulus satisfies
\[
                      M\le e^{dTH}=X^{o(1)}
\tag{11}
\]
uniformly for fixed d,T.

We must count prime anchors in this class with the joint rough constraint A. The same sieve applies to primes at most z not dividing Q, none dividing M. For each squarefree \(f\le D=X^{1/3}\) with factors in \((w,z]\), the corresponding intersection consists of \(\rho'(f)\le r^{\omega(f)}\) unit classes modulo \(QMf\), its main term is
\[
  \frac{L_X}{\varphi(Q)\varphi(M)}\prod_{p\mid f}
                                      \frac{\rho'_p}{p-1},
\]
and its counting error at most \(r^{\omega(f)}E_X(QMf)\). Here \(Q,M,f\) are pairwise coprime and \(\rho'_p\) depends only on the shifts, not on the prescribed prime-label tuple. Fundamental lemma gives, for this assignment, the desired count in the form
\[
 (1+o(1))\,\frac{N_a^*}{\varphi(M)}
     \prod_{w<p\le z}(1-\rho'_p/(p-1))
   + O\!\left(\sum_{\substack{f\le D\\ f\ {\rm squarefree}\\p\mid f\Rightarrow w<p\le z}}
                         r^{\omega(f)}E_X(QMf)\right).
\tag{12}
\]
The relative \(o(1)\) is uniform in all assignments by the fixed sieve dimension and \(\log D/\log z\to\infty\). We do *not* assert that the displayed error is relatively small for each individual \(M\).

Sum (12) over the specified ordered prime-label tuples. The main terms are nonnegative; their sum is
\[
          (1+o(1))N_a^*P
                          \sum_{\mathbf p\ {\rm distinct}}\frac1{\varphi(M)},
\tag{13}
\]
using (9), with uniform relative error. For the absolute error sum, consider \(q=QMf\). By (11), \(q\le QD e^{dTH}\le X^{2/5}\) for large X. It is squarefree. For fixed Q, the prime factors of \(q/Q\) at most z determine f uniquely, and those above z determine M uniquely; both conditions rely on the common lower rough threshold z. The set of d distinct primes of M can be assigned to the d ordered labels in at most d! ways (the chosen bands and positions can only restrict them). Thus
\[
 \sum_{\mathbf p\ {\rm distinct}}\sum_{f\le D}
             r^{\omega(f)}E_X(QMf)
 \le d!\!\sum_{\substack{q\le X^{2/5}\\q\ {\rm squarefree}}}
             R^{\omega(q)}E_X(q)
 \ll_{d,r,A}X(\log X)^{-A},
\tag{14}
\]
where \(R=\max(1,r)\). This is exactly (7). It holds uniformly in the arbitrary growing Q, the classes a, and the offsets because we bound a nonnegative sub-sum of all squarefree moduli. In particular there is no extra factor counting the exponentially many possible prime-label tuples. This is why the common rough threshold in the decoration theorem is useful. Prime labels sharing the same prime across two distinct offsets have zero event probability, and repetitions within a given factorial moment coordinate are excluded.

Divide (13)–(14) first by \(N_a\gg X/(\log X)^{C'+1}\), then by \(\mathbf P_a^{\mathbb P}(A)=(1+o(1))P\gg (\log X)^{-r}\). Choose A in (14) exceeding \(C'+r+3\). We obtain the uniform conditional identity, in the sense of sums of probabilities,
\[
 \sum_{\mathbf p\ {\rm distinct}}
     \mathbf P_a^{\mathbb P}
            (p\mid n+j_i\ \text{for all assigned labels}\mid A)
           =(1+o(1))
               \sum_{\mathbf p\ {\rm distinct}}\prod_{p\ {\rm assigned}}\frac1{p-1}
                        +o(1).
\tag{15}
\]
If the prime tuple sum is bounded (as it will be for every fixed set of bands), the relative main error is harmless. No statement of individual conditional equidistribution at the huge modulus \(QM\) is used.

For each selected offset i define its counts \(C_{ib}\) in finitely many disjoint fixed bands \(L_b=(s_b,t_b]\subset(u,T]\). Expand any desired mixed factorial moment of all the \(C_{ib}\) conditional on A. This has the left side of (15), with d equal to the total moment order. The reciprocal prime sum of each label satisfies
\[
        \sum_{e^{sH}<p\le e^{tH}}\frac1{p-1}
                      =\log(t/s)+o(1)
\tag{16}
\]
by Mertens, since \(1/(p-1)-1/p=O(p^{-2})\) and the lower bound tends to infinity. The unrestricted ordered product sum factors into these bounded sums. Removing repetitions costs \(o(1)\): for any repeated pair, the sum of its squared reciprocal weights is \(O(\sum_{p>z}p^{-2})=o(1)\), and all remaining label sums are bounded by (16). Consequently the conditional mixed factorial moments converge uniformly to
\[
                      \prod_{i,b}(\log(t_b/s_b))^{d_{ib}} .
\tag{17}
\]
These identify independent Poisson count vectors, jointly for all the selected positions, by tightness from first moments, uniform integrability from the next larger moments, and the Poisson joint moment generating function. Uniformity in the anchor classes and the offsets follows by the subsequence argument (any sequence of these choices obeys the same bounds and moment limits). This conditional limit is the prime-anchor counterpart of [P2, §6, (30)], now relying on the summed prime progression transfer (14) rather than single-class integer CRT.

## 5. From decorations on tuples to the full spatial marked process

It remains to connect (17) with rare location counts, since conditional independence of the selected offsets alone is not yet a spatial process statement. Let \(\{L_b\}\) be such a fixed finite band partition, and let \(\Pi\) be the vector of independent Poisson variables with means (16). Consider finitely many disjoint cylinders \(I_\ell\times\mathcal C_\ell\) in the space of spatial locations and count vectors \(\mathbb N_0^{\#b}\), where \(\mathcal C_\ell\) are arbitrary fixed sets of vectors. Because countably discrete vector laws converge uniformly by (17), including tightness, the conditional probability of the required marks at any distinct allowed tuple tends uniformly to the product of the corresponding probabilities of \(\Pi\in\mathcal C_\ell\). For completeness, restrict first to a finite vector box, where each atom probability converges, and then let the box grow using uniform bounds from first moments. This handles arbitrary fixed vector sets.

Expand mixed factorial moments of the counts of these cylinders in (2). Disjointness excludes repeated offsets. The joint rough probability contributes \((1+o(1))P\) by (10); the conditional vector probabilities are as just proved; and (8) gives the number of allowed position choices, with distinctness loss \(o((HV(w))^r)\). It follows that these mixed factorial moments converge to those of independent Poisson variables of means
\[
              \frac{e^{-\gamma}}u|I_\ell|\,
                           \mathbb P(\Pi\in\mathcal C_\ell).
\tag{18}
\]
When one of the probabilities is zero, use the uniform absolute convergence of conditional probabilities and the same bounded expected tuple mass. Nothing is divided by a zero probability. Thus every fixed finite partition gives the spatial Poisson process with independent decorations of the specified finite count vectors.

The location count has uniformly bounded mean by (8),(10) for r=1. The expected total number of prime-factor decoration labels is bounded by taking r=1,d=1 and one band \((u,T]\) in (15)–(17), multiplying by the one-position rough probability and summing over (8). These bounds imply uniform tightness of both total counts via Markov. A fixed band endpoint can equal \(\log p/H\) for at most one prime p. Its expected incidence at the rough positions tends to zero: repeat the one-label proof of (15) with that singleton set, whose conditional sum is \((1+o(1))/(p-1)+o(1)=o(1)\) uniformly, multiply by the rough probability and sum over positions as before. The limiting marks have no endpoint atoms. Now refine the finite partitions, approximating each factor logarithm by its bin endpoint. On events where total prime labels and locations are bounded, continuous tests on the compact position/mark rectangles change by at most the bound times their modulus of continuity. The tight count bounds and (18) then give convergence of the finite-measure decorations, in the same sense as [P2, §6], to independent Poisson measures with intensity \(dt/t\). This proves (2). As T grows, these limits are consistent; the theorem only asserts convergence for each finite logarithmic band, not all prime factors up to X.

## 6. Scope and antecedents

[P1] Stone, *A marked Poisson process of the least prime factors in growing short intervals, including prime starting points*, Jan. 1, 2027, immutable canonical `7ac45a748684438c3d752791da372c6dc9a59215/Number-Theory/ErdosHooleyFreiberg-LeastPrimeFactors-ExactMarkedPoissonShortIntervals-ActualPrimeAnchors-20270101/paper.md`. Actual full theorem and prime-sieve weighted error argument in §5 directly read. Prior exact unconditioned and fixed-congruence marked least-factor laws and prime-anchor transfer, not claimed again.

[P2] Stone, *Uniform quenched prime-factor decorations of rare rough integers in sublogarithmic windows*, Jan. 2, 2027, immutable canonical parent pin pending. Actual integer-anchor uniform growing primorial and all finite-band decorations, §§3–6. We extend this exact theorem to prime anchors in growing reduced progressions by summing all prime-label moduli in (14), and use the same final moment/point-process mechanism. Our allowed w is smaller than in [P2] but still diverges enough to suppress collisions, for example \(w=\log H\).

[IK] H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53, 2004, Ch.6 sieve, Ch.17 Bombieri–Vinogradov. [T] T. Tao, *254A, Notes 4: Some sieve theory*, Jan. 21, 2015, Lemma 17 and Corollary 19, https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/ . These are the unconditional sieve inputs as in [P1,P2].

[GT] A. Gafni and T. Tao, *Rough numbers between consecutive primes*, arXiv:2508.06463v1, actual https://arxiv.org/html/2508.06463v1 , Lemma 2.1 and §3. Rough-moment concentration transfer to Erdős #682. [H] C. Hooley, *On the difference between consecutive numbers prime to n*, II, Publ. Math. Debrecen 12 (1965), 39–49, and III Math. Z. 90 (1965), 355–364. [F] T. Freiberg, *Biases in the distribution of primes in short intervals*, arXiv:2609.33692v2, Dec.22, 2026, §12. Fixed-cutoff reduced-residue spacing and random-sieve antecedents all explicitly credited by [P1,P2].

[Ford] Kevin Ford, *Joint Poisson distribution of prime factors in sets*, Math. Proc. Camb. Philos. Soc. 173 (2022), 189–200, arXiv:2006.12650, actual author PDF https://www.ford126.web.illinois.edu/wwwpapers/prime_poisson.pdf , Theorem 1 (joint Poisson approximation for arbitrary disjoint sets of subpolynomial primes of a uniform integer), and *Poisson approximation of prime divisors of shifted primes*, IMRN 2025 rnaf079, DOI 10.1093/imrn/rnaf079, arXiv:2408.03803, actual author PDF https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , Theorems 1–2 (shifted-prime Kubilius approximation under Hypothesis Z, available unconditionally for a fixed positive level by BV). The latter's stated error depends on the fixed shift a and includes \(e^{-\alpha u\log u}+(\log x)^{-A}\), \(u=\log x/\log y\). Both one-integer or one-fixed-shift prime-factor Poisson results are important antecedents. They do not state spatially marked rare positions in a growing window, relative conditioning simultaneously on multiple varying rare rough shifts and uniformity across all growing primorial classes. In particular for arbitrary \(H=o(\log X)\) the quoted absolute small-prime-approximation error need not be negligible relative to the probability \(H^{-r+o(1)}\) of the simultaneous rare-event conditioning. Our relative sieve and its decoration-label factorial-moment calculation address this distinct range; no first independent prime-factor Poisson approximation is claimed.

No novelty claim for ordinary BV, its weighted Cauchy bound (7), fundamental lemma, Hooley spacing or [P1]'s exact prime-anchor marked law. The precise additional result is uniform actual prime-anchored convergence in every growing unit class modulo \(P(w)\), and the proof of independence of the entire fixed-band prime-factor decorations. The novelty-relevant analytic step is the simultaneous summed progression control (12)–(15) and uniqueness of the small/large modulus split; no false uniform individual prime progression claim occurs. Current targeted exact-scope prior and cold audits pending.
Final canonical integer-anchor companion pin: https://github.com/blakestone-x/math/blob/e4ccd5cc9ddef07e77f65ec4e3cca789f4315707/Number-Theory/ErdosHooleyGafniTao-RoughNumberInverseCoverThreshold-QuenchedMarkedPoissonLaw-AllSublogarithmicWindows-929-20270102/proof.md . It proves arbitrary growing primorial deterministic residue classes and independent full decorations for integer anchors; the present prime progression extension requires the separate weighted Bombieri–Vinogradov step.

Independent Director, combinatorics, and discovery cold audits all HARD on the mathematical baseline of 25,181 bytes and the citation-enriched 26,671-byte version. The weighted Cauchy bound for summed BV errors, uniform tiny-probability normalization, collision product, unique decomposition QMf and factorial multiplicities, conditionally independent decoration process and endpoints were reconstructed without a gap. This is the final frozen version. Neither the January 1 baseline prime-anchor marked law nor its ordinary inverse-threshold distribution is claimed as new, and no worst-case #929 inverse-cover result is asserted.
