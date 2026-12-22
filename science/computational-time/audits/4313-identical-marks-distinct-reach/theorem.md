# Identical tilted marked laws, but distinct asymptotic nonlinear reach constants

Use the two explicit bounded-jump family laws of [4311](https://github.com/blakestone-x/math/blob/3085eff215298e0b3bb1b9ef9a64874cdce4bff5/science/computational-time/audits/4311-finite-height-boundary-barrier/theorem.md). Let \(M_i\) be the supremum of all positions ever visited by the **unselected** branching random walk started from one ancestor at zero, model \(i=A,B\). Put \(d=\log2\). Then there are constants \(0<C_B<C_A\le1\) such that, for both models,
\[
 \mathbb P(M_i\ge kd)=C_i\,2^{-k}+O(4^{-k})\qquad(k\to\infty,\ k\in\mathbb Z).
\]
The joint marked law of \((Y,\log B)\) is identical by 4311. Thus it does not determine even this nonlinear *asymptotic* observable. This is not a theorem about the third-order correction to selected speed.

Write \(p_i(k)=\mathbb P(M_i\ge kd)\), and put \(p_i(k)=1\) for \(k\le0\). The critical additive martingale \(Z_n=\sum_{|u|=n}\exp(X_u)\), \(Z_0=1\), bounds \(p_i(k)\le2^{-k}\) by the maximal inequality (any threshold-reaching particle gives \(Z_n\ge2^k\)). Each probability is the monotone limit of the finite-generation recursion with zero initial value at \(k\ge1\). At \(k\ge1\), the exact family operator \(T_i(b,c)\) is the expected probability of at least one success when a bright child independently succeeds with probability \(b=p_i(k-1)\) and a dark child with probability \(c=p_i(k+1)\). Models have unconditional mean bright count \(1/4\) and dark count \(1\). By the union bound and its pair-error bound,
\[
0\le \ell_i(k):=\tfrac14p_i(k-1)+p_i(k+1)-p_i(k)\le {8\choose2}\,2^{-2(k-1)}.
\]
At most eight children are possible (including the mixed \(1+4\) family); every child success probability is at most \(2^{-(k-1)}\). Writing \(r_i(k)=2^kp_i(k)\) gives
\[
r_i(k-1)+r_i(k+1)-2r_i(k)=2^{k+1}\ell_i(k)=O(2^{-k})\ge0 .
\]
The sequence is bounded between zero and one, hence nonincreasing and converges to \(C_i\). The boundedness also forces the first differences to tend to zero. Telescoping twice gives
\[
0\le r_i(k)-C_i
=\sum_{j=k+1}^\infty(j-k)\,2^{j+1}\ell_i(j)=O(2^{-k}).
\]

For strict distinction, (4311) gives for every \(b,c\in[0,1]\),
\[
T_A(b,c)-T_B(b,c)=\frac{[(1-b)-(1-c)^4]^2}{56}\ge0 .
\]
Monotone recursion implies \(p_A\ge p_B\); write \(\delta=p_A-p_B\). At \(k=1\), \(p_B(0)=1,\ p_B(2)\le1/4\), so the local forcing is at least \((3/4)^8/56\), and \(\delta(1)>0\). For \(k\ge2\), both inputs are bounded above by \(2^{-(k-1)}<1\). Differentiating the product of failure probabilities for \(T_B\) shows its two partial derivatives on the entire input square \([0,2^{-(k-1)}]^2\) are bounded below by \((1-2^{-(k-1)})^7\) times, respectively, \(1/4\) and \(1\): each signed derivative factor is a count times a product of at most seven failure probabilities. Therefore \(\delta(k)>0\) propagates to every \(k\ge1\), and for \(k>5\) the normalized difference \(h(k)=2^k\delta(k)\) satisfies
\[
 h(k)\ge (1-\varepsilon_k)\frac{h(k-1)+h(k+1)}2,\qquad \varepsilon_k=7\,2^{-(k-1)}<\tfrac12 .
\]
Here subtract \(T_B\) at the two input pairs and use \(T_A\ge T_B\) at the A input; the derivative bound gives the inequality by Bernoulli. The very same inequality holds for \(h=r_B\) (subtract the zero input, since \(T_B(0,0)=0\)). Its value at 5 is positive because a bright line of length 5 has positive probability.

Let \(S\) be simple symmetric random walk started at \(k>5\), stopped at its almost surely finite first hit time \(\tau\) of 5. Iterate the inequality up to \(\tau\wedge n\), discard the nonnegative paths with \(\tau>n\), and use monotone convergence:
\[
h(k)\ge h(5)\,\mathbb E_k\prod_{m<\tau}(1-\varepsilon_{S_m}).
\]
Before hitting 5 the expected visits to \(j>5\) are at most \(2(j-5)\), uniformly in the start. Indeed from \(j\) after each departure the probability of absorption before the next return is \(1/[2(j-5)]\) by gambler's ruin (a step right returns surely). The expected number from another start is no larger. Thus \(\mathbb E_k \sum_{m<\tau}\varepsilon_{S_m}\le\sum_{j>5}2(j-5)\varepsilon_j<\infty\) uniformly. Using \(\log(1-x)\ge-2x\) for \(0\le x\le1/2\), followed by Jensen, gives a uniform strictly positive lower bound for the product expectation. This proves positivity of \(C_B\) and of \(C_A-C_B\).

Primary comparison: [Madaule, arXiv:1606.03211](https://arxiv.org/abs/1606.03211) gives a nonlattice boundary-case global-minimum tail asymptotic. The exponential-tail phenomenon is classical; this elementary lattice comparison concerns strict separation of constants for explicit models with identical indicated tilted marked projection. It does not assert external novelty, nor applicable selection/width matching. The next task is to determine whether such nonlinear data enter the finite-moment cubic speed coefficient. 

## Appendix: quadratic tail term and quartic local defect

In the notation above,
\[
p_i(k)=C_i2^{-k}+\frac52 C_i^2 4^{-k}+O(8^{-k}).
\]
Indeed, the quadratic part of the family union probability error \(\ell_i\), at bright and dark success probabilities \(b,c\), has coefficients \((3/28,1/7,3/14)\) for A and \((1/8,0,1/2)\) for B, on \(b^2,bc,c^2\), respectively. These follow by taking the expected counts of same-bright, mixed, and same-dark unordered child pairs. For \(b=p_i(k-1)=2C_i2^{-k}+O(4^{-k})\), \(c=p_i(k+1)=(C_i/2)2^{-k}+O(4^{-k})\), both quadratics yield \((5/8)C_i^2 4^{-k}+O(8^{-k})\); the cubic and higher terms contribute \(O(8^{-k})\), since counts bounded by 8. Substituting this into the double-telescoping identity, the leading sum uses \(\sum_{n\ge1} n2^{-n}=2\), while the \(2^j O(8^{-j})\) remainders sum to \(O(4^{-k})\) for \(r_i(k)\). Divide by \(2^k\).

At model B's true profile, writing \(u=1-p_B(k-1)\), \(z=1-p_B(k+1)\), use the two-term profile to obtain \(u-z^4=-9C_B^2 4^{-k}+O(8^{-k})\): the linear term \(4c-b\) is \(-(15/2)C_B^2 4^{-k}\), and the quadratic \(-6c^2\) contributes \(-(3/2)C_B^2 4^{-k}\). Hence the exact local operator defect is
\[
(T_A-T_B)(p_B(k-1),p_B(k+1))
=\frac{81}{56} C_B^4 16^{-k}+O(32^{-k}).
\]
This does not determine a selected-speed offset; it shows that different asymptotic reach prefactors can survive even though the local operator discrepancy is quartic when applied to the actual far-tail profile. An independent internal audit checked the positive tail and strict comparison, and a separate reconstruction checked the quadratic and quartic coefficients. No external peer review is claimed.