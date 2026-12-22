# The actual selected entrance counts differ in the two lattice models

Use the two [4311 laws](../4311-finite-height-boundary-barrier/theorem.md) and the deterministic starting-cloud setting of the [simultaneous-entrants theorem](../4328-simultaneous-entrants/theorem.md). In particular assume the genuine first hit \(\tau\) of level \(K\), with initial front zero and additive mass \(W\), satisfies \(\Pr(\tau\le T)\ge cW2^{-K}\) for fixed \(c>0\) and \(N\to\infty\). The law in [4323](../4323-stationary-excursion-time/theorem.md) supplies this hypothesis for the indicated typical rare-event clouds. Let \(M\) count particles **actually selected** at \(K\) in generation \(\tau\).

**Theorem.** Under model B the conditional probability that \(M\) is odd given \(\tau\le T\) tends to zero; under A its liminf is at least \(1/4\). Moreover B has conditional probability zero of \(M=1\) for every \(N\ge2\), while A has conditional probability bounded below by a positive constant depending only on \(c\). These are distinctions in an actual selected entrance group, not in an unselected proxy or in the long-run speed.

Indeed \(M\) has conditional mean at most \(c^{-1}\), by the expected full-forest first-hit count. Just before generation \(\tau\), only parents at \(K-1\) can beget a child at \(K\), since no selected site reached \(K\) earlier and all steps are \(\pm1\). Suppose there are \(n\) such parents. Conditional on the past and on entrance in the next generation, the pretrim count \(Z\) is the sum of \(n\) independent bright counts, conditioned on \(Z>0\). The actual count is \(M=\min(Z,N)\). In B every bright count is zero or two; \(Z\) is even, so an odd selected count can occur only on \(M=N\), whose conditional probability given \(\tau\le T\) is at most \(1/(cN)\). And \(M=1\) is impossible for \(N\ge2\).

In A, bright counts one and two have probabilities \(q_1=1/28\) and \(q_2=3/28\). For every \(n\ge1\),
\[
 \Pr(Z\text{ odd}\mid Z>0,n)
 =\frac{1-(1-2q_1)^n}{2[1-(1-q_1-q_2)^n]}
 \ge\frac{q_1}{q_1+q_2}=\frac14.
\]
To obtain the inequality write numerator and denominator as geometric sums and use \(1-2q_1\ge1-q_1-q_2\). The parity statement follows by averaging over pre-entrance histories and subtracting the probability of \(M=N\).

Let \(n_\tau\) denote the count of parents at \(K-1\) in the pre-entrance generation. Since \(Z\le2n\le2N\), one has \(M\ge Z/2\). Also \(E[Z\mid Z>0,n]\ge n/4\), since the unconditional mean bright count in either law is \(1/4\). Thus \(E[n_\tau\mid\tau\le T]\le8/c\). Choose \(n_0=\lceil16/c\rceil\); conditionally on entrance, \(n_\tau\le n_0\) with probability at least one half. In model A the probability of exactly one pretrim hit at given \(n\) is \(n q_1(1-q_1-q_2)^{n-1}\) before conditioning on \(Z>0\), and conditioning only increases it. For \(1\le n\le n_0\) this is at least \(q_1(1-q_1-q_2)^{n_0-1}\). Therefore the conditional selected one-entrant probability is at least half this positive number.

The proof neither proves convergence of the whole entrance count in A nor gives a regenerative cycle. This elementary distinction complements the law for [the projected reward from simultaneous entrants](../4328-simultaneous-entrants/theorem.md); a comparison of model-specific expected logarithmic rewards would still need their background and entrance count together.
