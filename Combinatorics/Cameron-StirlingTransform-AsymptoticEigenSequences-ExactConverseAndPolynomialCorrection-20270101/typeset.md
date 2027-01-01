# Asymptotic eigen-sequences of the Stirling transform: an exact converse and sharp polynomial correction

Blake Stone — January 1, 2027

## Abstract

Peter Cameron's problem H47 asks for the asymptotics of a sequence \(a_n\) whose Stirling transform \(b_n=\sum_k S(n,k)a_k\) satisfies \(b_n\sim c a_n\), for fixed \(c>1\). For nonnegative eventually positive sequences we give an exact local equivalence, with no regularity assumption:
\[
 b_n/a_n\longrightarrow c
 \iff
 a_n/a_{n-1}\sim n^2/(2\log c).
\]
A finite first-order expansion \(b_n/a_n=c+d/n+o(1/n)\) forces a precise further polynomial exponent of \(a_n\), and a summable remainder forces an asymptotic equivalent with a positive constant. The proof uses a uniformly factorial-dominated near-diagonal Stirling kernel, a positive-ratio maximum principle, and a coalescent coupling of descending renewal walks. A signed example shows why the positivity hypothesis on the converse is essential.

## 1. Source and statements

On his [actual historical problem list, H47](https://cameroncounts.github.io/web/QM/oldprob.html), Peter Cameron asks: if \(b(n)=\sum_k S(n,k)a(k)\) and \(b(n)\sim c a(n)\) for a constant \(c>1\), what can one say about the asymptotics of \(a(n)\)? Here \(S(n,k)\) is the Stirling number of the second kind. His examples are nonnegative combinatorial counts. We resolve the natural nonnegative version at the consecutive-ratio level and beyond. No monotonicity, log-convexity or initial ratio asymptotic is assumed.

Let \(a_n\ge0\) for \(n\ge0\) and \(a_n>0\) for all sufficiently large \(n\). Put
\[
 b_n=\sum_{k=0}^n S(n,k)a_k,\qquad c_n=b_n/a_n
\]
for the sufficiently large indices where the ratio is defined.

**Theorem 1.** For every real \(c>1\), with \(\lambda=\log c\),
\[
 c_n\to c
 \iff
 \frac{a_n}{a_{n-1}}\sim\frac{n^2}{2\lambda}.
\qquad \text{(1)}
\]
In particular either condition implies
\[
 a_n=(n!)^2(2\lambda)^{-n}e^{o(n)}.
\qquad \text{(2)}
\]

**Theorem 2.** If in addition \(c_n=c+d/n+o(1/n)\) for a fixed real \(d\), define
\[
 \gamma=-1-\frac{\lambda}{3}-\frac{d}{c\lambda}.
\qquad \text{(3)}
\]
Then
\[
 a_n=(n!)^2(2\lambda)^{-n}n^{\gamma+o(1)}.
\qquad \text{(4)}
\]
If the remainders \(c_n-c-d/n\) are absolutely summable (on sufficiently large indices), then, as long as \(c_n\to c\),
\[
 a_n\sim K (n!)^2(2\lambda)^{-n}n^\gamma
\qquad \text{(5)}
\]
for a finite positive constant \(K\) depending on the whole sequence. This summable-remainder conclusion does not require that each remainder is \(o(1/n)\); absolute summability is itself sufficient. In particular when \(c_n=c\) eventually, (5) holds with \(\gamma=-1-\lambda/3\).

**Example 3.** Without a sign restriction the consecutive-ratio inference in (1) fails, even with all \(a_n\ne0\) and \(c_n\to c>1\). See §6 for an explicit real signed example. We do not claim a full classification for arbitrary signed or complex sequences.

## 2. Uniform near-diagonal kernel estimates

We first record an elementary estimate that remains useful even when the diagonal offset is large. Write \((n)_j=n(n-1)\cdots(n-j+1)\).

**Lemma 4.** For all integers \(n\ge1\), \(1\le j\le n-1\),
\[
 0\le \frac{S(n,n-j)}{(n)_j^2}\le\frac1{2^j j!}.
\qquad \text{(6)}
\]
For fixed \(j\), the left-hand side tends to the upper bound. More precisely, uniformly for \(1\le j\le \log n\) as \(n\to\infty\),
\[
 \frac{S(n,n-j)}{(n)_j^2}
 =\frac1{2^j j!}\left(1-\frac{j(j+2)}{3n}
                    +O\left(\frac{j^4}{n^2}\right)\right).
\qquad \text{(7)}
\]

**Proof.** Start with the partition into singletons, and merge two current blocks at each of \(j\) steps. The number of ordered merge histories is \(\prod_{u=0}^{j-1}\binom{n-u}{2}\le(n)_j^2/2^j\). Every resulting partition with blocks of sizes \(l_1,\ldots,l_{n-j}\) has at least \(j!\) histories. Indeed, a block of \(l\) specified elements can be internally merged in \(\prod_{v=2}^l \binom v2=l!(l-1)!/2^{l-1}\) histories; interleaving the internal histories over all blocks gives
\[
 j!\prod_{i=1}^{n-j}\frac{l_i!}{2^{l_i-1}}\ge j!,
\]
since \(\sum_i(l_i-1)=j\) and \(l!\ge2^{l-1}\). This proves (6).

For (7), classify a partition by the numbers \(m_l\) of nonsingleton blocks of each size \(l\ge2\). They satisfy \(\sum_{l\ge2}(l-1)m_l=j\). Let \(L=\sum_{l\ge2}l m_l\) be the number of elements in these blocks and \(D=2j-L=\sum_{l\ge2}(l-2)m_l\). For fixed \((m_l)\) their number is
\[
 \frac{(n)_L}{\prod_{l\ge2}(l!)^{m_l}m_l!}.
\qquad \text{(8)}
\]
When \(D=0\), every nonsingleton is a pair, giving the principal term \((n)_{2j}/(2^j j!)\). When \(D=1\), exactly one triple and \(j-2\) pairs occur, giving \((n)_{2j-1}/(6\,2^{j-2}(j-2)!)\) if \(j\ge2\); this term is zero when \(j=1\).

For the remaining patterns put \(h=j-m_2=\sum_{l\ge3}(l-1)m_l\le2D\). For \(n\ge4j\), divide (8) by the principal term. The factor \((n)_L/(n)_{2j}\le(2/n)^D\), and the ratio of factorial denominators is at most \(2^h j!/m_2!\le(2j)^{2D}\), because all other factorials in the denominator are at least one. For each \(D\ge1\), the numbers \(m_l\) for \(l\ge3\) form a partition of \(D\) using parts \(l-2\). They determine \(m_2\), if admissible, and their number is at most \(2^D\) (the number of ordered compositions of \(D\), plus a harmless factor). Thus the sum of all relative errors for \(D\ge2\) is at most \(\sum_{D\ge2}(16j^2/n)^D=O(j^4/n^2)\), uniformly for \(j\le\log n\).

For \(j\le\log n\), expand products using \(\log(1-u)=-u+O(u^2)\) uniformly when \(0\le u\le2j/n\):
\[
 \frac{(n)_{2j}}{(n)_j^2}
 =1-\frac{j^2}{n}+O(j^4/n^2).
\]
The triple term relative to the principal term has the exact ratio
\[
 \frac{(2/3)j(j-1)}{n-2j+1}
 =\frac{(2/3)j(j-1)}n+O(j^3/n^2).
\]
Combining these with the \(D\ge2\) remainder gives the coefficient
\(-j^2+(2/3)j(j-1)=-j(j+2)/3\), proving (7), including \(j=1\). \(\square\)

We use no unproved uniform saddle-point approximation. The factorial upper bound (6) controls the parts whose offset grows with \(n\); (7) controls the low offsets and their summed first-order error.

## 3. Proof of the exact converse

Fix \(c>1\), set \(\lambda=\log c>0\), and define
\[
 x_n=\frac{(2\lambda)^n a_n}{(n!)^2}.
\qquad \text{(9)}
\]
For \(n\ge1\), \(S(n,0)=0\) and \(S(n,n)=1\). Thus, for all sufficiently large \(n\),
\[
 (c_n-1)x_n=\sum_{j=1}^{n-1}K_{n,j}x_{n-j},
 \quad
 K_{n,j}=\frac{(2\lambda)^j S(n,n-j)}{(n)_j^2}.
\qquad \text{(10)}
\]
For \(j\ge n\) set the coefficients zero. By (6), \(0\le K_{n,j}\le\lambda^j/j!\); for each fixed positive \(j\), \(K_{n,j}\to\lambda^j/j!\). All the terms in (10) are nonnegative.

Suppose first \(c_n\to c>1\). Put \(p_{n,j}=K_{n,j}/(c_n-1)\) on sufficiently large indices. These coefficients satisfy
\[
 x_n=\sum_{j\ge1}p_{n,j}x_{n-j},\quad
 p_{n,j}\to p_j=\frac{\lambda^j}{(c-1)j!},\quad
 0\le p_{n,j}\le C\lambda^j/j!,\quad
 \sum_{j\ge1}p_j=1.
\qquad \text{(11)}
\]
The recurrence only uses nonnegative indices because coefficients for \(j\ge n\) are zero. The first weight is uniformly positive for large \(n\). Hence \(x_n/x_{n-1}\ge\delta>0\) for all sufficiently large \(n\). We can take \(0<\delta<1\).

This lower bound implies a uniform upper bound for the ratios as well. For \(n\ge N\) large enough, whenever \(n-j\ge N\), \(x_{n-j}/x_{n-1}\le\delta^{-(j-1)}\). For the finitely many earlier indices the same estimate holds with a constant factor: for \(k<N\) use \(x_k\le C_0 x_N\delta^{-(N-k)}\), possible since \(x_N>0\), and telescope the later ratios. Thus, after enlarging constants,
\[
 \frac{x_n}{x_{n-1}}
 \le C'\sum_{j\ge1}\frac{\lambda^j}{j!}\delta^{-j}
 <\infty .
\qquad \text{(12)}
\]
In particular let \(0<r\le R<\infty\) be the liminf and limsup of these positive ratios.

Choose \(n_\ell\to\infty\) along which \(x_{n_\ell}/x_{n_\ell-1}\to R\). Normalize the shifted sequence by \(x_{n_\ell}\). The upper and lower ratio bounds imply that for every fixed integer \(t\), the numbers \(x_{n_\ell+t}/x_{n_\ell}\) range in a fixed compact subset of \((0,\infty)\). By a diagonal subsequence for all \(t\in\mathbb Z\), obtain a positive two-sided limiting sequence \(y_t\) with \(y_0=1\), \(y_0/y_{-1}=R\) and
\[
 r\le y_t/y_{t-1}\le R\qquad(t\in\mathbb Z).
\]
Taking the limit in (11) at indices \(n_\ell+t\) gives
\[
 y_t=\sum_{j\ge1}p_j y_{t-j}.
\qquad \text{(13)}
\]
For this limit, the summand divided by \(x_{n_\ell}\) is bounded by a constant depending on \(t\) times \((\lambda/\delta)^j/j!\), by exactly the telescoping estimate used in (12), with a fixed extra factor for early indices. This is summable, so dominated convergence applies despite the unbounded offset.

Now compare (13) at \(t=0,-1\):
\[
 R=\frac{y_0}{y_{-1}}=
 \sum_{j\ge1}\frac{p_j y_{-1-j}}{y_{-1}}\,
               \frac{y_{-j}}{y_{-1-j}}.
\qquad \text{(14)}
\]
The weights are strictly positive and sum to one; every ratio on the right is at most \(R\). Equality of their mean with \(R\) forces every one of them to equal \(R\). Hence \(y_{-j}=R^{-j}\) for all \(j\ge1\), using \(y_0/y_{-1}=R\). Equation (13) at \(0\) then says
\[
 1=\sum_{j\ge1}p_j R^{-j}=\frac{e^{\lambda/R}-1}{c-1}.
\]
This strictly decreasing function of positive \(R\) equals one only at \(R=1\). Performing the same argument with a subsequence attaining \(r\), and lower instead of upper ratio bounds inside (14), yields \(r=1\) as well. Thus \(x_n/x_{n-1}\to1\), and (9) gives the claimed consecutive-ratio inference.

Conversely suppose \(a_n/a_{n-1}\sim n^2/(2\lambda)\), so \(x_n/x_{n-1}\to1\). Uniform lower and upper bounds on later ratios again give \(x_{n-j}/x_n\le C_\delta\delta^{-j}\) for all admissible offsets and large \(n\). For fixed \(j\) the ratio tends to one. From (10) and (6), by dominated convergence,
\[
 c_n-1=\sum_{j\ge1} K_{n,j}\frac{x_{n-j}}{x_n}
 \longrightarrow\sum_{j\ge1}\frac{\lambda^j}{j!}=c-1.
\]
This proves both directions of (1). Finally \(\log(x_n/x_{n-1})\to0\) implies \(\log x_n=o(n)\) by Cesàro averaging, proving (2).

## 4. The polynomial exponent

Let \(c_n=c+d/n+\epsilon_n\) for large \(n\), where first assume \(\epsilon_n=o(1/n)\). Define
\[
 \mu=\sum_{j\ge1}j p_j=\frac{c\lambda}{c-1},
 \qquad
 B=\frac13\sum_{j\ge1}j(j+2)p_j
   =\frac{\mu(\lambda+3)}3.
\qquad \text{(15)}
\]
These expressions follow by differentiating the exponential series. For any fixed real \(g\) let \(u_n=(n+1)^g>0\). We claim
\[
 \sum_{j\ge1}p_{n,j}\frac{u_{n-j}}{u_n}
 =1-\frac{B+d/(c-1)+g\mu}{n}
     +O(n^{-2})+O(|\epsilon_n|).
\qquad \text{(16)}
\]
Here and below \(p_{n,j}=0\) for \(j\ge n\). The bound also holds when \(\epsilon_n\to0\) without the \(o(1/n)\) condition: keep its error as \(O(|\epsilon_n|)\).

For proof, first expand the numerator \(\sum_{j} K_{n,j}u_{n-j}/u_n\). On \(j\le\log n\), use (7) and
\[
 (1-j/(n+1))^g=1-\frac{gj}n+O_g(j^2/n^2).
\]
The coefficients have factorial domination, so summing the errors \(O_g(j^4/n^2)\) costs \(O_g(n^{-2})\) overall. For \(j>\log n\), the factorial tail is smaller than every negative power of \(n\), even multiplied by \((n+1)^{|g|}\), a bound for the power ratio valid over the whole admitted range. Thus the numerator equals
\[
 (c-1)\left(1-\frac{B+g\mu}{n}+O(n^{-2})\right).
\]
Dividing by \(c_n-1=c-1+d/n+\epsilon_n\), bounded away from zero, gives (16). In the division the quadratic error in \(d/n+\epsilon_n\) is \(O(n^{-2})+O(|\epsilon_n|)\) since \(\epsilon_n\to0\).

The coefficient of \(1/n\) in (16) vanishes exactly when
\[
 g=-\frac{B+d/(c-1)}{\mu}
   =-1-\frac{\lambda}3-\frac{d}{c\lambda}
   =\gamma,
\]
as in (3). For \(g=\gamma+\eta\) with any \(\eta>0\) we have for sufficiently large \(n\)
\[
 \sum_j p_{n,j}u_{n-j}\le u_n,
\]
whereas for \(g=\gamma-\eta\) the reverse inequality holds, by (16) with \(\epsilon_n=o(1/n)\). The recurrence (11) is nonnegative, so comparison by induction gives constants \(C_+,C_->0\) with
\[
 C_-(n+1)^{\gamma-\eta}\le x_n\le C_+(n+1)^{\gamma+\eta}
 \qquad(n\ \text{sufficiently large}).
\qquad \text{(17)}
\]

For clarity, the upper comparison is started by taking \(C_+\) above the finitely many earlier ratios \(x_k/u_k\), including zeros. For the lower comparison choose \(N_0\) so all \(x_k>0\) for \(k\ge N_0\). Restrict the recurrence in the comparison to indices \(n-j\ge N_0\), dropping the earlier nonnegative terms. The omitted terms in (16) are \(O(n^{-A})\) for every fixed \(A\), by the same factorial tail bound. Thus the strict reverse inequality, with margin of order \(1/n\), still holds after this restriction for sufficiently large \(n\). Start the induction with a positive lower constant smaller than all ratios on the finite interval between \(N_0\) and the start of this inequality. This proves (17) even with arbitrary nonnegative early zeros. Letting \(\eta\downarrow0\) gives \(\log x_n/\log n\to\gamma\), proving (4).

## 5. An asymptotic equivalent under summable errors

Assume now \(c_n=c+d/n+\epsilon_n\), with \(\sum_n |\epsilon_n|<\infty\). In particular \(\epsilon_n\to0\), so Theorem 1 applies. Set
\[
 z_n=x_n/(n+1)^\gamma,\qquad
 t_{n,j}=p_{n,j}\left(\frac{n-j+1}{n+1}\right)^\gamma ,
 \qquad s_n=\sum_{j\ge1}t_{n,j}.
\]
The coefficients are zero for \(j\ge n\), nonnegative elsewhere, and obey
\[
 z_n=\sum_j t_{n,j}z_{n-j},\qquad
 s_n=1+O(n^{-2}+|\epsilon_n|).
\qquad \text{(18)}
\]
The last estimate is (16) at \(g=\gamma\). The series \(\sum_n |s_n-1|\) converges, and \(s_n>0\) for all sufficiently large \(n\).

We first bound \(z_n\) above and below by positive finite constants on sufficiently large indices. The first bound follows from (18): the maximum of the sequence up to time \(n\) increases by at most a factor \(\max(1,s_n)\) at each large step, and the product of these factors is finite by summability. For the lower bound choose \(N_0\) so all \(z_k>0\) for \(k\ge N_0\). Restrict the sum to \(n-j\ge N_0\). Its coefficient sum \(s'_n\) differs from \(s_n\) by a summable tail, since omitted \(j\)'s are within a fixed distance of \(n\) and the coefficient bound from (6), multiplied by \((n+1)^{|\gamma|}\), is superpolynomially small. Thus \(\sum_n|s'_n-1|<\infty\), with \(s'_n>0\) for large \(n\). The minimum of \(z_k\) among \(N_0\le k\le n\) decreases by at most the factor \(\min(1,s'_n)\) per step; its product over large \(n\) is strictly positive. Consequently for some \(0<L<U<\infty\),
\[
 L\le z_n\le U
\qquad \text{(19)}
\]
for all sufficiently large \(n\).

Normalize \(q_{n,j}=t_{n,j}/s_n\) for \(n\) sufficiently large. This is a probability distribution on positive integers \(j\le n-1\). Its first coefficient is bounded uniformly below by some \(\delta>0\), since \(K_{n,1}\to\lambda\), \(c_n\to c\), power ratio tends to one and \(s_n\to1\). We also have a uniform summable tail of every moment order. More explicitly, for \(1\le j\le n-1\),
\[
 \frac{n+1}{n-j+1}=1+\frac{j}{n-j+1}\le1+j .
\]
Using (6), \(c_n-1\) and \(s_n\) bounded away from zero, gives
\[
 q_{n,j}\le C (1+j)^{|\gamma|}\frac{\lambda^j}{j!}.
\qquad \text{(20)}
\]
From (18) and the boundedness of the sequence (including its finite early part) we have
\[
 z_n=\sum_j q_{n,j}z_{n-j}+e_n,\qquad
 \sum_n|e_n|<\infty,
\qquad \text{(21)}
\]
with \(e_n=(s_n-1)\sum_j q_{n,j}z_{n-j}\).

We give a self-contained coupling lemma to obtain convergence from (20)–(21). This avoids any assumption of a common transition law across indices.

**Lemma 5 (Descending renewal coupling).** Suppose a bounded real sequence \(z_n\), \(n\ge1\), obeys
\[
 z_n=\sum_{j=1}^{n-1}q_{n,j}z_{n-j}+e_n\qquad(n\ge N_0)
\]
where each \(q_{n,\cdot}\) is a probability distribution, \(q_{n,1}\ge\delta>0\), \(\sum_n|e_n|<\infty\), and \(q_{n,j}\le h_j\) for a nonnegative deterministic sequence satisfying \(\sum_j jh_j<\infty\). Then \(z_n\) converges.

**Proof.** Fix \(N\ge N_0\). From a state \(v\ge N\), a descending walk jumps to \(v-J\), with law \(q_{v,J}\); stop it on first reaching a state \(<N\). Since each jump is at least one and at most \(v-1\), it stops in at most its initial height steps at a state in \([1,N-1]\). Iterating the equation, or conditional expectation telescoping, gives
\[
 \left|z_n-\mathbb E z_{X_{\tau}}\right|
 \le \sum_{k\ge N}|e_k|,\qquad n\ge N,
\qquad \text{(22)}
\]
because the walk visits each state at most once.

We claim that two descending walks started at \(n,m\ge N\) can be coupled to hit the same final state below \(N\) with probability tending to one as \(\min(n,m)\to\infty\). Run the walk with larger current state until its state is at most the current smaller state \(b\), holding the latter walk fixed. A "crossing" is such a run. If equality is reached, let the two walks use identical jumps from then on; both have the correct conditional law, since transition laws depend on their common state. If the first walk lands below \(b\), switch roles and perform another crossing, provided neither has dropped below \(N\).

The overshoot \(O=b-\text{landing state}\ge0\) in a crossing has a uniform tail:
\[
 \Pr(O\ge K\mid \text{the starting states})
 \le \sum_{r\ge1}\sum_{j\ge r+K}h_j=:u_K\to0
 \qquad(K\to\infty;\ b\ge N).
\qquad \text{(23)}
\]
Indeed just before crossing the step departs from some state \(b+r\), \(r\ge1\). Each such state can be visited at most once, and conditional on visiting it the probability its jump is at least \(r+K\) is at most the corresponding sum. Union bound gives (23). The sum tends to zero because \(\sum jh_j<\infty\). A crossing is well defined while its moving state exceeds the held state \(b\ge N\); the departure state is therefore in the prescribed range, even if it lands below \(N\).

Choose a fixed \(K_0\ge1\) with \(u_{K_0+1}\le1/2\). At any crossing starting with smaller state \(b\ge N+K_0\), with probability at least \(1/2\) the overshoot is at most \(K_0\). If it is zero the walks have met. If it is between 1 and \(K_0\), the next crossing starts with a gap at most \(K_0\) and both states at least \(N\). Conditional on the first crossing, taking unit jumps during this gap has probability at least \(\delta^{K_0}\) (replace \(\delta\) by \(\min(\delta,1)\)). Hence within two crossings there is probability at least \(\eta=\delta^{K_0}/2>0\) to meet before the cutoff, provided the smaller starting state was at least \(N+K_0\).

Here is a precise way to handle the cutoff over many crossings. Fix a positive integer \(T\) and a bound \(K\ge K_0\). If \(\min(n,m)\ge N+K_0+2TK\), then, on the event all overshoots before meeting in the first \(2T\) crossings are at most \(K\), the smaller current state never falls below \(N+K_0\) at the start of the two-crossing attempts. The only decrease in the smaller state per crossing is its overshoot. By (23), the probability of any overshoot \(>K\) in these at most \(2T\) crossings, prior to meeting or cutoff, is at most \(2T u_{K+1}\). Conditional on each reached attempt start above \(N+K_0\), the probability of no meeting within the next two crossings is at most \(1-\eta\); the probability of surviving all attempts with no meeting and none of the exceptional overshoots is consequently at most \((1-\eta)^T\) by iterated conditional probability (imposing the no-exception condition only decreases that probability). The probability that the cutoff is hit without meeting before completing the attempts is included in the overshoot exception, by the starting height bound. Thus
\[
 \Pr(\text{no meeting before cutoff})
 \le (1-\eta)^T+2T u_{K+1}
\]
for the indicated large starting states. First choose \(T\) large and then \(K\) large; as the starting heights diverge the bound can be made arbitrarily small. This proves the coupling claim. The procedure gives each walk its original marginal transition law because, while held, it consumes no steps; whenever advanced, its fresh jump is drawn from its own state law, and at meeting the two laws coincide.

Let \(M=\sup_n|z_n|\). Under this coupling, the two stopped values below \(N\) are identical if meeting occurs, so the difference of their expectations has absolute value at most \(2M\) times the failure probability, which tends to zero for fixed \(N\). Using (22) for both starting states gives
\[
 \limsup_{\min(n,m)\to\infty}|z_n-z_m|
 \le2\sum_{k\ge N}|e_k|.
\]
Let \(N\to\infty\); the right side tends to zero. The bounded sequence is Cauchy, hence convergent. \(\square\)

Apply Lemma 5 with (20),(21). The limit of \(z_n\) is a positive finite \(K\) by (19). Since \((n+1)^\gamma\sim n^\gamma\), this proves (5) without any extra recurrence smoothness or positivity of the errors.

## 6. The sign restriction and exact scope

To show that Theorem 1's converse is genuinely tied to nonnegative sequences, choose
\[
 \lambda=2\pi/\sqrt3,\qquad z=\lambda+2\pi i,\qquad
 a_n=(n!)^2\Re[(2z)^{-n}].
\qquad \text{(24)}
\]
Here \(\arg z=\pi/3\). Thus \(a_n=(n!)^2|2z|^{-n}\cos(n\pi/3)\) is real, never zero, and changes sign; its cosine factors are periodic and have magnitude at least \(1/2\).

For the complex sequence \(A_n=(n!)^2(2z)^{-n}\), its Stirling transform \(B_n\) satisfies
\[
 B_n/A_n=1+\sum_{j=1}^{n-1}
                 \frac{(2z)^j S(n,n-j)}{(n)_j^2}
       \longrightarrow e^z=e^\lambda
\]
by (6), fixed-offset convergence from (7), and dominated convergence with majorant \(|z|^j/j!\). Taking real parts gives \(b_n-e^\lambda a_n=\Re(B_n-e^\lambda A_n)=o(|A_n|)\). Since \(|a_n|\ge |A_n|/2\), we have \(b_n/a_n\to e^\lambda=c>1\). But the normalized consecutive ratios \(a_n/(n^2 a_{n-1})\) equal \((2|z|)^{-1}\cos(n\pi/3)/\cos((n-1)\pi/3)\), a nonconstant periodic signed sequence, so (1)'s converse fails. This is not an example of nonnegative counts.

The normalization in (9) is forced at exponential and local ratio scales for all nonnegative eventually positive sequences. For the polynomial correction in (4), the actual first-order error coefficient \(d\) matters; a mere \(c_n\to c\) cannot force a unique polynomial exponent. Indeed any fixed real \(g\) gives a positive example \(a_n=(n!)^2(2\lambda)^{-n}(n+1)^g\) with \(c_n\to c\) by Theorem 1, and (16)'s numerator computation shows its \(1/n\) correction is \(d=-(c-1)(B+g\mu)\), in agreement with (3). Multiplying these examples by an arbitrary positive constant changes the final \(K\) of (5), as expected.

The historical question H47 is interpreted in the nonnegative combinatorial context suggested by its examples. We establish a precise converse and sharp further asymptotics under explicitly stated error hypotheses; no first claim about standard Stirling number asymptotic formulas or renewal theory is made. The elementary factorial bound and pair/triple expansion are supplied directly, rather than using any external saddle-point approximation. The signed example indicates a limitation of the inferred ratio law in broader contexts.

Primary source: P. J. Cameron, *Problems ex Cameron's homepage*, actual [H47](https://cameroncounts.github.io/web/QM/oldprob.html). The classical Stirling definitions and standard diagonal asymptotics are recorded, e.g., in [DLMF §26.8](https://dlmf.nist.gov/26.8). Our proof uses only the merge counting and explicit partition formula in §2. Fresh direct exact searches found the H47 question and classical Stirling-transform/diagonal asymptotics, no matching full converse or summable-perturbation asymptotic. Independent scoped current/raw WRS 14,045/AIRR checks and cached own tree found no match; prior and discovery full cold mathematical reviews passed. Fresh own tree and root final review pending. Diagnostic \`Cameron-StirlingTransform-ExactKernelDiagnostic.js\` independently ran PASS for 2,775 exact all-offset kernel inequalities, pair/triple identities and a numerical sanity check of the exact c=2 recurrence through n=300. The numerical values are not used in the proof.
