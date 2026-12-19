# The sharp joint moment cutoff for six-mark toric generator counts

December 19, 2026 UTC. Independently internally audited.

Sample four independent uniform marks in (0,1), put them in order, and add 0 and 1. Independently sample a Haar unimodular lattice in dimension four, as in the limiting model of batch 3835. If G is the minimal homogeneous binomial generator count in that model, then
For the formula below, the expectation averages over both choices.

\[
\mathbb{E}G^q<\infty \quad\Longleftrightarrow\quad q<2 \qquad(q>0).
\]

The upper bound now averages over all weight configurations, including weights arbitrarily close to one another or an endpoint. The former [fixed-weight result](../six-mark-sharp-conditional-haar-moments-3916/theorem.md) did not imply this: its constants were not uniform near degenerating weights. The [balanced proof](balanced.md) handles support size three on each side. The [unbalanced proof](unbalanced.md) handles two versus four and one versus five. Their sum gives the upper bound. For (qge2), the fixed-weight theorem gives infinite conditional expectation at every distinct interior weight vector, hence Tonelli gives infinite joint expectation.

The argument combines the [normalized weight charts](../higher-mark-finite-haar-generator-mean-3880/theorem.md) with a support antichain bound, exact complementary minors, and Gaussian small-ball estimates for a pair of strips. No independence between a shortest-dual condition and the shape of its kernel is assumed. Run `node check.cjs` for 9,504 exact charts, 332,640 wedge identities, 95,040 circuit orthogonality checks, 855,360 angle determinant identities, and 120,624 far minor bounds. These supplement the analytical proof. The cutoff is for the limiting law, not convergence of finite-degree arithmetic moments below two; the [finite-degree logarithmic variance lower bound](../six-mark-arithmetic-two-ended-cusp-3917/theorem.md) is separate. No priority or external peer-review claim.