# Large odd diameter cycles with arbitrary pendant edges

Let $S$ be a finite set of $n$ distinct planar sites. Suppose its whole diameter graph consists of an odd cycle of length $h\ge13$, any number of pendant edges at any of the cycle vertices, and arbitrary isolated vertices. **Only the cycle vertices count toward $h$.** Write $m$ for the minimum distance, $\mu$ for multiplicity on unordered pairs and scale the three largest distinct lengths to $D>1>d$.

**Theorem.** If $\mu(1)>n$ and $\mu(d)>n$, then $\mu(m)\le n$. In particular two different distances occur at most $n$ times each.

This extends [2167](../large-simple-odd-diameter-cycles-2167/theorem.md) to attached leaves. It does not address smaller cores or arbitrary diameter forests. The conclusion allows the second and third distances both to be rich: it is not a bound on the third multiplicity alone.

## 1. Structure of the proof

The two long ranks pay for every additional leaf. At a diameter between two core vertices there is a rectangular array of candidate cross lengths: only its first entry can be unit and at most two subsequent entries can equal $d$. Every leaf thus supplies two potential extra places for $d$, not two guaranteed contacts. The unused places matter twice: they prevent spurious angular solutions beside occupied diameter arcs, and absorb possible extra minimum edges among siblings.

* [The ledgers and loaded-junction exclusion](active.md) establish the geometry, allocate the places and show that no parent with any leaves can have its corresponding unit junction selected.
* [The alternating level with split angles](level.md) proves that all value-two arcs force the same symmetric angle. It uses the checked local interval obstruction in [2151](../irregular-odd-cycle-strict-level-obstruction-2151/theorem.md); no new numerical search is needed.
* [The minimum-distance charge](minimum.md) adapts the hull-turn and missing-join arguments of 2167. A single leaf with both extra places used needs a separate payment.

Together these files form one proof. The optional [rational guards](guards.py) reproduce simple scalar estimates with `python3 guards.py`; they do not replace any geometric argument or the separate 2151 check. Subscripts in all of them are cyclic modulo $h$. Assume the two strict richness inequalities throughout. If there are no leaves the result is 2167, so assume at least one.

### Common notation

Write $T_i$ in diameter traversal order on the core, so $T_{i-1},T_{i+1}$ are the two core mates of $T_i$ and form a consecutive pair in core polygon order. The two possible orientations are equivalent. Put
$$
 \theta_i=\angle T_{i-1}T_iT_{i+1},\qquad
 p=D^2-1,\quad \sigma=D-1,\quad\delta=1-d^2,\quad
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2).
$$
Write $\ell_i$ for the number of leaves at $T_i$ and $\ell=\sum_i\ell_i$. Call an index **loaded** if $\ell_i>0$, and **ordinary** otherwise. The core vertices are called the centers; the union of the core and the leaves is the active set.

The core alone has the angle geometry of [2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md). Indeed all of its nonmate lengths are at most one, and no assumption about how often one occurs is needed there for the polygon order, scan at diameter scale, existence of at least three lengths, or upper bound on $D$. In particular
$$
 \sum_i\theta_i=\pi,\qquad 0<\theta_i<\pi/3,\qquad
 D\le(2\cos(\pi/h)-1)^{-1}<1.062.
$$
Only the legs $T_{i-1}T_{i+2}$ can be unit among core pairs; all core sides $T_{i-1}T_{i+1}$ have length at most $d$. The squared loss from $D^2$ at a leg is $F(\theta_i,\theta_{i+1})$. The function $F$ increases strictly in each argument on this angle range.

We will use the local computations in the cited simple-cycle proofs with explicitly checked hypotheses. In particular, we do **not** infer that the core and the isolated sites remaining after deletion of leaves have the same second and third ranks or the same richness inequalities.

[Continue to the ledgers.](active.md)
