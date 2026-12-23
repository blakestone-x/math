# Sharp asymptotics for robust circulants of diameter two

23 December 2026 · **LEAN-VERIFIED** · [Two-page brief](brief.pdf) · [Proof](proof.md) · [Mixed failures](mixed.md) · [Checks and priority](notes.md)

## The maximum order

Take a simple undirected circulant of **exact degree** $D$ and **diameter two**. Write $C(D,r,j)$ for its largest possible order under these two requirements.

* Each pair of distinct vertices has at least $r$ internally vertex-disjoint paths of length at most two. An adjacent pair can count its edge once.
* After any fewer than $j$ inverse pairs of generators fail, the diameter is at most two. One failure removes every edge of that type across the whole graph. The half-turn, if present, is a single type.

A zero parameter turns off that requirement. Put $M=\max(r,2j)$.

$$
\boxed{\displaystyle C(D,r,j)=(1+o(1))\frac{D^2}{M}
\qquad (M\to\infty,\quad D/M\to\infty).}
$$

**LEAN-VERIFIED** For every $\varepsilon>0$ there is a positive integer $K$ such that for **every** $r,j$ with $M\ge K$ and **every** $D\ge MK$, the maximum is attained and $|MC(D,r,j)/D^2-1|<\varepsilon$. This allows $M$ to grow arbitrarily slowly compared with $D$.

| Source problem at diameter two | Parameters $(r,j)$ | Asymptotic maximum order |
| --- | --- | --- |
| $CC_V(D,2,\lambda)$, paths only | $(\lambda,0)$ | $D^2/\lambda$ |
| $CC_G(D,2,\lambda)$, jump failures only | $(0,\lambda)$ | $D^2/(2\lambda)$ |
| $CC_B(D,2,\lambda)$, both | $(\lambda,\lambda)$ | $D^2/(2\lambda)$ |

Each row assumes $\lambda\to\infty$ and $D/\lambda\to\infty$. In the last row the construction supplies at least twice the requested path count. This closes the leading-constant gap for these growing requirements. **The ordinary fixed-parameter problem remains open.** The [earlier $\sqrt2-1$ theorem](../2026-12-23-parity/README.md) still gives our best lower coefficient at $m=1$.

## Source and Lean side by side

The precise source is [Robust undirected circulants, section 1, definitions and (2)](../Robust-Circulants-Disjoint-Paths-0415/Robust-Undirected-Circulants-Disjoint-Short-Paths-Exact-Exponential-Rate-Review-0415.tex). [Ishii, Kawamura, Kobayashi and Makino](https://doi.org/10.1016/j.dam.2022.12.007) study the general graph trade-off. We use the repository's cyclic formulation for the quotations. The earlier paper varies diameter after a large-degree limit. Here diameter is fixed at two and the two requirements can vary independently.

| Source quotation | Lean excerpt |
| --- | --- |
| “an undirected circulant of exact degree $d$, exact ordinary diameter $k$” | [`Fits`](lean/SharpTradeoff.lean) uses `G := circulantGraph (T : Set (ZMod N))` and `T.card = D ∧ G.IsRegularOfDegree D ∧ G.ediam = 2` with a symmetric, zero-free $T$. |
| “$\lambda$ internally vertex-disjoint paths of length at most $k$ between any distinct pair of vertices” | [`Vertex`](lean/PathCap.lean) uses `∀ u v, u ≠ v → r ≤ (G.commonNeighbors u v).ncard + if G.Adj u v then 1 else 0`. At length two the unique middle vertex determines the path. |
| “deleting any at most $\lambda-1$ inverse pairs leaves diameter at most $k$” | [`Outage`](lean/JumpCap.lean) uses `∀ F : Finset (ZMod N), F.card < m → (circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}).ediam ≤ 2`. One representative per failed pair suffices. Redundant representatives and non-generators cannot remove additional types. |
| “Let $CC_B(d,k,\lambda)$ impose both properties.” | [`Fits`](lean/SharpTradeoff.lean) ends in `Vertex G r ∧ Outage T j`. Take $r=j=\lambda$. |

[`Optimum.lean`](lean/Optimum.lean) defines `optimum` as the supremum of the set of feasible orders. Its main theorem includes membership in that set.

```lean
theorem sharp (ε : ℝ) (he : 0 < ε) :
    ∃ K : ℕ, 0 < K ∧ ∀ r j : ℕ, K ≤ max r (2*j) → ∀ D ≥ max r (2*j)*K,
      optimum D r j ∈ orders D r j ∧
      |(max r (2*j) : ℕ)*(optimum D r j : ℝ)/(D:ℝ)^2 - 1| < ε
```

**Expert check first.** Check why [the inverse collision polynomial](lean/Collision.lean) is nonzero even for a composite vertical modulus. Then check the order of quantifiers in [`growing`](lean/Growing.lean). Merely choosing a fresh factorial modulus at each requested multiplicity would lose uniformity.

[Build transcript](verification.txt) · [Kernel replay](kernel.txt) · [Reproduction and dead ends](notes.md) · [Exact-degree predecessor](../2026-12-23-exact-degrees/circulants/README.md)

The proof establishes the formal statements. Independent priority and the source interpretation remain open to review.
