# Two excluded singleton choices in dimension eight

**Corollary.** Let $F_j:\mathbb T^3\to\mathbb R^8$ on the respective squared shells
$$
                       32,\ 33,\ 441,\ 2466,\ 2467
$$
be pointwise orthonormal real fields. If exactly one column has a single antipodal frequency pair, its shell is neither 441 nor 2466.

*Proof.* Suppose the singleton is on $s\in\{441,2466\}$. By the [rank corollary of the singleton lifting theorem](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md), each other column has projection of rank at least four in the fixed real six-space perpendicular to the singleton plane.

Take the fixed projections of the other columns into this six-space, denoting the projections on $32,33,2467$ by $P,D,B$ and the remaining projection by $Y$. They retain their individual shells because the projection is constant. By the singleton projection rule (6) of the [six-space theorem](theorem.md), the component of a column on $j$ in the singleton plane is a scalar on $j-s$ times the quarter turn of the singleton. This vanishes for $j<s$. In particular $P,D$ are the full original columns, so they are unit and orthogonal, and they are both perpendicular to $B$ and $Y$.

* **$s=2466$.** The remaining $Y$ is on 441 and is also a full original column. Thus $Y$ is unit and perpendicular to $B$. The squared norm of $B$ is $1-h^2$ with $h$ on shell $2467-2466=1$. The shared rotation theorem applies and its fourth-field assertion on shell 441 gives the contradiction. The final scalar shifts in that assertion are $409,408$.
* **$s=441$.** Now $|B|^2=1-h^2$ with $h$ on $2467-441=2026$, while $|Y|^2=1-c^2$ with $Y$ on 2466 and $c$ on $2466-441=2025$. We do **not** assume these two projections are perpendicular: initially $B\cdot Y=-hc$. Apply the shared rotation theorem first to $P,D,B$ alone. It forces $h=0$, so $B\cdot Y=0$. The fourth-field assertion on shell 2466 then gives the contradiction, with distinct shifts $2434,2433,2025$.

This proves both exclusions. $\square$

The proof does not decide the other one-singleton choices $32,33,2467$ or frames with no singletons. It does not establish any unrestricted improvement to the dimension lower bound.
