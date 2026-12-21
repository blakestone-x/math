# Oscillating marked tails and subsequential branching slowdown

This result is **conditional on the integrated comparison and weighted-forest comparison of [release 8](../../v8/leading.md)**. It does not use the proposed third-order width conclusion. The reused analytic steps still need specialist review. The purpose is to extract what those comparisons imply outside a single convergent inverse-square tail.

Use the bounded-jump family model, critical parameter \(\theta\), tilted variance \(\sigma^2\), speed \(v\), \(N\)-particle speed \(v_N\), and marked law \(Q\) of the draft. Write \(F(t)=Q(\log J>t)\) and \(L_j=\log N_j\). Suppose \(F(t)=O(t^{-2})\) and \(L_j^2F(L_j y)\to V(y)\) locally uniformly for \(y>0\), where \(V\) is smooth there. Then the stated comparison framework gives
\[
 L_j^2\theta(v-v_{N_j})\to E(V):=\inf_{0\ne h\in C_c^\infty(0,1)}
 \frac{\int_0^1[\sigma^2(h')^2/2+Vh^2]\,dy}{\int_0^1 h^2\,dy}.
\]
In particular there are bounded-jump, fixed-mean laws with two different subsequential constants, despite marked tails of order \(t^{-2}\).

## Adapt the comparison to a potential profile

The limit \(V\) is nonnegative and nonincreasing, with \(V(y)\le C/y^2\). For each fixed \(\eta>0\), insert the smooth shifted potential \(V(y+\eta)\) in [leading.md §1](../../v8/leading.md). Let \(E_-\) be its Dirichlet ground energy on \((0,1)\), and use its positive ground state in that argument with \(a=(E_--\epsilon)/L_j^2\), width \(w=L_j+4\log L_j\), padded coordinate \(y=(x+d)/(w+2d)\) and family cutoff \(x+\eta L_j/2\). On the entire strip \(0\le x\le w\), the latter cutoff divided by \(L_j\) is in a compact positive interval and at most \(y+\eta\) for large \(j\). Thus
\[
 L_j^2F(x+\eta L_j/2)\ge V(y+\eta)-o(1)
\]
uniformly by monotonicity and locally uniform convergence. The \(o(1)\) is absorbed by the strict \(\epsilon\) margin and the absolute Taylor error by large fixed padding \(d\), as in the draft. The integrated comparison loses only \(O(Ne^{-w})=O(L_j^{-4})\); hence the liminf is at least \(E_--\epsilon\).

For the upper bound on the deficit take \(\beta=1-2\eta\), the potential \(V(\eta+y)\) on \((0,\beta)\), and let \(E_+\) be its ground energy. Use \(a=(E_++\epsilon)/L_j^2\), \(\lambda=1\) and cutoff \(\eta L_j+x\) in [leading.md §§2–3](../../v8/leading.md). Uniformly on this strip the rejected marked mass is \(L_j^{-2}[V(\eta+x/L_j)+o(1)]\); the unnormalized one-step weights are \(1+L_j^{-2}[E_++\epsilon-V(\eta+x/L_j)+o(1)]\). Rejections are uniformly \(O(L_j^{-2})\), so the same bounded-step resampling and diffusive limit apply. Continuity on the shifted compact interval yields the Feynman–Kac weight for \(V(\eta+y)\), and its positive ground state makes the weighted return exceed one for a large fixed diffusive duration. The forest comparison now yields limsup at most \(E_++\epsilon\). As \(\eta\to0\), compactly supported tests bound \(\limsup E_+\le E(V)\); compactness in \(H_0^1\), lower semicontinuity on compact interior intervals and exhaustion give \(\liminf E_-\ge E(V)\). Hardy's inequality allows the smooth-test and \(H_0^1\) infima to coincide. Send \(\epsilon\to0\).

## Make one law with more than one limit

Fix \(c>0,0<\varepsilon<1/2\) and a sufficiently small fixed \(\omega>0\) with \(\varepsilon\sqrt{4+\omega^2}<2\). For \(t\ge m\) put \(g(t)=ct^{-2}(1+\varepsilon\sin(\omega\log t))\). It decreases because its derivative is at most \(ct^{-3}(-2+\varepsilon\sqrt{4+\omega^2})\). Put probability \(2(g(k)-g(k+1))/j_k\) at \(j_k=\lceil e^k\rceil\) for \(k\ge m\). If \(D=2g(m)\) and \(P\) is the new tail mass, put probability \(D-2P\) at 1 and \(1-D+P\) at 2. These are nonnegative for large \(m\) and give mean family size 2. Give every family an independent common Bernoulli-\(1/4\) jump as in [indistinguishable.md](../../v8/indistinguishable.md), so the mean offspring measure does not depend on the oscillation. Size bias and telescoping give \(F(t)=g(t)+O(t^{-3})\).

Choose sequences with \(L_j=\exp((2\pi j+\phi)/\omega)+o(1)\), possible by rounding \(\exp(L_j)\) to integers at the target scale. Their profiles are
\[
 V_\phi(y)=c y^{-2}[1+\varepsilon\sin(\phi+\omega\log y)] .
\]
As \(\omega\to0\), the profiles at \(\phi=\pm\pi/2\) tend locally uniformly to \(c(1\pm\varepsilon)/y^2\); their energies converge by the compact-test and exhaustion argument. The two limiting energies differ by at least \(2c\varepsilon\) because \(y^{-2}\ge1\). For sufficiently small fixed \(\omega>0\), the two actual energies therefore differ by at least \(c\varepsilon\). This is the claimed conditional nonconvergence, not a theorem on finite-size variances or a third-order oscillatory correction.

**Prior-art boundary.** [Mallein, Theorem 1.1 and (1.12)](https://arxiv.org/pdf/1503.03762) is the direct fixed-population leading precedent under an integrability condition which, with bounded jumps, specializes to the second logarithmic offspring moment. The oscillatory critical law is outside that condition. Internally checked the profile substitution and tail construction; the imported comparison lemmas remain explicit dependencies.
