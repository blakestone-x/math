# How many clocks reveal several signed observations?

Consider the [holding-time problem](../2026-12-20-three-clocks/clocks.md) on $n\ge3$ states. The row generator $-K$ is irreducible and violates detailed balance. In addition to all nonconstant binary observations prescribe **$m\ge1$ nonconstant real observations**. Require every ordered stationary cross-covariance of this combined list to change sign infinitely often as time goes to infinity. Require this also of the centered expectation of each observation from every member of a prescribed finite list of initial laws.

**Proposed sharp theorem.** Put $q=n-2$. Let $\alpha(q,m)$ be the smallest independence number of a simple graph on $q$ vertices with at most $m$ edges. The smallest universal budget of strictly increased holding times is
$$
                      \boxed{n-\alpha(n-2,m)}.                     \tag{1}
$$
One choice gives a strictly leading simple conjugate pair with nonzero coefficients in every test. For finite lists this holds on an open set of the changed multipliers, and rational multipliers suffice. The lower bound needs only autocovariances of point indicators and some state contrasts $\mathbf1_i-\mathbf1_j$, even with strictly positive rates between every two states.

The number in (1) is two when $n=3$. It is $m+2$ when $1\le m\le\lfloor(n-2)/2\rfloor$, and $n-1$ once $m\ge\binom{n-2}2$. Indeed deleting one endpoint per edge leaves an independent set and disjoint edges attain the first bound. The complete graph gives the last. A single choice with at most $n-1$ changes works for **any countable prescribed lists**, including all rational observations and initial laws. In this last statement even arbitrary prescribed nonzero signed initial rows are allowed. For $n>3$ the full uncountable family of real observations could never have this common visibility at one simple pair, since annihilating a complex eigenvector imposes at most two real equations.

## 1. Generic visibility on a given set of adjustable clocks

Write $I$ for the adjustable set, $J$ for its complement, $H_i=1$ on $J$, and assume $I$ contains a triple with nonreversible trace. The [holding-time theorem](../2026-12-20-three-clocks/clocks.md) gives an open region of strict slowdowns on $I$ with a simple nonstationary leading pair near zero, disjoint from the spectrum of $K_{JJ}$. Indeed slow just that triple first, then the other allowed states by arbitrarily small amounts. Define rational matrices
$$
 U(z)=-(K_{JJ}-z I_J)^{-1}K_{JI},\quad
 M(z)=K_{II}+K_{IJ}U(z),\quad
 D(z)=M(z)-z H_I.
$$
Here $I_J$ is the identity, and empty blocks contribute zero. For eigenvalue $z$ outside the fixed block spectrum the right eigenvector is $u=(x,U(z)x)$ with $D(z)x=0$.

For a fixed signed initial row $a$ form
$$
                        r(z)=a_I+a_J U(z).
$$
For a stationary observation $f$ acting on the left with row $f^T\Pi H$, where $\Pi=\operatorname{diag}(\pi)$ uses the original stationary law, form
$$
        r(z)=z^{-1}f_I^T\Pi_I M(z)+f_J^T\Pi_J U(z).
$$
Both rows give the pairing with $u$ by $r(z)x$, ignoring the positive normalization of the new stationary law. A right observation uses the second test on the reversed chain $K^\leftarrow=\Pi^{-1}K^T\Pi$, by stationary reversal as in the holding-time proof.

**Criterion.** A pairing vanishes throughout the above region exactly if the corresponding rational row is identically zero. Otherwise it is nonzero generically, outside a proper algebraic subset. One can impose countably many such successful tests simultaneously by avoiding a countable union of sets of measure zero.

To verify this, work over $\mathbb C(z)$. The determinant of $D$ as a polynomial in the multipliers on $I$ is irreducible. Here is the multiaffine argument, also used in [the bounded intervention proof](bounded.md). Translate each variable by one and divide by the value at all ones. This yields
$$
   \det(1-zR(z)\operatorname{diag}(H_i-1)_{i\in I}),
           \qquad R(z)=((K-z I_n)^{-1})_{II},
$$
where $1$ denotes the identity. Every entry of $R$ is nonzero as a rational function, since at negative real $z$ the inverse is the integral of $e^{zt}e^{-tK}$ over positive times and is strictly positive. Any nontrivial factorization partitions the variables into disjoint groups by multiaffinity. Across two factors a mixed coefficient would equal the product of its linear coefficients, contradicting the nonzero product of the corresponding off-diagonal entries.

Thus $\det(K-zH)$ after removing factors depending only on $z$ has one irreducible factor $P(z,H_I)$ of total multiplier degree $|I|$. The removed factors divide the top coefficient $(-z)^{|I|}\det(K_{JJ}-zI_J)$. The leading roots therefore belong to $P$, which has positive degree in $z$ and remains irreducible over $\mathbb C(H_I)$ by Gauss's lemma.

If $r$ is nonzero then $r\operatorname{adj}D$ has a nonzero entry over the rational function field by generic invertibility. After clearing denominators depending only on $z$, this entry has multiplier degree at most $|I|-1$. It cannot be divisible by $P$. Its resultant with $P$ in $z$ is thus a nonzero polynomial in the multipliers, again by Gauss's lemma. Away from its zeros the entry is nonzero at the chosen simple leading root. There the columns of $\operatorname{adj}D$ lie in the span of $x$, so $r(z)x\ne0$. The converse when $r$ is identically zero is immediate. This proves the criterion. As in the holding-time proof, the leading projector has rank one and its two nonvanishing pairings give a nonzero complex coefficient, hence infinitely many strict sign changes.

Here are useful direct tests.

* A nonzero nonnegative initial row always passes, since $U(0)$ is stochastic. A signed row fails exactly when $a_I=0$ and
$$
                  a_J K_{JJ}^k K_{JI}=0,\qquad 0\le k<|J|.
$$
Indeed take the expansion at infinity and use Cayley–Hamilton. Thus two starts $i,j$ outside $I$ are indistinguishable by their difference in this test precisely when they have identical joint laws of **time and location** of first entrance into $I$. The corresponding density matrix is $-e^{-tK_{JJ}}K_{JI}$.
* If $f$ is nonconstant on $I$ then the pole coefficient $f_I^T\Pi_I M(0)$ is nonzero by irreducibility of the trace and its stationary weights $\pi_I$. If $f_I$ equals a constant $c$, subtract that constant everywhere, which preserves the pairing by stationarity. The remaining test is simply $(f_J-c\mathbf1)^T\Pi_J U(z)$. In particular every nonconstant binary observation passes on both sides, by stochasticity at zero.

Allowing all clocks makes every stated test successful. After a generic choice, divide all multipliers by their minimum. This changes only the common time scale and leaves the stationary law fixed. Thus at most $n-1$ strict changes suffice for countable lists. For finite lists one can perturb the strict changes to rational numbers by openness.

## 2. Selecting the adjustable set

We prove the sharper finite bound. Drop observations taking only two values, already handled by binary tests. Let $p\le m$ be the remaining number, so each of these has at least three distinct values. If $p=0$ the ordinary triple suffices, using common rescaling when $n=3$. Indeed $\alpha(q,m)\le q-1$ when $q\ge2$ and $m\ge1$. Suppose now $p>0$. Write $a=\alpha(q,p)$. For $a=1$ the previous $n-1$ bound suffices, so assume $a\ge2$.

Call an observation distinguished by a triple if it is nonconstant there. For any nonreversible triple $B$ and any $v$ outside it one can replace **one** vertex of $B$ by $v$ to make a nonreversible triple $B_v$, by the four-state argument of the holding-time proof. Choose one such replacement per $v$. Suppose $B$ distinguishes $r$ of the $p$ observations.

Each undistinguished observation differs from its common value on $B$ at least twice outside, hence is distinguished by at least two $B_v$. Each already distinguished observation is distinguished by at least one $B_v$. In fact if all replacements made it constant then its restriction to $B$ would have a repeated value, and all outside vertices would share that value, impossible with at least three values. Therefore, if no chosen replacement strictly improves $r$,
$$
                      (q-1)r\ge2(p-r)+r.
$$
In particular $r>0$ and $r>2p/(q+1)$. A triple meeting this condition is obtained by repeated strict improvement starting at any nonreversible triple.

On the $q-1$ outside vertices draw one edge per undistinguished observation joining two vertices whose values differ from the value on $B$. Ignore duplicates. We claim this graph has an independent set of size at least $a$. Let $T(s,t)$ count the edges in the union of $t$ cliques on $s$ vertices with sizes differing by at most one. By Turán's theorem on the complement this is the minimum number of edges among graphs of independence number at most $t$. Put $t=a-1$ and $d=\lfloor(q-1)/t\rfloor$. Then
$$
 T(q,t)=dq-\tfrac12 d(d+1)t,\qquad T(q-1,t)=T(q,t)-d,
                       \qquad p\le T(q,t)-1.
$$
Since $q-dt\ge1$,
$$
 T(q-1,t)-\frac{q-1}{q+1}(T(q,t)-1)
         =\frac{(d+1)(q-dt-1)}{q+1}\ge0.
$$
The graph has at most $p-r<(q-1)p/(q+1)\le T(q-1,t)$ edges, proving the claim.

Take $I$ to consist of $B$ and the complement of this independent set among the outside vertices. Then $|I|\le n-a\le n-\alpha(q,m)$. Every one of the $p$ observations is now nonconstant on $I$ since each edge has a chosen endpoint. The generic tests of Section 1 finish the upper bound.

## 3. A family realizing every obstruction

Suppose $q=n-2\ge2$. Use two distinguished states $A,B$ and $q$ further states $T$. All jump rates are positive, given by
$$
\begin{array}{c|c}
 \text{jump}&\text{rate per destination} \\ \hline
 i\to j,\ i\ne j\text{ in }T&1/q\\
 i\in T\to A,B&1\\
 A,B\to i\in T&10/q\\
 A\to B&10\\
 B\to A&20
\end{array}
$$
This violates the cycle condition on every triangle through $A,B$. In block form
$$
 K=
 \begin{pmatrix}
 3 I_q-\mathbf1\mathbf1^T/q&-\mathbf1 b^T\\
 -c\mathbf1^T&D_0
 \end{pmatrix},
 \quad b=\binom11,\quad c=\tfrac{10}q b,
 \quad D_0=\begin{pmatrix}20&-10\\-20&30\end{pmatrix}.
$$

**Both distinguished clocks are necessary.** We show that if either is unchanged every leading nonstationary eigenvalue is real. Write $H_0=\operatorname{diag}(H_A,H_B)$. The eigenvalues $\lambda_-<\lambda_+$ of $H_0^{-1}D_0$ are real positive by its positive determinant, positive trace and strictly positive product of off-diagonal entries. For a nonreal eigenvalue $z$ of $H^{-1}K$ in the upper half-plane, eliminate the two distinguished states and invert the remaining diagonal $3I_q-zH_T$ to get
$$
  1=R(z)\sum_{i\in T}\frac{1}{3-zH_i},\qquad
  R(z)=\frac1q+b^T(D_0-zH_0)^{-1}c.
$$
Indeed the surviving vector $x$ obeys $(3I_q-zH_T)x=R(z)\mathbf1\mathbf1^Tx$ so its sum cannot vanish. The sum of reciprocals has positive imaginary part and thus $\Im R(z)<0$.

In the expansion $R(z)=1/q+r_-/(\lambda_--z)+r_+/(\lambda_+-z)$, the lower coefficient $r_->0$ since the lower spectral projection of $H_0^{-1}D_0$ is strictly positive by Perron after subtraction from a large scalar identity. Also $r_-+r_+=b^TH_0^{-1}c>0$ by expansion at infinity. Hence $\Im R(z)>0$ whenever $|\lambda_--z|\le|\lambda_+-z|$, even if $r_+$ is negative. We have proved
$$
        \Re z>\tfrac12(\lambda_-+\lambda_+)
                      =\tfrac12(20/H_A+30/H_B)=:s/2 .
$$
If either distinguished clock is unchanged, $s\ge20$. But the mean real part over all $q+1$ nonzero eigenvalues is at most $(3q+s)/(q+1)<s/2$, since $6q<20(q-1)$ for $q\ge2$. Thus some nonzero real rate is strictly below the real part of every nonreal one. At the slowest nonzero rate the spectral projection has positive trace. A diagonal entry is therefore nonzero, giving a return probability with eventual strict sign after centering, even with Jordan blocks as in [the general obstruction](../2026-12-20-three-clocks/all.md). The corresponding stationary indicator autocovariance has the same sign.

**Many further clocks may be necessary.** Take any graph attaining $\alpha(q,m)$ on $T$. Prescribe the contrast $\mathbf1_i-\mathbf1_j$ for each edge, padding the list if needed. When $H_i=H_j=1$ this contrast remains a right eigenvector of $H^{-1}K$ at rate three, with stationary mean zero and strictly positive stationary autocovariance at every finite lag. The unchanged vertices in $T$ must therefore be independent. Together with both distinguished clocks this requires at least $2+q-\alpha(q,m)$ strict changes.

For $n=3$ use exit rates $1,3,9$ and jump probabilities $3/5$ clockwise and $2/5$ counterclockwise. This violates detailed balance. Write $x_i$ for the changed exit rates normalized to sum one. The nonreal-pair criterion of the holding-time theorem is $4(19/25)\sum_{i<j}x_ix_j>1$, or
$$
                        \sum_i (x_i-1/3)^2<1/114.
$$
This forces every ratio $x_i/x_j<2$, impossible if only one clock is changed. A real spectrum cannot give infinitely many crossings. This completes sharpness.

## 4. Bounded multipliers and linear coherence

When the ratio of largest to smallest positive original rate is bounded by $R$, the same intervention counts allow a bound $C(n,R)$ on each multiplier and coherence at least $\chi/C(n,R)$, with $\chi$ the [sector norm](sector.md). With the smallest positive rate normalized to one the real decay rate also lies between $1/C$ and $C$.

Indeed in the $n-1$ case use [the bounded intervention theorem](bounded.md) then perturb all multipliers generically and rescale as in Section 1. Otherwise begin Section 2 with a triple whose inverse skew form $\omega$ has magnitude at least $c(n,R)\chi$, as in that theorem. Each replacement by a given vertex can be chosen to preserve at least a third of the preceding magnitude by the alternating sum identity there. The improvement argument needs only one such choice per outside vertex. Every step increases the distinguished count strictly and no triple repeats, so at most $\binom n3$ steps are taken. The resulting triple still meets the lower bound on $|\omega|$ with an adjusted constant. The bounded intervention proof therefore gives the required spectral bounds on this triple.

For the generic visibility perturbation on the enlarged $I$, keep the leading pair separate from $K_{JJ}$ as required in Section 1. In the compactness argument for the bounded theorem one may simply take the small disk below the spectra of **all** proper principal blocks, finitely many with strictly positive limiting real parts. The small perturbation and any common rescaling above change the quantitative constants by at most a bounded factor. No uniform bound on the size of the visible projections is implied.

## 5. Exact count for integer changes and a polynomial-time construction

For finite lists the smallest universal number of **integer** changes is
$$
                     \boxed{\max\{3,n-\alpha(n-2,m)\}}.           \tag{2}
$$
For rational rates, starting laws and observations, such a choice is computable in deterministic polynomial time in the binary input size. Separately, under the rate ratio assumption of Section 4 the multipliers can be kept below $C(n,R,m,l)/\chi$ with coherence at least $c(n,R,m,l)\chi$, where $l$ counts the prescribed initial laws. These claims use [the three-variable integer construction](algorithm.md) and [the integer grid bound](integers.md).

The only additional lower bound concerns $n=3$. In the ring example of the grid bound, for small positive $\epsilon$ all three new exit rates would have to be in proportions $1/3+O(\epsilon)$ to produce a nonreal mode. Since the original exit rates have pairwise ratios $1+O(\epsilon)$, leaving one unchanged would force all three integer multipliers to be one. This contradicts the strict ratio constraint of that example.

For the construction choose a base triple $B$ as in Section 2. If no further observations remain after discarding two-valued ones, use $I=B$. In the case $a=1$ use any nonreversible triple and take $I$ to be all states except one outside $B$, or all three states if $n=3$. In every case
$$
 |I|\le\max\{3,n-\alpha(q,m)\}.
$$
The graph step of Section 2 is constructive in polynomial time. Repeatedly take a vertex of minimum degree and delete its closed neighborhood. Each step decreases $\sum_v 1/(1+\deg v)$ by at most one, since the surviving summands can only increase. For $s$ vertices and fewer than $T(s,t)$ edges the initial sum is strictly greater than $t$. Indeed at fixed degree sum the convex decreasing summand is minimized among integer degree lists by balancing the degrees as equally as possible. At degree sum $2T(s,t)$ the balanced list is that of the $t$ nearly equal cliques and gives exactly $t$. Thus the greedy algorithm finds the required independent set. Choosing the triple by strict improvement needs at most $\binom n3$ iterations and rational trace tests, also polynomial time. When only the computational conclusion is sought any nonreversible replacement for each outside vertex suffices.

First change only the clocks on $I\setminus B$ using integers between $2$ and $m+2$, with temporary diagonal $H^0$ equal to one elsewhere. For each prescribed observation $f$ constant on $B$ at value $c_f$, require
$$
                   \sum_{j\notin B}\pi_j H_j^0(f_j-c_f)\ne0.      \tag{3}
$$
This is automatic for two-valued observations. Otherwise the linear expression either has a nonzero variable coefficient by the choice of $I$, or its sole nonzero term comes from the one omitted state in the $a=1$ case. Avoid all these zeros by assigning variables in any fixed order. Check each constraint at its last variable of nonzero coefficient. Each excludes at most one value, and there are $m+1$ choices.

Now the base triple has the **same trace** as before, since scaling eliminated rows cancels in the Schur complement. For an observation constant on $B$, the row test of Section 1 after the temporary changes is nonzero at zero on both sides. Indeed after subtracting the common value its sum is proportional to (3), since the two hitting matrices are stochastic. Observations nonconstant on $B$ pass by the pole test. Thus all required ordered pairings on this triple are generically visible.

Apply the three-variable integer construction to this modified chain and this fixed triple. The only change in its proof is to include all prescribed observations as both possible row and column tests in the uniform coefficient bound. Each relevant resultant is nonzero by Section 1, since at a generic point the rank-one leading projector gives a nonvanishing product. The integer construction avoids all the resultant zeros simultaneously without enumerating binary observations. All preliminary choices, including the rational tests in (3), have polynomial bit complexity. This proves the algorithmic conclusion.

For the size bound select $B$ by the quantitative replacement rule of Section 4. The temporary changes increase the ratio bound on rates by at most $m+2$, preserve the triple trace, and leave the sector norm unchanged since the stationary rate matrix is merely rescaled. Thus the proof of the integer grid bound still applies with the selected triple and with the finite grid size enlarged for all ordered tests. This proves (2) with the stated multiplier and coherence estimates. The order $1/\chi$ is necessary in general by the same three-state ring.

This is an AI-assisted mathematical derivation for independent review.
