# A single leading law for regularly varying family-mass tails

Use the branching-selection assumptions, notation and regime estimates of [4267](theorem.md). Let \(L=\log N\), \(F(t)=Q(\log B>t)\), and \(\Lambda(c)\) be the inverse-square Dirichlet energy in 4267, with \(\Lambda(0)=D\pi^2\). For every eventually positive regularly varying \(F\),
\[
 \frac{L^2\,\theta(v-v_N)}{\Lambda(L^2 F(L))}\longrightarrow 1 .
\]
In particular, this covers oscillatory slowly varying multipliers of \(t^{-2}\); a limit of \(t^2F(t)\) is not assumed.

**Proof.** From any sequence of \(N\)'s tending to infinity take a subsequence along which \(c_N=L^2F(L)\) converges in \([0,\infty]\). For a regularly varying monotone tail of index \(\rho\), the ratio \(F(bL)/F(L)\to b^\rho\) uniformly when \(b\) belongs to a fixed compact subinterval of \((0,\infty)\): squeeze between finitely many fixed neighboring multipliers, then refine the mesh. In particular this also permits shifts \(o(L)\) at arguments whose ratio to \(L\) is bounded away from zero and infinity.

If \(c_N\to c\in(0,\infty)\), the regular variation index must be \(-2\), since a nonzero power of \(L\) times a slowly varying factor tends to zero or infinity. Therefore \(L^2F(bL)\to c/b^2\) on every such compact interval. This is exactly the uniform tail input in both proofs of 4267: for the lower bound the regularized threshold is \(x+\delta W\), bounded uniformly away from zero in units of \(L\); for the upper bound \(T_j-M-1\) is uniformly at least \((1-\alpha+o(1))L\). Keep \(\delta,\alpha\) fixed until after the limit along the subsequence. Hence \(L^2\theta(v-v_N)\to\Lambda(c)\).

If \(c_N\to0\), \(L^2F(bL)\to0\) uniformly on the compact intervals regardless of \(\rho\). The upper bound of 4267 works with arbitrarily small positive comparison coefficient in \(V\); sending it to zero for fixed \(\alpha\) and then sending \(\alpha\uparrow1\) gives the limsup \(D\pi^2\). The exact sibling-mass sandwich of [4259, (1)](../4259-leading-law-tail-criterion/theorem.md) implies \(q_N=o(L^{-2})\) along this subsequence, and its padded strip (3) gives the matching liminf. The function \(\Lambda\) is finite and concave in \(c\ge0\) by the Rayleigh infimum, so continuous at each \(c>0\); continuity from the right at zero follows by Poincaré and the sine trial (its inverse-square integral is finite).

If \(c_N\to\infty\), use the dominant-tail proof of [4266](../4266-heavy-family-speed/theorem.md) along this subsequence. Its input is only \(c_N\to\infty\), \(F(L)\to0\) and the fixed-ratio squeeze: \(w=L c_N^{-1/4}=o(L)\) is at least \(\sqrt L\); \(w^{-2}=o(F(L))\); the cap \(L-2w-O(\log L)\) loses marked mass asymptotic to \(F(L)\). The exact sibling-mass lower bound and the concentration/reset upper bound therefore give \(\theta(v-v_N)\sim F(L)\) along the subsequence. Also \(\Lambda(c)\ge c\) since \(s^{-2}\ge1\), whereas a normalized sine trial supported on \([1-c^{-1/3},1]\), extended by zero, has kinetic energy \(O(c^{2/3})\) and potential energy at most \(c+O(c^{2/3})\). Thus \(\Lambda(c_N)/c_N\to1\). Each subsequence has a further subsequence on which the claimed ratio tends to 1, proving the claim.

The proof was separately audited in the three extended-real cases. This is a leading-order statement, not a uniform rate of convergence or a claim about finer asymptotic orders.
