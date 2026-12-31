# Verification

Status: complete elementary analytical proof, independently checked by two cold reviewers and reconstructed by a coordinating independent reviewer. No Lean formalization or external peer review claimed.

## Exact proof checks

* PSD matrices are normalized only on the orthogonal complement of their common kernel. Congruence preserves inertia, and each signed column pulls back into the corresponding Gram range. The concatenated signed factor has full column rank.
* Equal radii may yield zero rows. In the scalar-inertia proof these vanish on both factors; both strict sign sets are nonempty by the interior-origin assumption. A linear functional's positive vertices induce a connected graph by finite monotone edge ascent and connectedness of the maximum face. Strict positive barycentric weights in the other polytope then identify the two unit directions.
* Rank four is necessarily signature (2,2). A row of D vanishes iff both signed rows vanish, by independence. Angle congruences are taken modulo 2π, including antipodal and repeated phase cases. The two phase-coordinate classes are disjoint by construction, so the bipartite graph has no loops, but repeated cells legitimately give parallel edges.
* The zero-pattern graph includes unchanged nonedges. The claw/odd-hole exclusions concern that graph only, not every subgraph.
* In the disconnected case, a differing pair occupies two diagonally distinct cells. Every vertex in another component must occupy one of the crossed cells, and the next differing pair forces both crossed cells occupied. This leaves exactly two opposite-cell components. Same-cell angles differ at most by simultaneous antipodal reversal, yielding a single signed scalar per label and rank-one cross weights.

## Sources and boundaries

Primary source [Winter, Conjecture 1.1, arXiv:2302.14194v2](https://arxiv.org/html/2302.14194) and known [Stepho, Hexagon2612.12886v1](https://hexagonmath.org/2612.12886v1) disproof, both checked directly. Elementary simultaneous diagonalization, Sylvester inertia, polytope monotone edge paths and line graphs are classical, not themselves claimed novel. Targeted recent and older searches did not locate this exact signed-inertia and rank-four support restriction; not an exhaustive priority certification. The result is a necessary structure theorem, not a resolution of unrestricted dimension-four eight-vertex reconstruction or a sufficient characterization of realizable support patterns.

Independent proof reviews confirmed the full statements, including arbitrary competing dimensions, repetitions, and both rank-four corollaries. No computation is needed beyond the analytical proof.
