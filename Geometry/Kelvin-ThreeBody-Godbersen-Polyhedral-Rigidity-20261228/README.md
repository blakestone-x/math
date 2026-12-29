# Polyhedral reduction and simplex rigidity for three-body reflected Godbersen equality

We address equality in [Artstein–Avidan, Chor and Ostrover, Theorem 1.1](https://arxiv.org/html/2612.40030v1), for positive-volume convex bodies $K,L,M\subset\mathbb R^n$ and $1\le j\le n-1$:

$$
|K|V(L[j],-M[n-j])\le \binom nj V(K[n-j],L[j])V(K[j],M[n-j]).
$$

Using the existing all-dimensional [touching-cone equality criterion](../Artstein-Avidan-Chor-Ostrover-ThreeBody-Godbersen-Equality-AllDimensions-20261228/touching-cone-criterion.md), we prove:

- If the reference $K$ is a polytope, equality forces $L,M$ to be polytopes, with facet rays among those of $K$.
- If $K$ is a simplex, the equality classification is complete for every order: $L,M$ must be positive homothetic copies of $K$. The same rigidity follows if $K$ has a full-dimensional simplex summand, or either equality partner is a Minkowski summand of the other up to positive scale.
- Equality excludes every nonpoint Minkowski summand of $K$ having affine dimension at most $\max(j,n-j)$.
- For a fixed rational reference polytope, all equality partners admit a finite exact support-vector cell classification.

[Complete proof](proof.md) · [Independent audits and attribution](audit.md) · [Exact illustrative checker](check.py)

Two internal mathematical checks and a further fresh check of the strengthened summand obstruction passed. **The unrestricted intermediate-order classification remains open**. This extends the prior repository endpoint/criterion work, not the already-resolved same-body Godbersen inequality. Scope is full-dimensional original bodies, with lower-dimensional summands allowed. Priority remains provisional; no external review or Lean claim.
