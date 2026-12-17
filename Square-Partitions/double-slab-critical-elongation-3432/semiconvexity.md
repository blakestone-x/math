# A uniform quadratic support for the critical elongation

Companion to [A first-order Double Slab phase boundary under elongation](theorem.md), using its notation and conclusions. Work in the affine plane of the positive fraction simplex with its Euclidean metric. Identify covectors with tangent vectors and pressure representatives with zero-sum representatives.

**Corollary.** The critical aspect $H$ is locally semiconvex, including at $H=1$. More precisely, each interior fraction vector has a convex neighborhood $U$ and a constant $C\ge0$ such that for all $\mathbf v,\mathbf w\in U$ and **every** non-$z$-slab minimizing tie $\mathcal E$ at $(H(\mathbf v),\mathbf v)$,
$$
H(\mathbf w)\ \ge\ H(\mathbf v)
 + g_{\mathcal E}\cdot(\mathbf w-\mathbf v)-C|\mathbf w-\mathbf v|^2,
\qquad g_{\mathcal E}=-p_{\mathcal E}/\tau_{H(\mathbf v)}(\mathcal E).
\tag{S}
$$
In particular $H(\mathbf v)+C|\mathbf v|^2$ is convex on $U$. The full set of slopes satisfying (S) at a fixed $\mathbf v$ for all $\mathbf w\in U$ is exactly the convex hull of the $g_{\mathcal E}$ there. Thus $H$ is differentiable at $\mathbf v$ if and only if all these active normalized pressure vectors agree.

**Proof.** Start on a compact interior neighborhood. The main theorem gives bounded aspects and a positive uniform lower bound $\eta$ on $\tau$ for all such ties. The uniform volume adjustments of §§2–3 can be made with a uniform second-order bound: choose the finite list of smooth flow pairs there, restricting to neighborhoods with uniformly bounded inverse volume-response matrices. Each parameter vector repairing the fractions by $\delta=\mathbf w-\mathbf v$ has length $O(|\delta|)$; its linearized volume response is $\delta+O(|\delta|^2)$ by the bounded second derivatives of the volume Jacobian. The pressures are uniformly bounded by the same inverse matrices and bounded area first derivatives. The cofactor area integrand has bounded second derivatives in the flow parameters and aspect on these compact ranges near the identity, and the cubic areas are at most three. Shrink to a convex open neighborhood $U$ where all pairs of fractions are within the uniform repair radius and $H$ has a common Lipschitz bound.

For a given tie $\mathcal E$ at $\mathbf v$, repair it to $\mathbf w$ and test at $H(\mathbf w)$. With $\Delta h=H(\mathbf w)-H(\mathbf v)$, the resulting competitor has area
$$
3+p_{\mathcal E}\cdot\delta+
  \tau_{H(\mathbf v)}(\mathcal E)\,\Delta h
 +O\big((|\delta|+|\Delta h|)^2\big).
$$
This is at least three by definition of the new threshold. Since $|\Delta h|=O(|\delta|)$ and $\tau\ge\eta$, division proves (S) with uniform $C$. At every point the tie family is nonempty; in particular when $H=1$ it includes transverse slabs with $g_{\mathcal E}=0$. Adding $C|\mathbf w|^2$ to (S) supplies an affine support touching at each $\mathbf v$. Their supremum is the indicated convex function.

Convex combinations preserve (S). Conversely any slope satisfying it must pair with each tangent direction at most as highly as the directional derivative in that direction. By (2) in the main theorem this derivative is the support function of the compact active slope set, including at the floor since zero is then active. Finite-dimensional separation from its compact convex hull rules out every other slope. If the active slopes coincide, (2) is linear and Hadamard directional differentiability gives ordinary differentiability by compactness of the unit circle of directions. Conversely ordinary differentiability forces every supporting slope to equal the derivative. $\square$
