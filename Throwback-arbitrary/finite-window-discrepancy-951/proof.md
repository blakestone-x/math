# Sharp finite-window discrepancy in arbitrary-order throwback queues

Write the positive labels in increasing numerical order as x_0<x_1<…, set r_i=x_i−i+1 and q_i=1−1/r_i, and let f_i=(1/r_i)∏_{j<i}q_j. As in [the arbitrary-order manuscript](https://github.com/blakestone-x/math/blob/78ff908b9cad14c546f8ebc39d3ffc10a2e84aa1/Throwback-arbitrary/arbitrary-queues.tex), positions are zero-based: the head label d moves to position d. The range of a label x consists of positions 0 through x.

**Theorem.** Start any window of N moves at a time when all labels through x_i are in range. Let C_i count head appearances of x_i in that window. Then
`|C_i−N f_i| ≤ q_i(2−q_i^i) < 2`.
The universal constant 2 is optimal already for admissible permutations of a consecutive tail. This sharp bound is about every eligible finite window, not just asymptotic frequency. For a nonadmissible initial order the hypothesis is applied after the relevant numerical prefix has reached its ranges.

**Proof.** Let z_j be the starting relative rank of x_j after the smaller labels are removed. By the pinned physical rank dynamics, on every move led by a label at least x_j, the relative position of x_j decreases by one cyclically modulo r_j, and x_j leads exactly when the rank before the move is zero. Smaller heads leave this relative rank unchanged. This statement can also be seen directly: moving a larger label from the head necessarily crosses the in-range x_j; moving x_j to its own position resets its relative rank to r_j−1, since the j smaller labels remain in range. A smaller head is deleted in the relative view.

Let A_j count the active moves for x_j, so A_0=N and A_(j+1)=A_j−C_j. Counting visits to zero in the cycle gives
`C_j=floor((A_j+r_j−1−z_j)/r_j)`.
Thus e_j=C_j−A_j/r_j satisfies |e_j|≤q_j. If D_j=A_j−N∏_{k<j}q_k, then D_0=0 and D_(j+1)=q_j D_j−e_j. Iteration gives
`|D_i| ≤ Σ_(j<i) ∏_(k=j)^(i−1) q_k ≤ q_i(1−q_i^i)/(1−q_i)`,
because x_j−j, hence q_j, is nondecreasing. Finally
`C_i−N f_i = e_i+D_i/r_i`, which gives the claimed strict two bound. The product formula for the limiting frequency is due to [Darnell and Dribus, Theorem 4](https://cs.uwaterloo.ca/journals/JIS/VOL28/Dribus/dribus4.pdf#page=6); only the sharp finite-window estimate is added here.

**Sharpness.** Fix R≥2 and use consecutive labels x_j=R−1+j, so all r_j=R. Fix i and put z_j=R−1 for j<i and z_i=0. These relative ranks can be realized by placing the tracked labels in numerical order at their specified free slots among 0,…,x_j, then filling all unused slots with the next labels in increasing order. At step j all j previous tracked labels lie in 0,…,x_j, so exactly R slots there are free. The tail fills in range: its kth label is at least k plus the number of tracked labels, which is at least its zero-based physical position.

Take N=R−1+sR^i, where s≥0 and s(−1)^i≡2 modulo R. With q=(R−1)/R, the floor formula gives `A_j=R−1+s(R−1)^j R^(i−j)` for j≤i: for j<i its residue modulo R is R−1, so e_j=−q and the displayed expression propagates. Meanwhile A_i≡1 modulo R, and z_i=0 gives e_i=q. Therefore the positive discrepancy attains q(2−q^i). For large R and then large i this tends to 2. Since every sharp fixture can already be chosen admissible, no smaller universal constant works.

**Reproducible checks.** Run `python3 independent-audit.py`. A literal implementation of the queue matches 1,197 window counts; independent fraction arithmetic checks 48,012 inequalities and 49 exact equality cases. This packet uses the already established rank dynamics; it does not claim a new limiting-frequency theorem, an external submission, or priority of the estimate.
