# Adversarial review of the finite Fitzpatrick argument

26 December 2026. I audited the 405-line version of area-stairs.tex. The staircase bound, its sharpness, the endpoint characterization, the nonreflexive counterexamples and the stated asymptotic for absolute norms survive this review. One background assertion about subdifferentials needs its standard properness and lower semicontinuity qualification. The first-order sources do not supply the higher-order endpoint characterization.

## Scope and wording

* In the introduction use “subdifferentials of proper lower semicontinuous convex functions.” Without a standing convention, “all convex subdifferentials” is false. For the convex indicator of the open interval \((0,1)\), the subgradient graph is \((0,1)\times\{0\}\), which is not maximal and does not satisfy the displayed infimum at \(c=2,p=0\). All constructed witnesses are continuous finite convex functions.
* In the endpoint theorem put the biconditional outside the quantifiers. For example, “The equality \(S_k(D)=S_{k-1}(D)\) holds if and only if the following implication is valid for every real Banach space \(X\), every maximally monotone operator \(T\) of type (NI) on \(X\), and every \((x,p)\in X\times X^*\).” The intended reading is supported by the proof and the next corollary. The alternative reading asserting the biconditional separately for each fixed \(X,T\) would fail on every reflexive space when the increment is positive.
* In the reflexivity corollary, spell out “for every \((x,p)\)” and “for some \(y\in X\) and \(q\in\partial f(y)\).” Testing rank-one compositions allows the functional to vary. One arbitrarily prescribed functional would not be justified. The negative example already occurs at \((0,0)\). In the last phrase one could say “it suffices to test all \(f=\psi\circ\ell\) with \(\ell\in X^*\) and \(\psi\) convex Lipschitz and bounded below.”
* \(G_k\) may be infinite for a merely maximally monotone operator at high order. The proof consistently treats the finite case and invokes no equality of \(F_{T,k+1}\) with the duality product on the graph for an arbitrary monotone \(T\).

## Operator estimates

The indexing follows [Bauschke–Singh–Wang, arXiv:2206.14872v1](https://arxiv.org/abs/2206.14872v1), equation (84), on setting \(n=k+1,\ (y_i,q_i)=(a_{n-i},a^*_{n-i})\). The \(p\)-terms telescope to \(\langle y_k-x,p\rangle\). Their Theorem 7.3 uses chains of Hilbert resolvents. [Yang, arXiv:2608.13139v3](https://arxiv.org/abs/2608.13139v3), Lemma 3.1, equation (18), and Corollary 3.1, give the weighted quasidensity property and the converse for a maximal monotone operator with precisely the indicated sign. Yang's Theorem 3.1 corresponds to \(k=1\) with a weighted Euclidean norm. His example distinguishing near attainment from attainment does not by itself prove this manuscript's dichotomy. [Yao, arXiv:0905.4056v1](https://arxiv.org/abs/0905.4056v1), Definition 3.8 and Theorem 3.10, are useful related reading on the order convention and the special class of symmetric linear relations.

For each fixed \((c,p)\) with finite first-order gap, the weighted squared radii on the approximating sequences are bounded by \(G_1(c,p)+o(1)\), so the scalar limits used in the proof genuinely exist after extracting subsequences. The residual is the sum of two nonnegative terms. It gives \(r_\lambda=\lambda s_\lambda\) and convergence of the pairing to the product. Monotonicity of two graph points gives
\[
 0\le \langle y_\lambda-y_\mu,q_\lambda-q_\mu\rangle
 \le -\langle c-y_\lambda,q_\lambda-p\rangle
     -\langle c-y_\mu,q_\mu-p\rangle
     +r_\lambda s_\mu+r_\mu s_\lambda
\]
with radii at the chosen terms. Passing to the limits gives the asserted sign. Equal weights give uniqueness of the scalar limit and no uniqueness of graph points is needed. For \(\lambda\le\mu\), a decrease in \(r\) would force a decrease in \(s\) as well, impossible. An increase in \(s\) likewise forces an increase in \(r\). This proves the stated two-sided comparison, hence continuity. The estimates \(r_\lambda^2\le\lambda G_1\), \(s_\lambda^2\le G_1/\lambda\) give both endpoint limits.

At a missed closed rectangle, if the limiting \(s_\lambda<b\) and \(r_\lambda<a\), sufficiently late terms would already be inside. The non-strict inequalities on the limiting boundary are therefore correct. The choice \(r_\lambda=(1-\delta/2)a\) leaves a strict margin on both the width and the desired pairing, enough to choose a single actual graph point for each step. Attainment instead allows \(r_\lambda=a\) and forces \(s_\lambda>b\). In a reflexive space apply surjectivity of the translated sum \(J_X+\lambda T(c+\cdot)\) to \(\lambda p\). Then \(\lambda(p-q)\in J_X(y-c)\), with the required sign.

A finite \(G_k(x,p)\) controls the next \(G_1\) at every already chosen prefix of length less than \(k\), including the empty one. An arbitrarily large next contribution could be retained by repeating that point for the remaining steps. Zero widths can be dropped, and zero heights form a terminal tail. The triangle inequality and lower-set property ensure that the rectangle at each new center is missed. The same \(\delta\) works through the finite iteration without a uniform bound over the previous centers. When area is positive a positive rectangle exists, hence strictness in the attained case.

## Scalar optimality and norms

The extension of the nonincreasing profile is upper semicontinuous even at \(0\) and \(R\), and hence left continuous at positive arguments through \(R\). Left moving averages plus the bump strictly exceed it on \([0,R]\). On negative arguments the approximating derivative has absolute value at least its value at zero, so the reflected side also misses \(D\). The scalar antiderivative is convex and bounded below.

At a last descending step followed by a strictly ascending one, the difference of the old and shortened sums is the negative width times the difference between the heights at the intermediate and following points. It is nonpositive. A terminal descending step has nonpositive contribution. At repeated scalar positions remove the later member of each consecutive equal pair, preserving the earlier incoming contribution. Repeat this removal whenever a deletion creates a new equal pair. The argument still works for vertical subgradient segments because heights are ordered at distinct points. The largest available height gives each term of a nondecreasing chain. If all terms disappear, a stationary chain at zero is available for these particular scalar functions.

Compactness of maximizing chains and the upper limit estimate imply convergence of the constants for every fixed \(k\). The same family even converges uniformly over \(k\). Indeed the \(G_k\)'s are bounded by the corresponding Fenchel–Young gap by telescoping the subgradient inequalities, those gaps converge to the area by dominated convergence, and \(S_m\uparrow|D|\) controls all \(k\ge m\). This covers the degenerate zero-area case too.

For the absolute norm corollary the first-quadrant unit ball is lower by unconditionality and convexity. Concavity and upper semicontinuity make its profile continuous up to the endpoints. When \(b(R)>0\), every point of the vertical segment of absolute heights from zero to \(b(R)\) is at norm one since \(N(R,0)=1\). The constant left and zero right extensions introduce no closer point. Dilations below the true distance suffice even if the distance is not attained. Distance zero uses only \(G_k\ge0\). The formulas for the Euclidean first constant, maximum norm and sum norm agree with the rectangle optimization.

## Endpoint and nonreflexivity

When \(S_k=0\), omission of the origin displacement and maximality give \(G_1>0\). For a positive plateau choose the shorter optimal partition and remove zero steps. Failure of the small-radius improvement would give \(y_j\to x\) and \(\|q_j-p\|\le b_1+1/j\). A weak-star convergent subnet of the bounded dual terms exists, without a separability assumption. Strong convergence of the first terms and boundedness of the second pass the monotonicity inequalities to the limit. Maximality places the limit pair in the graph. Lower semicontinuity of the norm and \(b(0)\ge b_1\) contradict omission. The inserted rectangle need not be contained in \(D\), since it was separately proved to be missed. The rest of the original first width is positive after shrinking \(\delta\), and the remaining rectangles are missed by the previous triangle argument. Thus the extra positive contribution is valid.

For a strict increment \(S=S_k>S_{k-1}\) the loss \(\Delta\) is well defined since the union of the endpoint constraints is closed on the compact partition simplex. Upper semicontinuity gives lower semicontinuity of the loss. Endpoint zero costs one positive index, so \(\Delta(0)=S-S_{k-1}>0\). Moving the endpoints in \([t,s]\) down to \(t\) in an optimum constrained at \(s\) can lose area only over \([t,s]\), at most \(B(s-t)\). Moving them up to \(s\) in an optimum constrained at \(t\) reduces the old coverage by at most \(b(t)-b(s)\) per unit length. This proves both slack inequalities, including the sign of the asymmetric one. Together with left continuity of \(b\) they imply left continuity of \(\Delta\) at \(t>0\).

For \(\alpha=1/(2R)\), \(h_0\) is nonincreasing by the upper slack inequality. One may take \(0<a<R\). At every endpoint of an arbitrary partition the constrained loss is at most its actual loss \(L\). Thus the addition from \(h_0-b\) is at most \(L/2\). If the bump adds a nonzero summand there is an endpoint below \(a\), giving \(L\ge\Delta(0)/2\); the total bump contribution is at most \(2Ba<\Delta(0)/4\). The new maximum is exactly \(S\).

For \(t<r\) one has \(h(t+)\ge b(t+)\ge b(r)\). Equality forces \(\Delta(s)\to0\) as \(s\downarrow t\). Take constrained maximizing partitions with these \(s\)'s in the same positive-index position. Every limiting partition along a convergent subsequence is optimal for \(b\). A zero width or zero height could be removed, contradicting \(S>S_{k-1}\). The positive width at \(t\) also rules out \(t=0\). Upper semicontinuity of the finitely many summands and convergence of their sum to the limiting sum force convergence term by term. Therefore \(b(t)=b(t+)=b(r)\). Adjacent equal heights could be merged, so the next height is strictly smaller or zero if absent. The next endpoint if present lies strictly to the right of \(t\). Moving \(t\) a little to the right, without exceeding \(r\) or reaching that next endpoint, leaves its height unchanged and strictly increases the sum. This proves the strict jump inequality even on plateaux and at a right discontinuity.

For \(\ell(x)=\sum2^{-j}x_j\) on \(c_0\), the norm is one by truncation and no unit vector attains it, since equality in the weighted average requires every coordinate to have absolute value one. The scalar antiderivative of \(-h\) is continuous, convex, Lipschitz and bounded below since \(h\) is bounded, nonnegative and zero on \((R,\infty)\). Subgradients vanish on \(\ker\ell\) by testing both signs in the kernel. Surjectivity of \(\ell\) gives the full scalar subgradient segment times \(\ell\), and every scalar chain lifts because its points have no prescribed norm bound when computing \(G_k\). At \(\ell(x)\le0\) the right-hand height is at least \(2B\), including the case \(\ell(x)=0\). At \(0<\ell(x)\le\|x\|\le R\) strict nonattainment forces \(\ell(x)<\|x\|\), allowing the jump inequality to exclude even the smallest scalar height. The graph therefore misses \(D\) at equality. James's theorem extends the same proof to every nonreflexive real Banach space.

The measure-theoretic plateau reformulation is valid. The optimal union of \(k-1\) closed rectangles is closed. A missing point with positive coordinates adds a region of positive area via its lower rectangle. Conversely a positive rectangle contained almost everywhere in closed \(D\) is contained in \(D\), since the rectangle is the closure of its interior.

## Asymptotics and a strengthening to every compact lower set

The draft's calculation for concave \(b\) is sound. Endpoint continuity and monotonicity of its derivative imply absolute continuity by the fundamental theorem on interior intervals and passage to the endpoints. The error of each right rectangle is \(\int_u^v(t-u)(-b'(t))\,dt\). The lower refinement has at most \(k+m\) nondegenerate pieces. The lower sums of \(\sqrt{-b'}\) converge even for an unbounded endpoint derivative, by using dyadic refinements and monotone convergence. The last-interval upper bound \(\epsilon\int_{R-\epsilon}^R w/n_i\) is valid without boundedness at \(R\). For the Euclidean disk the substitution \(u=t^2\) gives the integral \(\mathrm B(3/4,3/4)/2\), and hence constant \(\mathrm B(3/4,3/4)^2/8\).

The following extends that limit to arbitrary compact lower sets, with jumps and singular continuous parts allowed. This independent observation has not been exhaustively checked for priority in one-sided quantization theory.

**Claim.** For every nonempty compact lower \(D\), with \(b\) as in the draft,
\[
       \lim_{k\to\infty} k\big(|D|-S_k(D)\big)
               =\tfrac12\left(\int_0^R\sqrt{-b'(t)}\,dt\right)^2 .
\]

If \(R=0\) this is immediate. Otherwise use the finite positive Stieltjes measure \(\mu\) on \([0,R)\) with \(\mu([u,v))=b(u)-b(v)\) for \(0\le u\le v\le R\). The half-open convention records each right jump at its left endpoint because \(b\) is left continuous. For any finite positive measure \(\nu\) on \([0,R)\), let \(E_k(\nu)\) be the infimum of
\[
          \sum_{i=1}^{k}\int_{[t_{i-1},t_i)}(s-t_{i-1})\,d\nu(s),
          \qquad 0=t_0\le\cdots\le t_k=R.
\]
Fubini applied to \(b(t)-b(v)=\mu([t,v))\) shows that \(E_k(\mu)\) is the optimal deficit with the final endpoint forced to be \(R\). Consequently
\[
 E_{k+1}(\mu)\le |D|-S_k(D)\le E_k(\mu).
\]
Indeed one may add \(R\) to a free partition. Refining a partition only decreases its cost. Combining two partitions, and separately using the uniform partition, yields
\[
 E_{m+n}(\rho+\nu)\le E_m(\rho)+E_n(\nu),\qquad
 E_n(\nu)\le R\|\nu\|/n .
\]
Also \(E_n\) is monotone in the measure.

For a nonnegative, finite interval-step density \(g\), the refinement and proportional subdivision proof in the draft gives
\[
 \lim_k kE_k(g\,dt)=C(g):=\tfrac12\left(\int\sqrt g\right)^2 .
\]
This passes to every nonnegative \(w\in L^1\) by approximation. Fix \(0<\theta<1\) and \(r=\lfloor\theta k\rfloor\). Apply the two inequalities
\[
 E_{k+r}(g\,dt)\le E_k(w\,dt)+E_r(|g-w|\,dt),\qquad
 E_k(w\,dt)\le E_{k-r}(g\,dt)+E_r(|g-w|\,dt).
\]
Thus the liminf of \(kE_k(w\,dt)\) is at least \(C(g)/(1+\theta)-R\|g-w\|_1/\theta\), and its limsup at most \(C(g)/(1-\theta)+R\|g-w\|_1/\theta\). Let \(g\to w\) in \(L^1\), using \(\int|\sqrt g-\sqrt w|\le\sqrt{R\|g-w\|_1}\), then let \(\theta\downarrow0\).

For a finite singular measure \(\sigma\), take a compact Lebesgue-null set carrying all but \(\epsilon\) of the mass and cover it by finitely many intervals of total length less than \(\epsilon\). Add their endpoints and subdivide each interval \(I\) into \(\lceil k |I|/(3\epsilon)\rceil\) pieces, also using a uniform subdivision of the full domain into \(\lfloor k/2\rfloor\) pieces. The common refinement has at most \(k\) intervals for large \(k\) because the number of covering intervals is fixed. Inside the covered set the mesh is at most \(3\epsilon/k\), and elsewhere it is at most \(R/\lfloor k/2\rfloor\). Thus
\[
         \limsup_k kE_k(\sigma)\le 3\epsilon\|\sigma\|+2R\epsilon .
\]
The limit is zero. Finally write \(\mu=w\,dt+\sigma\), where \(w=-b'\) almost everywhere by differentiation of monotone functions. The lower bound follows by monotonicity. For the upper bound use \(E_k(\mu)\le E_{k-r}(w\,dt)+E_r(\sigma)\) and let \(\theta\downarrow0\). The free-endpoint comparison gives the claimed limit.
