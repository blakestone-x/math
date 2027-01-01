---
title: "Deleting slack constraints in the spherical perceptron: exact leave-out identity and the high-load instability clock"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

A strictly slack inequality can have zero local force yet be essential to the global optimum of a nonconvex random spherical perceptron. We derive an exact finite-dimensional formula, up to the exponentially small nonnegative-margin event, for the probability that a uniformly sampled batch of deleted constraints was entirely slack at the original optimizer but its deletion strictly increases the optimum. The formula depends only on the optimum margin of the independent remaining instance and a hypergeometric active-set count. Combining it with Montanari–Zhong–Zhou's rigorous high-load satisfiability bounds gives an exact threshold law: at load \(\alpha\to\infty\) after dimension tends to infinity, a random batch of size \(2c\alpha/\log\log\alpha\) changes the global optimum with probability tending to \(1-e^{-c}\), despite all constraints in the batch being slack with probability tending to one. The first strict improvement under sequential random deletions has a mean-one exponential scaling limit and occurs before the first deletion of an originally active constraint with probability tending to one. The result directly addresses the slack-instability mechanism of After42 question math-20, but not its fixed-load macroscopic angular-displacement requirement.

## 1. Setting and statements

For integers \(n\ge2,m>n\), let \(g_1,\ldots,g_m\) be independent standard Gaussian vectors in \(\mathbb R^n\). Define the maximum spherical margin and its optimizer

\[
\kappa_{n,m}=\max_{\|u\|=1}\min_{1\le i\le m}g_i\cdot u,\qquad
u_{n,m}\in\operatorname{argmax}_{\|u\|=1}\min_i g_i\cdot u.
\]

Use a deterministic measurable lexicographic tie-breaking rule, as in After42 question math-20 [1]. Let \(S\) be a uniformly random \(k\)-subset of \(\{1,\ldots,m\}\), independent of the Gaussian data, for \(0\le k<m\). Let \(\kappa^{(-S)},u^{(-S)}\) denote the optimum after deleting \(S\). We call an index active if \(g_i\cdot u_{n,m}=\kappa_{n,m}\) and slack if the inequality is strict. Let \(A_S\) be the event that every deleted index is slack at \(u_{n,m}\), and \(C_S\) the event of strict improvement \(\kappa^{(-S)}>\kappa_{n,m}\). Define \(\Phi\) to be the standard Gaussian distribution function and

\[
e_{n,j}=\mathbb P(\kappa_{n,j}\ge0).
\]

For \(j>n\), Wendel's formula [2] gives
\(e_{n,j}=2^{-(j-1)}\sum_{r=0}^{n-1}\binom{j-1}{r}\), with equality of the strict and weak sign events almost surely. In particular if \(j/n\to\alpha>2\) this probability decreases exponentially in \(n\).

**Theorem 1 (finite-dimensional leave-out identities).** For \(m-k>n\) and with the usual convention \(\binom{a}{b}=0\) for \(b>a\),

\[
\left|\mathbb P(A_S)-\frac{\binom{m-n}{k}}{\binom{m}{k}}\right|\le e_{n,m},
\tag{1}
\]

\[
\left|\mathbb P(C_S^c)-
\mathbb E[(1-\Phi(\kappa_{n,m-k}))^k]\right|\le e_{n,m-k},
\tag{2}
\]

and

\[
\left|
\mathbb P(A_S\cap C_S)
-\left\{\frac{\binom{m-n}{k}}{\binom{m}{k}}
-\mathbb E[(1-\Phi(\kappa_{n,m-k}))^k]\right\}\right|
\le 2e_{n,m}+e_{n,m-k}.
\tag{3}
\]

In the negative-margin event the full optimizer is almost surely unique and exactly \(n\) indices are active. Moreover any deletion of an active index strictly improves the margin, and a strict improvement after deleting an entirely slack batch necessarily changes the optimizer direction itself, even though the old optimizer remains a strict local optimum.

All claims are about strict global improvement, not simply a change of active set or a re-selection among tied maxima.

**Theorem 2 (high-load threshold).** Write \(m=\lfloor\alpha n\rfloor\) and always interpret limits in the order \(n\to\infty\) at fixed \(\alpha>2\), followed by \(\alpha\to\infty\). Let

\[
q_\alpha=\frac{\log\log\alpha}{2\alpha},
\]

defined for sufficiently large \(\alpha\). If \(k=k(\alpha)\) satisfies \(k q_\alpha\to c\in[0,\infty)\), then
\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
\left|\mathbb P(A_S\cap C_S)-(1-e^{-c})\right|=0.
\tag{4}
\]
In this regime \(\mathbb P(A_S)\to1\) in the same double-limit sense. If instead \(k q_\alpha\to\infty\) but \(k/\alpha\to0\), then \(\mathbb P(A_S\cap C_S)\to1\).

In particular there is a scale of randomly deleted entirely slack batches that strictly improves the global optimum with nonvanishing probability even though the old optimum is unchanged throughout a neighborhood. The statement does not give a positive lower bound on the angle between old and new optimizers.

**Theorem 3 (first instability clock).** Permute all \(m\) constraints uniformly and independently. Delete them successively in that order. Let \(T\) be the first deletion count at which the maximum margin is strictly larger than its original value, setting \(T=m+1\) if no improvement occurs before all constraints are removed (the empty instance may equivalently be given infinite margin). Let \(T_A\) be the first deletion count at which an originally active index is deleted. At high load as above,

\[
q_\alpha T\ \Longrightarrow\ \operatorname{Exp}(1),\qquad
\mathbb P(T<T_A)\longrightarrow1,
\tag{5}
\]

where convergence is again in the indicated successive-limit sense. Its mean obeys

\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
|q_\alpha\mathbb E T-1|=0.
\tag{6}
\]

For (6) we adopt \(T=m+1\) in the empty-instance convention just specified; the exceptional sign-event term is exponentially small in dimension. Also the expected number \(L_{n,m}\) of individually slack but globally essential constraints (whose single deletion increases the margin) satisfies

\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
\left|\frac{\mathbb E L_{n,\lfloor\alpha n\rfloor}}{(n/2)\log\log\alpha}-1\right|=0.
\tag{7}
\]

Thus there are asymptotically many more individually globally essential slack constraints in expectation than the \(n\) active ones, at high load.

## 2. Generic negative-margin geometry

We first record the deterministic geometry away from a probability-zero algebraic exceptional set.

On \(\{\kappa_{n,m}<0\}\) the origin lies in the interior of the convex hull of \(g_1,\ldots,g_m\). Equivalently, no nonzero direction makes every scalar product nonnegative. Consider the polar polytope with the sign convention

\[
P_m=\{x\in\mathbb R^n:-g_i\cdot x\le1,\quad 1\le i\le m\}.
\]

It is compact and has zero in its interior. The radial distance in any unit direction \(u\) is

\[
r_m(u)=\frac{1}{\max_i(-g_i\cdot u)}
=-\frac{1}{\min_i g_i\cdot u}.
\]

Maximizing \(r_m(u)\) over the sphere is equivalent to maximizing the negative margin. Thus \(-1/\kappa_{n,m}\) is the largest Euclidean norm in \(P_m\), and \(u_{n,m}\) is its maximizing direction.

With probability one, every \(n\) distinct Gaussian row vectors are linearly independent, and no \(n+1\) distinct affine hyperplanes \(-g_i\cdot x=1\) meet. Both assertions hold since the failure events are proper determinant-zero sets. Hence every vertex of \(P_m\) is simple, with exactly \(n\) active inequalities. The square of the Euclidean norm is strictly convex, so a maximizing point of a compact polytope must be a vertex: a nonvertex would be a nontrivial convex combination with strictly smaller squared norm than the maximum. Distances of any two candidate vertices determined by distinct \(n\)-subsets of rows are almost surely different. Indeed each vertex's coordinates are rational functions of the corresponding rows on the full-rank event. For two subsets \(D\ne E\), the equality of squared norms after clearing denominators is a polynomial equality. It is not an identity: fix all rows except one row belonging to \(D\setminus E\), with all relevant ranks full, and scale that row by a positive parameter \(\tau\). The \(E\)-candidate remains unchanged, whereas the \(D\)-candidate must lie on the affine line determined by the other \(n-1\) equalities and meet the scaled row at right-hand side one. Its norm diverges as \(\tau\downarrow0\), by the fixed nonzero row's scalar product growing as \(1/\tau\). Thus equality is a proper polynomial condition. A finite union of these events has Lebesgue measure zero.

It follows that on the negative-margin event there is a unique maximizing vertex \(x_*\), hence a unique optimizer direction \(u_*=x_*/\|x_*\|\). Exactly \(n\) rows are active for the original spherical margin.

Now delete an active index \(i\), possibly together with other rows. The other \(n-1\) originally active hyperplanes have a one-dimensional common tangent space, generated by a nonzero vector \(d\). For sufficiently small \(s>0\), both \(x_*+sd\) and \(x_*-sd\) satisfy all the remaining inequalities: remaining originally active equalities are unchanged, the index \(i\) is absent, and every original slack inequality continues to hold by its strict margin. At least one of these two points has norm strictly larger than \(\|x_*\|\), since the average of their squared norms is \(\|x_*\|^2+s^2\|d\|^2\). If the new polar is bounded this strictly increases the radial maximum and hence the negative margin. If it is unbounded, the new margin is nonnegative and again strictly larger than the old one. Thus deletion of any active index forces strict improvement.

Conversely, if the deleted batch is entirely slack, all removed scalar products are strictly above the optimum value at \(u_*\). In a sufficiently small spherical neighborhood of \(u_*\), both the original and remaining lower envelopes coincide: remaining active rows have values near the original optimum, whereas omitted rows stay strictly above them. As the original optimizer is unique, it remains a strict local optimum. If the global margin strictly increases, the new optimizer cannot have direction \(u_*\), because the remaining rows still attain the old margin there. This proves all the geometric assertions.

These arguments apply almost surely simultaneously to all subinstances of the finite Gaussian data: there are only finitely many row subsets, and the same general-position property suffices.

## 3. The leave-out identities

On \(\kappa_{n,m}<0\), the active set has size exactly \(n\). Conditional on the data, the probability that a uniform \(k\)-subset avoids it is therefore \(\binom{m-n}{k}/\binom{m}{k}\), independent of the data. On the complementary event, the conditional probability lies between zero and one. This proves (1).

Condition on a fixed omitted subset \(S\) and on the remaining rows. Write their margin as \(\widehat\kappa\) and their selected optimizer as \(\widehat u\). On the event \(\widehat\kappa<0\), this optimum direction is unique. The old and new margins are equal if and only if every omitted row satisfies \(g_i\cdot\widehat u\ge\widehat\kappa\):

- If every omitted row satisfies this inequality, the remaining optimizer is feasible at its own optimal margin in the full instance, so the full margin is the same.
- Conversely, if the margins are equal, any full optimizer is also an optimizer of the remaining instance, and by uniqueness is \(\widehat u\), so the omitted inequalities hold at it.

Given the remaining data, the omitted scalar products at \(\widehat u\) are independent standard Gaussians. They are independent of \(\widehat\kappa\); the conditional probability that all pass is precisely \((1-\Phi(\widehat\kappa))^k\). On \(\widehat\kappa\ge0\) we use only the unit bound on both probabilities, giving (2), since the retained data have the law of \(m-k\) independent Gaussian rows.

On the full negative-margin event the geometric argument proves \(C_S^c\subseteq A_S\). Therefore the probability of \(C_S^c\setminus A_S\) is at most \(e_{n,m}\), and

\[
\mathbb P(A_S\cap C_S)=
\mathbb P(A_S)-\mathbb P(C_S^c)+\mathbb P(C_S^c\setminus A_S).
\]

Equations (1), (2) prove (3).

The sign-event estimate uses Wendel's theorem [2], with Gaussian symmetry and general position. Specifically the event that the origin fails to belong to the convex-hull interior is the event of a supporting closed halfspace through zero. With Gaussian general position a boundary-only contact without a strict separating halfspace has probability zero (indeed an origin boundary point would force a linear dependence among at most \(n\) Gaussian rows in the supporting face). Thus Wendel applies exactly. For \(m/n\to\alpha>2\), the binomial upper proportion \((n-1)/(m-1)\) is strictly smaller than \(1/2\), so the exponential estimate follows from the ordinary binomial Chernoff inequality.

## 4. Inverting the large-load Gaussian satisfiability bounds

The exact input from Montanari–Zhong–Zhou [3, equation (7), Theorems 4.1 and 4.2] is that the pure-noise satisfiability threshold at large negative margin \(b\) is bracketed by a lower threshold giving feasibility with probability tending to one and an upper threshold giving infeasibility with probability tending to one, both asymptotic to

\[
\frac{\log|b|}{\Phi(b)}\qquad (b\to-\infty).
\tag{8}
\]

We use the lower and upper theorems separately; no assumption that a sharp fixed-margin threshold already exists for every \(b<0\) is needed. Their model with independent pure-noise labels and standard Gaussian covariates is precisely our model, after multiplying each row by its independent random sign.

Let \(j=j(n,\alpha)\) have \(j/n\to\alpha>2\) for each fixed \(\alpha\). We claim that for every \(\eta\in(0,1)\),

\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
\mathbb P\left(\left|\frac{\Phi(\kappa_{n,j})}{q_\alpha}-1\right|>\eta\right)=0.
\tag{9}
\]

Indeed define \(b_\pm(\alpha)=\Phi^{-1}((1\pm\eta)q_\alpha)\) for sufficiently large \(\alpha\). Mills' asymptotics imply

\[
|b_\pm(\alpha)|\sim\sqrt{2\log\alpha},\qquad
\log|b_\pm(\alpha)|\sim\tfrac12\log\log\alpha.
\]

Thus the lower and upper thresholds at \(b_-(\alpha)\) are both asymptotic to \(\alpha/(1-\eta)>\alpha\), while those at \(b_+(\alpha)\) are both asymptotic to \(\alpha/(1+\eta)<\alpha\). In the first case, for all sufficiently large fixed \(\alpha\), the actual load is strictly below the rigorous lower bound, so \(\kappa_{n,j}\ge b_-\) with probability tending to one as \(n\to\infty\). In the second, the actual load is strictly above the rigorous upper bound, so \(\kappa_{n,j}<b_+\) with probability tending to one. This proves (9).

There is a useful stronger consequence for the **expectation**:
\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
\left|\frac{\mathbb E\Phi(\kappa_{n,j})}{q_\alpha}-1\right|=0.
\tag{10}
\]
Indeed for each sufficiently large fixed \(\alpha\) the probability outside the fixed threshold bracket tends to zero. In bounding the expectation one divides the outside probability by \(q_\alpha>0\), which is a fixed number at the inner limit. Inside the bracket the ratio differs from one by at most \(\eta\). Now let \(\alpha\to\infty\), then \(\eta\downarrow0\). The order of limits matters; ordinary convergence in probability alone without this fixed-\(\alpha\) bracket would not justify (10).

## 5. Proof of the slack batch threshold

Take \(m=\lfloor\alpha n\rfloor\) and \(k=k(\alpha)\) fixed during the \(n\to\infty\) limit. Then the retained number also has ratio \(\alpha\) and
\[
\frac{\binom{m-n}{k}}{\binom{m}{k}}
\longrightarrow(1-1/\alpha)^k
\qquad(n\to\infty)
\tag{11}
\]
by the product formula for the hypergeometric probability. The exponential sign-event errors vanish.

If \(k q_\alpha\to c<\infty\), then \(k/\alpha\to0\), so (11) tends to one in the subsequent \(\alpha\to\infty\) limit. For the second term of (3), bracket \(\Phi(\kappa_{n,m-k})\) between \((1-\eta)q_\alpha\) and \((1+\eta)q_\alpha\) with probability tending to one for all sufficiently large fixed \(\alpha\), as in the proof of (9). The expectation of its bounded \(k\)-th complementary power is then bracketed in the inner limit by

\[
(1-(1+\eta)q_\alpha)^k
\quad\text{and}\quad
(1-(1-\eta)q_\alpha)^k.
\]

Since \(q_\alpha\to0\), these converge in the outer limit to \(e^{-(1+\eta)c}\) and \(e^{-(1-\eta)c}\). Let \(\eta\downarrow0\) to obtain the exact no-change probability \(e^{-c}\). Substituting in (3) proves (4) and the all-slack assertion.

If \(k q_\alpha\to\infty\) while \(k/\alpha\to0\), the upper bound on the no-change probability from the same bracket tends to zero and the hypergeometric probability still tends to one. The same argument proves the asserted probability tending to one.

For a single omitted row, (3) reduces to
\[
\mathbb P(A_S\cap C_S)
=\mathbb E[\Phi(\kappa_{n,m-1})]-\frac nm
+O(e_{n,m-1}+e_{n,m}).
\]
Multiplying by \(m\) counts all such rows in expectation, by exchangeability. Equation (10) gives in the successive limits
\(\mathbb E L_{n,m}\sim m q_\alpha\sim(n/2)\log\log\alpha\), since the subtracted \(n\) is of lower order. This proves (7).

## 6. The first instability clock

The first \(k\) rows of a uniformly random independent permutation are a uniform \(k\)-subset. The margin is nondecreasing under deletions. Therefore
\[
\mathbb P(T>k)=\mathbb P(C_S^c).
\]
Equations (2), (9), and the same power estimate as above show that for every \(c\ge0\), with \(k=\lfloor c/q_\alpha\rfloor\),
\[
\lim_{\alpha\to\infty}\limsup_{n\to\infty}
|\mathbb P(q_\alpha T>c)-e^{-c}|=0.
\]
This proves the first assertion of (5). Also (4) gives the probability tending to \(1-e^{-c}\) of improvement by this time with *all* deleted rows originally slack. This event implies \(T<T_A\). Let \(c\to\infty\) to obtain the second assertion of (5).

We prove the mean assertion separately, since convergence in law is not sufficient for it. On the full negative-margin event, \(T\le T_A\) by the geometry of §2. Conditionally on the full data, there are \(n\) originally active indices, so
\[
\mathbb P(T_A>k\mid\kappa_{n,m}<0,\text{ data})
=\frac{\binom{m-n}{k}}{\binom{m}{k}}
\le (1-n/m)^k.
\tag{12}
\]
Accordingly for each fixed \(\alpha>2\), the exceptional nonnegative-margin event contributes at most \((m+1)e_{n,m}\to0\) to \(\mathbb E T\), while the negative-margin part of \(T\) is uniformly integrable in \(n\) by the geometric upper tail (12) with \(n/m\) bounded below at fixed \(\alpha\). For every fixed integer \(k\), the retained number \(m-k\) has ratio \(\alpha\). For sufficiently large fixed \(\alpha\), the bracket proof of (9) gives
\[
(1-(1+\eta)q_\alpha)^k
\le\liminf_{n\to\infty}\mathbb P(T>k)
\le\limsup_{n\to\infty}\mathbb P(T>k)
\le(1-(1-\eta)q_\alpha)^k.
\tag{13}
\]
Here the threshold bounds are independent of \(k\); for each fixed \(k\) they apply to the same limiting load. Uniform integrability at this fixed \(\alpha\) permits summation through the inner limsup and liminf, via truncation at a deterministic integer and the geometric tail (12). Thus for sufficiently large \(\alpha\),
\[
\frac{1}{(1+\eta)q_\alpha}
\le\liminf_{n\to\infty}\mathbb ET
\le\limsup_{n\to\infty}\mathbb ET
\le\frac{1}{(1-\eta)q_\alpha}.
\]
Multiplying by \(q_\alpha\), taking \(\alpha\to\infty\), and then \(\eta\downarrow0\) proves (6).

## 7. Relation to After42 math-20 and limitations

After42 question math-20 [1] asks whether, at the specific load \(m=3n\), deleting one random slack constraint has positive limiting probability of moving the optimizer by a nonzero amount in Euclidean norm. Its framing separates local mechanical stability from global selection. Our exact formulas establish a general finite-dimensional identity and a batch-size instability phase at high load; they show changes of the unique optimizer, not any quantitative angular or Euclidean separation.

For the original fixed load \(\alpha=3\), the exact single-row formula gives
\[
\mathbb P(\text{slack deletion strictly improves margin})
=\mathbb E\Phi(\kappa_{n,3n-1})-\tfrac13+o(1).
\]
Thus even establishing a strictly positive limiting incidence of slack improvement at that fixed load can be reduced to a strict quantitative margin statement. The high-load theorem of [3] does not supply that statement at \(\alpha=3\), and we make no such claim. Their linear-programming feasibility bound \(1/\Phi(b)\) is precisely at the non-strict threshold of this incidence formula. Nor would positivity of the incidence alone settle the question's additional macroscopic-distance condition.

The polytope dual representation is classical and also used in [3]; the active-set count is ordinary generic simple-polytope geometry, the exponential sign estimate is Wendel's theorem, and the high-load margin asymptotics are the direct existing theorems of [3]. The new consequence is their combination into exact random-deletion identities and the critical batch/instability-clock law. No novel capacity formula or statement about the microscopic jamming exponents is claimed.

## References

[1] After42, *Can deleting a slack constraint reorganize a jammed optimum?*, question math-20 (original ID ppt70-q11), https://after42.org/questions.html, expert-reviewed questions, October 2026. The statement specifies load three and a positive Euclidean-distance target.

[2] J. G. Wendel, *A problem in geometric probability*, Mathematica Scandinavica **11** (1962), 109–112. https://doi.org/10.7146/math.scand.a-10655.

[3] A. Montanari, Y. Zhong and K. Zhou, *Tractability from overparametrization: the example of the negative perceptron*, Probability Theory and Related Fields **188** (2024), 805–910. https://arxiv.org/abs/2110.15824v3; DOI 10.1007/s00440-023-01248-y. Specifically equation (7), Theorems 4.1 and 4.2 for the high-negative-margin feasibility/infeasibility bounds, and Theorem 4.3/equation (22) for the linear-programming feasibility threshold.
