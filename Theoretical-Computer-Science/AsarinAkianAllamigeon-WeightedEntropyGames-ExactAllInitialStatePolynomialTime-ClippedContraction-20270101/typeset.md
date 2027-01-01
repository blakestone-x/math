# General weighted entropy games in deterministic polynomial time, conditional on the maximum-norm contraction theorem

Blake Stone — January 1, 2027

## Abstract

We prove a deterministic polynomial-bit algorithm for solving finite weighted entropy games of Asarin–Cervelle–Degorre–Dima–Horn–Kozyakin and Akian–Gaubert–Grand-Clément–Guillaud, conditional on the maximum-norm contraction oracle theorem reported in OpenAI's November 24, 2026 manuscript. The input graph, positive rational arc weights (encoded in binary), and initial-state queries are unrestricted within the standard nondeadlocking entropy-game model. The algorithm computes the exact algebraic growth value at every initial state and globally optimal positional strategies for Despot and Tribune. The rational-threshold decision problem is conditionally P-complete under deterministic logspace reductions, already with unit arc weights. The key new mechanism is a clipped logarithmic Bellman contraction whose fixed point separates all states above a spectral threshold from all states below it. The proof uses polynomial-bit sub- and super-eigenvector certificates on the two unknown threshold regions, but the algorithm does not construct or know those regions or witnesses in advance. This bypasses both the inverse-separation value-iteration bounds and the assumption that the value is independent of the initial state. Earlier results on positional determinacy, entropy-game dynamic programming, and algebraic separation are explicitly credited.

## 1. The exact source model

A finite entropy game has three disjoint finite sets of vertices $D,T,P$, with arcs only in the directions $D\to T$, $T\to P$, $P\to D$. Despot (Min) chooses at a vertex of $D$, Tribune (Max) chooses at a vertex of $T$, and the remaining edges from $P$ represent branching of the path count. Every vertex has at least one available successor. Each edge $(p,j)$ from $P$ to $D$ has positive rational weight $m_{pj}$; put $m_{pj}=0$ for absent edges. If multiple weighted edges occur, aggregate their weights. A complete round consists of the three moves from $D$ back to $D$.

For a fixed starting vertex $i\in D$, the $k$-round payoff is the sum of the weights of the compatible length-$k$ round paths, with each path weight the product of its $k$ branching weights. The infinite-horizon entropy payoff is its asymptotic $k$th-root growth rate with the limiting conventions of the source. The logarithm of this rate is the additive entropy payoff. This is the fixed-initial-state model of Akian, Gaubert, Grand-Clément, and Guillaud [AGGG], arXiv:1904.05151, Section 2, rather than merely the original model with free initial state. All admissible strategies in the source are allowed, not just positional competitors.

Let $n=|D|$, and define the dynamic programming operator $F$ on the positive orthant by
$$
 F_i(X)=\min_{t:(i,t)\in E}\ \max_{p:(t,p)\in E}\ \sum_{j\in D}m_{pj}X_j .
\tag{1}
$$
The logarithmic operator is $f(x)=\log F(e^x)$, with log and exp applied coordinatewise. It is order preserving, additively homogeneous, and hence nonexpansive in the maximum norm: from $x-\|x-y\|_\infty\mathbf1\le y\le x+\|x-y\|_\infty\mathbf1$, monotonicity and translation invariance give the claim. By the nondeadlock assumption the logarithms are always finite for finite $x$, even though many absent edges have zero weight.

The following theorem is an established input, not a result of this paper.

**Positional value theorem** ([AGGG], Theorems 9–10, Proposition 1 and equations (22)–(23)). The value vector $v\in(0,\infty)^D$ exists and
$$
 \log v_i=\lim_{k\to\infty}\frac{(f^k(0))_i}{k}
 \quad\text{or equivalently}\quad
 v_i=\lim_{k\to\infty}\big(F^k(\mathbf1)_i\big)^{1/k}.
\tag{2}
$$
There are optimal positional maps $\sigma:D\to T$ for Despot and $\tau:T\to P$ for Tribune, simultaneously from all initial states. In particular, fixing either such map leaves the entire value vector unchanged. Formula (2) applies also to every valid game obtained by retaining only specified choices or by considering one-player subgames.

For fixed positional maps $\sigma,\tau$, the round matrix is
$$
 M^{\sigma,\tau}_{ij}=m_{\tau(\sigma(i)),j}.
\tag{3}
$$
Let $\rho_C$ be the spectral radius of the restriction of this matrix to a strongly connected component $C$ of its directed support graph. Its growth value from $i$ equals the maximum $\rho_C$ over components reachable from $i$. Indeed, the upper bound follows by restriction to all reachable vertices and the usual matrix spectral-radius formula. For the lower bound, a positive-weight path to a positive-spectral-radius irreducible component permits comparison with its positive Perron eigenvector and hence gives that exponential rate for the remaining rounds. If no positive spectral radius is reachable the growth rate is zero; in the standard nondeadlocking integer-weight model this last case cannot occur. This fixed-pair formula is also recorded in [AGGG], Section 7 and Corollary 29. In particular each actual $v_i$ is a real nonnegative root of the characteristic polynomial of a stationary round matrix, because there is a globally optimal pair.

**Theorem A.** Assume Theorem 8 of OpenAI, *Strongly polynomial linear programming*, November 24, 2026. Given a standard finite weighted entropy game as above with binary rational weights, one can compute in deterministic polynomial bit time:

1. for every binary rational threshold $r$, the complete subset of initial vertices with $v_i\ge r$;
2. both globally optimal positional maps for the original game, valid simultaneously from every initial state;
3. the exact algebraic value $v_i$ at every $i\in D$, specified by an integer polynomial and a rational isolating interval.

The threshold decision problem is P-complete under deterministic logspace many-one reductions, conditional on Theorem 8 for its upper bound. Hardness holds already with all arc weights equal to one.

The direct enabling result from OpenAI is the general dyadic max-norm contraction oracle theorem (Section 8), not the ordinary explicit-action stochastic mean-payoff algorithm of its Section 9. Entropy games feature log-sum-exp scores, not finite affine stochastic mean-payoff rows. We convert their all-initial-state logarithmic geometry to a bounded, quantitatively contracting map, then use the algebraic structure of their game values for exact optimization.

## 2. Polynomial-bit spectral separation

Multiply all positive rational weights by the product of their input denominators. This product has polynomial bit length in the explicit graph encoding. Every path of $k$ rounds acquires the same multiplicative factor raised to the power $k$, so every growth value scales by that factor and optimal strategies are unchanged. We may therefore assume integer weights $1\le m_{pj}\le W$ on present edges, with $W$ of polynomial binary length, and rescale values and thresholds at the end. All round matrices on valid action-restricted subgames have no zero row, entries in $[0,W]$, and row sums in $[1,nW]$. Thus their growth values and the game values lie in $[1,U]$ for $U=nW$. This also follows directly by iterating (1) from $\mathbf1$.

There is an explicitly computable dyadic $\Delta_0=2^{-s_0}>0$, with $s_0$ polynomial in $n+\log(W+1)$, which is strictly smaller than the distance between any two distinct real roots of characteristic polynomials of any of these matrices. For a specified rational threshold $r$ there is such a bound $\Delta_r=2^{-s_r}$ also separating $r$ from every distinct real root, with $s_r$ polynomial in the threshold's bit length and the game encoding. Both assertions are uniform over action-restricted subgames without listing their matrices.

Here are elementary coarse bounds to make this effective. A stationary round matrix has dimension at most $n$ and integral entries of magnitude at most $W$. Its characteristic polynomial has coefficients bounded by $H=n!(1+W)^n 2^n$, using the determinant expansion (increasing $H$ for the trivial dimensions if needed). The product of two such polynomials, or the product of one with the integer linear polynomial $bX-a$ for threshold $a/b$ in reduced form with $b>0$, has degree at most $2n+1$ and coefficient size bounded by an explicit $H'$ with $\log_2(H'+1)$ polynomial in the indicated input sizes. For instance take $H'=(2n+2)H^2(1+|a|+b)$ for the threshold case and omit its last factor otherwise.

For any such nonzero integer polynomial $Q$, each complex root has absolute value at most $1+H'$ by the Cauchy root bound. Its primitive squarefree part can be taken in $\mathbb Z[X]$ by Gauss's lemma; its positive leading coefficient is at most the absolute leading coefficient of $Q$, hence at most $H'$. Its roots are the distinct roots of $Q$. If its degree is $d\ge2$, its nonzero discriminant is an integer of absolute value at least one, so
$$
 1\le (H')^{2d-2}
 |\zeta-\zeta'|^2\, [2(1+H')]^{d(d-1)-2}
$$
for any two distinct roots $\zeta,\zeta'$ (all other unordered-pair squared distances are bounded by the indicated factor). Therefore any positive dyadic smaller than
$$
 (H')^{-(2n+1)}[2(1+H')]^{-(2n+1)^2}
$$
is a valid common lower separator. Its negative binary logarithm is polynomially bounded and computable from these coarse integers. Repeated roots and common roots of different characteristic polynomials do not create a problem: the squarefree part is used only in the correctness argument, and the bound is determined by the original degree and coefficients. This supplies $\Delta_0,\Delta_r$ as required. It is a version of the well-known characteristic-polynomial separation mechanism used in [AGGG], Corollary 29, and Allamigeon–Gaubert–Katz–Skomra [AGKS], rather than a new root-separation theorem.

## 3. Threshold regions have uniformly short certificates

Fix a rational threshold $r$. If $r\le1$, all states belong to the set sought; if $r>U$, none do. Assume henceforth $1<r\le U$. Choose a positive dyadic $\varepsilon<\min(1/8,\Delta_r/8)$. Put
$$
 \lambda=r-\varepsilon,\quad
 \lambda_+=r-\varepsilon/2,\quad
 \lambda_-=r-3\varepsilon/2 .
\tag{4}
$$
They are positive and have polynomial bit length. Let $H_+=\{i:v_i\ge r\}$ and $L_-=\{i:v_i<r\}$, the unknown partition. By the separation bound in Section 2,
$$
 v_i>\lambda_+\quad(i\in H_+),\qquad
 v_i<\lambda_-\quad(i\in L_-).
\tag{5}
$$
As usual, statements about the empty region are vacuous.

### 3.1. Closure and restricted games

For an optimal $\sigma_*$ (Min) and an optimal $\tau_*$ (Max), the one-player logarithmic operators are
$$
 \begin{split}
 f^{\sigma_*}_i(x)&=\max_{p:(\sigma_*(i),p)\in E}\log\sum_jm_{pj}e^{x_j},\\
 f^{\tau_*}_i(x)&=\min_{t:(i,t)\in E}\log\sum_jm_{\tau_*(t),j}e^{x_j}.
 \end{split}
\tag{6}
$$
Both have escape-rate vector $\chi=(\log v_i)_i$ by the positional value theorem. Consequently, by applying their recurrences to $f^k(0)=k\chi+o(k)$ for the appropriate operator and dividing by $k$,
$$
 \begin{split}
 \chi_i &=\max_{p:(\sigma_*(i),p)\in E}\ \max_{j:m_{pj}>0}\chi_j,\\
 \chi_i &=\min_{t:(i,t)\in E}\ \max_{j:m_{\tau_*(t),j}>0}\chi_j.
 \end{split}
\tag{7}
$$
For justification of the limit, $\log\sum_{j:m_j>0} m_j e^{k\chi_j+o(k)}=k\max_{j:m_j>0}\chi_j+o(k)$, because the row is finite and nonempty. The finitely many extrema preserve the limit. This simple recession identity is the special entropy-game form of the recession-operator argument in [AGKS], Section 5, and is included to make the threshold proof explicit.

It follows that for every $i\in L_-$, **every** possible Tribune response to $\sigma_*(i)$ has all its branching successors in $L_-$. Thus fixing $\sigma_*$ makes $L_-$ closed under all Max play. The game restricted to those rows and states has value $v_i$ from each $i\in L_-$, since its iterates from $\mathbf1$ agree exactly with the corresponding original one-player coordinates. It is a genuine nondeadlocking reduced game.

It also follows that for every $i\in H_+$ and every Despot move $t$ from $i$, the row $m_{\tau_*(t),\cdot}$ has at least one positive branching successor in $H_+$. Retain those moves, fix $\tau_*$, and truncate each such row to successors in $H_+$. This is again a valid reduced game; its one-player operator in positive coordinates is
$$
 F^{\tau_*,H_+}_i(X)=\min_{t:(i,t)\in E}\sum_{j\in H_+}m_{\tau_*(t),j}X_j .
\tag{8}
$$
We show its value from every $i\in H_+$ is at least $v_i$, despite the truncation. For any positional Despot strategy on $H_+$, extend it to $L_-$ by $\sigma_*$. With $\tau_*$ fixed the resulting whole-game matrix has $L_-$ closed. The upper-left block on $H_+$ is precisely the restricted strategy matrix, and every SCC within the closed $L_-$ block has spectral radius less than $\lambda_-$: for each vertex in it, its growth with both fixed strategies is at most the original low value, by Min's optimality on $L_-$ (or the exact one-player restriction just shown).

The whole-game growth starting at any $i\in H_+$ is at least $v_i>\lambda_+$ by the global optimality of $\tau_*$. By the reachable-SCC formula in Section 1, it must therefore be achieved by some reachable SCC lying in $H_+$, not $L_-$; no path returning from $L_-$ can be used because that block is closed. Every such SCC is reachable from $i$ in the truncated $H_+$ matrix as well. Its growth in that matrix thus remains at least $v_i$. This holds for every positional Despot strategy on the reduced game. Apply positional determinacy to this valid reduced game, which has a single available Tribune move at every retained $T$ vertex. Its minimizing positional strategy proves the asserted lower bound on the restricted game values.

This argument is valid even when a $T$ vertex is reachable from several $D$ vertices: $\tau_*(t)$ is the one common response in the actual original graph. The extension of Despot on $L_-$ is legal because Despot's choices are independent by their own $D$ vertices. The possible deletion of irrelevant unused $T,P$ vertices creates no deadlock: all rows retained in (8) have at least one $H_+$ successor by (7).

### 3.2. Existence of positive certificates

We need positive $X$ on $H_+$ satisfying the linear sub-eigenvector inequalities
$$
 \sum_{j\in H_+}m_{\tau_*(t),j}X_j\ge\lambda_+X_i
 \quad(i\in H_+,\ (i,t)\in E),
\tag{9}
$$
and positive $Y$ on $L_-$ satisfying the linear super-eigenvector inequalities
$$
 \sum_{j\in L_-}m_{pj}Y_j\le\lambda_-Y_i
 \quad(i\in L_-,\ (\sigma_*(i),p)\in E).
\tag{10}
$$

For completeness these follow from an elementary sub-/super-eigenvector argument. For any order-preserving additively homogeneous finite-coordinate operator $g$ with escape rate $\lim g^k(0)/k$ strictly above some scalar $\mu$ in every coordinate, choose $k$ large enough that $g^k(0)-k\mu\mathbf1\ge0$. Define
$$
 h=\max_{0\le j<k}\big(g^j(0)-j\mu\mathbf1\big)
$$
by coordinatewise maximum. Monotonicity and translation invariance give
$$
 g(h)-\mu\mathbf1\ge
 \max_{1\le j\le k}\big(g^j(0)-j\mu\mathbf1\big)\ge h.
$$
The final inequality uses the nonnegative $k$th vector to dominate the dropped zeroth vector. Dually, if the escape rate is strictly below $\mu$ in every coordinate, the coordinatewise minimum of the first $k$ vectors gives $g(h)-\mu\mathbf1\le h$, using a nonpositive $k$th vector. This is the underlying Collatz–Wielandt certificate phenomenon (see [AGKS], Theorem 3); it requires only the limiting property on the valid reduced game.

Apply the first argument to the logarithm of (8) with $\mu=\log\lambda_+$, justified by Section 3.1 and (5). Exponentiating yields (9), since the minimum is above the right side if and only if all available rows are. Apply the dual argument to the fixed-$\sigma_*$ low game with $\mu=\log\lambda_-$ to obtain (10), since every max row must be below the upper barrier. These are existence arguments, not iterative procedures in the algorithm.

### 3.3. Uniform bounds on short positive certificates

Normalize each feasible positive vector by its largest coordinate to be at most 1. There exists a positive real common lower bound for its coordinates. To get a computable **a priori** rational lower bound independent of the unknown strategies and partition, consider each of the two LP systems (9) or (10) together with the additional variable $u$ and constraints
$$
 0\le u\le X_i\le1
 \quad\text{or}\quad
 0\le u\le Y_i\le1
$$
respectively. Maximizing $u$ is a bounded feasible LP whose optimum is strictly positive whenever the region is nonempty, by the existence proof. A vertex optimizer has rational coordinates. Each system has at most $n+1$ variables, and after clearing denominators its coefficients have uniformly polynomial bit lengths (the only rational coefficients are $\lambda_\pm$). Cramer's rule for a set of independent tight inequalities gives a uniform determinant bound on all coordinate denominators using only $n$, the coefficient bound, and the two rational thresholds. Thus a positive optimal $u$ is at least $2^{-B}$ for some positive integer $B$ with polynomial *numeric magnitude* in the input length, and $B$ can be computed without knowing the partition or either optimal map. For example after clearing denominators bound every integer coefficient and right-hand side by $K_0\ge2$ and take $B=1+\lceil\log_2((n+1)!K_0^{n+1})\rceil$.

Consequently there exist certificates with logarithmic coordinates
$$
 h_i=\log X_i\in[-B,0]\quad (i\in H_+),\qquad
 k_i=\log Y_i\in[-B,0]\quad (i\in L_-).
\tag{11}
$$
We used $\log 2<1$ to simplify the bounds. Neither these LPs nor the unknown witnesses need to be found by the proposed algorithm. Their sole purpose is to certify the separation of the fixed point computed below.

## 4. The clipped logarithmic contraction

Choose the integer $R=4B+4$. Let the coordinatewise clipping map onto $[-R,0]^n$ be denoted $C_R$. Let $0<\alpha\le1/2$ be a dyadic such that
$$
 \alpha R\le\varepsilon/(4U).
\tag{12}
$$
There is such a dyadic with negative binary logarithm polynomially bounded, because $R$ is polynomially bounded, $\varepsilon$ has polynomial negative binary logarithm, and $\log U$ is polynomial in the input. For example take the largest dyadic not exceeding the right-hand side of (12) divided by $R$ and $1/2$.

Consider the self-map of the real cube
$$
 G_\alpha(x)=C_R\big(f((1-\alpha)x)-(\log\lambda)\mathbf1\big).
\tag{13}
$$
It is monotone and has Lipschitz constant at most $1-\alpha$ in max norm, because the logarithmic $f$ is nonexpansive and coordinate clipping is nonexpansive. It therefore has a unique fixed point $x^*$. This is a modified discount contraction with clipping, not direct iteration of the original undiscounted map.

We identify the threshold regions from this unique fixed point, using the unknown certificates (11).

### 4.1. Lower solution on high states

Define $x^-\in[-R,0]^n$ by $x^-_i=h_i$ on $H_+$ and $x^-_i=-R$ on $L_-$. If $i\in H_+$, then by (1), fixing the Tribune response $\tau_*$ can only lower the max, and dropping the nonnegative terms from $L_-$ can only lower the row sum. Hence (9) gives
$$
 F_i(e^{x^-})\ge F^{\tau_*,H_+}_i(e^h)\ge\lambda_+ e^{h_i}.
$$
Since $x^-\le0$ coordinatewise, $(1-\alpha)x^-\ge x^-$. Taking logarithms and using monotonicity,
$$
 f_i((1-\alpha)x^-)-\log\lambda
 \ge h_i+\log(\lambda_+/\lambda)>h_i
 \quad(i\in H_+).
$$
Clipping cannot push this coordinate below $h_i\in[-B,0]$. At all low coordinates clipping returns at least $-R=x^-_i$. Thus
$$
 G_\alpha(x^-)\ge x^-.
\tag{14}
$$
Monotone iteration of a contraction from a subsolution is nondecreasing and converges to its unique fixed point; therefore $x^*\ge x^-$. In particular
$$
 x_i^*\ge -B\quad (i\in H_+).
\tag{15}
$$
If $H_+$ is empty the all-floor vector is still a subsolution and the conclusion is vacuous.

### 4.2. Upper solution on low states

Define $x^+\in[-R,0]^n$ by $x_i^+=-R+B+k_i$ on $L_-$ and $x_i^+=0$ on $H_+$. For $i\in L_-$ use the fixed Despot move $\sigma_*(i)$; the min in (1) can only reduce the maximum score at that move. Every such max row is supported inside $L_-$, by Section 3.1. All low coordinates satisfy
$$
 (1-\alpha)x_j^+=x_j^+-\alpha x_j^+\le x_j^++\alpha R.
$$
Thus (10) and multiplicative translation of exponentials give
$$
 \begin{split}
 f_i((1-\alpha)x^+)-\log\lambda
 &\le -R+B+k_i+\log(\lambda_-/\lambda)+\alpha R\\
 &\le x_i^+ .
 \end{split}
\tag{16}
$$
For the final step, by (4),
$$
 \log(\lambda/\lambda_-)
 =-\log\!\left(1-\frac{\varepsilon}{2\lambda}\right)
 \ge\frac{\varepsilon}{2\lambda}\ge\frac{\varepsilon}{2U},
$$
which dominates (12). The upper barrier coordinate belongs to $[-R,-R+B]$, so clipping cannot increase the left side past $x_i^+$. At high coordinates clipping returns at most 0. Therefore $G_\alpha(x^+)\le x^+$, and monotone convergence from the supersolution gives
$$
 x_i^*\le -R+B=-3B-4\quad(i\in L_-).
\tag{17}
$$
If $L_-$ is empty the all-zero vector provides the generic supersolution.

The gap between (15) and (17) is the main point of the proof. We did not assume a global positive eigenvector, nor that all states have equal entropy, nor that the perturbation preserved a communicating structure. Instead the two unknown regions furnish one-sided certificates for the very same bounded map. In particular a fixed **constant** accuracy in its original coordinates suffices to classify all states. This avoids inverse-separation iteration counts: small spectral gaps enter only through the binary encoding of $\alpha$ and the coefficient lengths for $B$.

## 5. Implementing the oracle and exact threshold classification

Map $[-1,1]^n$ affinely onto $[-R,0]^n$ by $x=R(y-\mathbf1)/2$. Conjugation by this affine transformation preserves the max-norm contraction factor $1-\alpha$. The transformed map has a dyadic approximate-evaluation oracle in polynomial bit time. Indeed for a dyadic input $y$, every coordinate argument to the exponentials in (13) is between $-R$ and $0$; every branching sum is between $e^{-R}$ and $U=nW$. Since $R$ is polynomially bounded in the original bit length and the threshold bit length, the sums stay above an explicitly exponential-in-polynomial positive lower bound. Standard elementary polynomial-bit algorithms for exp and log give the desired absolute error for the logarithmic row scores, and for $\log\lambda$; for example, evaluating each exponential to absolute error $2^{-m-O(R+\log U+\log(R+2))}$ is sufficient by the mean value estimate for log on the positive range (with a further constant safety margin ensuring approximate sums are positive). Extrema over the finitely listed graph arcs and clipping preserve absolute error, and the affine scaling costs at most a logarithmic adjustment in the requested precision. Rounding and clipping the final transformed reply gives a dyadic in the unit cube with the required accuracy. Polynomial-bit evaluation of these same log-sum-exp scores appears in [AGGG], Lemma 27; here the restricted logarithmic box additionally makes the needed absolute precision transparent.

Apply OpenAI Theorem 8 to this transformed map. Its exact hypothesis is an oracle accepting a dyadic cube point and a unary precision index and returning a dyadic cube vector within that error; its complexity is polynomial in the dimension, the negative binary logarithm of the contraction gap, and the target precision index, counting query/answer bits and excluding only oracle evaluation cost. Our construction satisfies precisely these hypotheses with $\alpha=2^{-b}$, $b$ polynomially bounded. Obtain a fixed-point approximation with original-coordinate max error at most $1$ (a transformed accuracy at most $1/(R+1)$ is more than sufficient). Its complexity is polynomial, including the oracle cost just proved.

By (15)–(17) and $B\ge1$, the coordinates at least $-2B-2$ in that approximation are exactly the states in $H_+$. This proves the first assertion of Theorem A for every rational threshold, including equality with a game value: the shift (4) explicitly handles equality by making the high region the set $v_i\ge r$. For the rational weights of the original graph use the preliminary common scaling to transform the threshold accordingly. No approximate-algebraic sign test at an equality root is performed.

## 6. Exact values and globally optimal strategies

For every state, ordinary rational bisection on $[1,U]$ using the threshold decision routine computes an enclosing interval of width less than $\Delta_0/8$ in polynomial time. We may do independent bisection for each of the $n$ states or reuse the all-state threshold responses when convenient. The number of bisections per state is polynomial, since $\log U$ and $\log(1/\Delta_0)$ are polynomial in the original encoding length. All queried midpoint thresholds have polynomial bit length and therefore all the contraction oracle calls remain polynomial. Let $a_i$ be the midpoint approximations, with error at most $\Delta_0/8$.

The same bit bound $\Delta_0$ is valid for every game obtained by deleting outgoing choices while retaining at least one choice at each vertex. Such games have the same weight bound and at most the original matrix dimension. Hence we can compare their **entire exact value vectors** against the original one by comparing their midpoint approximations: equal values differ in approximation by at most $\Delta_0/4$; distinct values have true distance greater than $\Delta_0$, so the two approximations differ by more than $3\Delta_0/4$. Comparing at threshold $\Delta_0/2$ is exact, even though the values need not be rational.

To obtain a globally optimal Despot strategy, successively process each vertex $i\in D$. Try restricting its outgoing choices to a single arc while leaving all other options except earlier restrictions available. Retain any trial whose entire game value vector equals that of the original game, tested as above. At least one trial must succeed. Indeed the current restricted game has the original value vector by induction and has a globally optimal positional Despot map by the positional value theorem. Keeping that map's choice at the current vertex leaves the value vector unchanged: Despot can still ensure the former upper bound, and removing Despot options cannot decrease Max's value. After fixing all vertices of $D$, the only Despot map available attains the original value vector against all original Tribune strategies, because no Tribune options were ever changed. The total number of trials is at most the number of Despot arcs.

Independently, start again from the original game and repeat the argument with Tribune vertices $T$, restricting each to a single outgoing choice for which the full value vector is preserved. The monotonicity directions are reversed, and the globally optimal positional Tribune map at each step proves that a successful trial exists. Since no Despot choices have been changed in this second process, the resulting Tribune map is globally optimal against all original Despot strategies. In particular, it is important to do these two restrictions independently, rather than choose merely a best response to the previously found Despot map. Shared $T$ vertices retain one actual common response and are handled directly, with no artificial independence assumption.

Both optimal maps are now known, so construct their explicit nonnegative rational round matrix (3), or use its integer-weight scaling. By the reachable-SCC formula there is, for each initial state, a spectral radius of a reachable SCC which is exactly the already computed value. Every such radius is a root of the characteristic polynomial of the full round matrix (the SCC decomposition gives a block-triangular form). Compute that characteristic polynomial in polynomial bit time, for example by determinant interpolation. The enclosing interval obtained by bisection has width less than $\Delta_0/8$ and contains the desired value, with a closed endpoint allowed; by the separation bound it contains no other distinct root of the characteristic polynomial. If desired enlarge it on each side by $\Delta_0/8$ to make the root strictly interior, retaining uniqueness. An integer polynomial and that isolating interval specify the exact algebraic real number, whether or not the root is repeated. No explicit enumeration of strategy matrices or symbolic root factoring of all candidates is required.

Undo the weight scaling by the rational factor from Section 2; multiplying the argument of the output polynomial and dividing the endpoints by that factor gives a polynomial-and-isolating-interval representation for the original values with polynomial bit length. The separately computed strategies remain optimal. This proves all constructive assertions of Theorem A.

**P-hardness.** Reduce the binary monotone circuit value problem, P-complete under deterministic logspace reductions. Give every gate a Despot vertex. At an OR gate there is only one Despot move, leading to a Tribune vertex having two choices of People vertex, each with its sole branching edge to one input gate. At an AND gate there are two Despot choices, each leading to a Tribune vertex with a single choice of People vertex and hence to one input gate. Let false leaves have a unique stationary round of branching multiplicity one. Let true leaves have stationary growth two; with unit edge weights, this is realized by two Despot states, each having its single move through a single Tribune and People vertex, the latter branching once to each of those two states. All other arcs also have unit weight. Acyclicity of the circuit ensures that only finitely many rounds pass before a leaf component is reached. The fixed-initial-state growth rate of an OR gate is the maximum of its inputs' rates and of an AND gate the minimum, either one or two by induction. In the true leaf component the number of compatible paths grows as $2^k$, and in the false leaf as $1^k$. Thus the output value is at least 2 if and only if the monotone circuit evaluates to true. The tripartite graph is nondeadlocking, has size linear in the circuit up to a constant factor, and is constructed in deterministic logspace. Together with the conditional polynomial upper bound this gives the asserted conditional P-completeness even in the unweighted graph model.

## 7. Source scope and historical consequence

Asarin et al. (STACS 2016) introduced entropy games and their independent-row matrix multiplication interpretation; the original free-initial-state value is the maximum over fixed initial states in the extension [AGGG], Proposition 11. Theorem 10 there proves positional determinacy for the extended model, and Theorems 15–16 give polynomial solution algorithms for Despot-free games and a fixed number of significant Despot states. Allamigeon et al. [AGKS] (ICALP 2022 and Information and Computation 2025) develop oracle value-iteration algorithms for entropy games with complexity governed by separation and metric constants, obtaining polynomial complexity for fixed rank in the unweighted case and pseudo-polynomial complexity for binary weighted fixed-rank games. Their conclusion explicitly asks whether fixing the number of significant Tribune states gives a polynomial or pseudo-polynomial algorithm. The present conditional theorem addresses that question and the full unrestricted game simultaneously, with all initial states and exact policy recovery.

The finite-state positional theorem from [AGGG], the Collatz–Wielandt perspective, the spectral separation principle, and the upper/lower feasible certificate existence are credited inputs or elementary specializations of those inputs. The algorithmic contribution is to use the mutually complementary threshold certificates on a single clipped logarithmic map and the new maximum-norm contraction theorem. The gap of that contraction can be exponentially small, but its negative binary logarithm is polynomial, which is exactly the new oracle theorem's permitted parameter. Ordinary forward or value iteration need not have polynomial complexity and is not used to find the two certificates.

The enabling theorem is the reported OpenAI contraction theorem, November 24, 2026, Theorem 8. Its Section 9 gives polynomial algorithms for explicit-action turn-based stochastic mean-payoff games; the entropy-game scores (1) are different and correspond to Kullback–Leibler games with continuous action spaces, as established in [AGGG]. The reduction here addresses this additional nonlinear class, rather than claiming the first finite-action mean-payoff algorithm. All complexity conclusions in this manuscript are conditional on the stated contraction theorem. We neither reprove nor claim independent establishment of that foundational result. We claim no strongly polynomial algorithm, no general joint spectral radius algorithm without independent row structure, and no extension to deadlocking/zero-outgoing-row game conventions; every row is nonzero under the exact standard source assumptions. We do not assert polynomial complexity for arbitrary nonpolyhedral or infinite choices of the two named strategic players.

## References

[ACDDHK] E. Asarin, J. Cervelle, A. Degorre, C. Dima, F. Horn, and V. Kozyakin, *Entropy games and matrix multiplication games*, STACS 2016, LIPIcs 47, 11:1–11:14. https://doi.org/10.4230/LIPIcs.STACS.2016.11

[AGGG] M. Akian, S. Gaubert, J. Grand-Clément, and J. Guillaud, *The operator approach to entropy games*, Theoretical Computer Systems 63 (2019), 1089–1130; arXiv:1904.05151, especially Section 2, Proposition 1, Theorems 9–10, equations (22)–(23), Theorems 15–16, Lemma 27 and Corollary 29. https://arxiv.org/pdf/1904.05151

[AGKS] X. Allamigeon, S. Gaubert, R. D. Katz, and M. Skomra, *Universal complexity bounds based on value iteration for stochastic mean payoff games and entropy games*, Information and Computation 302 (2025), 105236, DOI:10.1016/j.ic.2024.105236; arXiv:2206.09044. https://arxiv.org/pdf/2206.09044 . Earlier conference version ICALP 2022, LIPIcs 229, 110:1–110:20, concluding remarks on significant Tribune states. https://drops.dagstuhl.de/storage/00lipics/lipics-vol229-icalp2022/LIPIcs.ICALP.2022.110/LIPIcs.ICALP.2022.110.pdf

[OAI] OpenAI, *Strongly polynomial linear programming*, reported November 24, 2026 manuscript, Section 8 Theorem 8 (approximation in max norm), conditional input. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Searchable public PDF: https://mathcommunity.github.io/oai-math-revised/papers/Strongly-polynomial-linear-programming-November-24-2026/paper.pdf
