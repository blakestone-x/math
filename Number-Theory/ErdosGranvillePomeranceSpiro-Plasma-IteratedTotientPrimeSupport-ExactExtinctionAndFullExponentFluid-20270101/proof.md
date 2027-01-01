# Exact macroscopic prime extinction and the full exponent trajectory under iterated Euler totients

## Abstract

For the Euler-totient iterates, a preceding theorem gave a deterministic limit for the logarithm of the remaining integer at time \(k=t\log n\), conditional on the quantitative weighted shifted-prime estimate (W) reported by Plasma AI. Here we prove the substantially finer prime-resolved result with the same precise conditional input. The normalized vector of total prime workloads converges in unweighted \(\ell^1\), not just after weighting by prime reciprocal size. Every positive macroscopic time is already uniformly bounded-smooth for almost all starting integers, and away from deterministic extinction times the actual prime support equals a fixed finite set in density. The individual extinction times converge uniformly over *all primes*, the integrated indicator path converges in \(\ell^1\), and the entire vector of normalized prime exponents converges, in logarithmically weighted \(\ell^1\), uniformly after every positive macroscopic time. The new ingredient is a uniform family version of the elementary prime-workload renewal argument, deducing vanishing tails by evaluating each harmonic sum at its own zero threshold. It also treats large-parent incoming loads using only the Brun–Titchmarsh inequality for the additional prime-adic valuation terms. This directly answers both alternatives of a specific 1980 bounded-prime question at time \(\varepsilon\log n\), proving the weaker and disproving the stronger in density under (W), and identifies the preceding unconditional power-shrinkage order as a disproof of Erdős's suggested zero average on his printed p. 5, Eq. (4). No assertion about the full question at time \(\log\log n\), a pointwise all-n prime support, or the independent verification of (W) is made.

## 1. Setting, exact hypothesis and statements

Write \(\varphi_0(n)=n,\ \varphi_{k+1}(n)=\varphi(\varphi_k(n))\), and \(\varphi(1)=1\). For n≥2 set
\[
 e_p(k)=v_p(\varphi_k(n)),\quad I_p(k)={\bf1}_{e_p(k)>0},
 \quad Q_p(k)=\sum_{0\le j<k}I_p(j),\quad W_p(n)=Q_p(\infty).
\]
Here and below p and q range over primes. Thus \(W_p\) counts the number of iterations (including the starting integer if applicable) at which p occurs. Let \(D_p(n)\) be zero if p never occurs, and otherwise \(1+\max\{k:I_p(k)=1\}\). The normalized \(D_p\) is its last-activity time.

Our only additional analytic input is the exact same (W) as in the pinned preceding theorem [C, §1], from Plasma AI [P, §3, prop:weighted and eq:weighted]. For clarity, set \(L=\log x,\ T=\log L,\ a=T^{-6},\ m=1/\lceil T^{20}\rceil\), and
\[
 J_j=(x^{a+jm},x^{a+(j+1)m}],\quad
 N_1=\lfloor(1-2a)/m\rfloor,\quad N_2=\lfloor(1-3a)/m\rfloor.
\]
Let \(\mathcal R_1\) be the primes in the first \(N_1\) slots, and \(\mathcal R_2\) be ordered distinct prime pairs from \(J_i\times J_j\) with \(i,j\ge0,\ i+j+2\le N_2\). Assume for d=1,2, every real weight \(w(\mathbf q)\) on \(\mathcal R_d\) with \(|w|\le1\), independent of the parent prime \(r\), satisfies
\[
 \frac1{\pi(2x)-\pi(x)}
 \sum_{x<r\le2x}\sum_{\substack{\mathbf q\in\mathcal R_d\\
             \prod_i q_i\mid r-1}}w(\mathbf q)
       =\sum_{\mathbf q\in\mathcal R_d}
                   \frac{w(\mathbf q)}{\prod_i q_i}+O(T^{-7}),       \tag{W}
\]
uniformly in those weights. This is a reported conditional input, as in [C]. In particular we do not infer it from merely unweighted fixed-slot Poisson–Dirichlet convergence. We use the already independently checked elementary renewal argument of [C] and make its required uniform extension explicit.

The preceding theorem [C] establishes the constants
\[
 \alpha_p=\lim_{x\to\infty}\frac1{\log x}
                         \sum_{q\le x}\frac{W_p(q)}q,\quad
 W_p(n)/\log n\to\alpha_p\text{ in density},\quad
 \alpha_p\le\alpha_2,\quad \sum_p\log\frac p{p-1}\,\alpha_p=1 .
 \tag{1}
\]
Here and throughout, convergence in natural density means convergence in probability for n chosen uniformly from the integers up to X as \(X\to\infty\). All logarithms are natural.

**Theorem 1 (full workloads and exact support law, conditional on (W)).** The coefficients in (1) are summable without the prime-reciprocal weight. More precisely,
\[
 \sum_{p>R}\alpha_p\ll(\log_2R)^{-5}\qquad(R\ \hbox{large}),           \tag{2}
\]
where \(\log_2R=\log\log R\). We have
\[
 \sum_p\left|\frac{W_p(n)}{\log n}-\alpha_p\right|\to0,\qquad
 \sup_p\left|\frac{D_p(n)}{\log n}-\alpha_p\right|\to0               \tag{3}
\]
in density. Moreover
\[
 \sup_{t\ge0}\sum_p\left|
 \frac{Q_p(\lfloor t\log n\rfloor)}{\log n}-\min(t,\alpha_p)
                    \right|\to0,\qquad
 \int_0^\infty\sum_p|I_p(\lfloor t\log n\rfloor)
                     -{\bf1}_{t<\alpha_p}|\,dt\to0                  \tag{4}
\]
in density.

For every fixed \(t_0>0\), there exists a deterministic finite bound \(R(t_0)\) with
\[
 {\mathbb P}_{n\le X}\{\exists t\ge t_0,\ \exists p>R(t_0):
                         p\mid\varphi_{\lfloor t\log n\rfloor}(n)\}
                       \longrightarrow0.                         \tag{5}
\]
At every fixed \(t>0\) not equal to any positive \(\alpha_p\), the actual prime support obeys
\[
  {\bf P}\bigl\{ \{p:p\mid\varphi_{\lfloor t\log n\rfloor}(n)\}
                            =\{p:\alpha_p>t\}\bigr\}\to1.            \tag{6}
\]
The set on the right is finite. More generally, for any \(t_0,\delta>0\), with probability tending to one the equality of the two sets holds *simultaneously* for every \(t\ge t_0\) with \(|t-\alpha_p|\ge\delta\) for every p. In particular no pointwise statement is made at extinction-time coincidences. We interpret the largest prime of 1 as 1 if restating (5)–(6) for largest factors.

**Theorem 2 (individual exponents and full late-time limit, conditional on (W)).** For every prime p, the absolutely convergent balance relation is
\[
       \alpha_p=\sum_{q>p}v_p(q-1)\alpha_q.                         \tag{7}
\]
Define
\[
 E_p(t)=\sum_{q>p}v_p(q-1)\min(t,\alpha_q)-\min(t,\alpha_p),
                        \quad t\ge0.                             \tag{8}
\]
This is a continuous nonnegative function, with \(E_p(t)=0\) for \(t\ge\alpha_p\); it is not assumed strictly positive for \(0<t<\alpha_p\). Then
\[
  \sup_{t\ge0}\left|
       \frac{e_p(\lfloor t\log n\rfloor)}{\log n}-E_p(t)
                 \right|\to0                                    \tag{9}
\]
in density for each fixed p. For every fixed \(t_0>0\) this upgrades to
\[
 \sup_{t\ge t_0}\sum_p(\log p)\left|
       \frac{e_p(\lfloor t\log n\rfloor)}{\log n}-E_p(t)
                                    \right|\to0                   \tag{10}
\]
in density. Thus this full weighted exponent convergence holds even simultaneously at extinction times, unlike the discontinuous indicator statement. At each \(t>0\),
\[
             \sum_p(\log p)E_p(t)=1-S(t),\qquad
       S(t)=\sum_p\log\frac p{p-1}\min(t,\alpha_p) .                \tag{11}
\]
In (10) the restriction \(t_0>0\) is essential: every \(E_p(0)=0\), whereas \(\sum_p\log p\,e_p(0)/\log n=1\) for every n.

## 2. The deterministic queue facts

The following exact facts were proved in [C, §§2–3], where they give the scalar macroscopic trajectory. The queue equation and workload recursion are
\[
 e_p(k+1)=e_p(k)-I_p(k)+\sum_{q>p}v_p(q-1)I_q(k),\quad
 W_p(n)=v_p(n)+\sum_{q>p}v_p(q-1)W_q(n).                          \tag{12}
\]
The sums are finite for each n. Each \(W_p\) is completely additive and on prime arguments \(q\),
\[
       W_p(q)={\bf1}_{p=q}+W_p(q-1).                              \tag{13}
\]
For odd q, \(v_2(q-1)\ge1\), and therefore
\[
 \sum_{p>2}W_p(n)\le W_2(n)\le\log n/\log2,\qquad
             \sum_p W_p(n)\le 2\log n/\log2.                      \tag{14}
\]
These bounds use positivity and the total logarithmic loss identity; one occurrence of an odd-prime service supplies at least one incoming 2 service.

Let H(n) be the maximum edge depth along prime chains descending from a prime divisor of n to a reachable prime, allowing multiplicities of initial prime divisors but not counting repeated visits as extra depth. The deterministic interval lemma of [C, Lemma 3] says that after the maximum graph depth of a reachable p, its occupied queue is either absent or is occupied at each integer time from that depth until final extinction, with no intermediate gaps. For convenience all these local depths are at most H(n). Consequently for every p, k, n,
\[
 0\le D_p(n)-W_p(n)\le H(n),\qquad
   I_p(k)={\bf1}_{k<D_p(n)}\quad\text{if } k\ge H(n),              \tag{15}
\]
and
\[
        0\le\min(k,W_p(n))-Q_p(k)\le H(n).                         \tag{16}
\]
To see the first assertion directly from the interval lemma, if \(D_p>H\), there is uninterrupted activity from its local depth to \(D_p-1\), and hence the at most H missing activity times precede that interval. If \(D_p\le H\), the upper bound is automatic. The second assertion uses exactly the no-gap interval after H. These statements also include unreachable primes, for which \(D_p=W_p=0\). For (16), if k≤D_p, at most H inactive times occur before k; if k>D_p there is no error. 

Unconditionally \(H(n)/\log n\to0\) in density, as shown in [C, Eq. (17)] using Ford–Konyagin–Luca's actual Theorem 4 [FKL], \(H(p)\le(\log p)^{0.9503}\) for almost all primes p. Their exceptional prime count and partial summation, combined with the elementary logarithmic height bound for small prime divisors, give the precise integer-density statement required here. The deterministic bounds (12)–(16) and the height convergence require no (W).

## 3. A uniform inhomogeneous renewal lemma

We state just the extension of the elementary renewal result of [C, Lemma 4] needed below; all uniformity is accounted for.

**Lemma.** Let \(F_R\) be a family of nonnegative completely additive real functions on positive integers, with
\[
  F_R(n)\le C_0\log n,\quad
  F_R(q)=F_R(q-1)+g_R(q)\quad(q\text{ prime}),                     \tag{17}
\]
where \(C_0\) is independent of R. Suppose, uniformly in R on every sufficiently large prime dyad, that
\[
         {\mathbb E}_x |g_R(q)|\ll1,\quad
                     {\mathbb E}_x |g_R(q)|^2\ll1 .              \tag{18}
\]
The constants in (18) may depend on fixed external parameters, but not on R. Conditional on (W), there exist \(\beta_R\in[0,C_0]\) with
\[
 B_R(x):=\sum_{q\le x}\frac{F_R(q)}q
       =\beta_R\log x+O\big(\log x/(\log_2x)^5\big),\qquad
 \frac1x\sum_{n\le x}(F_R(n)-\beta_R\log n)^2
          \ll\frac{(\log x)^2}{(\log_2x)^5},                     \tag{19}
\]
where both bounds are uniform in R. In particular, if \(F_R(q)=0\) for every prime \(q\le R\), then
\[
                     0\le\beta_R\ll(\log_2R)^{-5}.               \tag{20}
\]

Proof. In the proof of [C, Lemma 4] define \(a_q=F_R(q)\), \(B_R(x)=\sum a_q/q\), \(C_R(x)=\sum a_q^2/q\), and \(D_R(x)=\sum_{q\ne r,\ qr\le x} a_qa_r/(qr)\). The same expansion of \(F_R(q-1)\) and its square into prime occurrences, truncation to (W), and positive domination of each omitted term by \(C_0\log\)-weighted terms yields the prime dyad means
\[
 {\mathbb E}_x F_R(q-1)=B_R(x)+O(LT^{-6}),\qquad
 {\mathbb E}_x F_R(q-1)^2=C_R(x)+D_R(x)+O(L^2T^{-6}).             \tag{21}
\]
The constants depend only on \(C_0\) and the (W) error constants, not on the function or on R: the logarithmic omitted mass is a common quantity and the weights \(a_q/(C_0L)\) and their products are bounded by one on the retained slots. The harmonic omitted boundary strips are bounded in the same way. This is exactly the first part of the proof of Eq. (20) in [C], before its prime recurrence is used. If \(C_0=0\) the assertion is trivial. From (17)–(18), the first moment differs on replacing \(F_R(q-1)\) by \(F_R(q)\) by O(1); the second differs by
\[
 {\mathbb E}_x|2 F_R(q-1)g_R(q)+g_R(q)^2|\ll L+1 ,
\]
uniformly. These errors are absorbed in (21), so (21) holds with \(F_R(q)\) on the left. This is the only adjustment for the inhomogeneous recurrence.

For completeness, all remaining constants in the elementary argument of [C] can be fixed simultaneously across the family. The PNT dyad summation and partial summation estimates before its Eq. (21) use only \(a_q\le C_0\log q\), the above dyad errors, and the standard logarithmic harmonic prime estimates; the bounded variation of \(B_R,C_R,D_R\) on every dyad has the same constants. Writing \(h_j=\sum_{2^j<q\le2^{j+1}}1/q\) and \(P_K=\prod_{j_0\le j<K}(1+h_j)=\kappa K+O(1)\), with a fixed common \(j_0\), its discrete recurrence is \(B_R(2^{j+1})=(1+h_j)B_R(2^j)+e_j\), where \(|e_j|\ll(\log j)^{-6}+j^{-1}\) uniformly. The initial \(B_R(2^{j_0})\) is bounded by \(C_0\sum_{q\le2^{j_0}}\log q/q\). Dividing by \(P_{j+1}\) and summing gives a uniformly absolutely convergent correction series whose tail is \(O((\log K)^{-5})\). This proves the first assertion with a constant \(\beta_R\) and uniform error. Positivity and the initial upper bound give \(0\le\beta_R\le C_0\).

The convolution \(D_R(x)\) is the Stieltjes convolution of \(B_R\) with itself up to the uniformly bounded prime-square diagonal correction; hence the same integration by parts in [C] gives \(D_R(x)=\beta_R^2L^2/2+O(L^2T^{-5})\). Its subsequent second recurrence for \(C_R(2^j)\) has uniform coefficient \(h_j\), source \(D_R(2^j)h_j\) and error \(O(j/(\log j)^5)\). The bounds \(|\beta_R|\le C_0\) and uniform initial values show that dividing by the same \(P_{j+1}\), summing and using \(\sum jh_j=K+O(\log K)\) gives \(C_R(x)+D_R(x)=\beta_R^2L^2+O(L^2T^{-5})\), uniformly. Finally the integer floor and repeated-prime errors in the last paragraph of [C, Lemma 4] are bounded respectively with \(a_q\le C_0\log q\) and the same Chebyshev/Mertens estimates: the first integer moment equals \(B_R(x)+O(1)\), the second \(C_R(x)+D_R(x)+O(L)\). Expanding the centered square and changing \(\log x\) to \(\log n\) by \(\sum_{n\le x}(\log x-\log n)^2\ll x\) proves the second assertion of (19). This justifies the uniformity of every step, rather than assuming a separate uniform analytic theorem about F_R. If the stipulated vanishing holds, \(B_R(R)=0\); evaluate the first estimate (19) at \(x=R\) to obtain (20). \(\square\)

The conclusion we use for each fixed R is \(F_R(n)/\log n\to\beta_R\) in natural density. It follows from (19) by Chebyshev on \(n\ge\sqrt x\), with \(\log n\ge L/2\), and excluding the negligible smaller integers. Uniformity in R is needed to derive (20); we will not take a simultaneous limit over a growing R without justification.

## 4. No unweighted escape of workloads, extinction and exact support

For an integer \(R\ge2\) define
\[
 F_R(n)=\sum_{p>R}W_p(n).
\]
By (13)–(14), this is a nonnegative completely additive function, \(F_R(n)\le W_2(n)\le\log n/\log2\), and \(F_R(q)=F_R(q-1)+{\bf1}_{q>R}\) on primes. Its increments satisfy (18) with absolute constants, and \(F_R(q)=0\) for \(q\le R\). The latter follows either by the decreasing prime recursion or directly because no prime larger than q can ever enter an Euler-totient iterate of q. Apply the uniform lemma to get \(\beta_R\to0\) with the bound (20) and \(F_R(n)/\log n\to\beta_R\) in density.

For every finite \(R'<\infty\) larger than R, we have \(\sum_{R<p\le R'} W_p(n)\le F_R(n)\). Divide by \(\log n\) and take the finite-dimensional limit (1) and that of \(F_R\); we get \(\sum_{R<p\le R'}\alpha_p\le\beta_R\). Let \(R'\to\infty\), proving (2), and summability follows since every \(\alpha_p\) is finite. Splitting the sum in the first part of (3) at R, the finite part tends to zero in density, and its tail is bounded by \(F_R(n)/\log n+\sum_{p>R}\alpha_p\). Let R→∞ after the density limit for each fixed R. This proves the first part of (3), and in particular establishes equality \(\beta_R=\sum_{p>R}\alpha_p\) for every fixed R. The latter follows by applying the just-proved full \(\ell^1\) convergence to the tail functional, which is 1-Lipschitz. By (15), the supremum in (3) for extinction times is at most \(H(n)/\log n+\sum_p|W_p(n)/\log n-\alpha_p|\), proving it.

For cumulative activity, fix R. Using (16), the floor adjustment at most \(1/\log n\), and the fact that \(\min(t,\cdot)\) is 1-Lipschitz uniformly in t, the supremum of the contribution of the finitely many primes p≤R to the first sum in (4) tends to zero in density. For all t the tail is bounded by \(F_R(n)/\log n+\sum_{p>R}\alpha_p\). Let R→∞ as above. For indicator activity, the integral of \(|I_p(\lfloor t\log n\rfloor)-{\bf1}_{t<W_p(n)/\log n}|\) is at most \(2H(n)/\log n\): its two indicator functions have equal integrals \(W_p(n)/\log n\), and by (15) their discrepancy before the nominal length ends consists of at most H missing discrete activity times, with an equal excess afterward. The case \(W_p=0\) is immediate. The difference between the latter step function and \({\bf1}_{t<\alpha_p}\) has integral \(|W_p(n)/\log n-\alpha_p|\). Thus the finite part p≤R tends to zero. The integral of the entire tail discrepancy is at most \(\sum_{p>R}(W_p(n)/\log n+\alpha_p)\) by positivity and Tonelli. This proves the second part of (4).

To prove (5), fix \(t_0>0\), and choose R large enough that \(\sum_{p>R}\alpha_p<t_0/4\). By the full \(\ell^1\) workload convergence, with probability tending to one \(\sup_{p>R} W_p(n)/\log n<t_0/2\). Also \(H(n)/\log n<t_0/4\) with probability tending to one. On the intersection, (15) implies \(D_p(n)/\log n<3t_0/4\) for every p>R; once n is large enough to pay the floor error \(1/\log n\), no such prime can occur at any \(t\ge t_0\). The set of sufficiently small n has density zero. This proves the simultaneous statement.

Finally on any interval \(t\ge t_0\) the floor \(\lfloor t\log n\rfloor\) eventually exceeds H(n) with probability tending to one. Equation (15) reduces support membership to the last-activity threshold. The uniform extinction convergence in (3) and the floor error then imply the simultaneous exact support equality when every \(|t-\alpha_p|\ge\delta>0\): for large n each normalized \(D_p(n)\) differs from \(\alpha_p\) by less than \(\delta/3\), including primes outside every fixed range. For a fixed t>0 not equal to any \(\alpha_p\), the distance from t to the collection \(\{\alpha_p\}\) is strictly positive, because summability means only finitely many \(\alpha_p\ge t/2\). Use this distance with \(t_0=t\) to get (6). This completes Theorem 1.

## 5. Control of incoming high-parent workloads and prime exponents

Fix a particular prime p, and for \(R\ge p\) define the nonnegative additive function
\[
             F_{p,R}(n)=\sum_{q>R}v_p(q-1) W_q(n).
\]
By (12), \(0\le F_{p,R}(n)\le W_p(n)\le W_2(n)\le\log n/\log2\). Here \(W_p\le W_2\) follows from (14) for odd p and is trivial for p=2. On prime arguments r, equation (13) gives
\[
     F_{p,R}(r)=F_{p,R}(r-1)+{\bf1}_{r>R}v_p(r-1).
\]
It vanishes for primes r≤R. We verify (18) for the last increment uniformly in R, with constants allowed to depend on the fixed p.

Let \(r\) be uniform in the prime dyad \((x,2x]\). For a positive integer j with \(p^j\le\sqrt x\), the Brun–Titchmarsh inequality for the residue class 1 modulo \(p^j\) and PNT denominator give
\[
 {\bf P}_x\{v_p(r-1)\ge j\}\ll_p p^{-j}.
\]
For \(\sqrt x<p^j\le2x\), counting all integers in the progression gives the upper bound \(O(L(p^{-j}+x^{-1}))\) after normalization by the prime count. For larger j the event is empty. The first and second moments of a nonnegative integer-valued variable v are respectively the sums of its tail probabilities and of \((2j-1)\) times those probabilities. Here the first range produces convergent geometric sums, and the second range contributes \(O_p(L^3/\sqrt x)\) even under the crude estimate that the number and maximum size of j are \(O_p(L)\). Thus \({\mathbb E}_x v_p(r-1)\ll_p1\) and \({\mathbb E}_x v_p(r-1)^2\ll_p1\); truncating to \(r>R\) only reduces these bounds. This proves (18).

By the lemma there are constants \(\beta_{p,R}\) with
\[
       F_{p,R}(n)/\log n\to\beta_{p,R}\text{ in density},\qquad
                 0\le\beta_{p,R}\ll_p(\log_2R)^{-5}.              \tag{22}
\]
For fixed finite R'>R, take the finite-dimensional limits in \(\sum_{R<q\le R'}v_p(q-1) W_q(n)\le F_{p,R}(n)\). Then let \(R'\to\infty\): this proves
\[
             \sum_{q>R}v_p(q-1)\alpha_q\le\beta_{p,R}.             \tag{23}
\]
In particular the tails tend to zero, and the full parent series is absolutely convergent. On dividing the workload balance (12) by \(\log n\), its initial term \(v_p(n)/\log n\to0\) in density, because the bounded-X first moment of \(v_p(n)\) is at most \(\sum_{j\ge1}p^{-j}=1/(p-1)\) and the integers \(n<\sqrt X\) can be omitted. Split off parents >R and let n→∞ in density first, obtaining
\[
          \alpha_p=\sum_{p<q\le R}v_p(q-1)\alpha_q+\beta_{p,R}.
\]
Let R→∞ using (22), which proves the balance (7) (and also shows that equality holds in (23)). This proof does not infer convergence from merely pointwise parent limits; the high-parent incoming load was controlled first.

Next summing the first identity of (12) up to time k gives the exact representation
\[
 e_p(k)=v_p(n)-Q_p(k)+\sum_{q>p}v_p(q-1)Q_q(k).                  \tag{24}
\]
The initial term is negligible after dividing by \(\log n\), uniformly in k. For finitely many parents \(p<q\le R\), (4) or its fixed-coordinate version gives uniform over t≥0 convergence of \(Q_q(\lfloor t\log n\rfloor)/\log n\) to \(\min(t,\alpha_q)\). The tail in the actual sum is bounded by \(F_{p,R}(n)/\log n\), and that in the proposed limit by (23). Taking the density limit for fixed R, then letting R→∞, proves (9) exactly with (8). The parent series in (8) is uniformly convergent by (23), which proves continuity; nonnegativity follows from (9) and \(e_p\ge0\). More explicitly the balance permits the expression
\[
           E_p(t)=(\alpha_p-t)_+
                      -\sum_{q>p}v_p(q-1)(\alpha_q-t)_+.         \tag{25}
\]
If \(q>p\) and \(p\mid q-1\), (7) implies \(\alpha_q\le\alpha_p\), so at \(t\ge\alpha_p\) every term in (25) vanishes. No positivity assertion is needed for \(t<\alpha_p\), since an occupied queue can have an exponent of sublinear size at a macroscopic time.

For fixed \(t_0>0\), choose R as in (5), enlarged if needed so that every \(\alpha_p<t_0\) for p>R. With probability tending to one no actual prime >R occurs at any \(t\ge t_0\); by the preceding vanishing property the proposed exponents for those primes also vanish at all those t. On this single high-probability event the supremum in (10) is the supremum of a finite weighted sum, and it tends to zero in density by (9) for those finitely many primes. This proves (10). Finally the identity \(\log\varphi_k(n)=\sum_p(\log p)e_p(k)\), the scalar trajectory theorem of [C], and (10) imply (11) for every fixed \(t>0\) by convergence in density to deterministic constants. This completes Theorem 2.


## 6. Two explicit 1980 questions: positive cutoff law and a negative mean-shrinkage assertion

The original author scan [E] contains two directly relevant, precisely stated questions that deserve separate identification. We verified the actual printed pages 5 and 6 visually, not merely an OCR summary.

On printed p. 6, Erdős defines \(k(p,n)\) as the smallest integer k for which all prime factors of \(\varphi_k(n)\) are at most p, and proposes, as the less ambitious possibility, that for every \(\varepsilon>0\) there is p such that the density of the integers n satisfying
\[
          P^+(\varphi_{\lfloor\varepsilon\log n\rfloor}(n))>p
\]
is less than \(\varepsilon\). This statement concerns the fixed positive multiple of \(\log n\), not the separate earlier-scale speculation on that page.

**Corollary 3 (Erdős's printed p. 6 question, conditional on (W)).** For every \(\varepsilon>0\), there is a finite deterministic p such that the displayed exceptional set has density **zero**. Indeed take \(t_0=\varepsilon\) in (5). The same p works simultaneously at every later iterate, in the precise sense of (5). For every fixed prime cutoff p, we also have the exact first-passage law
\[
                 \frac{k(p,n)}{\log n}
                           \longrightarrow\sup_{q>p}\alpha_q
                         \quad\text{in density}.                \tag{26}
\]
To see this, \(P^+(\varphi_k(n))\) is nonincreasing in k: every prime in \(\varphi(m)\) divides either m or some predecessor \(r-1\) of a prime r dividing m. Thus once all primes greater than p have disappeared, they never recur. By the definition of \(D_q(n)\), this proves the deterministic identity
\(k(p,n)=\sup_{q>p}D_q(n)\), with value zero if no such prime ever occurs. Uniform extinction convergence (3) implies (26) by the 1-Lipschitz property of the supremum. The right-hand side tends to zero as p→∞ by (2), but is **strictly positive for every fixed finite p**. Indeed \(\alpha_2\ge1/\log3>0\) by [C]. If a prime r has \(\alpha_r>0\), its exact balance (7), a convergent series of nonnegative terms, guarantees some larger prime q with \(v_r(q-1)\alpha_q>0\), hence \(\alpha_q>0\). Iterating proves the existence of unbounded primes with positive coefficients. Thus \(\sup_{q>p}\alpha_q>0\) for each finite cutoff p. In particular (26) also gives a **negative answer, conditional on (W), to the stronger p. 6 speculation** \(k(p,n)=o(\log n)\) for every fixed p>3, even when interpreted in the weaker density-one sense. If interpreted literally for all n, that speculation is already trivially false along \(n=q^m\) for a fixed prime \(q>p\), since its q exponent can decrease by at most one per iteration. The density-one obstruction above is the new, more informative conclusion. It uses no assertion of positivity of every individual prime coefficient.

On printed p. 5, immediately after the half-power and logarithmic first-passage questions previously treated in [C], Erdős defines \(g_\alpha(n)\) to be the least integer r with \(\varphi_r(n)<n^\alpha\), \(0<\alpha<1\), and suggests in his Eq. (4) that
\[
               \lim_{n\to\infty}\frac1{n\log n}
                          \sum_{m=1}^n g_\alpha(m)=0.            \tag{E4}
\]
The value at the single exceptional integer m=1 can be assigned arbitrarily (e.g. zero), since its strict threshold is otherwise vacuous and contributes negligibly. His preceding Eq. (2) uses the usual logarithms in the terminal-time bounds. The zero-versus-positive distinction in (E4) is independent of the fixed logarithm base.

**Corollary 4 (negative answer to Erdős's Eq. (4), unconditional).** For each fixed \(0<\alpha<1\), the liminf in (E4) is strictly positive, so the suggested equality is false. More precisely, set \(b=1-\alpha\) and let \(c_b>0\) be the explicit constant in [C, Theorem 1, Eq. (2)]. Then
\[
           \liminf_{n\to\infty}\frac1{n\log n}
                   \sum_{2\le m\le n}g_\alpha(m)\ge c_b>0.      \tag{27}
\]
Indeed \(g_\alpha(m)=T_b^{\mathrm{pow}}(m)>c_b\log m\) for every sufficiently large m by the already published unconditional theorem [C], and \(\sum_{m\le n}\log m\sim n\log n\). This is a direct implication of that prior companion; we explicitly identify it here with the original Eq. (4) rather than claim a new elementary argument.

Conditional on (W), the mean has an exact limit:
\[
          \lim_{n\to\infty}\frac1{n\log n}
                    \sum_{2\le m\le n}g_\alpha(m)=\tau_{1-\alpha}>0 ,
                                                                   \tag{28}
\]
where \(\tau_b\) is the unique solution of \(S(\tau_b)=b\) in [C, Theorem 2]. Indeed \(g_\alpha(m)/\log m\to\tau_b\) in density by [C] and is uniformly bounded for \(m\ge2\), by its unconditional all-m linear upper bound (enlarging the constant on finitely many m). Bounded convergence in probability gives
\(n^{-1}\sum_{2\le m\le n}|g_\alpha(m)/\log m-\tau_b|\to0\): bound by a fixed small tolerance except on a fraction tending to zero, and by the uniform bound on that fraction. Since \(0\le\log m/\log n\le1\), multiplying each term by this factor preserves convergence to zero. The classical sum \(\sum_{m\le n}\log m\sim n\log n\) then proves (28). Positivity follows already from (27). This specifies the historical negative answer's unconditional and conditional parts precisely.

## 7. Scope and sources

The earlier-scale large-prime speculation in Erdős's original 1980 article and Problem 408 asks about times around \(\log\log n\); the exact bound-smooth/support classification here instead concerns the later time scale \(t\log n\) with fixed positive t. Earlier results already bound the largest prime at growing early times in the subpolynomial sense; our prior separate largest-prime quantitative work also concerns those earlier questions and is not replaced here. The 1990 EGPS paper establishes a large interval of primes all appearing at some earlier iterate for almost every n, and bounds the total number of distinct prime labels across the entire trajectory; these are not the present late-time deterministic support law. The exact p. 5 Eq. (4) and both p. 6 fixed-macroscopic-time alternatives are separately resolved as above; the first negative implication uses the already published unconditional [C] result. The scalar fluid theorem of [C] is explicitly an antecedent. Our new claims are the unweighted tail-to-zero, prime-resolved extinction and support, and entire exponent fluid. They remain conditional on the exact reported (W), not on any additional prime-chain counting theorem.

[C] *The macroscopic trajectory of iterated Euler totients: a queue representation, unconditional power-shrinkage scale, and conditional exact profile*, January 1, 2027, immutable proof https://github.com/blakestone-x/math/blob/fd57e551e020e6a16492ad231b950d65136aa696/Number-Theory/ErdosGranvillePomeranceSpiro-Plasma-IteratedTotientMacroscopicFluidLimit-ConditionalPowerShrinkage-1980-20270101/paper.pdf . Queue equations (3), (10)–(18), deterministic interval Lemma 3 and additive moment/renewal Lemma 4, including Eqs. (20)–(22).

[P] Plasma AI, *The normal order of the number of iterations of Euler's function*, October 14, 2026, immutable actual source https://raw.githubusercontent.com/plasma-ai/erdos-408/4ea44bf/paper/totient_iterates.tex , §3 prop:weighted and eq:weighted, reported use of deep OpenAI analytic inputs. We condition on (W).

[EGPS] P. Erdős, A. Granville, C. Pomerance, C. Spiro, *On the normal behavior of the iterates of some arithmetic functions*, 1990, pp.165–204, actual authors' scan https://math.dartmouth.edu/~carlp/iterate.pdf, especially §2 and Theorems 4.5 and 4.6, p.194. Classical additive workload and prime-label results.

[FKL] K. Ford, S. V. Konyagin, F. Luca, *Prime chains and Pratt trees*, Geom. Funct. Anal. 20 (2010), 1231–1258, actual authors' PDF https://ford126.web.illinois.edu/wwwpapers/chains.pdf, Theorem 4 (typical prime height) and Theorem 5 (fixed-depth approximate largest-factor shrink).

[BB] J. Bansemer, D. Breyer, *Shifted primes: further consequences of a bilinear hypothesis*, December 8, 2026, actual https://zenodo.org/records/24986379/files/Bansemer-Breyer_Shifted-primes-further-consequences.pdf?download=1, Theorem 1.10, §8.13 and §9; conditional fixed-depth smoothness, prime-chain and terminal iteration rates. Those results are credited, not recast as this prime-resolved late-time statement.

[E] P. Erdős, *Problems and results in number theory and graph theory*, Congressus Numerantium XXVII (1980), 3–21, author's actual scan https://users.renyi.hu/~p_erdos/1980-30.pdf .

Initial exact current query for late-iteration bounded largest prime, deterministic support and extinction profile surfaced the earlier EGPS/FKL results and prior #408 summaries, no matching macroscopic prime-resolved theorem. Direct historical screenshots of actual [E] printed pp.5–6 verify Eq. (4), strict threshold n^alpha and both cutoff alternatives; targeted current queries returned only the original and prior EGPS/FKL related scope. Live WRS14,045 and AIRR5,288 broad totient/Euler function with extinction, prime support, workload, exponent fluid, macroscopic and smoothness aliases had zero exact matches. Fresh own main f1697788b149654ef0a682dca6264e11e189a8fc broad TotientExtinction/PrimeSupport/FullExponent recursive tree aliases zero. Discovery and comb independently cold HARD full mathematical proof, including uniform recurrence, weighted high-parent bounds, all-time support and exponent convergence, and historical delta; comb explicitly confirmed the stronger final positive-chain argument. Root independently HARD on exact31,894B final mathematical version. This receipt changes no mathematics.

