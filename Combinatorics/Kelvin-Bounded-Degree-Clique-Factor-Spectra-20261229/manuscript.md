---
title: "A bounded-degree reduction preserving uniform clique-factor polytopes"
author: "Kelvin mathematical research lane"
date: "29 December 2026"
abstract: |
  We construct a graph of maximum degree $3(r-1)$ from any finite graph and integer $r\ge2$, preserving the complete uniform $K_r$ multiplicity polytope for every real demand and its integral points. As a corollary, every additive submonoid of the nonnegative integers is the triangle-factor blow-up spectrum of a connected balanced tripartite graph of maximum degree six. The construction works by splitting clique incidences into ports and using consecutive-clique gadgets that impose an exact prefix-sum flow. The result is internally independently audited; priority and external review are not established.
geometry: margin=25mm
fontsize: 11pt
---

# 1. Uniform factor polytopes

For a finite simple graph $G$ and $r\ge2$, let $\mathcal C_r(G)$ be the set of its $r$-cliques. For $t\ge0$ define

$$P_G(t)=\{z\in\mathbb R_{\ge0}^{\mathcal C_r(G)}:
\sum_{C\ni v}z_C=t\quad(v\in V(G))\}.$$

When $t$ is an integer, the independent-clone blow-up $G(t)$ admits a $K_r$-factor if and only if $P_G(t)$ contains an integer point. Projection counts the occurrences of each original clique; conversely assign the $t$ distinct clones of each vertex bijectively to its $t$ occurrence slots. This fact is standard. We count integer multiplicity vectors, not labelled clone partitions.

**Theorem 1.** For every finite simple graph $G$ and $r\ge2$ there exists a finite simple graph $H$ of maximum degree at most $3(r-1)$ such that $P_G(t)$ and $P_H(t)$ are affinely isomorphic for every $t\ge0$ by an integer-affine formula with inverse projection. In particular their integer-point counts agree for every integer $t$ and their blow-up factor spectra are equal. If $G$ is $r$-partite, the construction preserves this property and balance. If every vertex is covered and the vertex/clique incidence graph is connected, $H$ is connected.

The same affine conclusion holds if only a selected set of vertices is split; then the degree bound holds whenever each unsplit vertex has at most three clique incidences.

# 2. Construction

Let $d_v=|\{C\in\mathcal C_r(G):v\in C\}|$. Discard edges unused by any $r$-clique. For each selected vertex $v$ with $d=d_v\ge1$, order its incident cliques $C_1,\ldots,C_d$ and replace $v$ by ports $v_1,\ldots,v_d$, assigning $v_i$ to $C_i$. Unsplit vertices retain one shared port. For each original clique add the external $K_r$ on its assigned ports.

For each consecutive pair $v_i,v_{i+1}$ add a fresh auxiliary clique $A_i$ of size $r-1$, complete to both ports, with no edge directly joining the ports. Auxiliary groups are disjoint. A vertex with $d_v=0$ is retained as an isolated vertex. The empty graph is retained as empty.

Every actual $K_r$ of $H$ is either an external clique or one of

$$A_i\cup\{v_i\},\qquad A_i\cup\{v_{i+1}\}.$$

Indeed, any clique containing an auxiliary vertex must lie inside its group and the two adjacent nonadjacent ports. An $r$-clique then uses its entire group and exactly one port. A clique with no auxiliary vertex that contains a split port lies within that port's unique external clique. An all-unsplit clique projects to an original $r$-clique and is already listed. This also treats $r=2$.

# 3. Affine isomorphism

Write $e_i=z_{C_i}$ for the external multiplicity at port $i$, and $x_i,y_i$ for the two internal cliques in auxiliary group $A_i$. Each auxiliary vertex imposes $x_i+y_i=t$; the port equations are

$$e_1+x_1=t,\quad e_i+y_{i-1}+x_i=t\;(1<i<d),\quad e_d+y_{d-1}=t.$$

For $d=1$ the only constraint is $e_1=t$. Summing all port equations and subtracting the $d-1$ group equations yields $\sum_i e_i=t$. Conversely, for a nonnegative vector with that sum, the unique extension is

$$x_i=t-\sum_{j=1}^{i}e_j,\qquad y_i=\sum_{j=1}^{i}e_j.$$

Both are nonnegative. Substitution verifies every equation, and induction along the chain proves uniqueness. Unsplit vertices retain their constraints and uncovered vertices force $t=0$. Thus projection to external multiplicities is an exact affine bijection, with integer coefficients. This proves the full real/polyhedral claim as well as the integer one. For empty systems the assertions hold in the usual sense; we assert equal integer-point counts, not Ehrhart-polynomial behavior for an empty $P_G(1)$.

# 4. Degree and connectivity

A split port has at most $r-1$ external neighbors and two auxiliary groups of size $r-1$; its degree is at most $3(r-1)$. An auxiliary vertex has degree $r-2+2=r$. An unsplit port has at most $(r-1)d_v$ neighbors. When all vertices split, there is no larger clique than $K_r$.

In an $r$-partite graph give each port its original color and every auxiliary group the other $r-1$ colors, once each. A split vertex adds $d-1$ ports of its original color and $d-1$ vertices of every other color; therefore balance is unchanged. Incidence paths lift through external cliques and the chains connecting ports, so the asserted connectivity follows. For fully split covered graphs,

$$|V(H)|=r^2|\mathcal C_r(G)|-(r-1)|V(G)|.$$

For uncovered vertices retain their one isolated copy.

# 5. Bounded-degree universal spectra

The prior universal construction gives any additive submonoid $S\subseteq\mathbb N_0$ as the blow-up clique-factor spectrum of a connected balanced $r$-partite graph for $r\ge3$. For a nonzero monoid choose finite positive generators $M$ and put $m_\Sigma=\sum_{m\in M}m$. In the cyclic row/spoke construction each peripheral vertex belongs to two listed cliques and each hub to $m_\Sigma$ cliques. Split only the $r$ hubs using Theorem 1. Every degree is at most $3(r-1)$; balance, connectivity and the spectrum are preserved. The resulting order is

$$r[(2r-1)m_\Sigma-(r-1)].$$

For the monoid $\{0\}$, a $2r$-cycle with cyclic $r$-coloring is connected, balanced and $K_r$-free for $r\ge3$. Hence in particular every additive submonoid is the spectrum of a connected balanced tripartite graph of maximum degree at most six. We do not claim that six is the smallest universal bound.

# 6. Verification and attribution

Two independent cold audits reconstructed the exact incidence and prefix-sum arguments, including the edge cases. Exact finite tests corroborate the proof rather than replace it. The initial author tested 96 graph instances and 288 feasibility decisions, plus 8 hub-split examples and 32 spectral decisions. Independent exhaustive audited checks include 1,224 selective constructions and 3,672 integer tests (4,044 feasible lattice solutions), and 3,294 further graph constructions across 9,879 integer tests (5,085 feasible vectors), with no discrepancies.

The universal unbounded-degree clique spectra and the original counterexample are prior work, as documented in the repository. The local triangle diamond gadget has a related prior for fixed triangle partition (van Rooij, van Kooten Niekerk and Bodlaender, 2013, Lemma 3); we do not claim its invention. The contribution is the exact simultaneous real and integral uniform-demand correspondence, selective degree bound, and all-$r$ universal spectrum consequence. No external referee acceptance, exhaustive priority claim or formal Lean verification.

# References

1. C. Magyar and R. R. Martin, *Tripartite Version of the Corrádi-Hajnal Theorem*, Discrete Mathematics 254 (2002), arXiv:1605.06647, Conjecture 5.1.
2. TrueTuring, *Magyar–Martin consecutive blow-up triangle factors*, 2026, https://www.trureturing.org/research/magyar-martin-consecutive-blow-up-triangle-factors/.
3. Stone mathematical repository, *Clique-factor blow-up spectra for all clique sizes*, 26 Dec 2026, Combinatorics/Magyar-Martin-Embedding-Clique-Factor-Blowup-Spectra-All-Clique-Sizes-20261226.
4. J. M. M. van Rooij, M. E. van Kooten Niekerk and H. L. Bodlaender, *Partition into triangles on bounded degree graphs*, Theory of Computing Systems 52 (2013), DOI:10.1007/s00224-012-9412-5.

