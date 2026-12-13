# Independent review: two low branches and finite-size counting

**PASS** for the marked reference, physical vertex-plus-edge norm and specified strict counts. The two analytic branches are comparison-cell branches, not an exact decomposition of the modes of the open ends.

Reviewed SHA-256:

* theorem.md: 4d1012766aabd60cc8bf32c2b3eed2d8b7ebe0fafc13eca8160194aef944cd81
* verify.py: cb083a41b80cbf2a6e8fdb2de6b6147f7f5030a834e431959fcd1f3f3e16aa91
* replay.txt: 9a7db46d9cd1444f06b98e28460826ae32d96184573fdfd380f2312da4a17c9b
* Aggregate over the sorted checksums: d93dd98851720436e7b0bcbac14720bc747367ec8d030be522776336643266df.

Cold replay of the submitted standard-library certificate matched. The separate **python3 -IB independent.py** (SymPy) constructs the polarized 34-variable problem from interval forces, solves for both loads in the entire space before checking reflection, and tests the periodic gauge ranks. The corrected 1850 and the straight-edge erratum 1853 are used, not a weak quadratic replacement with the straight coefficient 4.

## Continuum and pinning

Each surviving interval admits independent choices of both endpoint values and integral, so a primitive and the compatible endpoint velocities parametrize all finite trace data without an interval obstruction. Area-zero cycles give an exact primitive on the whole marked planar graph, even if the physical locations of two marks coincide. On a zero-integral difference with zero endpoints, the periodic Poincaré constant is at most $1/4$ because every surviving length is at most $\pi$. The remainder of $Q-zN$ thus dominates $(3-5z)\|v'\|^2/4$. A uniformly positive remainder gives an exact analytic Schur reduction near zero, both in the negative-index comparison and when differentiating the minimum. In particular a common number of **cut coordinates**, not a presumption of finitely many modes on a continuum edge, is what controls index loss.

The primitive adds one null gauge. The three physical rigid directions belong to the radical of $Q$ but have strictly positive norm; they split off as three negative directions for $z>0$ using the physical orthogonal complement. Strict negative planes there correspond exactly to $g_k<z$ by compactness only on each finite-dimensional trial sphere. At a pinned cut, $A,W$ kill the horizontal motion and rotation, and $B,P$ kill vertical and primitive translation. The terminal restrictions are therefore positive uniformly near zero by the finite list, the marked positivity calculation and the nonnegative correction from 1853 (which vanishes on rigid data). Pinning both cuts of the open bulk costs at most 12 dimensions. The periodic comparison already identifies its two end traces and pinning that one cut costs at most six. Even a one-cell bulk gives the same pinned bulk subspace in either argument. Hence $-6\le I_o-I_p\le12$, i.e. $-9\le C-I_p\le9$.

## Actual and relaxed zero phases

In complexified coordinates the cyclic shift is unitary; summing the Hermitian indices over all roots of unity counts each real negative dimension once. At $\eta\ne1$ the phase constraint on the primitives is equivalent to setting the left midpoint primitive to zero and freeing the right one, since adding $p/(\eta-1)$ restores the actual constraint. This inverse is not used to pass to zero phase. The true periodic kernel there satisfies $\Delta B=3\omega=0$ and $\Delta P=-\beta=0$, leaving horizontal motion and the null gauge. The relaxed normalization removes the gauge but frees $\beta$, giving exactly two translations. All other directions are positive at zero spectral parameter. The negative derivative along each physical kernel direction and compactness away from the zero phase give one true zero-phase negative dimension and no remote low branch.

Reflection in the axis sends $q$ and $b$ to their negatives, exchanges the tips, and preserves the cut polarization. It also acts on each continuum edge by pullback, reversing the right-normal sign before any necessary change of orientation. Reflection commutes with the phase and preserves the spectral norm and all matching conditions. Thus even and odd minimized scalars involve only one normalized kernel variable each. The positive-complement eliminations are analytic in the real phase and spectral parameter, and complex conjugation forces even phase dependence.

## Independent loads and asymptotics

For a scaled line of length $h$, the minimizing field satisfies $-u_{xx}=12(\mu-h(U+V)/2)/h^3$ with $x=s/\sqrt3$. On the unit arc of length $2\pi/3$, $-u_{ss}-u=3(\mu-U-V)/(6-2\lambda)$. Integrating these equations against independent test fields gives the outward forces and integral multipliers in the checker. The cut correction uses the polarized difference and sum of the two tip vertical velocities relative to the middle one. At $\lambda=9/5$ the full form has four null dimensions; a gauge fixing the means of $A,W,B,P$ yields 30 positive exact Schur pivots. Each surviving exterior arc contributes one rank-one update to this matrix as $\lambda$ increases. The independent calculation inverts the gauge-augmented matrix, applies the two arc updates symbolically and solves for unit $\Delta A$ and unit $\Delta W$. It obtains
$$
 \Gamma_a=\frac{2226\lambda+5067}{98\lambda+357},
 \qquad
 \Gamma_b=\frac{620\lambda+1510}{64\lambda+227}.
$$
Both responses solve every one of the 34 load equations identically and have unchanged tip differences across the cell. The even response is antisymmetric in its two vertical tip velocities; the odd response has equal ones. The symbolic comparison includes the table coordinates. The straight translation Gram matrix in physical units is $\sqrt3\operatorname{diag}(3,2)$, the two arcs add $4\pi/3$ in either direction, and there are ten true vertices; no middle dummy vertex contributes. Therefore $A_L=1$ costs the mass of a translation of speed $\sqrt3$, whereas $B_L=1$ has speed one, agreeing with the two spectral derivatives.

For the axial trial the target $\Delta A=\eta-1$ is exact. Its right tip velocity defect has size $O(|\eta-1|^2)$. For bending, the chosen rotation $\omega=(\eta-1)/3$ gives $\Delta B=\eta-1$ and the pure load corrects $\Delta W$ to $s=2(\eta-1)^2/(3(1+\eta))$. The right tip defect has size $O(|\eta-1|^3)$. Both edits preserve the loaded difference and affect no primitive, so their polarized cross terms vanish exactly. Conversely, subtracting the unit bending response times $\Delta W$ removes the load energy, leaving a nonnegative form controlling the square of $\Delta B-3(W_R+W_L)/2$, because this functional kills the rigid kernel and the load response. Completing the positive square in complex $W_L$ gives the stated lower estimate. Since $|s|^2=\theta^4/9+O(\theta^6)$, the two branch powers and coefficients follow by even analytic expansion and the nonzero spectral derivatives.

## Strict counting and inversion

For $b=n\theta_\nu/(2\pi)\in(0,n/2)$, positive grid indices strictly under the endpoint number $\lceil b\rceil-1$. The negative indices are distinct and equal in number. Each branch thus has discrepancy in $[-2,0)$ relative to $2b$; adding **one** true zero-phase negative dimension yields $[-3,1)$ and combining with pinning gives $[-12,10)$. This includes $n=1,2$, endpoints exactly on the grid and level multiplicities. Monotonicity holds on a small one-sided interval by the first nonzero Taylor terms. Using the strict count first at $g_k$ and then at values decreasing to $g_k$ from above brackets $nq_*(g_k)$ within an absolute constant of $k$ without requiring simplicity.

With $x=\pi k/r$, $u=(g_k/\mathcal B)^{1/4}$, the resulting two-term equation gives $u=x-\sqrt{\mathcal B/\mathcal A}\,x^2+O(x^3+1/r)$. The negative relative coefficient is consequently $-4\sqrt{\mathcal B/\mathcal A}$ and is separated from counting error precisely in the indicated regime $k\gg\sqrt r$ within the sublinear range. For the uniform estimate the corrected free-beam law covers $k\le r^{1/3}$ with relative error $O(r^{-1/3})$; the count inversion with $\tau_k=\pi k+O(1)$ covers larger $k\le K=o(r)$ with error $O(K/r+r^{-1/3})$.

Checked the contextual distinction from [Fortes et al., §3.2](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) and [Exner, Kuchment and Winn](https://arxiv.org/pdf/1006.3001#page=3). No general localization assumption about spectral band edges is needed. This is an internal mathematical review, not formal verification, a priority determination or external peer review.
