# Arbitrarily nested least and greatest fixed points in polynomial oracle time, conditional on the maximum-norm contraction theorem

Blake Stone — January 1, 2027

## Abstract

We prove a deterministic polynomial-query algorithm for the general nested monotone Boolean fixed-point problem of Arnold, Niwiński and Parys (CSL 2021, Problem 1.1), conditional on the maximum-norm contraction oracle theorem reported in OpenAI's November 24, 2026 manuscript. The alternation depth is unrestricted, the input monotone map is a black box, and the number of oracle evaluations and bit operations outside the oracle is polynomial in the Boolean dimension and nesting depth. The earlier universal-tree method yields quasipolynomial query bounds. We do not use or enumerate universal trees. Our general mechanism compiles arbitrarily nested least and greatest fixed points of maximum-norm nonexpansive, monotone integer-grid maps into a single contraction. Oppositely directed anchored perturbations have geometrically decreasing magnitudes and one-sided compensating offsets. The latter guarantee the correct extremal sign at the exact grid solution and prevent a recursive inverse-contraction error blowup. The construction extends to arbitrary explicitly presented finite lattices, and to more economical join-generating embeddings when available. The result is conditional and does not assert that the exact black-box query complexity is known up to constant factors.

## 1. Source problem and conditional input

For $n,d\ge1$, let $\mathbb B^n=\{0,1\}^n$ be the Boolean lattice with coordinatewise order. Let
$$
 f:(\mathbb B^n)^d\longrightarrow\mathbb B^n
$$
be an arbitrary monotone map known only via queries. Let $\theta_i\in\{\mu,\nu\}$, where $\mu$ denotes the least fixed point and $\nu$ the greatest fixed point. The problem is to evaluate
$$
 \theta_d x_d.\ \theta_{d-1}x_{d-1}.\cdots
 \theta_1 x_1.\ f(x_1,\ldots,x_d).
\tag{1}
$$
No bound on the number of alternations is assumed. Fixed points are successively evaluated from the innermost binding to the outermost, as functions of the remaining parameters.

Arnold, Niwiński and Parys [ANP], CSL 2021, formulate exactly (1) and name the black-box query question Problem 1.1, PDF p.1. Their introduction states a previously known absolute lower bound of order $n^2/\log n$ in the presence of an alternation, due to Parys [P]. Their new upper bound is quasipolynomial in the dimension and arity, and their additional quasipolynomial lower bound applies specifically to the universal-tree-based class of algorithms studied there, not to all black-box algorithms (their introduction, PDF pp.2–3). Hausmann and Schröder [HS] give a related quasipolynomial method for systems of fixed-point equations over finite lattices. These are the precise algorithmic antecedents; ordinary finite-state parity games are only a special case.

Our conditional input is Theorem 8 of OpenAI, *Strongly polynomial linear programming*, November 24, 2026 [OAI], Section 8: a maximum-norm contraction on $[-1,1]^N$ (equivalently on $[0,1]^N$ by affine conjugacy) with contraction factor at most $1-2^{-b}$ and a dyadic evaluation oracle is solvable to maximum-norm error $2^{-k}$ using a deterministic algorithm polynomial in dimension, $b$, $k$, including all query and answer bits (actual PDF p.38). The oracle accepts a dyadic point in the cube and a requested precision $m$, and returns a dyadic point in the cube with $m$ fractional bits and maximum-norm error at most $2^{-m}$. We use its general oracle theorem, not simply an explicit-action mean-payoff or parity game algorithm. Every polynomial computational assertion below is conditional on that reported theorem. We do not supply a proof or independent validation of [OAI].

**Theorem A (black-box nested fixed points).** Conditional on [OAI], Problem 1.1 of [ANP] has a deterministic polynomial-query solution: for every monotone Boolean-lattice map in (1), one computes the exact Boolean output using $\operatorname{poly}(n,d)$ evaluations of $f$ and $\operatorname{poly}(n,d)$ bit operations outside its evaluation oracle. If $f$ is supplied by a polynomial-time evaluation routine, the complete algorithm takes polynomial bit time. The result holds for an arbitrary alternation pattern, and computes more generally the exact nested solution of systems of monotone Boolean-lattice equations with separate block maps.

The proof rests on an abstract numerical theorem, presented first. Its usefulness is that a number of fixed-point problems whose values naturally lie on a numerical grid can be solved without a Boolean unfolding.

## 2. General nested nonexpansive grid systems

Let $r\ge1$ be the number of blocks, of respective dimensions $m_1,\ldots,m_r\ge1$; put $N=\sum_{i=1}^r m_i$. For an integer $B\ge1$, let
$$
 I_i=[0,B]^{m_i},\qquad I=\prod_{i=1}^r I_i,\qquad
 \Lambda_i=I_i\cap\mathbb Z^{m_i}.
$$
Every norm below is the maximum norm, including on products. Suppose that
$$
 F_i:I\longrightarrow I_i\quad(1\le i\le r)
\tag{2}
$$
is monotone for the coordinatewise order, nonexpansive jointly in all its arguments, and maps every full integer-grid tuple into $\Lambda_i$. The input includes an evaluation oracle for these maps on dyadic queries to arbitrary requested dyadic precision, their block dimensions, $B$ in binary, and a type $\eta_i\in\{\mu,\nu\}$ for each block.

The blocks are ordered from OUTERMOST ($i=1$) to INNERMOST ($i=r$). Define the nested solution functions recursively for arbitrary real parameters $p=(x_1,\ldots,x_{i-1})$ in their respective boxes. The empty tuple $U_{r+1}(p,u)$ denotes the unique solution of the zero-block problem. Given $U_{i+1}$ define
$$
 h_i^p(u)=F_i(p,u,U_{i+1}(p,u)),\qquad u\in I_i.
\tag{3}
$$
Let $v_i(p)$ be the least fixed point of $h_i^p$ if $\eta_i=\mu$, and its greatest fixed point if $\eta_i=\nu$. Then define the solution tuple of all remaining blocks by
$$
 U_i(p)=\bigl(v_i(p),U_{i+1}(p,v_i(p))\bigr).
\tag{4}
$$
Thus $U_1(\varnothing)$ is the exact full nested system solution. This is the usual elimination semantics of an ordered mixed least/greatest fixed-point equation system, with the outermost variable last eliminated.

**Theorem B (arbitrary-depth anchored contraction).** Under the above hypotheses, conditional on [OAI], $U_1(\varnothing)$ is computable exactly with polynomially many bit operations and polynomially many oracle calls, in $N+r+\log(B+1)$ and the cost of evaluating the input maps at polynomial-bit queries and precisions. More precisely, one simultaneous contractive map on $I$ suffices. Its contraction modulus has binary logarithm $O(r\log((N+1)(B+1)))$ and its coefficients have bit length of the same order. The final output is an integer-grid tuple. No inner fixed-point solving is required during an evaluation of this simultaneous map.

The requirement of nonexpansiveness in the maximum norm is joint, not just separate in individual arguments. The grid-preserving hypothesis is substantive: the theorem is not a general algorithm for arbitrary continuous monotone maps with irrational fixed points. A common rational grid of polynomial-bit denominator can be handled by rescaling all coordinates to integers.

### 2.1. Extremal fixed points and their parameter regularity

We first justify the recursion for every real parameter tuple and establish an important structural fact.

**Lemma 1.** Each $U_i$ is monotone and nonexpansive as a function of all its real parameters jointly. If the parameters are integer-grid tuples, its output is an integer-grid tuple.

Proof by descending induction. Assume these assertions for $U_{i+1}$. Equation (3) is jointly monotone and nonexpansive in $(p,u)$, since
$$
 \|(p,u,U_{i+1}(p,u))-(p',u',U_{i+1}(p',u'))\|_\infty
 \le\max(\|p-p'\|_\infty,\|u-u'\|_\infty).
\tag{5}
$$
For fixed $p$, start iterating $h_i^p$ either at the bottom $a_i=0$ (type $\mu$) or the top $a_i=B\mathbf1$ (type $\nu$). Monotonicity gives a coordinatewise monotone bounded sequence, which converges in finite dimension. By continuity its limit is a fixed point, and by comparison with every fixed point it is the selected extremum. This proves existence for arbitrary real parameters. If $p\le p'$, induction on the iterate gives ordered iterates, hence ordered limits. If $\|p-p'\|_\infty\le e$, the corresponding iterates from the same anchor differ by at most $e$, using joint nonexpansiveness at each step, hence so do their limits. The tuple (4) inherits these bounds via (5).

For integer-grid $p$, the induction hypothesis makes (3) preserve $\Lambda_i$. Each strict step of the selected monotone iteration changes the integer sum of its block coordinates by at least one. That sum has total range $m_i B$. Thus stationarity occurs by
$$
 K_i=m_iB+1.
\tag{6}
$$
The selected fixed point is on the grid, so (4) is too. This completes the induction.

In particular, we may take a single bound $K=NB+1$ on the number of anchored iterations for EVERY block at EVERY integer-grid parameter. Its binary logarithm is polynomially bounded even if the numerical value $B$ is exponentially large. No analogous iteration bound is needed at noninteger parameters.

## 3. A single simultaneous contraction

We now prove Theorem B. For each block let
$$
 a_i=\begin{cases}0,&\eta_i=\mu,\\ B\mathbf1,&\eta_i=\nu,\end{cases}
 \qquad
 \sigma_i=\begin{cases}-1,&\eta_i=\mu,\\ +1,&\eta_i=\nu.\end{cases}
$$
Here and below vector anchors have their block's dimension. Put $\epsilon_1=1/8$. For an explicit dyadic number $\kappa$ satisfying $0<\kappa\le 1/(16K)$ and $-\log_2\kappa=O(\log(K+1))$, set
$$
 \epsilon_i=\epsilon_1\kappa^{i-1},\quad
 \delta_i=\begin{cases}\epsilon_{i+1},&i<r,\\0,&i=r.\end{cases}
\tag{7}
$$
Choose dyadic $0<\alpha_i\le\epsilon_i/(8BK)$ with
$$
 \log_2(1/\alpha_i)=O(i\log(K+1)+\log(B+1)).
\tag{8}
$$
For example choose the largest dyadic power of two within that upper bound. Define the full map
$$
 G_i(x)=\operatorname{clip}_{[0,B]}
     \bigl((1-\alpha_i)F_i(x)+\alpha_i a_i+
                  \sigma_i\delta_i\mathbf1\bigr),
 \qquad G=(G_1,\ldots,G_r).
\tag{9}
$$
Clipping applies coordinatewise. Every $G_i$ is monotone in all coordinates and has Lipschitz constant at most $1-\alpha_i$ in their joint maximum norm. Hence $G$ maps $I$ to itself and is a contraction with factor at most $1-\min_i\alpha_i$, without any assumption that the blocks are uncoupled.

With arbitrary fixed real outer parameter $p=(x_1,\ldots,x_{i-1})$, the subvector of (9) restricted to blocks $i,\ldots,r$ is likewise a contraction of their product box. Denote its unique simultaneous fixed point by $\widetilde U_i(p)$. In particular $\widetilde U_1(\varnothing)$ is the fixed point to be computed. The same Picard-iteration comparison used in Lemma 1 shows that every $\widetilde U_i$ is monotone and nonexpansive jointly in its real outer parameters. Indeed, start both simultaneous iterations at the same fixed initial tuple; if the parameter difference is at most $e$ and the current iterate difference is at most $e$, each block's next difference is at most $(1-\alpha_j)e\le e$. Both iterations converge by the contraction theorem. This proves the desired parameter regularity for all real inputs.

Observe the elimination identity for the simultaneous contraction:
$$
 \widetilde U_i(p)
 =\bigl(\widetilde v_i(p),
          \widetilde U_{i+1}(p,\widetilde v_i(p))\bigr),
\tag{10}
$$
where $\widetilde v_i(p)$ is the unique fixed point of
$$
 g_i^p(u)=\operatorname{clip}_{[0,B]}
 \bigl((1-\alpha_i)F_i(p,u,\widetilde U_{i+1}(p,u))
            +\alpha_i a_i+\sigma_i\delta_i\mathbf1\bigr).
\tag{11}
$$
The parameter regularity just proved makes (11) a monotone contraction with factor at most $1-\alpha_i$. Conversely combining its fixed point with the unique inner simultaneous fixed point solves all remaining equations (9), so (10) holds by uniqueness. Equation (10) is used only for analysis, not as a recursive computation.

### 3.1. One-sided compensation and the error across arbitrary nesting

We prove by descending induction that, for EVERY integer-grid outer parameter $p$,
$$
 \|\widetilde U_i(p)-U_i(p)\|_\infty\le\epsilon_i.
\tag{12}
$$
For the empty inner tuple the error is zero. Assume (12) for block $i+1$, and fix a grid parameter $p$ for block $i$. Write $h=h_i^p$, $g=g_i^p$, $v=v_i(p)$, and $\widetilde v=\widetilde v_i(p)$. By Lemma 1, $v$ is a grid point. At each grid test point $u\in\Lambda_i$ the induction hypothesis and the joint nonexpansiveness of $F_i$ give
$$
 \|F_i(p,u,\widetilde U_{i+1}(p,u))-h(u)\|_\infty\le\delta_i
\tag{13}
$$
(the last block has no inner tuple and $\delta_r=0$). Consequently,
$$
 \|g(u)-h(u)\|_\infty\le B\alpha_i+2\delta_i
 \quad\hbox{for each }u\in\Lambda_i .
\tag{14}
$$
Clipping cannot increase the discrepancy because $h(u)\in I_i$.

More importantly, (13) gives an ORDER inequality at the exact extremal grid point $v$. If its type is $\nu$, then using $h(v)=v$ and $a_i=B\mathbf1$,
$$
 (1-\alpha_i)F_i(p,v,\widetilde U_{i+1}(p,v))
     +\alpha_i B\mathbf1+\delta_i\mathbf1
 \ \ge\ (1-\alpha_i)(v-\delta_i\mathbf1)
       +\alpha_i B\mathbf1+\delta_i\mathbf1
 \ \ge\ v .
\tag{15}
$$
After clipping the inequality persists. Thus $g(v)\ge v$. For type $\mu$, the analogous upper estimate with $a_i=0$, $-\delta_i$ gives $g(v)\le v$. Monotonicity and convergence of the contraction show in the two cases that respectively
$$
 v\le \widetilde v\le a_i
 \quad\hbox{or}\quad a_i\le\widetilde v\le v .
\tag{16}
$$
Notice the purpose of the compensating offset: an inner approximation can have either sign because its own fixed-point type may be opposite. A bare anchored averaging term need not preserve (15), especially at a coordinate sitting exactly at its boundary. The signed offset makes the order comparison independent of that complication.

Consider now the two iterations for precisely $K$ steps starting from the anchor $a_i$. The true iterates $h^j(a_i)$ are grid points and $h^K(a_i)=v$ by Lemma 1. At each step use nonexpansiveness of $g$ and (14) at the TRUE iterate, not at the possibly noninteger perturbed iterate. Inductively,
$$
 \|g^K(a_i)-h^K(a_i)\|_\infty
      \le K(B\alpha_i+2\delta_i).
\tag{17}
$$
Since $\widetilde v$ is fixed and lies on the appropriate side of the anchor, monotonicity places $g^K(a_i)$ on the opposite side of $\widetilde v$ from $v$. For instance for $\nu$,
$$
 v\le \widetilde v\le g^K(a_i);
$$
all inequalities reverse for $\mu$. Thus
$$
 \|\widetilde v-v\|_\infty\le K(B\alpha_i+2\delta_i)
 \le\epsilon_i/4
\tag{18}
$$
by (7)–(8), also for the last block.

Finally the other coordinates in (10)–(4) differ in norm by at most
$$
 \begin{split}
 &\|\widetilde U_{i+1}(p,\widetilde v)-U_{i+1}(p,v)\|_\infty\\
 &\quad\le
 \|\widetilde U_{i+1}(p,\widetilde v)-\widetilde U_{i+1}(p,v)\|_\infty
 +\|\widetilde U_{i+1}(p,v)-U_{i+1}(p,v)\|_\infty\\
 &\quad\le\|\widetilde v-v\|_\infty+\delta_i\le\epsilon_i.
 \end{split}
\tag{19}
$$
Here the first term uses the nonexpansiveness of the approximate solution map for arbitrary REAL parameters, while the second uses the induction hypothesis only at the integer grid parameter $(p,v)$. This distinction avoids imposing an unavailable finite-iteration bound for noninteger outer parameters. Equations (18)–(19) prove (12).

### 3.2. Bit complexity

The coefficients and contraction log-modulus in (7)–(9) have bit length $O(r\log(K+1)+\log(B+1))$; in particular their exponents grow linearly, not exponentially, with the full alternation depth. Normalize the box to the unit cube by $x=Bz$. The resulting map is an evaluation-oracle contraction in the exact [OAI] setting. Each query is answered by evaluating the $r$ maps $F_i$ at the same dyadic point $x$, to appropriately increased precision, then performing the elementary dyadic operations in (9) and rescaling by $B$. There is no subordinate fixed-point computation in this oracle. All additional bit lengths and precision exponents are polynomial in the listed input lengths. The conditional algorithm therefore gives the unscaled fixed point of (9) to maximum-norm error less than $1/8$ using a polynomial number of such queries. By (12) with $i=1$, its distance from $U_1(\varnothing)$ is at most another $1/8$. Each coordinate of the true tuple is integral, so nearest-integer rounding recovers it exactly without ties.

The crucial difference from recursively computing approximate fixed points is that (17) accumulates only $K$ local errors and (15) preserves the selected order. It never introduces a factor $1/\alpha_i$ multiplying a subordinate oracle error. The result remains polynomial with unrestricted nesting depth. This proves Theorem B.

## 4. Exact Boolean black-box extension and Problem 1.1

We now construct the needed nonexpansive evaluation oracles for arbitrary Boolean black boxes, even when compressed monotone circuit representations are unavailable.

**Lemma 2 (threshold extension).** For every monotone map $f:\{0,1\}^N\to\{0,1\}^m$, define coordinatewise
$$
 \mathcal E f(x)=\int_0^1 f(\mathbf1_{\{x\ge t\}})\,dt,
 \qquad x\in[0,1]^N .
\tag{20}
$$
The map is monotone and jointly maximum-norm nonexpansive, with exact agreement on Boolean inputs. For dyadic $x$, the value (20) is exact dyadic, computable using at most $N+1$ evaluations of $f$ at Boolean inputs and polynomial bit overhead.

Proof. The integrand is a Boolean vector, piecewise constant as a function of $t$, changing only at one of the $N$ coordinate values. Its values at isolated breakpoints do not affect the integral. Sorting the breakpoints together with 0 and 1 and taking each constant vector multiplied by the interval length gives an exact evaluation. On Boolean inputs, the threshold vector is the input itself for every $0<t\le1$, so the extension agrees. Monotonicity is immediate from coordinatewise threshold comparison. To prove nonexpansiveness, let $e=\|x-y\|_\infty$. For $e\le t\le1$ one has
$$
 \mathbf1_{\{x\ge t\}}\le \mathbf1_{\{y\ge t-e\}} .
$$
By monotonicity of $f$, positivity of all coordinates, and their upper bound 1,
$$
 \mathcal E f(x)\le e\mathbf1+
       \int_0^{1-e} f(\mathbf1_{\{y\ge s\}})\,ds
 \le e\mathbf1+\mathcal E f(y).
$$
Interchange $x,y$ for the other direction. This proves the lemma.

Formula (20) is the standard threshold-integral (Lovász) extension of a monotone set function; we use its elementary Boolean-valued nonexpansiveness and black-box evaluability, not claim a new extension construction.

For an arbitrary ordered system of Boolean maps $f_i$ with $r$ blocks, apply this extension separately to every map on its full concatenated input of $N$ bits. They meet every hypothesis of Theorem B with $B=1$, and at grid parameters their selected fixed points agree with the Boolean-lattice fixed points: the anchored iterations stay Boolean and stabilize at the same points. The exact evaluation oracles for (9) use at most $r(N+1)$ pure Boolean black-box calls per evaluation, all of which are polynomial-dimensional and binary. The conditional contraction algorithm has only polynomially many evaluations, so the conclusion is polynomial total query complexity without placing any time bound on the original black box.

To specialize to the literal expression (1), reverse the numbering to the outermost-first convention of §2, give each block dimension $n$, and let every block map be the same original $f$ with its arguments correspondingly reordered. Choose each block type to match its fixed-point binding. This ordered system indeed evaluates (1). In the innermost block its fixed point is the value of that inner expression; at the selected inner fixed point the repeated map $f$ equals that point. Hence upon eliminating the innermost variable, the repeated outer right-hand side equals the inner fixed-point function; the same observation iterates through all bindings by induction. At the end the outermost block is exactly (1). Taking $N=nd$ in Theorem B and Lemma 2 proves Theorem A.

No enumeration of the exponentially many monotone Boolean functions or of their potentially exponential-sized monotone formulas is used. In this scope the reported earlier general quasipolynomial upper query bound becomes conditional polynomial. This is not in conflict with the source's almost-quadratic absolute lower bound or its lower bounds for restricted universal-tree-based algorithms.

## 5. Finite lattices and succinct limitations

**Corollary.** Let each block variable take values in a finite lattice $L_i$ supplied with an explicit join-generating set $J_i\subset L_i\setminus\{\bot_i\}$ (every element is the join of a subset of $J_i$, with the empty join equal to $\bot_i$). Suppose join of a specified subset of $J_i$, order comparisons, and evaluation of the original monotone block maps are supplied in polynomial time or as black boxes. Then conditional on [OAI], an arbitrary ordered system of nested least/greatest fixed-point equations over these lattices has an exact algorithm polynomial in $\sum_i|J_i|$, number of blocks, encoding lengths of lattice operations and their oracle costs.

Singleton lattice blocks have a fixed unique value and can be substituted away at the outset. For each remaining $i$, embed $L_i$ via the Boolean membership vector
$$
 \iota_i(a)=\bigl(\mathbf1_{\{j\le a\}}\bigr)_{j\in J_i},
 \qquad
 R_i(S)=\bigvee_{j\in S}j.
\tag{21}
$$
Both maps are monotone, $R_i\iota_i=\mathrm{id}$ (by the join-generation assumption), and $\iota_i$ is an order embedding. The bottom and top map respectively to all-zero and all-one vectors, because $J_i$ excludes the bottom. Given monotone original block maps $f_i$ define Boolean maps
$$
 b_i(S_1,\ldots,S_r)
 =\iota_i\!\left(f_i(R_1(S_1),\ldots,R_r(S_r))\right).
\tag{22}
$$
They are monotone and their outputs lie in the image of the corresponding embedding. For fixed outer parameters lying in the lattice images, the selected anchored iterations of every innermost Boolean map remain in that image, with exactly the original lattice values encoded by $\iota_i$. Its least or greatest fixed point thus agrees with the encoded original extremum; no extra extraneous fixed point outside the image exists, since (22) always maps into the image. Repeating the same argument upon each elimination proves equality of the full ordered nested solution. Apply the Boolean theorem to (22) and decode via $R_i$.

Every explicitly listed finite lattice admits $J_i=L_i\setminus\{\bot_i\}$, and can instead use its join-irreducibles when they are given and their joins can be computed. Distributivity is NOT required for the order embedding and monotone retraction in (21); the image need not be a Boolean sublattice. If a lattice is given only succinctly, the number of join generators or cost of computing their joins may itself be exponential in the succinct input. No unconditional polynomial bit bound in an arbitrary succinct encoding follows from this corollary.

In particular, an exponentially tall energy-credit chain cannot simply be encoded by logarithmically many Boolean coordinates while preserving its order. Nor does the raw capped-energy threshold predecessor automatically satisfy the grid theorem: a special empty-set sentinel sent to itself can cause an expansive jump on positive-weight edges. Thus no unrestricted binary-weight energy-parity or mean-payoff-parity complexity assertion is made here on the basis of this embedding alone. The finite Boolean and explicit lattice claims above hold without that obstacle.


### 5.1. Succinct integer-chain black boxes: no continuous oracle assumption

There is a further purely discrete form of Theorem B, avoiding the need to supply the real-domain extension explicitly.

**Corollary (discrete nonexpansive chain systems).** Suppose instead that the input consists of black-box functions $f_i:\Lambda\to\Lambda_i$, monotone and jointly maximum-norm nonexpansive on the INTEGER grid $\Lambda=\prod_i\{0,\ldots,B\}^{m_i}$. Then their exact nested solution is computable, conditional on [OAI], with $\operatorname{poly}(N,r,\log(B+1))$ original integer-grid oracle calls and polynomial bit overhead. Here $B$ may be exponentially large in ordinary magnitude; neither the grid nor a Boolean expansion of this long chain is listed.

To prove it, for a scalar coordinate $f:\{0,\ldots,B\}^N\to\{0,\ldots,B\}$ define the one-sided McShane-type extension
$$
 Ef(x)=\min_{z\in\{0,\ldots,B\}^N}
       \bigl[f(z)+d_+(x,z)\bigr],\qquad
 d_+(x,z)=\max(0,\max_j(x_j-z_j)).
\tag{23}
$$
Each term is monotone and jointly maximum-norm 1-Lipschitz in $x$. Their finite minimum inherits these properties. The value is nonnegative and at most $B$ by selecting $z=B\mathbf1$. At a grid point $x$ it equals $f(x)$: for any grid $z$, the integer $d=d_+(x,z)$ satisfies $x\le \min(B\mathbf1,z+d\mathbf1)$; monotonicity and discrete nonexpansiveness give $f(x)\le f(z)+d$, and equality in the minimum is attained at $z=x$. Apply this coordinatewise to vector maps.

The apparent exponential minimization in (23) has an exact $N+1$-query algorithm. For $t\ge0$ put
$$
 z_t=\max(0,\lceil x-t\mathbf1\rceil),
\tag{24}
$$
the coordinatewise smallest grid point with $d_+(x,z)\le t$; no upper clipping is needed because $x\le B\mathbf1$ and $t\ge0$. By monotonicity, (23) equals $\inf_{t\ge0}(f(z_t)+t)$. Indeed each $z_t$ is feasible for radius $t$, giving one inequality, and for each possible grid point $z$, take $t=d_+(x,z)$ and use $z_t\le z$ for the other. Write $t=k+u$ with $k\ge0$ an integer and $0\le u<1$. Then $z_{k+u}=\max(0,z_u-k\mathbf1)$, so the grid Lipschitz hypothesis implies
$$
 f(z_{k+u})+k+u\ge f(z_u)+u.
\tag{25}
$$
Thus only $0\le t<1$ is needed. On this interval $z_t$ is piecewise constant, changing only at the positive fractional parts of the $N$ input coordinates; it takes the new value at each such breakpoint. On each constant piece $f(z_t)+t$ increases with $t$. Consequently the exact minimum is the minimum of the evaluations at $t=0$ and those at the positive fractional parts of the coordinates, at most $N+1$ grid queries. For a vector-valued map all its scalar-coordinate minima use these same grid query points. On dyadic input, all arithmetic is exactly dyadic of polynomial bit length in the query and $\log(B+1)$. Hence (23) supplies the evaluation oracle required by Theorem B, with no dependence on the numerical magnitude of $B$ in its query count. Its grid agreement ensures that the exact anchored integer fixed points retain their original meaning.

The McShane extension theorem is a classical antecedent, also used in [OAI, Corollary 9] for extending recorded oracle evaluations. The additional fact here is the efficient full-grid one-sided extension in (24)–(25), which uses both monotonicity and discrete nonexpansiveness. As concrete examples, min/max of clipped integer translations and coordinatewise rounded positive weighted averages with row sums at most one satisfy the grid hypotheses. For the latter, if $x,y$ are grid points at integer maximum-norm distance $e$, the two unrounded averages differ by at most $e$, hence their ceilings (or floors) differ by at most the same integer $e$; clipping and min/max preserve the bound. No claim is made for ordinary arbitrary monotone long-chain maps without the discrete Lipschitz hypothesis.

### 5.2. Consequences for the finite-lattice and coalgebraic model-checking problems

The actual [HS] arXiv:1907.07020, §7, PDF p.16, after summarizing their universal-graph quasipolynomial iteration theorem, explicitly asks whether solutions of fixed-point equations can be computed in polynomial time. Their complexity is measured in the size of a given lattice basis and evaluation cost of the component functions. The corollary (21)–(22) gives an affirmative conditional answer in exactly this basis model: a lattice basis in their sense is a join-generating set, with the necessary order and join operations. It does not require a distributive lattice.

In particular the established reductions in [HS, Example 3.2 and Example 6.7] give the following direct conditional computational consequences, without changing the underlying logics:

- Model checking of finite latticed modal $\mu$-calculi, and solving finite latticed parity games, is polynomial in the explicit lattice basis (and lattice operation costs), graph, and formula/equation input.
- For model checking of the Boolean (two-valued) coalgebraic $\mu$-calculus on explicit finite structure, whenever evaluation of the given monotone predicate liftings on subset arguments is polynomial-bit, the entire computation is polynomial-bit. The canonical equations are over the powerset lattice on the state space; the formula-to-equation translation has polynomial size. This includes the standard graded $\mu$-calculus with binary integer degree thresholds and explicit successor multiplicities, and the two-valued probabilistic $\mu$-calculus with binary rational probability thresholds and explicit finite rational transition distributions. The local oracle tests weighted successor counts or sums of probabilities against the threshold by exact arithmetic. It also includes alternating-time modalities with explicitly tabulated concurrent move transitions, where coalition choices can be enumerated within the explicit transition table. The conclusion is model checking, not a polynomial-time satisfiability algorithm; the latter may involve exponentially many states.
- For energy $\mu$-calculus and capped energy-parity equations the explicit-basis corollary gives polynomial dependence on the NUMERICAL cap, not a binary-cap polynomial bound. The separate discrete chain corollary (23) does not apply to the standard energy predecessor with its non-Lipschitz empty sentinel.

The reduction to nested equations and the earlier quasipolynomial bounds are the work of those source authors. The contribution is the conditional polynomial oracle computation of their general fixed-point systems. We do not make a polynomial-time claim for modalities whose individual predicate-lifting evaluation itself has superpolynomial complexity or for arbitrary implicit transition encodings.

## References and exact attribution

[ANP] A. Arnold, D. Niwiński, P. Parys, *A Quasi-Polynomial Black-Box Algorithm for Fixed Point Evaluation*, CSL 2021, LIPIcs 183, 9:1–9:23, DOI 10.4230/LIPIcs.CSL.2021.9. https://drops.dagstuhl.de/storage/00lipics/lipics-vol183-csl2021/LIPIcs.CSL.2021.9/LIPIcs.CSL.2021.9.pdf . The actual Problem 1.1 on p.1 and Expression (1) are exactly our Boolean oracle target. Its introduction pp.2–3 distinguishes the general lower bound and the restricted algorithm-class quasipolynomial lower bound. Their algorithm and all earlier parity-specific reductions are credited.

[HS] D. Hausmann, L. Schröder, *Quasipolynomial Computation of Nested Fixpoints*, TACAS 2021. https://link.springer.com/chapter/10.1007/978-3-030-72016-2_3 ; full source https://arxiv.org/pdf/1907.07020 . Directly related general finite-lattice fixed-point systems and universal-graph method; Example 3.2, Example 6.7, and §7 PDF p.16 explicit polynomial-time question.

[P] P. Parys, earlier black-box lower bound as cited by [ANP], reference [24]. We use no lower bound as an algorithmic input.

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Section 8, Theorem 8 (maximum-norm contraction oracle theorem). Immutable report location: https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . This is the conditional computational input.

The new argument is (7)–(19), a one-contraction reduction for arbitrary alternation depth with polynomial-length one-sided bias hierarchy. The classical threshold extension is used to make every monotone Boolean black box jointly nonexpansive with polynomial query overhead. This yields a conditional polynomial upper bound for the longstanding Boolean black-box nested fixed-point problem; it does not claim the exact optimum polynomial exponent or an unconditional solution independent of [OAI].
