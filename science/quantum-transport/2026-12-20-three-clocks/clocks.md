# Three holding times expose irreversibility

Consider any finite irreducible continuous-time Markov chain on $n\ge2$ states. Use row probabilities and generator $-K$. A slowdown multiplies one mean holding time by a factor greater than one and leaves the next-state probabilities unchanged. A choice of factors $H_i\ge1$ changes the generator to $-H^{-1}K$, where $H$ is diagonal. Write $P_H(t)=\exp(-tH^{-1}K)$ and $\pi_H$ for the **new** stationary law.

**Proposed sharp theorem.** The original chain fails detailed balance if and only if one can slow at most **three states** so that, for every pair of states $i,j$, the difference
$$
                       P_H(t)_{ij}-\pi_H(j)
$$
changes sign infinitely often as $t\to+\infty$. Three is the smallest universal number. In fact one can achieve all of the following with the same choice.

1. The leading nonstationary eigenvalues are a simple conjugate pair strictly separated in real part from all other nonstationary eigenvalues.
2. Every nonconstant binary observation has an oscillatory stationary autocovariance. Even the stationary cross-covariance for **any ordered pair** of nonempty proper sets oscillates, including disjoint or overlapping sets.
3. Given any finite list of initial probability distributions specified before the changes, the probability of **every** nonempty proper set starting from each of them oscillates around its new stationary value.
4. One may prescribe one of the three states to slow. Alternatively one may prescribe a nonconstant real observable and require its stationary autocovariance to oscillate too.

All these oscillations have the same leading decay rate and frequency. The choices include an open set of slowdown factors on the chosen triple. They also include every sufficiently large integer multiple of some positive integer triple, even when the original rates are irrational. The embedded jump chain and every cycle affinity stay fixed. There is no lower bound here on the ratio of frequency to damping or on the absolute size of a visible oscillation.

## 1. Context and the easy direction

Barato and Seifert, [Coherence of Biochemical Oscillations Is Bounded by Driving Force and Network Topology](https://arxiv.org/abs/1701.05848), Section II, Eqs. (4)–(5), study return probabilities and the ratio of imaginary to real decay rates of the first nontrivial eigenpair. They explain why detailed balance rules out complex frequencies. Here we ask a converse with a restricted intervention budget. The proof concerns existence of infinitely many crossings at late times. It does not establish a useful number of oscillations before attenuation.

Let $\pi$ be the original stationary law. Then
$$
                   \pi_H(i)=\frac{\pi_i H_i}{\sum_j\pi_jH_j}.
$$
All stationary edge fluxes change by the same factor. The number of transitions per unit time changes, while the edge statistics per jump stay the same. Around a cycle each holding multiplier occurs once in each orientation, so finite log rate ratios around cycles are unchanged, and one-way edges remain one-way.

If detailed balance holds, it persists under every such change. Positive diagonal similarity makes $H^{-1}K$ symmetric. All centered transition probabilities are real sums of decaying exponentials, nonzero at time zero. Each has an eventual strict sign. Every nonconstant real stationary autocovariance is strictly positive at all finite lags by the spectral expansion in the stationary inner product.

## 2. Finding a nonreversible triple through a prescribed state

For a nonempty retained set $I$ and complement $J$ write
$$
           M=K_{II}-K_{IJ}K_{JJ}^{-1}K_{JI}.                      \tag{1}
$$
The correction is absent if $J$ is empty. A proper principal restriction $K_{JJ}$ has eigenvalues with positive real parts and nonnegative inverse. For example choose $c$ larger than the largest exit rate. The restriction of $I_n-K/c$ to $J$ has a power whose row sums are all strictly below one, by paths to $I$.

Thus $M$ has nonpositive off-diagonal entries. The matrix
$$
                      U=-K_{JJ}^{-1}K_{JI}
$$
is nonnegative with unit row sums. It contains the probabilities of first hitting $I$ at each retained state. This follows either from the first jump equations or by summing the geometric series for the restricted chain. Consequently $M$ has zero row sums and $-M$ is irreducible since paths induce paths between visits to $I$. The unnormalized stationary weights of the trace are $\pi_I$ by elimination in $\pi K=0$. Successive eliminations give the same result as eliminating their union, by uniqueness in the eliminated linear equations.

Fix a state $o$ and put $G=(K_{o^c,o^c})^{-1}$. If every triple $\{o,i,j\}$ had a reversible trace, its restriction deleting $o$ would be symmetric under the weights $\pi_i,\pi_j$. So would its inverse, exactly $G_{\{i,j\},\{i,j\}}$ by block inversion. Hence $G$, and then its inverse, would be symmetric under the restricted stationary weights. This balances every pair avoiding $o$. Stationarity at each other state then balances its link to $o$ as well. This proves the existence of the required triple in every nonreversible chain.

Alternatively fix a nonconstant real observable $g$. We can choose a nonreversible triple on which $g$ is nonconstant. If an initial nonreversible triple has constant value, add one state with a different value and trace to these four states. This trace is still nonreversible since a reversible matrix remains balanced on elimination, by symmetry of its stationary-weighted Schur complement. Apply the preceding argument within the four-state trace with the added state as $o$.

## 3. Optimal coherence on the retained triple

Here is a closed formula. On the three-state trace let $d_i=M_{ii}>0$ and $p_{ij}=-M_{ij}/d_i$ for $i\ne j$, with $p_{ii}=0$. For the other two indices $j,k$ define
$$
       r_i=p_{jk}p_{kj},\qquad a_i=1-r_i,\qquad
       D=2\sum_{i<j}a_i a_j-\sum_i a_i^2.
$$
Write $F=p_{12}p_{23}p_{31}$ and $G_-=p_{13}p_{32}p_{21}$. We have $F\ne G_-$ by nonreversibility. Indeed if an edge has no reverse it belongs to a directed triangle by irreducibility, and otherwise the ordinary ratio condition for assigning balancing weights is exactly equality around the triangle. A bidirectional tree always balances.

All $a_i$ are positive by irreducibility. Moreover $r_j+r_k\le1$ by the outgoing probabilities at $i$. Equality forces each neighbor reached from $i$ to return to $i$ surely, which either contradicts irreducibility or gives a reversible star. Thus $a_j+a_k-a_i>0$. In particular
$$
                  D=\sum_i a_i(a_j+a_k-a_i)>0 .
$$

Choose a positive diagonal $L$ on the triple. Set $s=\sum_i d_i/L_i$ and $x_i=d_i/(L_i s)$. The two nonzero eigenvalues of $L^{-1}M$ have sum $s$ and product $s^2 Q(x)$, by the principal minors, with
$$
                          Q(x)=\sum_i a_i x_j x_k .
$$
We use one summand per omitted index $i$. Hence the squared ratio of absolute imaginary part to real part for a complex pair is $4Q-1$.

On $\sum x_i=1$, $Q$ is strictly concave. Eliminating $x_3$ gives negative diagonal entries $-2a_2,-2a_1$ in the Hessian and determinant $D$. Its unique maximum is internal,
$$
           x_i=\frac{a_i(a_j+a_k-a_i)}{D},
              \qquad Q_{\max}=\frac{a_1 a_2 a_3}{D}.
$$
Indeed the three partial derivatives in unconstrained coordinates agree there at $2a_1 a_2 a_3/D$. Expanding the determinant of $I_3-p$ gives $1-\sum r_i=F+G_-$ and $r_1r_2r_3=FG_-$. Consequently
$$
          4a_1a_2a_3-D=(1-\sum r_i)^2-4r_1r_2r_3=(F-G_-)^2 .
$$
Thus the **maximum coherence ratio on this trace at fixed jump probabilities** is
$$
                      \boxed{\displaystyle\frac{|F-G_-|}{\sqrt D}} . \tag{2}
$$
It is strictly positive. Taking $L_i=d_i/x_i$ attains it and an open neighborhood retains a simple conjugate pair. We will use the freedom to perturb within that neighborhood. One can keep the eventual ratio arbitrarily close to (2). This does not assert that optimizing just this trace gives the largest possible coherence on the original network.

## 4. Three slow states

For $L$ as above take $H_i=L_i/\epsilon$ on $I$ and $H_i=1$ elsewhere. For sufficiently small positive $\epsilon$ these are three strict slowdowns. At $\epsilon=0$ the limiting $H^{-1}K$ has a zero block of three rows and a complementary diagonal block $K_{JJ}$ whose eigenvalues have strictly positive real parts.

To find the small eigenvalues write $\lambda=\epsilon z$. The reduced equation for a right eigenvector is
$$
 \begin{aligned}
   [K_{II}-K_{IJ}(K_{JJ}-\epsilon z I_J)^{-1}K_{JI}]\,u_I
         &= z L u_I,\\
       u_J&=-(K_{JJ}-\epsilon z I_J)^{-1}K_{JI}u_I .
 \end{aligned}                                                       \tag{3}
$$
Here $I_J$ denotes the identity on the complementary coordinates. The first determinant at zero parameter has three simple roots, namely zero and the nonreal pair of $L^{-1}M$. Each continues by the implicit function theorem. Together these are all three eigenvalues near zero by continuity with multiplicity. Hence the conjugate pair is strictly leading among the nonstationary terms. The eigenvectors can be normalized continuously by a nonzero minor in (3). Fix one of the nonreal roots. The limiting right eigenvector has the form
$$
                         u^0=(x,Ux)
$$
with $x$ a nonreal-mode right eigenvector of $L^{-1}M$. The symbol $x$ now denotes an eigenvector.

Use the reversed chain for the other side. Put $\Pi=\operatorname{diag}(\pi)$ and $K^\leftarrow=\Pi^{-1}K^T\Pi$. The reverse of the modified chain has matrix $H^{-1}K^\leftarrow$, by Section 1. Its trace matrix before slowdown is the stationary reversal of $M$, since transposition and diagonal similarity commute with taking the same Schur complement. For the same eigenvalue let $v$ be the corresponding right eigenvector on the reversed side. Its limit is $(y,U^\leftarrow y)$ with $U^\leftarrow$ the reversed hitting matrix. A left eigenvector on the original side is $v^T\Pi H$, without conjugation.

## 5. Visibility even after grouping states

A real row $w$ on the triple annihilates $x$ exactly if it is a multiple of
$$
                          \ell=(\pi_i L_i)_{i\in I}.
$$
Indeed it also annihilates $\bar x$, and those two eigenvectors are independent. The one-dimensional real annihilator is spanned by the stationary weights of $L^{-1}M$. The same statement holds for $y$, with the very same $\ell$.

For each fixed initial distribution $\alpha$, the limiting product $\alpha u^0$ is $(\alpha_I+\alpha_J U)x$. Its real coefficient row is a probability distribution independent of $L$. Include all point starts as well. We may avoid proportionality with $\ell$ for every row on this finite list by varying $L$ within the open complex-pair region. Consequently $\alpha u$ is nonzero for all these initial distributions at small positive $\epsilon$.

For any nonempty proper set $S$, consider the stationary-weighted sum
$$
                        \mathbf1_S^T\Pi H u .
$$
If $S$ includes some but not all of the retained states, multiplying by $\epsilon$ gives a limit with row $(\ell_i\mathbf1_{i\in S})_{i\in I}$ applied to $x$. This row is not proportional to $\ell$. If $S$ misses the triple entirely the unscaled limit has row
$$
                     \sum_{j\in S}\pi_j U_{j\cdot},
$$
nonzero, nonnegative and independent of $L$. Avoid its proportionality with $\ell$ too. If $S$ contains the entire triple, use its nonempty complement since $\mathbf1^T\Pi H u=0$ exactly. All statements hold also for $v$ using $U^\leftarrow$. This avoids only finitely many rays, so one $L$ arbitrarily near the optimum suffices. Finally if the triple was chosen to distinguish a real observable $g$, the limiting row after multiplication by $\epsilon$ has entries $\ell_i g_i$ and is not proportional to $\ell$ on either side.

## 6. Late-time crossings

Fix a sufficiently small positive $\epsilon$. The simple eigenvalue $\lambda$ has spectral projector
$$
                       \mathcal P=\frac{u v^T\Pi H}{v^T\Pi H u},
$$
where the denominator is nonzero by simplicity. The conjugate projector accounts for the other member. With $a=\Re\lambda>0$ and $\omega=\Im\lambda\ne0$, there is some $\eta>0$ for which
$$
      P_H(t)-\mathbf1\pi_H
             =2e^{-at}\Re(e^{-i\omega t}\mathcal P)
                              +O(e^{-(a+\eta)t}).
$$
Take $\eta$ smaller than the spectral separation to absorb all polynomial Jordan factors, or any positive value when no other modes occur. For an initial law and set use the row $\alpha$ and column $\mathbf1_S$. For stationary covariance of observables $f,g$ use the row $f^T\Pi H/\sum_i\pi_i H_i$ and column $g$. In each case specified in the theorem, Section 5 gives a nonzero complex coefficient. Evaluating the resulting sinusoid near its successive extrema proves infinitely many strict sign changes. All required nonvanishing and separation conditions are open by simplicity and finiteness.

To obtain integer multipliers, choose a positive rational triple $L$ inside the open complex-pair region avoiding the finitely many excluded rays. Clearing denominators gives an integer triple, and taking any sufficiently large integer multiple is a choice of the allowed small $\epsilon$. This uses no rationality of the original rates.

The [four-state obstruction](two.md) proves sharpness. In particular, a violation of detailed balance can produce a damped oscillation after changing only three holding times even when the measured observation records a single binary event. The proof controls arbitrarily late times in exact probabilities. It gives no uniform sample size for estimating those probabilities from a trajectory.
