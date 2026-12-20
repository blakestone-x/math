# Sharp tolerance to missing measurements in curvature reconstruction

**A finite extension of gravity.md.** Consider the first-order model at a generic configuration of $N$ timelike ordered landmarks. Treat all scaled position perturbations as unknown, modulo translations and infinitesimal Lorentz motions. From the reported intervals recover both these perturbations and the 20 components of curvature. Use either normalized interval volumes or squared proper times as in gravity.md. The largest number of **arbitrarily placed missing pairs** compatible with generic joint identifiability is
$$
              s(11)=1,\qquad s(N)=N-5\quad (N\ge12).          \tag{1}
$$
Consequently twelve landmarks suffice after any seven readings go missing, or after any three readings are corrupted at unknown locations, in the linearized model. The result refers to a local expansion at a fixed background configuration. Recovering the flat configuration globally from incomplete data is a separate problem.

## 1. Joint differential

Write $v_i$ for the leading positions and $u_i$ for their perturbations. Each reported pair gives the linear form
$$
        -2\eta(v_i-v_j,u_i-u_j)+K_R(v_i,v_j),
$$
where $K_R$ is the quartic term in gravity.md for the chosen observable. It is linear in the curvature $R$. The $4N$ perturbation variables have a ten-dimensional null space from infinitesimal isometries at every affinely spanning configuration. The target rank is therefore $4N+10$. Multiplying the last twenty columns by 3 for clock measurements or 360 for volumes clears denominators.

A permutation of sites preserves the question of generic rank, including when the center used in normal coordinates changes. To check translation explicitly, in the term $R(v_i,v_j,v_i,v_j)$ translate both arguments by $b$. Put $x=v_i$, $y=v_j$ and $d=x-y$. The change is
$$
           2R(d,b,x,y)+R(d,b,d,b).
$$
By the alternating and pair symmetries the first term equals $2R(x,y,d,b)$. More directly, define a vector field $u(x)$ by
$$
      \eta(h,u(x))= -2R(x,b,x,h)+R(x,b,h,b).
$$
Then $\eta(d,u(x)-u(y))$ has the quadratic contribution $R(d,b,d,b)$ and cubic contribution $2R(d,b,x,y)$ because $x\wedge d=y\wedge d=-x\wedge y$. Thus translations add only combinations of the position columns. All other terms depend only on $x-y$. In particular the rank condition can be checked in arbitrary coordinates and then the origin reset. A nonvanishing polynomial minor remains generically nonzero in any open chronological chamber.

## 2. Finite base cases and induction

At 11 landmarks the one-pair omission certificate in gravity.md proves rank $34+20=54$ after any one deletion, by relabeling and genericity. Two deletions leave only 53 rows. At 12 landmarks there are 66 rows, and the target rank is 58. The companion erasure_check.py verifies rank 58 after each possible set of seven deletions, for both observables, by the following finite calculation.

Start with the empty graph on 12 vertices. At each step add every absent edge to each representative graph of deleted pairs. Retain one canonical representative of each resulting isomorphism type. Split into connected components, classify vertices by degree and sorted neighbor degrees inside each component, and minimize the sorted edge list over every permutation within these invariant classes after sorting the classes. Sort the resulting canonical components. The untouched isolated vertices are determined by the total vertex count. This identifies exactly isomorphic graphs. Every graph one step larger is generated since one can remove any of its edges first. The counts for one through seven erased pairs are
$$
                       1,2,5,11,26,68,175 .
$$
For each of the 175 representatives use the integer positions listed in the script and the polynomial response in gravity_check.py. Reduction modulo the prime 1000003 gives rank 58 in all 350 cases. The script verifies primality by trial division and performs row reduction over residues. Products in elimination are below $10^{12}+10^7$, and the integer response for the displayed coordinates is well inside signed 64-bit range. Hence the integer rank is at least 58. The ten motions give the matching upper bound. This is a reproducible finite certificate, dependent on the indicated code and basis conventions.

For $N\ge13$ choose a vertex incident to at least one erased pair, choosing any vertex if there is none. Its removal leaves at most $N-6$ missing pairs, within the induction hypothesis. A perturbation with zero response on all observed pairs must therefore have zero curvature and be a rigid motion on the remaining points. Subtract that motion. At least four pairs incident to the removed vertex were observed, and generically their four difference vectors are linearly independent. The remaining perturbation vanishes. Genericity is simultaneous because for each $N$ only finitely many polynomial rank and independence conditions occur. Conversely, erase $N-4$ pairs at a single vertex. Only three measurements there remain. A nonzero motion of that vertex alone can preserve them to first order. This proves (1).

## 3. Unknown bad readings

Any two distinct joint solutions modulo rigid motions have predictions differing in at least $s(N)+1$ places. Otherwise deleting those places would preserve the ambiguity. The failure constructions attain that distance. Thus $b$ arbitrary corruptions and $e$ known erasures are uniquely correctable whenever $2b+e\le s(N)$. The worst-case threshold is sharp by splitting the differing coordinates of two solutions. For small additional errors use exhaustive least trimmed squares after quotienting the rigid motions. Two competing fits overlap on all but at most $2b+e$ coordinates. The smallest singular value over the finitely many such retained matrices bounds their separation by the sum of residual norms divided by this singular value. No favorable numerical conditioning is implied. The scope is joint differential identification, since losing a position alone need not destroy the curvature information.
