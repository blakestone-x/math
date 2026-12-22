# Stationary loss, additive mass spread, and the back edge

Consider either finite-offspring law from the [weighted-cloud theorem](../4317-weighted-cloud-reach/theorem.md). A displacement of \(d=\log 2\) doubles additive weight, and one of \(-d\) halves it. Start the fixed-size system in the stationary law of the normalized finite reachable gap chain from the colocated state, as in [the finite-population analysis](../4313-identical-marks-distinct-reach/finite-populations.md). Write its positions relative to the front as \(-j_i d\), and put
\[
 w_i=2^{-j_i},\quad W=\sum_i w_i,\quad p_i=w_i/W,\quad
 H=\sum_i p_i^2,\quad J=\max_i j_i.
\]
For the next generation let \(U\) denote the total pre-selection child additive mass, and \(T\) the additive mass of the \(N\) retained children, both measured relative to the old front. Write \(v_N\) for raw front speed in natural displacement units. Define \(D=-\mathbb E[\log(U/W)\mid w]\) and \(Q=\mathbb E[\log(U/T)\mid w]\). Then
\[
 -v_N=\mathbb E[D+Q],\qquad
 \frac{3}{64}H\le D\le 3H,\qquad
 Q\ge \frac{N2^{-J}}{32W}.
\]
In particular,
\[
 \mathbb E H\le \frac{64}{3}(-v_N),\qquad
 \mathbb E\frac{N2^{-J}}{W}\le32(-v_N).
\]
These are bounds on the additive-weight profile in rank and on its compensating back edge. By [the leading speed law](../4309-universal-relative-ground-energy/theorem.md), \(-v_N=\Theta((\log N)^{-2})\) for these two models (their tilted jumps are \(\pm d\) with variance \(d^2\), and the finite family marks have no large-tail term). Thus the first \(o((\log N)^2)\) ranked particles carry a vanishing expected fraction of the additive mass, and with \(L=\log_2 N\),
\[
 \mathbb P\!\left(J+\log_2 W\le L+2\log_2L-b\right)\le C2^{-b}
 \qquad(N\ge 2,\ b\ge0).
\]
One also has \(\mathbb P(W\le x)\le(64/3)(-v_N)x^2\), since the front particle has weight \(1\).

## Proof

Writing \(W'\) for the next normalized cloud mass, the front moves \(\log T-\log W'\). Bounded moments and stationarity give \(v_N=\mathbb E\log(T/W)\): sum the one-step identity in time, or use the finite irreducible relative chain and its ergodic mean of front increments. All logs are integrable since \(W/2\le T\le U\le4W\); for the lower bound choose any one child per parent, and the top \(N\) maximize total weight.

The single-family total weight multiplier \(Y\) is \(4\) with probability \(1/7\) and \(1/2\) with probability \(6/7\) in either law. Thus \(Z=U/W=\sum_i p_iY_i\) has conditional mean 1 and variance \((3/2)H\). On \([1/2,4]\) the second derivative of \(f(z)=z-1-\log z\) lies between \(1/16\) and \(4\), and \(f(1)=f'(1)=0\). Therefore \((z-1)^2/32\le f(z)\le2(z-1)^2\). Conditional expectation yields both bounds on \(D\). The means of the family sizes are \(5/4\), and each family is nonempty, so the conditional expected number of discarded children is exactly \(N/4\). Each has relative weight at least \(2^{-J}/2\). Therefore
\[
 Q\ge \mathbb E[(U-T)/U\mid w]\ge
 \frac{\mathbb E[U-T\mid w]}{4W}\ge \frac{N2^{-J}}{32W}.
\]
Telescoping and the two nonnegative contributions yield the expectations. For any \(m\) indices, Cauchy–Schwarz bounds their total normalized additive weight by \(\sqrt{mH}\). For the back-edge tail, the displayed event implies \(N2^{-J}/W\ge 2^b/L^2\), so apply Markov and the leading speed bound.

**Limitations.** \(D\) is the same function of a given profile in both models; its expectation can differ because the stationary profile laws can differ. The trimming loss \(Q\) uses how the weights are split between siblings and is not specified by the shared one-family total. The results do not control additive-weight gaps on \(o(\log N)\), show that the two speeds differ, or determine a stationary fine correction.

**Independent check and context.** The stationary telescoping and two bounds were reconstructed independently and then cold-audited. The comparison and rate use [Bérard–Gouéré’s branching-selection setting](https://arxiv.org/abs/0811.2782) and the version-pinned leading law above. This note does not claim priority for logarithmic telescoping or the concavity argument.
