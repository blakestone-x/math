# Succinct polyhedral multiplicative games and independent-row matrix products: exact polynomial-bit optimization

Blake Stone — January 1, 2027

## Abstract

Conditional on the maximum-norm contraction theorem of OpenAI's November 24, 2026 manuscript, we solve finite turn-based multiplicative games in which the owner of each state chooses a nonnegative, nonzero weighted transition row from a compact rational polytope specified by an extended linear formulation. The two players' row sets may have exponentially many vertices and unbounded auxiliary variables. We give a deterministic polynomial-bit algorithm for exact all-initial-state algebraic growth values, threshold decisions, and globally optimal stationary rational row selections. This extends the clipped-logarithmic-contraction technique of our weighted entropy game companion beyond explicit action lists. A coordinate-face deletion procedure recovers an exact basic row without enumerating vertices, and the certificate bounds stay polynomial even when the conceptual one-player systems have exponentially many inequalities. Applications include independent-row-uncertainty matrix multiplication games with both players optimizing over compact rational row polytopes, and post-action rectangular risk-sensitive stochastic control with rational positive multiplicative reward factors. We make no claim for arbitrary matrix families without row independence, simultaneous-move games, or arbitrary transcendental reward multipliers.

## 1. Model and theorem

Let $S=\{1,\ldots,n\}$, with each state owned by Min or Max. The owner at state $i$ chooses a row $a=(a_1,\ldots,a_n)\in U_i\subset\mathbb R^n_{\ge0}\setminus\{0\}$. The set $U_i$ is a nonempty compact rational polytope given by a rational extended linear formulation, or a finite, explicitly listed union of such polytopes. The auxiliary variables of the formulation need not be bounded. Each projected row is nonzero, although coordinates may vanish. All rational coefficients are encoded in binary.

For a history-dependent strategy pair, the finite-horizon weighted path payoff is the sum over compatible successive-state paths of the product of the chosen row entries along the path. The row chosen at a state may depend on its past. In positive-vector coordinates its $k$-stage optimization from terminal vector $\mathbf1$ is the $k$th iterate of
$$
 F_i(X)=\operatorname{ext}_{a\in U_i}a\cdot X,\qquad X\in\mathbb R^n_{>0},
\tag{1}
$$
where the extremum is minimum at Min states and maximum at Max states. A stationary pair chooses one row at each owned state, yielding a fixed nonnegative round matrix $M$. We seek its asymptotic $k$th-root growth rate from each initial state, with lower/upper limiting guarantees against arbitrary history-dependent opposing strategies as in the weighted entropy game model.

**Theorem A.** Assume OpenAI November 24, 2026, Theorem 8 (maximum-norm contraction approximation). Given the above succinct rational input, a deterministic polynomial-bit algorithm computes:

1. for any rational threshold $r$, the whole subset of states with value $v_i\ge r$;
2. exact globally optimal stationary rational row selections for both players against arbitrary opposing strategies, simultaneously from every initial state;
3. an explicit integer polynomial and rational isolating interval specifying each exact algebraic $v_i$.

The threshold problem is conditionally P-complete under deterministic logspace many-one reductions, already with local row choices at most the convex hull of two nonnegative 0–1 rows. The value computation and strategy construction are polynomial in the encoding sizes of the extended linear formulations, not in their numbers of vertices.

The companion *General weighted entropy games in deterministic polynomial time, conditional on the maximum-norm contraction theorem* proves the result for explicit weighted entropy games. The present note extends the proof to succinct continuous polyhedral row choices. In particular the explicit-action algorithm is **not** called on an exponentially expanded game.

## 2. Finite conceptual choices without vertex enumeration

Convert every extended local polyhedron to standard form
$$
 Q=\{z\ge0: Az=b\},
$$
using free-variable splitting and slack variables, with rational affine projection $a=Lz+c$ onto the row coordinates. Each original projected polytope is compact and nonempty. Let $V$ denote the finite set of projected basic feasible solutions (duplicates irrelevant). The projected polytope equals $\operatorname{conv}V$: any linear functional has a finite attained optimum in the compact projection, and the same optimum is attained at a basic feasible solution of the pointed nonnegative standard form. Equality of support functions then gives the result. Boundedness of auxiliary variables is not necessary.

There is a computable integer $H\ge1$, of polynomial numerical magnitude in the total input bit length, such that each coordinate of every projected basic row has reduced numerator and positive denominator of magnitude at most $2^H$. Indeed clear denominators in each extended system, select independent positive-support columns, and apply the determinant bound to their nonsingular basic system. The projection performs only polynomially many rational operations on these uniformly bounded coordinates. No number-of-vertices factor occurs. The same bound applies after imposing any set of constraints $z_j=0$: every basic feasible solution of such a coordinate face is a basic feasible solution of the original standard form, since independence of the positive-support columns is unchanged on adding zero coordinates. Deleting an entire member of a local finite union also retains a subset of the original projected basic choices.

Nonnegativity and nonzero row assumptions imply that all feasible row sums lie in the interval
$$
 \ell:=2^{-H}\ \le \sum_j a_j\ \le U:=n2^H.
\tag{2}
$$
Indeed every projected basic row has some nonzero coordinate, a positive rational number with denominator at most $2^H$. The lower and upper bounds pass to convex combinations and finite unions and persist under nonempty coordinate-face restrictions. This verifies uniform nondeadlock quantitatively, even when auxiliary variables are unbounded.

The finite conceptual game that uses only these projected basic row choices has exactly the same operator (1) because local scores are linear. It is a standard finite weighted entropy game: at a Min state give one Despot action leading to a singleton Tribune move for every possible basic row; at a Max state give a singleton Despot move and all the projected basic rows as Tribune's possible moves. A row is represented by its positive entries as the branching edges. The conceptual graph is finite and nondeadlocking. It can be exponentially large and is never constructed.

The positional existence theorem of Akian–Gaubert–Grand-Clément–Guillaud [AGGG], Theorems 9–10, implies that this finite conceptual game has value vector
$$
 \log v=\lim_{k\to\infty} \frac{f^k(0)}k,\qquad f(x)=\log F(e^x),
\tag{3}
$$
and globally optimal positional row selections at original states. The same applies to every nonempty face-restricted game. The finite conceptual strategies are genuine admissible rows of the original continuous-choice game. When one such row selection is fixed, the remaining player's min/max linear optimization over the entire projected polytope has exactly the same reduced operator as over its projected basic rows. For any histories of the opposing player, the actual finite-horizon weighted path payoffs are bounded on the appropriate side by iterates of this reduced operator: prove by backward induction on the remaining number of rounds, using nonnegative row entries and the appropriate min or max. Thus the reduced-operator limit (3) for an optimal fixed pair gives lower and upper asymptotic guarantees against **all** original row strategies, not just basic-row ones. This proves existence and equality of the continuous and conceptual game values, including all-initial stationary optimality. It also proves that (2) bounds every value.

Consequently each $v_i$ is the growth rate of some fixed rational round matrix of basic rows, and hence is the spectral radius of a reachable strongly connected component of that matrix. The usual reachable-SCC formula, proven in Section 1 of the weighted entropy companion and classical in [AGGG], applies verbatim: upper bound by restricting to all reachable states and Gelfand's formula, lower bound by positive path access to a Perron component. All positive row sets satisfy the same bound (2), so no zero-spectral-radius degeneracy occurs in the game values. Reducible matrices and zero individual coordinates are allowed.

## 3. Uniform local spectral and LP coefficient heights

Unlike the explicit integer-weight entropy game, one must not multiply every conceptual vertex row by a single common denominator. That denominator might require exponentially many bits. Instead any one stationary round matrix of dimension at most $n$ chooses only one projected basic row per state. Clear the denominators in just these rows using their product $D_M\le2^{n^2H}$. The integer polynomial
$$
 P_M(X)=\det(D_M X I-D_M M)
$$
has degree at most $n$ and coefficient height bounded by a common integer of polynomial bit length, for example
$$
 H_{\rm ch}=2^n n!\big(2^{n^2H}(1+2^H)\big)^n .
$$
The real eigenvalues of $M$ are exactly real roots of this polynomial. The size bound covers all conceptual stationary matrices, including after any nonempty coordinate-face or union-member restriction.

As in Section 2 of the weighted entropy companion, multiplying two such polynomials (or one such polynomial and the integer linear threshold polynomial) yields a polynomial of degree at most $2n+1$ and uniformly polynomial-bit coefficients. Cauchy's root bound, the integer nonzero discriminant of the primitive squarefree part, and a bound on all other pairwise root distances provide a computable dyadic $\Delta_0>0$ separating any two distinct roots of stationary matrix polynomials, and for a rational threshold $r$ a dyadic $\Delta_r>0$ separating $r$ from every distinct root. Their negative binary logarithms are polynomial in the input and threshold bit lengths. Explicitly, if the product polynomial has coefficient height at most $Q\ge2$, the distinct roots have modulus at most $1+Q$ and its primitive squarefree part has leading coefficient at most $Q$ by Gauss's lemma. Its discriminant has absolute value at least one, giving the same valid coarse separator smaller than $Q^{-(2n+1)}[2(1+Q)]^{-(2n+1)^2}$ as in the companion. Repeated or shared roots cause no problem.

The second coefficient observation concerns a conceptual one-player sub-/super-eigenvector system at a rational threshold $\lambda$. It may contain one linear inequality per projected basic row, exponentially many. Nevertheless a positive certificate with all coordinates between zero and one can be made uniformly short by appending $u\ge0$, imposing every coordinate at least $u$, and maximizing $u$. Whenever a positive certificate exists, the optimum is positive. The bounded feasible region has a vertex optimizer described by at most $n+1$ independent active inequalities. Each of those inequalities has uniformly polynomial-bit coefficients by the per-basic-row bound and the rational threshold's bit bound. Its denominator determinant therefore has polynomial bit length, **independent of the total number of inequalities**. It follows that a positive normalized certificate can be chosen with every coordinate at least $2^{-B}$ for a computable polynomially bounded integer $B$ using only the dimension and coefficient bound. This is a nonconstructive existence bound; neither the exponential system nor its vertex is computed by the algorithm.

## 4. Threshold classification by the clipped logarithmic contraction

Fix a rational threshold $r$. By (2) thresholds $r\le\ell$ and $r>U$ are trivial. Otherwise take a dyadic $\varepsilon<\min(\ell/8,\Delta_r/8)$ of polynomial negative binary logarithm, and define
$$
 \lambda=r-\varepsilon,\quad \lambda_+=r-\varepsilon/2,\quad
 \lambda_-=r-3\varepsilon/2.
$$
All are positive. Let the unknown high and low regions be
$$
 S_+=\{i:v_i\ge r\},\qquad S_-=\{i:v_i<r\}.
$$
By the separator every high value is strictly greater than $\lambda_+$ and every low value is strictly less than $\lambda_-$. Empty regions need no certificate.

### 4.1. Threshold witnesses

Fix globally optimal basic-row selections $\sigma_*$ for Min and $\tau_*$ for Max in the conceptual game. Both one-player reduced games have escape rate $\chi=\log v$. Taking the recession limit of their logarithmic operators along their iterates $k\chi+o(k)$ yields, respectively,
$$
 \chi_i=\max_{a\in V_i^{\sigma_*}}\max_{j:a_j>0}\chi_j,
 \qquad
 \chi_i=\min_{a\in V_i^{\tau_*}}\max_{j:a_j>0}\chi_j,
\tag{4}
$$
where the permitted conceptual row sets are restricted to the single fixed row at the corresponding fixed player's states, and remain all basic rows at the other states. The formula follows from $\log\sum_j a_je^{k\chi_j+o(k)}=k\max_{j:a_j>0}\chi_j+o(k)$ for a fixed nonzero row, and the finite conceptual collection of rows. It does not assert uniform convergence over an infinite varying action family.

As in the explicit weighted entropy proof, (4) implies that with $\sigma_*$ fixed every available row at each $i\in S_-$ is supported in $S_-$; this remains true for all convex combinations and hence every actual continuous row. The restricted low game has exactly the original low values. With $\tau_*$ fixed, every available row at each $i\in S_+$ has at least one positive coordinate in $S_+$. Restrict those rows to their $S_+$ coordinates, giving a nondeadlocking conceptual finite reduced game. It has growth at least $v_i$ from each high state. For proof, extend any stationary Min row choice on $S_+$ by $\sigma_*$ on $S_-$. The resulting stationary full matrix has the low region closed, and all reachable SCCs in that region have spectral radii strictly below $\lambda_-$. Its growth from each high $i$ is at least $v_i>\lambda_+$ by the optimality of $\tau_*$. Thus some high reachable SCC has radius at least $v_i$ and is reachable without ever entering the closed low region. The truncated high matrix still has that growth. Positional existence in the conceptual restricted high game now proves the assertion for its minimizing player.

By the elementary Collatz–Wielandt maximum/minimum-iterate proof of Section 3.2 in the weighted entropy companion, the high reduced game with escape strictly above $\log\lambda_+$ has a positive sub-eigenvector. The low reduced game with escape strictly below $\log\lambda_-$ has a positive super-eigenvector. Since each reduced game is one-player, these inequalities are linear after exponentiating:
$$
 a\cdot X\ge\lambda_+X_i
 \quad(i\in S_+,\ \text{every available high row with }\tau_* \text{ fixed}),
$$
and
$$
 a\cdot Y\le\lambda_-Y_i
 \quad(i\in S_-,\ \text{every available low row with }\sigma_* \text{ fixed}).
$$
Here high rows are restricted to $S_+$ and low rows already supported in $S_-$. It suffices to quantify over their conceptual basic rows since the inequalities are linear. The LP bit bound of Section 3 gives a common polynomially bounded $B\ge1$ and normalized logarithmic certificates $h_i=\log X_i$ on $S_+$ and $k_i=\log Y_i$ on $S_-$ with both in $[-B,0]$.

### 4.2. A single succinct contraction reveals the partition

Set $R=4B+4$ and choose a positive dyadic $\alpha\le1/2$ satisfying $\alpha R\le\varepsilon/(4U)$. Both $R$ and the negative binary logarithm of $\alpha$ are polynomially bounded. On $[-R,0]^n$ define
$$
 G_\alpha(x)=\operatorname{clip}_{[-R,0]}\big(f((1-\alpha)x)-\log\lambda\ \mathbf1\big).
\tag{5}
$$
The logarithmic operator $f=\log F(e^x)$ is monotone and additively homogeneous by (1), hence nonexpansive in max norm. Thus (5) is monotone and an $(1-\alpha)$-contraction on the cube.

Define $x^-$ to equal $h_i$ on $S_+$ and $-R$ on $S_-$. Using the high sub-eigenvector, fixing Max where needed, nonnegative extra terms from $S_-$, and $(1-\alpha)x^-\ge x^-$, we get
$$
 f_i((1-\alpha)x^-)-\log\lambda \ge h_i+\log(\lambda_+/\lambda)>h_i
 \quad(i\in S_+).
$$
Clipping leaves the result at least $h_i$, and leaves the low coordinates at least $-R$, so $G_\alpha(x^-)\ge x^-$. Define $x^+$ to be 0 on $S_+$ and $-R+B+k_i$ on $S_-$. Fix Min where needed and use closure of low rows, the low super-eigenvector, and $(1-\alpha)x_j^+\le x_j^++\alpha R$ to obtain
$$
 f_i((1-\alpha)x^+)-\log\lambda
 \le x_i^++\log(\lambda_-/\lambda)+\alpha R\le x_i^+
 \quad(i\in S_-).
$$
The last inequality follows from $\log(\lambda/\lambda_-)\ge\varepsilon/(2\lambda)\ge\varepsilon/(2U)$. Clipping preserves this upper bound and gives all high coordinates at most 0. Thus $G_\alpha(x^+)\le x^+$. Empty high or low sets are handled by the generic all-floor or all-zero barrier. Monotone convergence of contraction iteration brackets the unique fixed point $x^*$:
$$
 x_i^*\ge -B\quad(i\in S_+),\qquad
 x_i^*\le -3B-4\quad(i\in S_-).
\tag{6}
$$

The only computational input to (5) is the original succinct row formulation. For any dyadic $x\in[-R,0]^n$, approximate its needed exponentials to a rational vector $Z$ with sufficiently small coordinatewise absolute error. Every possible row score at the exact exponentials is at least $\ell e^{-R}>0$ and at most $U$. The linear objectives at the approximate $Z$ have errors at most $U\|Z-e^{(1-\alpha)x}\|_\infty$ uniformly over all rows. Evaluate their extrema over each local extended formulation by ordinary rational LP, taking the finite union's appropriate extremum. Approximate the logarithms and $\log\lambda$ with errors small enough for the requested precision in (5). All this is polynomial bit time: the needed extra precision is bounded by a polynomial in $R,H,\log U$ and the requested precision index, since $\ell=2^{-H}$ and $R$ is polynomial in the input. The lower bound prevents a log of zero, even if particular row coordinates vanish. Rational LP solves the linear scores exactly at the rational approximate vector, so approximating the exponentials has no optimization-complexity overhead.

Conjugate (5) affinely onto $[-1,1]^n$ and round replies with the prescribed dyadic precision. OpenAI Theorem 8 accepts exactly this oracle, with contraction gap $\alpha=2^{-b}$ of polynomial unary index $b$. A constant original-coordinate error less than 1 costs only polynomial precision and runtime. Equation (6) identifies $S_+$ exactly by thresholding those approximate coordinates at $-2B-2$.

The proof is identical in mathematical structure to the explicit weighted entropy companion, but uses the uniform local coefficient-height bounds and **linear optimization over the extended input** rather than enumeration of explicit rows. Neither the conceptual finite game, the unknown threshold partition, nor the possibly exponential one-player LP certificates are constructed by the algorithm. This proves Theorem A's exact threshold assertion, including equality.

## 5. Exact row recovery by coordinate-face deletion

Use the threshold algorithm to enclose every state value in a rational interval of width less than $\Delta_0/8$ by bisection on $[\ell,U]$. Every bisection uses polynomial-bit thresholds and the number of steps is polynomial. As in the weighted entropy companion, comparing midpoint approximations for two games at cutoff $\Delta_0/2$ is an exact equality test for their values: errors for equal values sum to at most $\Delta_0/4$, whereas distinct values differ by more than $\Delta_0$ before errors. The common separator applies to every game obtained by deleting union members or imposing feasible coordinate faces, since these operations retain only original conceptual projected basic rows.

We first construct Min's globally optimal row choices. Leave all Max local sets unrestricted throughout this process. If a Min state has a finite union of polytope choices, try retaining each member alone and keep the first whose restriction preserves the entire original value vector. There is a successful member because the current conceptual game has a globally optimal stationary Min row, attained at a projected basic point from one member. Keeping that member retains the strategy; Min cannot improve its value by removing its own options, while the retained optimal row selection still guarantees the former upper vector against all Max strategies. Thus the entire value vector stays equal. Repeat at every Min state as needed. At this stage each Min state has a single selected standard-form extended system.

Process the coordinates of each such nonnegative standard-form variable vector $z$. For a coordinate $j$ not yet treated, tentatively impose
$$
 z_j=0 .
\tag{7}
$$
If the resulting local extended polyhedron is nonempty and the entire restricted game's value vector still equals the original one, retain the restriction; otherwise leave that coordinate unconstrained. Nonemptiness is checked by rational LP. All remaining local projections are compact and nonzero-row, inherited from the original set. Repeat for every coordinate at every Min state. At every retained step the complete value vector is exactly preserved, by the equality test. The number of trials is at most the total number of input variables plus the originally listed union members.

**Why the final extended polyhedron is a singleton.** Consider a globally optimal Min strategy in the final conceptual game. Such a strategy exists by Section 2 and its selected row at each Min state can be represented by a basic feasible solution $z^*$ of that state's final extended system. Suppose some coordinate $j$ which survived our process (not fixed to zero) has $z_j^*=0$. At the earlier trial for that coordinate, the entire final optimal Min selection was feasible: all subsequently retained restrictions only shrank the sets, and the same chosen rows satisfy the tentative additional zero in (7). Max's choices were never restricted. Thus this feasible Min selection at the earlier trial guarantees the final value vector, which equals the original value vector, against every original Max strategy. Conversely restricting only Min's own choices cannot decrease the game value. The earlier trial therefore preserved the entire original value vector, and its local system was nonempty because it contains that basic witness. The algorithm would have retained (7), a contradiction.

Hence every surviving coordinate is strictly positive in $z^*$. A standard-form basic feasible solution has linearly independent columns of $A$ corresponding to its positive support. To see this, a dependence would allow a nonzero displacement supported on positive coordinates with both signs feasible for sufficiently short steps, contradicting extremality. This characterization also holds after zero-face restrictions, by deleting the fixed-zero columns. Thus all the surviving columns are linearly independent. Any feasible extended vector in the final face must solve $A_J z_J=b$ on exactly that surviving column set $J$, and, because these columns are independent, the solution is unique. There is a solution by construction; compute it by exact Gaussian elimination or bounded rational LP and project to the actual row. This proves the singleton assertion.

This argument explicitly permits multiple basic feasible solutions projecting to the same optimal row, and unbounded auxiliary variables in the original formulation. It does not require the chosen projected row to be a vertex of the projection. The hypothetical final basic representation was enough to show every unremoved coordinate must be positive. If there were another basic representation with a zero coordinate causing no change in the optimal row, that earlier zero trial would instead have been retained, exactly as desired.

The resulting single chosen row at every Min state is globally optimal against the original Max player: its singleton restriction preserved the entire game value and Max was never restricted. All rational coordinates have polynomial bit size by the per-basic-row bounds of Section 2.

Now independently restart from the original input and perform the reversed optimization for Max states (all Min choices remain untouched). Removing Max choices cannot increase the value; a retained global Max policy guarantees the old lower vector. The same face argument shows that every final relevant extended polyhedron is a singleton, yielding a globally optimal stationary Max selection against the original Min player. It is essential to restart for the second player rather than compute only a best response to the fixed first player.

This exact row-recovery algorithm makes polynomially many calls to the polynomial-time threshold and whole-value-vector approximation routines. It never searches an exponentially long list of vertices. All restrictions use original variables and coefficient lengths (adding zeros), and all conceptual selected rows retain the uniform separation bound.

With both optimal rational selections, form the explicit $n$-square round matrix $M$ and its cleared integer characteristic polynomial $P_M$ as in Section 3. Every value $v_i$ is the Perron root of a reachable SCC of this matrix, hence a root of $P_M$. The interval already obtained by bisection to less than $\Delta_0/8$ identifies that root uniquely; if desired enlarge each endpoint by $\Delta_0/8$ to put the root in its strict interior. Repeated roots cause no ambiguity since distinct roots are separated. This gives the claimed exact algebraic output.

For P-hardness reduce monotone circuit value by giving Max the OR vertices and Min the AND vertices, each local row set the convex hull of the two deterministic unit successor rows. Input gates absorb in growth-one or growth-two components: growth one is a single unit self-loop, and growth two can use two states each with a single fixed 0–1 row having two positive successor entries (both states), yielding row sum two. The acyclic internal circuit graph has finite transient depth. Consequently every gate has value 1 or 2 and this value is the OR maximum or AND minimum of its input values, with the correct terminal labels. The threshold 2 at the output decides the circuit. This is a deterministic logspace construction with local polytopes having at most two explicitly described rows, and proves the conditional P-completeness assertion of Theorem A.

## 6. Application: independent-row-uncertainty matrix multiplication games

Let $\mathcal A$ be a compact rational independent-row family of nonnegative $d\times t$ matrices, and $\mathcal B$ a compact rational independent-row family of nonnegative $t\times d$ matrices. Concretely each row of each family ranges independently over a nonempty compact projected rational polytope of nonzero rows, specified by an extended formulation (finite unions are allowed). Min selects matrices in $\mathcal A$ and Max selects matrices in $\mathcal B$. Given the time-varying sequence $A_1,B_1,A_2,B_2,\ldots$, define the payoff from coordinate $i$ after $k$ rounds to be
$$
 (A_1B_1A_2B_2\cdots A_kB_k\mathbf1)_i.
\tag{8}
$$
We optimize its asymptotic $k$th-root growth rate with the same upper/lower limiting convention, allowing arbitrary matrix histories. This is the independent-row structural subclass of matrix multiplication games of Asarin et al. [ACDDHK] and [AGGG], Section 4.2, now with succinct rational polyhedral alternatives rather than explicitly enumerated ones.

Construct a turn-based row game on $D\sqcup T$, with the $d$ states of $D$ owned by Min choosing the rows of $\mathcal A$ to $T$, and the $t$ states of $T$ owned by Max choosing the rows of $\mathcal B$ to $D$. These are nonzero rational polyhedral row sets. Its squared operator on $D$ is
$$
 F^{(2)}(X)=
 \left(\min_{a_i\in A_i} a_i\cdot
       \big(\max_{b_j\in B_j} b_j\cdot X\big)_{j\in T}\right)_{i\in D},
$$
where $A_i,B_j$ denote the local row sets. This is precisely the two-stage row-independent dynamic operator. A stationary row pair in the doubled game selects complete matrices $A_*,B_*$. The one-round growth values on $D$ for (8) are the squares of the doubled game's per-stage growth values. Thus Theorem A computes them exactly, and returns rational matrices $A_*,B_*$ in their prescribed sets without vertex enumeration. Algebraic values can be squared exactly by ordinary polynomial operations with root isolation, or simply by computing the characteristic polynomial of the explicit rational product $A_*B_*$ and squaring the enclosing positive half-step intervals (refining the bisections as necessary to distinguish its polynomial's roots). The polynomial bit bounds of these operations follow from those of Section 3 and the polynomial bit sizes of the explicit computed matrices.

The returned stationary matrices are also optimal against arbitrary time-varying global matrix choices in (8), not just row-by-row history choices. For the Min guarantee fix $A_*$ at every round. Each $A_*B X$ for nonnegative $X$ is coordinatewise at most the corresponding one-round fixed-Min operator, because the rows of $\mathcal B$ can be maximized independently and $A_*$ has nonnegative entries. Backward composition gives the same upper inequality for every finite product against any sequence of Max choices. Taking the upper growth limit and using the reduced game's escape rate proves the upper guarantee. Fixing $B_*$ and reversing the inequalities gives the lower guarantee for arbitrary Min choices. This argument is pathwise in the sequence of chosen matrices, so it also bounds histories or randomized matrix choices whenever those payoffs are interpreted through such sequences.

In particular, with the global initial-coordinate convention, the two-stage spectral saddle is attained:
$$
 \min_{A\in\mathcal A}\max_{B\in\mathcal B}\rho(AB)
 =\max_{B\in\mathcal B}\min_{A\in\mathcal A}\rho(AB)
 =\rho(A_*B_*).
$$
Indeed for a fixed matrix pair the maximum over initial coordinates of its growth rates equals its spectral radius. The uniform coordinatewise optimality above yields the two spectral inequalities for all $A,B$; equality follows by using the computed pair. The saddle identity is a classical feature of independent-row families, while the new conclusion here is its exact polynomial-bit computation for succinct rational polyhedral row sets conditional on the contraction theorem. No arbitrary coupled matrix-set or joint spectral radius claim follows.

## 7. Application: robust rational risk-sensitive stochastic control

Consider a finite robust control model. The controller first chooses an explicitly listed action $a$ at state $i$. Nature then chooses a transition row $p$ from a nonempty rational projected polytope in the probability simplex, independently of all other state-action choices. On transition to state $j$ the positive factor $c_{ia,j}$ is multiplied into the path payoff, and the total criterion is the asymptotic expected-product growth rate. Assume the factors are explicitly given positive **rational** numbers. The robust one-stage multiplicative operator is
$$
 F_i(X)=\max_{a}\min_{p\in U_{ia}}\sum_j p_j c_{ia,j}X_j.
\tag{9}
$$
The row set $(p_jc_{ia,j})_j$ is a compact rational polyhedral projection of nonzero nonnegative rows, with its original extended description preserved by a diagonal linear map. Encode the two successive choices by a doubled turn-based row game: a controller state chooses the deterministic row to its selected state-action state, and there nature chooses the multiplicative weighted row to the next controller state. Theorem A gives the exact algebraic growth rate (the square of the per-stage rate of this doubled game) and globally optimal stationary controller and nature strategies in polynomial bit time. The actual two-stage weighted path sum is its expected product of factors under the chosen transition probabilities, so the upper/lower guarantees are the genuine robust expected-product guarantees. A logarithmic long-run risk-sensitive utility is the logarithm of the computed algebraic growth rate, or a fixed scaling of it according to the chosen convention, and can be approximated to arbitrary binary precision; we do not call that logarithm a rational or algebraic number in general.

This application includes arbitrary rational polyhedral transition uncertainty of the stated post-action rectangular kind. It is not a result for arbitrary real exponentials of rational additive rewards unless the resulting factors are given in a representation to which a separate height/separation analysis applies. Nor does it cover simultaneous-move action coupling or nonrectangular global uncertainty. It connects the weighted entropy-game structure to the risk-sensitive control antecedents identified in [AGGG], Section 1, extending the exact algorithm to continuous but succinct rational row choices.

## 8. Scope and attribution

The finite weighted entropy game companion establishes, conditional on OpenAI Theorem 8, the all-initial-state algorithm for the explicit finite-action model of [AGGG]. The current extension changes the encoding and action spaces materially: the allowed row sets may have exponentially many projected basic choices and arbitrary rational linear auxiliary descriptions. The two additional proof mechanisms are the uniform local spectral/certificate height estimates (without a global vertex denominator) and exact optimal-row recovery by coordinate-face deletion. Both are required to avoid expansion of the conceptual finite game.

Asarin et al. [ACDDHK] established independent-row entropy and matrix multiplication game structures and positional/spectral saddle foundations. Akian et al. [AGGG], Theorems 9–10 and Section 4.2, provide positional determinacy, value iteration, and the link with independent-row matrices and risk-sensitive control; their explicit finite weighted results are credited throughout. Allamigeon et al. [AGKS] provide separation- and metric-dependent value-iteration bounds, with restricted-rank complexity results. The present polynomial binary algorithm does not assert a new saddle existence theorem for finite entropy games or a new unrestricted joint spectral radius theorem. It computes the precise succinct independent-row model using the reported contraction theorem as a conditional input. No strongly polynomial bound, arbitrary zero-row convention, or general nonlinear action-space result is asserted.

## References

- [ACDDHK] E. Asarin, J. Cervelle, A. Degorre, C. Dima, F. Horn, V. Kozyakin, *Entropy games and matrix multiplication games*, STACS 2016, LIPIcs 47, 11:1–11:14. https://doi.org/10.4230/LIPIcs.STACS.2016.11
- [AGGG] M. Akian, S. Gaubert, J. Grand-Clément, J. Guillaud, *The operator approach to entropy games*, Theoretical Computer Systems 63 (2019), 1089–1130, especially Theorems 9–10 and Section 4.2. https://arxiv.org/pdf/1904.05151
- [AGKS] X. Allamigeon, S. Gaubert, R. D. Katz, M. Skomra, *Universal complexity bounds based on value iteration for stochastic mean payoff games and entropy games*, Information and Computation 302 (2025), 105236. https://arxiv.org/pdf/2206.09044
- [OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Theorem 8, conditional input. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026
- Companion, *General weighted entropy games in deterministic polynomial time, conditional on the maximum-norm contraction theorem*, January 1, 2027, Sections 2–6. The explicit-game clipping argument and positional source inputs are reused with attribution.
- Related companion, *Polynomial-time Blackwell, mean-payoff, and parity optimization for succinct rational robust Markov decision processes*, January 1, 2027. This uses the same enabling theorem but a different additive parametric Bellman mechanism.
