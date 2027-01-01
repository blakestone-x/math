# Exact algebraic extrema of signed entropy objectives: finite-alphabet information inequalities, rational wiretap capacities and \(\exists\mathbb R\)-completeness

Blake Stone — January 1, 2027

## Abstract

We prove a general exact optimization theorem for finite signed rational combinations of Shannon entropies of rational affine probability vectors on a compact rational polytope, allowing nonconvex objectives and algebraic logarithmic linear terms. Every extremal value has algebraic exponential, the full optimizer sets are effectively semialgebraic over the real algebraic numbers, and each admits an algebraic optimizer. The mechanism is rational tangent stationarity on every support face: exponentiation gives polynomial equations, and stationarity against the difference from a rational affine reference point converts the objective itself into a rational-power product. All extremal values, equality comparisons and optimizer sets are therefore exactly computable, without Schanuel's conjecture or a promise gap. Threshold decision is \(\exists\mathbb R\)-complete even for minimizing a sum of mutual informations of binary pairs over a rational polytope. Applications include the exact classical Csiszár–Körner wiretap secrecy capacity for all rational finite channels, more-capable and less-noisy information advantage, rational Shannon capacity with linear constraints, rate-distortion, and exact validity of every rational linear entropy inequality on specified finite alphabets. The last result provides a decidable finite-cardinality counterpart to recent unbounded-alphabet undecidability; it makes no claim about general combined nonlinear entropy constraints or regularized capacities. Classical coding theorems, convex entropy methods, and known less-noisy decidability are explicitly credited.

## 1. Statements

We use natural logarithms; replacing nats by bits replaces every exponential of a value by its base-two exponential. Write \(H(p)=-\sum_i p_i\log p_i\) for a finite probability vector, with \(0\log0=0\).

An instance consists of a nonempty compact rational polytope \(K\subseteq\mathbb R^m\), written explicitly by rational linear equalities and inequalities, rationally specified affine maps \(p^{(j)}:K\to\Delta_{d_j-1}\) for \(j=1,\ldots,J\), rational weights \(a_j\), rational affine functions \(b_\ell(x)\) for \(\ell=1,\ldots,L\), and specified positive real algebraic numbers \(\alpha_\ell\). Consider
\[
       F(x)=\sum_{j=1}^J a_j H(p^{(j)}(x))+
                         \sum_{\ell=1}^L b_\ell(x)\log \alpha_\ell .
       \tag{1}
\]
Weights \(a_j\) can have any sign; no convexity or strict positivity of probabilities is assumed. The normalization of each probability vector is important. The objective is continuous on \(K\).

**Theorem 1 (exact algebraic optimization).** There is a terminating, unconditional algorithm that outputs the positive algebraic numbers
\[
            M=\exp\max_{x\in K}F(x),\qquad
            m_0=\exp\min_{x\in K}F(x),
            \tag{2}
\]
in exact algebraic-number representation, and real semialgebraic descriptions over the algebraic numbers of the sets of all maximizers and all minimizers. It can output an algebraic maximizing point and an algebraic minimizing point, and compare either value of \(F\) exactly to the logarithm of any specified positive algebraic number. It also computes the finite set of exponentiated critical values on the relative-interior strata of the probability-support faces used below. Algebraic constants \(\alpha_\ell\) and thresholds are supplied in the usual explicit dense univariate polynomial and rational isolating-interval representation. No assumption about transcendence of logarithm combinations is used.

**Theorem 2 (sharp threshold complexity).** With the polytope, rational affine maps, weights, algebraic logarithmic constants and a positive algebraic threshold \(u\) explicitly encoded, the decision problems
\[
             \max_K F\ge \log u,\qquad \min_K F\le \log u
             \tag{3}
\]
are \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions. The strict versions \(>\), \(<\), respectively belong to \(\exists\mathbb R\); we do not assert their hardness here. In particular the threshold decisions belong to PSPACE, and reverse universal strict comparisons are co-\(\exists\mathbb R\)-complete. Hardness holds for the minimum at threshold zero even for \(F=\sum_e I(A_e;B_e)\), a sum of ordinary mutual informations of binary pairs whose joint probabilities are rational affine functions on \(K\). It then holds for the maximum by negating the objective. This is a decision complexity result, not a polynomial-space bound on arbitrary-size algebraic output descriptions.

**Theorem 3 (information-theoretic consequences).** All the following are unconditional for explicitly specified finite alphabets and rational input data.

(a) Exact natural-exponential values of Shannon capacity of finite discrete memoryless channels, including rational polyhedral restrictions on the input distribution, and classical finite-alphabet rate-distortion functions with rational source law, rational distortions and rational distortion threshold, are algebraic and computable. Full sets of optimal input or test distributions have effective semialgebraic descriptions.

(b) The ordinary **single legitimate receiver** classical discrete memoryless wiretap secrecy capacity, with arbitrary rational main and eavesdropper channels, has algebraic exponential and is exactly computable, including equality to every log-algebraic rate threshold and an algebraic optimal joint auxiliary-input distribution. No degradedness or more-capable assumption is made. The same conclusion holds for its single-letter objective with rational polyhedral constraints on the input marginal. The usual operational capacity identification is the classical Csiszár–Körner theorem and is not being reproved.

(c) For two rational finite channels on the same input alphabet, the largest mutual-information advantage over all input distributions, and over all finite auxiliary-input Markov laws, both have algebraic exponentials and are exactly computable. This yields exact more-capable and less-noisy comparisons and quantitative advantages beyond mere zero testing. We explicitly credit the known less-noisy decision method based on a rational Hessian criterion and recent exact positivity results; no first less-noisy decidability claim is made.

(d) Every rational linear entropy inequality of finitely many variables is decidable with respect to all joint laws on **specified finite alphabet sizes**. Its exact worst violation (minimum of the left side minus right side) has algebraic exponential; all minimizers and a rational strict counterexample, when one exists, can be computed. The same conclusion holds under rational linear probability constraints, not general nonlinear conditional-independence or entropy constraints. Fixed-alphabet validity belongs to PSPACE in the explicitly expanded joint alphabet and coefficients representation. No hardness of unrestricted-simplex information inequality testing is claimed by Theorem 2.

Theorem 3(d) contrasts with recent unbounded-alphabet undecidability [Chen26, Cha26], including [Chen26, Theorem 2] for a fixed number of variables but unbounded alphabet sizes. This is the fixed-alphabet (not merely fixed-number-of-variables) counterpart to those results.

## 2. Probability-support strata and polynomial critical equations

Write the polytope as
\[
 K=\{x:\ Ax=a,\ Bx\le b\}
\]
with rational data. Append the nonnegativity inequalities \(p^{(j)}_i(x)\ge0\) to its inequalities, and the normalization equalities \(\sum_i p^{(j)}_i(x)=1\) to its equalities. These are redundant because the input maps are probability vectors throughout \(K\), but useful for explicit support stratification. If an input is not promised valid, the finite affine validity checks and compactness/nonemptiness checks are ordinary rational linear programming operations. We use the valid nonempty compact instances in the theorem and can reject malformed inputs.

For each subset \(I\) of inequality rows, define the stratum
\[
 S_I=\{x:\ Ax=a,\ B_Ix=b_I,\ B_{I^c}x<b_{I^c}\},
 \tag{4}
\]
where all appended constraints are included. These finitely many disjoint convex, relatively open strata partition \(K\), ignoring empty strata. For a nonempty stratum, the affine space
\(L_I=\{x:Ax=a,\ B_Ix=b_I\}\)
is its affine hull, because all remaining inequalities are strict and thus a neighborhood within \(L_I\) of any stratum point remains in the stratum. In particular its tangent space \(T_I=\ker\binom{A}{B_I}\) has a rational basis \(v_1,\ldots,v_t\), and a rational affine reference point \(x_0\in L_I\) can be computed by rational Gaussian elimination. We do **not** require this reference point to be a probability distribution, or even lie in \(K\). It is a formal base point in the same affine span. For a zero-dimensional stratum the tangent basis is empty. If the equations are inconsistent skip the stratum; otherwise the feasibility conditions (4) will automatically discard empties.

Denote by \(S_j\) the set of indices of the \(j\)-th probability vector that are strictly positive on the stratum. For the remaining indices the affine functions \(p^{(j)}_i\) vanish on the entire affine space \(L_I\); for the positive indices their sum is identically one on that space. This follows directly from the appended equalities and active zero inequalities. In what follows only indices \(i\in S_j\) occur. Define the tangent differential \(D_v\) for \(v\in T_I\).

At \(x\in S_I\), the entropy formula is smooth on the stratum because every retained argument is positive, and
\[
 \begin{split}
 D_vF(x)
 &=-\sum_j a_j\sum_{i\in S_j}
           D_vp^{(j)}_i\big(\log p^{(j)}_i(x)+1\big)
                      +\sum_\ell D_v b_\ell\log\alpha_\ell\\
 &=-\sum_j a_j\sum_{i\in S_j}
           D_vp^{(j)}_i\log p^{(j)}_i(x)
                      +\sum_\ell D_v b_\ell\log\alpha_\ell .
 \end{split}\tag{5}
\]
The \(+1\) terms cancel separately within each probability group, since the group's total mass is constant one. This is why arbitrary unnormalized affine \(x\log x\) terms should not be substituted without an additional constant-mass hypothesis.

Every global maximum or minimum in its stratum is a tangent critical point, i.e. \(D_{v_s}F(x)=0\) for every basis vector. Indeed the directions \(\pm v_s\) are locally feasible within the stratum and \(F\) is differentiable there. All coefficients multiplying logarithms in (5) for a rational basis vector are rational. Multiply by a positive common denominator and exponentiate; the resulting condition is a monomial equality
\[
          \prod_{j,i\in S_j}p^{(j)}_i(x)^{e_{jis}}
                     \prod_{\ell}\alpha_\ell^{f_{\ell s}}=1,
           \qquad e_{jis},f_{\ell s}\in\mathbb Z ,
           \tag{6}
\]
with computable integral exponents, allowed negative. Because all bases are positive on the stratum, clearing negative exponents into the opposite side gives exactly a polynomial equality with algebraic coefficients. No extraneous zero solutions are introduced, since the positivity conditions (4) remain enforced. Conversely (6) implies stationarity, because logarithm is one-to-one on positive reals. Thus the critical locus \(C_I\subseteq S_I\) is exactly a real semialgebraic set given by rational-polyhedral constraints and finitely many polynomial equations. Its description is effective, including positive-dimensional critical sets. The global extrema are among these loci but we include every tangent critical point, not only local extrema.

## 3. Rational reference identity and exact value recovery

The exponential of \(F(x)\) at an arbitrary algebraic point need not obviously be algebraic, because the entropy weights \(p_i(x)\) themselves may be irrational algebraic numbers. The next identity is the decisive step.

**Lemma 3.1.** On each critical locus \(C_I\),
\[
     F(x)=-\sum_j a_j\sum_{i\in S_j}p^{(j)}_i(x_0)
                                 \log p^{(j)}_i(x)
                         +\sum_\ell b_\ell(x_0)\log\alpha_\ell .
       \tag{7}
\]
In particular all coefficients of logarithms in (7) are rational, even though the critical distribution \(p^{(j)}(x)\) need not be rational.

Proof. For a critical \(x\), the tangent derivative vanishes in every direction in \(T_I\), not only the rational basis vectors, by real linearity. Since \(x-x_0\in T_I\), apply (5) to \(v=x-x_0\). For each affine function \(g\), \(D_{x-x_0}g=g(x)-g(x_0)\). Thus (5) equals exactly the difference between (1) at \(x\) and the right side of (7), and is zero. If an argument vanishes identically on the stratum it is omitted from both expressions. If \(x_0\) lies outside \(K\), some of its affine coordinates may be negative, but they appear only as rational coefficients of logs of **positive coordinates of \(x\)**; no logarithm at \(x_0\) is taken. This proves (7). \(\square\)

Let \(D>0\) clear the denominators of the coefficients in (7). For a new variable \(u>0\), the graph of \(u=\exp F(x)\) on \(C_I\) is therefore exactly
\[
 u^D=
       \prod_{j,i\in S_j}p_i^{(j)}(x)^{-D a_j p_i^{(j)}(x_0)}
                  \prod_\ell\alpha_\ell^{D b_\ell(x_0)} .
       \tag{8}
\]
Clear negative exponents as in (6). Every exponent on the right is an integer. Since \(u>0\), taking the positive root is unique, and (8) introduces no extra value of \(u\). Thus the entire critical-value graph is an effectively presented semialgebraic set over the algebraic numbers.

There are only finitely many critical values per stratum. A semialgebraic set has finitely many connected components and each component is joined by piecewise continuously differentiable semialgebraic paths (standard semialgebraic cell decomposition/path connectedness). For any such path in \(C_I\), its derivative on each smooth piece is a vector in \(T_I\), so the derivative of \(F\) along the piece is zero by (5)–(6). Continuity then implies that \(F\) is constant along the path, hence on the component. The projection of (8) to the \(u\)-axis is therefore a finite semialgebraic set over the real algebraic numbers. Each of its isolated elements is algebraic: by real closed field quantifier elimination a finite subset of the line is described by polynomial signs, and an isolated point must be a root of at least one nonzero polynomial appearing in that description. These numbers can all be computed by real algebraic geometry. Alternatively, one can directly compute an algebraic sample point from each connected component and evaluate (8) by exact algebraic multiplication and positive integer roots. No linear-form approximation of the original weighted entropy expression is necessary.

Take the union of these finite projections over all strata. By compactness of \(K\) and continuity the minimum and maximum occur, and each is represented because every extremum is critical in its stratum. Conversely every point in the critical locus belongs to \(K\), so no recorded critical value can exceed the true maximum or be smaller than the true minimum. The smallest and largest positive algebraic numbers in the union are exactly \(m_0,M\). They can be compared exactly in the ordered field of real algebraic numbers. Substitute either endpoint into (8) in each stratum to get a semialgebraic description of its optimizers there. Their finite union is the full optimizer set; algebraic sample points exist and are computable by real closed field sampling algorithms [BPR06]. Theorem 1 follows.

This proof works for arbitrary signs of the entropy weights. In particular the stationary set may contain saddles and degenerate continua, or the global optimizer may be confined to a face where many probabilities vanish; the proof never relies on strict concavity, interiority or a single isolated optimizer. It supplies exact algebraic exponential values for signed objectives, not a claim that the original logarithmic function graph is globally semialgebraic.

## 4. Bit complexity and \(\exists\mathbb R\)-completeness

### 4.1. Polynomial-size existential threshold tests

We spell out the input-size issue separately from exact output generation. The complete algebraic optimizer descriptions and defining polynomials in Theorem 1 may be enormous. The following construction is for decision only.

For a guessed active set \(I\) encoded by one bit per inequality, the rational linear system defining \(L_I\) has polynomial-size coefficients. Rational Gaussian elimination returns a rational point \(x_0\) and rational tangent basis, or detects inconsistency. Their coefficient bit lengths are polynomial in the original input length: clear rational denominators, use the usual determinants of integer submatrices (Cramer's formula) and a Hadamard determinant bound, or fraction-free elimination. Each \(D_vp_i^{(j)}\), \(D_v b_\ell\), \(p_i^{(j)}(x_0)\) and \(b_\ell(x_0)\) then has polynomial bit length. The integer exponents obtained by clearing their denominators have polynomial bit length too, since taking the product of polynomially many binary-encoded denominators adds their bit lengths. Their numerical magnitudes may be exponential and should not be expanded into unary length.

A monomial equation such as (6) or (8) with nonnegative integer exponents on either side has a polynomial-size system of quadratic equations using repeated squaring. For a positive base \(z\) and exponent \(e\) given in binary, calculate \(z^e\) with \(O(1+\log(e+1))\) multiplication gates, introducing a variable and equation for each gate. Multiply the resulting factors by additional gates. Exponents zero contribute one. Supply each algebraic constant \(\alpha_\ell\) and the threshold as an existential variable constrained by its defining polynomial and rational isolating interval. The isolation interval chooses the intended value; the stated complexity bound uses the ordinary dense univariate encoding. Such valid isolating data can also be checked by standard univariate real algebraic methods. For rational data clear denominators exactly.

A stratum contributes an existential polynomial test with (4), (6), (8), positivity of \(u\) and one comparison \(u\ge u_0\) for the maximum threshold, or \(u\le u_0\) for the minimum threshold. Strict variants use the corresponding strict tests. Here \(u_0\) is the positive algebraic threshold supplied by the input. Any successful witness is a point of \(K\) with the specified comparison; conversely a true extremum comparison has a critical witness in some stratum. Thus one of the guessed-stratum tests succeeds exactly when the target comparison is true. All constraints for one guess have polynomial encoding size, including the repeated-squaring construction. The PSPACE bound follows already by enumerating subsets \(I\) in polynomial space and applying Canny's existential real decision theorem [Can88] separately to each. The equality comparison of an extremum can likewise be decided in PSPACE by checking the appropriate nonstrict and strict comparisons.

For completeness, the guessed-stratum disjunction can be compressed to one polynomial-size existential real instance, so the sharper \(\exists\mathbb R\) upper bound holds rather than just PSPACE.

**Lemma 4.1 (binary-guess compilation).** Suppose an input is accepted if and only if for some polynomial-length binary string \(w\), a deterministic polynomial-time transducer produces a feasible existential real system consisting of a polynomial number of quadratic equations with integer coefficients of polynomial bit length, in a polynomial number of variables. The resulting decision language is in \(\exists\mathbb R\), even if both the number of equations and their coefficients depend on \(w\).

Proof. For a fixed input \(I\), construct a polynomial-size Boolean circuit simulating the transducer on \(w\), with \(I\) hardwired. Pad its output to a fixed polynomial bound on the number of variables and equations, and to a dense list of all quadratic monomial coefficients (there are polynomially many positions). Pad absent equations by zero. If the transducer rejects, output the infeasible equation \(1=0\). Standard polynomial-time bit computation can compute this padded output. Introduce existential real variables for the input and internal output bits, constrain them to be Boolean by \(z(z-1)=0\), and impose the usual polynomial equations for each Boolean gate (e.g. AND \(z=xy\), NOT \(z=1-x\)). For each integer coefficient expressed by its signed binary output bits, represent its numerical value as the corresponding signed linear combination of bits with powers of two as coefficients (two's-complement or separate sign plus magnitude, with a product for the latter). Introduce a real variable for each coefficient and constrain it to that expression. Now impose the output equations on the additional real witness variables, using these coefficient variables as multipliers of the indicated linear or quadratic monomials. The combined construction is a polynomial-size existential polynomial formula over the rationals (degree at most three for those output terms, or reduced to quadratic with gates). Its satisfiability is exactly existence of a choice \(w\) and feasible transducer output. This is a deterministic polynomial-time reduction to ETR. \(\square\)

To apply the lemma, the polynomial system for a stratum may initially include inequalities and repeated-squaring equations. Replace each \(g\ge0\) by \(g=y^2\) with a fresh existential real variable; replace \(g>0\) by \(gy^2=1\). Reverse signs for upper inequalities. Use arithmetic gates to keep equations quadratic, multiply rational coefficients by their denominators and pad. All these transformations are polynomial for the per-stratum system described above. A failing linear consistency test outputs \(1=0\). Lemma 4.1 gives a single polynomial-time ETR reduction for each comparison in (3) and its specified strict analogue. This proof does not assert any unproved closure of \(\exists\mathbb R\) under adaptive oracle calls; the binary choices are directly encoded into one existential formula.

### 4.2. Hardness even for a sum of binary mutual informations

We use ETR-INV, the \(\exists\mathbb R\)-complete arithmetic feasibility problem established by Abrahamsen, Adamaszek and Miltzow [AAM21]: variables in \([1/2,2]\), equations of the forms \(x=1\), \(x+y=z\), \(xy=1\). This is a prior standard exact real feasibility hardness theorem. We give a direct entropy reduction.

Scale the variables by two, writing \(s_i=x_i/2\), so \(s_i\in[1/4,1]\). Keep the constraints \(s_i=1/2\) and \(s_i+s_j=s_k\) as rational linear equations. For every inversion constraint \(x_i x_j=1\), place on a binary pair \((A_e,B_e)\) the affine joint distribution
\[
    \begin{array}{c|cc}
                      &B_e=0&B_e=1\\\hline
             A_e=0& 5/4-s_i-s_j&s_j-1/4\\
             A_e=1& s_i-1/4&1/4
    \end{array}.
        \tag{9}
\]
It has total mass one and marginals \(P(A_e=1)=s_i,\ P(B_e=1)=s_j\). Append its four entry nonnegativity inequalities to the polytope. These conditions are automatic at every intended inversion solution: if \(s_is_j=1/4\), the first entry is \((1-s_i)(1-s_j)\), the other off-diagonal entries are \(s_i(1-s_j)\) and \(s_j(1-s_i)\), and all are nonnegative. Thus no actual feasible ETR-INV assignment is lost by enforcing the tables. Repeated variable indices are allowed, including \(i=j\).

Let \(K\) be this rational compact polytope and define
\[
             F(s)=\sum_e I(A_e;B_e)
                  =\sum_e\big[H(A_e)+H(B_e)-H(A_e,B_e)\big].
          \tag{10}
\]
This is exactly in the class (1), with weights \(+1,+1,-1\) and affine probability vectors. By nonnegativity and the equality condition for mutual information, each term is zero exactly when the pair is independent. For the table (9), independence holds exactly when \(1/4=s_is_j\), since that one cell and the two marginals determine all four entries. Therefore \(F(s)=0\) iff all inversion equations hold; the other equations and variable bounds are already enforced by \(K\). If \(K\) is empty, detected by rational linear programming in polynomial time, the ETR-INV instance is certainly unsatisfiable; output instead a fixed one-point polytope and a fixed correlated fair binary pair, whose mutual information is \(\log2>0\). Otherwise compactness ensures a minimum, and
\[
        \text{ETR-INV feasible}\quad\Longleftrightarrow\quad
                 \min_{s\in K} F(s)\le0.
        \tag{11}
\]
The objective is everywhere nonnegative, so the comparison tests exact equality. All coefficients in the reduction have constant bit size except the linear equation structure of the original input; every table has four entries. This is a deterministic polynomial-time many-one reduction. The \(\exists\mathbb R\) upper bound of Section 4.1 and (11) prove completeness for the minimum problem. Negation proves the maximum result as well. The complement gives the corresponding universal strict threshold hardness. We do not infer hardness of a strict existential threshold or of unrestricted-simplex linear entropy inequality validity from this zero test. The former would require a separate positivity gap argument; the latter does not allow the rational polyhedral constraints used in (9).

Together these arguments prove Theorem 2.

## 5. Classical information-theoretic consequences

### 5.1. Channel capacity and rate-distortion

For a finite discrete memoryless channel \(W(y|x)\) with rational entries and input distribution \(p\), its mutual information is
\[
         I_p(X;Y)=H(pW)-\sum_x p(x)H(W(\cdot|x)).
         \tag{12}
\]
The output distribution is rational linear in \(p\). Each fixed row entropy \(H(W(\cdot|x))\) is a rational linear combination of logarithms of positive rational numbers, omitting zeros. Equivalently it can be written using the affine-log term in (1); one can also write (12) as a signed sum of joint and marginal entropies. Thus maximizing over a finite rational polytope of input distributions meets the theorem. Shannon's operational capacity characterization itself is classical [Sha48]. The theorem gives an exact algebraic value of its exponential. Ordinary unconstrained rational DMC algebraicity and effective optimal-law computation are explicit prior results [PV26]; [Yang26, p.10] also uses polynomial elimination for rational fixed-count deletion channels. Our contribution is the general signed nonconvex and constrained framework, not first rational DMC algebraicity. For example a binary symmetric channel of crossover \(1/3\) has \(C=\log 2-H(1/3,2/3)\), with \(\exp C=2^{5/3}/3\), the positive algebraic root of \(27u^3-32=0\).

For rate-distortion, fix a rational source \(p_X\) on finite alphabets, rational distortion matrix \(d(x,y)\) and rational distortion threshold \(D\). The set of joint distributions \(q(x,y)\) with \(q_X=p_X\) and \(\sum_{xy}d(x,y)q(x,y)\le D\) is a rational compact polytope (possibly empty). If empty there is no feasible test channel, detected by linear programming. Otherwise the standard Shannon formula minimizes \(I(X;Y)=H(X)+H(Y)-H(X,Y)\) over that set. All three distributions are rational affine marginals of \(q\), so Theorem 1 gives exact exponential of the minimum and an algebraic optimal \(q\). On the positive-source coordinates the test channel \(q(y|x)=q(x,y)/p_X(x)\) is algebraic; zero-source rows may be arbitrary and do not affect the objective. Any additional rational linear marginal or joint restrictions fit the same optimization statement. We do not claim a new source coding theorem.

### 5.2. Full rational finite single-receiver wiretap secrecy capacity

Let \(W:Y|X\) and \(V:Z|X\) be finite channels with the same input alphabet \(\mathcal X\), both with rational entries. The classical Csiszár–Körner secrecy capacity formula for one legitimate receiver and one eavesdropper is
\[
           C_s(W,V)=\max_{U\to X\to(Y,Z)}
                             [I(U;Y)-I(U;Z)] .
           \tag{13}
\]
The operational coding theorem [CK78] is prior. The objective depends only on the two marginal channels, so any joint channel with these marginals yields the same value. We include an elementary cardinality reduction to ensure there is no hidden unbounded auxiliary alphabet in the computational result.

For an input distribution \(p\), define \(g(p)=I_p(X;Y)-I_p(X;Z)\). Given any finite \(U\), write \(\lambda_u=P(U=u)\), \(p_u=P(X|U=u)\) on its positive weights, and \(\bar p=\sum_u\lambda_u p_u\). The chain rule and Markov property give
\[
        I(U;Y)-I(U;Z)=g(\bar p)-\sum_u\lambda_u g(p_u).
        \tag{14}
\]
If the positive support has more than \(a=|\mathcal X|\) values of \(u\), the vectors \(p_u\in\mathbb R^a\) are linearly dependent. Choose a nonzero real relation \(\sum_u c_u p_u=0\); since each \(p_u\) sums to one, \(\sum_u c_u=0\). Thus \(c\) has both signs. Choose its sign so that \(\sum_u c_u g(p_u)\le0\). Increase a nonnegative parameter \(s\) in \(\lambda_u+s c_u\) until the first positive weight reaches zero. This preserves \(\bar p\), keeps the weights nonnegative and summing to one, and does not increase \(\sum_u\lambda_u g(p_u)\). Consequently the value (14) does not decrease. Repeat until at most \(a\) values remain. This is a direct support argument behind the usual auxiliary-cardinality reduction. It holds as well if rational polyhedral constraints are imposed only on \(\bar p\), which remains unchanged.

Hence it suffices to take \(|U|\le a\) in (13), pad zero weights if needed, and optimize over the simplex of joint laws \(q(u,x)\). A supremum over arbitrary finite \(U\) equals this compact maximum by the preceding reduction and continuity, with no need to assume a priori existence of a maximum over all alphabet sizes. Use
\[
      I(U;Y)-I(U;Z)=H(Y)-H(U,Y)-H(Z)+H(U,Z).
         \tag{15}
\]
The four finite joint or marginal laws are rational affine functions of \(q(u,x)\) because the channels are rational. The \(H(U)\) terms cancel. The feasible set is a rational compact simplex, or its rational polyhedral intersection if \(\bar p\) is constrained. Theorem 1 applies directly to this generally nonconvex signed objective. It yields algebraic \(\exp C_s(W,V)\), exact comparison to log-algebraic thresholds including zero, and a semialgebraic full optimizer set over the bounded auxiliary simplex. Algebraic optimal \(q(u,x)\) and hence conditional input distributions exist. The result covers channels with negative or sign-changing difference \(g\), and does not replace the auxiliary minimization by a generally false direct maximization of \(g\). It is about the standard single-receiver wiretap formula; no general multireceiver secrecy capacity, channels with memory, secret feedback or quantum capacity formula is deduced. If constraints are added, the claim is exact computation of the displayed constrained single-letter formula; its operational interpretation requires the applicable coding theorem for that constraint model.

### 5.3. Exact channel-order advantage

For two rational channels \(W,V\) as above, define the more-capable advantage of \(V\) over \(W\) by
\[
     \Delta_{\rm mc}(V,W)=\max_p [I_p(X;Z)-I_p(X;Y)].
\]
It is nonnegative (choose a deterministic input), and \(W\) is more capable than \(V\) in the Körner–Marton sense [KM77] precisely when it equals zero. The objective is a signed entropy objective of type (1) by (12); thus its exponential is algebraic and its value exactly computable. Likewise define
\[
       \Delta_{\rm ln}(V,W)=\sup_{U\to X\to(Y,Z)}
                                    [I(U;Z)-I(U;Y)].
\]
The same support bound and (15) with the roles reversed apply, so this is exactly computable with algebraic exponential. It is zero exactly when \(W\) is less noisy than \(V\). The quantities therefore permit exact quantitative advantages and comparisons, not just strict positivity/zero tests. No first claim is made for exact less-noisy ordering: the equivalence to concavity of a mutual information difference, its rational Hessian on the relative interior of the simplex, and real algebraic feasibility already yield a decision method for rational channels. Recent Mergen reports explicitly give rational less-noisy decision and finite multireceiver positivity via individual channels [M26]. Our result is the broader exact algebraic value/optimizer theorem, including both advantage functions; it does not settle the uncomputed general multireceiver capacity.

### 5.4. Bounded alphabets and arbitrary rational linear entropy inequalities

Fix a finite index set of variables \(X_1,\ldots,X_n\) and explicitly specified finite alphabets \(\mathcal A_i\). Put \(q\) for the joint law, a point of the simplex on \(\prod_i\mathcal A_i\). Each marginal law \(q_J\) is a rational linear function of \(q\), obtained by summing over omitted coordinates. For a rational linear entropy inequality
\[
               \sum_{\varnothing\ne J\subseteq[n]} c_J H(X_J)\ge0
               \tag{16}
\]
apply Theorem 1 to the minimum of its left side on the joint simplex (include only the finitely many nonzero coefficients). The minimum is attained and its exponential is algebraic. The inequality is valid on these alphabets exactly when that number is at least one; it is invalid precisely when the number is less than one. These tests include exact equality and have no promised gap. The same applies to rational linear probability restrictions (such as fixed rational marginals), and to a finite union of such supports or polytopes by running the algorithm on each. In particular deterministic functional-dependence restrictions on finite variables can be handled by enumerating their finitely many value maps and enforcing the corresponding zero coordinates. We do not replace conditional independence of unrestricted finite variables by linear constraints: that condition is generally nonlinear and outside the theorem. Neither do we claim decision of arbitrary implications between entropy inequalities themselves.

If (16) is false on a nonempty rational polytope restriction, a rational strict counterexample exists: rational points are dense in a rational polytope (for example by rational convex combinations of its finitely many rational vertices), and the objective is continuous. Once failure is certified, enumerate rational feasible points and compare their values to zero until a strict violation is found. Each such value can be compared exactly even directly, because all probability coefficients are rational at a rational point and its exponential is a rational-power product of positive rationals. Alternatively approximate the algebraic minimizer by rational feasible points. This gives an effective witness, not a claim of polynomial witness bit length.

For complexity, the expanded joint alphabet dimension \(D=\prod_i|\mathcal A_i|\) matters: given explicit marginalization maps and inequality coefficients, the decision fits Section 4.1. Thus validity lies in co-\(\exists\mathbb R\) (equivalently its strict counterexample predicate lies in \(\exists\mathbb R\)), hence PSPACE, in this **explicitly expanded** encoding. A compact encoding of alphabet sizes or subsets can encode exponentially larger probability tables, and no polynomial-space bound in that more succinct encoding is asserted here. Theorem 2's hardness for constrained polytope entropy optimization does not itself establish hardness of (16) without probability constraints.

This theorem distinguishes sharply between a fixed number of variables and fixed finite alphabet sizes. Recent Chen [Chen26, Theorem 2, printed p.2] proves unbounded-alphabet universal validity co-r.e.-complete even for some fixed number of random variables (the coefficient magnitudes and alphabet sizes remain unbounded, and a binary linear witness may have vector-valued observations). ChaZhengxuan [Cha26, Theorem A, §§1,8] gives related unbounded-alphabet undecidability reductions with a reported Lean formalization and cites other recent approaches. These are direct prior results on the genuinely unbounded problem, not negated by our bounded-cardinality decision. In particular, taking their reported undecidability theorem as input, there can be no computable alphabet-size bound sufficient for strict counterexamples to all invalid instances of (16), even on Chen's fixed-number-of-variables family: with such a bound, the finite-alphabet algorithm above would decide all the unbounded instances by padding alphabets to that bound, a contradiction. This last observation is an immediate corollary of the stated external undecidability input, not a new proof of unbounded undecidability. Our finite-alphabet algorithm and all other theorems are unconditional independently of that input or any recent transcendence theorem.



### 5.5. Fixed-reference strong data processing inequalities: exact three-way comparison

Let \(W\) be rational and let the reference input law \(\pi\) be strictly positive rational, deleting any unused output columns. Define the fixed-reference KL contraction coefficient of Faust–Fawzi [FF22, Eq.(1)]
\[
       \eta=\sup_{p\ne\pi}\frac{D(pW\Vert\pi W)}{D(p\Vert\pi)} .
\]
The supremum is over the finite input simplex; if there is one input symbol set the coefficient to zero and return the comparison with zero directly. Henceforth assume at least two input symbols. For a specified rational \(\delta\), the signed objective
\[
 F_\delta(p)=D(pW\Vert\pi W)-\delta D(p\Vert\pi)
 =-H(pW)+\delta H(p)-\sum_y(pW)_y\log(\pi W)_y+
                         \delta\sum_xp_x\log\pi_x
\]
is of form (1). Thus its maximum has algebraic exponential, the complete maximizing set is effectively semialgebraic, and \(\eta>\delta\) exactly when the maximum is strictly positive. The value at \(\pi\) is always zero, so \(\eta\le\delta\) exactly when the maximum is zero.

In the latter case one can **also distinguish exact equality from strict inequality**. Compute the local coefficient
\[
       \eta_2=\max_{\sum_x v_x=0,\ v\ne0}
        \frac{\sum_y (vW)_y^2/(\pi W)_y}
             {\sum_x v_x^2/\pi_x},
\]
an algebraic generalized eigenvalue of rational symmetric forms on the tangent hyperplane. The denominator is positive definite there. Uniform second-order Taylor expansion about the positive reference shows that the limsup of the KL ratio as \(p\to\pi,\ p\ne\pi\), is exactly \(\eta_2\): the leading quadratic forms are those displayed, the denominator controls squared Euclidean distance, and every tangent direction is feasible for sufficiently small displacements. If \(\eta\le\delta\), equality \(\eta=\delta\) holds iff either \(\eta_2=\delta\), or the computed zero set of \(F_\delta\) contains a point different from \(\pi\). Sufficiency follows directly from the ratio or its directional limit. Necessity follows by taking a maximizing sequence and a compactness subsequence: a limit other than \(\pi\) supplies a nontrivial zero by continuity of the ratio, and a limit \(\pi\) requires \(\eta_2\ge\delta\). Since the latter is always at most \(\eta\), equality follows. Both tests are exact algebraic computations. This yields a terminating three-way comparison of \(\eta\) with every rational \(\delta\), and a rational-threshold computation independent of numerical promise gaps; if a violation occurs there is an algebraic violating distribution. A reference with zero entries can be restricted to its support, giving the same assertion for input laws of finite relative entropy. The prior [FF22, Theorem 1] gives convergent certified SDP upper bounds for this fixed-reference coefficient. We do not claim that \(\eta\) itself is algebraic, or a new formula for the all-reference contraction coefficient.

**A signed entropy diagnostic with an irrational optimizer.** On \(0\le x\le1\), take \(F(x)=H((1+x)/2,(1-x)/2)-H(x,1-x)\). Its tangent derivative on \(0<x<1\) is \(\log(x/\sqrt{1-x^2})\), negative then positive around the unique stationary point \(x_*=1/\sqrt2\). Hence its minimum occurs at \(x_*\) and its maximum at \(x=0\) (the endpoint values are \(\log2,0\)). Formula (7) with rational reference \(x_0=0\) gives at \(x_*\)
\[
       \exp F(x_*)=\frac{2(1-x_*)}{\sqrt{1-x_*^2}}
                    =2(\sqrt2-1).
\]
This exact nonrational optimizer and algebraic exponential value illustrate the role of the face identity, rather than assuming the optimal probability weights are rational.

## 6. Scope and relation to exact numerical optimization

These results are about exact comparisons, rather than numerical routines converging to capacity from above or below. For rational finite channels ordinary approximation of mutual information and classical coding capacities is already well understood. Exact algebraic exponential computation is extra information; it yields termination on equality boundaries and complete optimizer descriptions without assuming a numerical gap. Neither the general nonconvex theorem nor the \(\exists\mathbb R\) classification follows merely by applying convex KKT conditions or a Blahut–Arimoto algorithm, since the signed objective may have many disconnected stationary loci or optima on different support faces.

The restriction to **rational affine probabilities and rational weights** is substantive. The proof uses rational tangent vectors to turn logarithmic stationarity into integer-power monomial equalities, and a rational affine reference to express the exponentiated critical value as an algebraic product. Algebraic but nonrational channel transition coefficients, nonlinear feasible probability constraints, algebraic but irrational entropy weights, or arbitrary multiobjective entropy inequalities do not meet these hypotheses. Some may be decidable by other means (for example conditional real exponential field decision), but the elementary algebraic computation proved here is not asserted there. Nor do we claim that all points in a semialgebraic optimizer set are algebraic; there is an algebraic optimizer and the set itself admits effective algebraic-coefficient descriptions. The general entropy range need not be semialgebraic after exponentiation as a pointwise graph; it is only on the stratum-critical locus that the reference identity applies.

## References and exact scope

[Sha48] Claude E. Shannon, *A Mathematical Theory of Communication*, Bell System Technical Journal 27 (1948), 379–423, 623–656, https://people.math.harvard.edu/~ctm/home/text/others/shannon/entropy/entropy.pdf . Classical memoryless channel capacity and entropy formulas (including explicit finite-input maximizing equations), fully credited. Standard rate-distortion coding theorem likewise prior.

[KM77] János Körner and Katalin Marton, *Comparison of two noisy channels*, in *Topics in Information Theory* (I. Csiszár and P. Elias, eds.), Colloquia Mathematica Societatis János Bolyai 16, North-Holland, 1977, 411–423. Classical more-capable and less-noisy orders. See the current primary review [RG25], *Unique Information Through the Lens of Channel Ordering: An Introduction and Review*, Entropy 27 (2025), 29, https://pmc.ncbi.nlm.nih.gov/articles/PMC11764511/ , Definitions 8–9 and discussion of channel orders, for direct contemporary definitions.

[CK78] Imre Csiszár and János Körner, *Broadcast Channels with Confidential Messages*, IEEE Transactions on Information Theory 24(3) (1978), 339–348, DOI 10.1109/TIT.1978.1055892. Classical secrecy capacity theorem. Csiszár's own later lecture *On Information Theoretic Security: Mathematical Models and Techniques* explicitly states the single-receiver secrecy capacity difference formula, https://scispace.com/pdf/on-information-theoretic-security-mathematical-models-and-17vzjowf2e.pdf . We use it solely as the established operational coding theorem, not as a new capacity characterization.

[PV26] *Prescribing information variance at channel capacity*, certxiv:2612.00080v3, https://certxiv.org/abs/certxiv%3A2612.00080v3 . Explicit algebraicity and effective computation of the exponential of ordinary rational DMC capacity, the optimum output and optimal-input polytope vertices; credited.

[Yang26] Yang, *A dyadic series for the capacity of the binary deletion channel*, Hexagon 2612.02064v1, https://hexagonmath.org/pdf/2612.02064v1#page=10 . Rational fixed-count channel capacity via polynomial elimination; distinct from the general signed objective.

[M26] Gökhan Mergen, *Secrecy Capacity of the Multi-Receiver Discrete Memoryless Wiretap Channel*, Agentic Information Theory current project page (updated December 2026), https://www.gokhanmergen.com/agentic-information-theory/problems/multi-receiver-wiretap-channel.html . Actual claims explicitly include exact rational pairwise less-noisy tests and positivity of multi-receiver common secrecy capacity, and separately the absence of a general computable formula for the latter. These are directly adjacent prior achievements, not claimed anew. Our exact capacity value claim is only the ordinary single legitimate receiver; our general signed-entropy optimization result provides the fuller exact value/optimizer computation in that domain.

[FF22] Oisín Faust and Hamza Fawzi, *Strong Data Processing Inequalities via Sums of Squares*, IEEE ISIT 2022, pp.766–771, actual manuscript https://www.damtp.cam.ac.uk/user/hf323/sdpi-sos.pdf , Eq.(1), Theorem 1: convergent certified SDP upper bounds on fixed-reference SDPI coefficients. The exact rational three-way threshold test above is separate.

[BPR06] Saugata Basu, Richard Pollack and Marie-Françoise Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006. Standard effective real closed field quantifier elimination, semialgebraic connected components and path connectedness, and algebraic sample point algorithms.

[Can88] John Canny, *Some algebraic and geometric computations in PSPACE*, Proceedings of STOC 1988, 460–467, https://people.eecs.berkeley.edu/~jfc/papers/88/Castoc88.pdf and https://www2.eecs.berkeley.edu/Pubs/TechRpts/1988/6041.html . Existential theory of the reals in polynomial space, explicitly prior. Our proof first produces polynomial-size existential threshold tests, then invokes this result.

[AAM21] Mikkel Abrahamsen, Anna Adamaszek and Tillmann Miltzow, *The Art Gallery Problem is \(\exists\mathbb R\)-complete*, JACM 69 (2022), article 4, DOI 10.1145/3486220, actual manuscript https://research-portal.uu.nl/ws/files/145819294/3486220.pdf . The ETR-INV \([1/2,2]\)-bounded addition/inversion/constant feasibility completeness theorem is the precise prior hardness source. We use only that source problem, not any geometric gadgets.

[Chen26] Ruiyang Chen, *Undecidability of bag query containment and unconditional linear information inequalities*, arXiv:2612.24918v1, December 15, 2026, https://arxiv.org/pdf/2612.24918 . Actual Theorem 2, printed p.2, explicitly fixes the number of entropy variables in a co-r.e.-complete subfamily, but leaves alphabet sizes and coefficient magnitudes unbounded; the binary linear witnesses have vector-valued observations. The result and its reported Lean proofs are prior for the unbounded decision problem.

[Cha26] ChaZhengxuan, *A Quantitative Entropy Calculus for Undecidability of Linear Information Inequalities and Bag Query Containment*, December 23, 2026, https://hexagonmath.org/pdf/2612.06549v1 . Actual Theorem A and §1 specify unbounded alphabet sizes, and §8 states prior unbounded approaches and formalization scope. The reported general undecidability and its proof status are acknowledged; our fixed-alphabet computation does not require the validity of that foundational result. The no-computable-counterexample-alphabet-bound observation is only a corollary using that prior result (or [Chen26]).

Classical finite entropy and mutual-information nonnegativity and independence equality, standard coding theorems, maximum-entropy KKT equations, rational Hessian criteria, and real algebraic geometry are antecedents. Broad own repository searches for signed entropy algebraic optimization, fixed-alphabet information inequality decision, rational secret channel exact capacity and mutual information real complexity found no matching general signed nonconvex theorem. The specific novel mechanism claimed is the rational-face reference identity together with exact polynomial critical-value graphs and the binary-mutual-information \(\exists\mathbb R\) threshold classification. Independent cold mathematical audits reconstructed the full theorem. Broad current primary-source and own searches, including raw WRS/AIRR title and source screening, found no exact general signed nonconvex result; ordinary rational DMC algebraicity and rational less-noisy decision are explicitly prior.
