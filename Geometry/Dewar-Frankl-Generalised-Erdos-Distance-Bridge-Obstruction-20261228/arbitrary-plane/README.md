# Pinned distance tuples for bridgeless graphs in the plane

**27 December 2026 · Proposed theorem · AI-assisted research draft for independent review**

[Read the nine-page paper](paper.pdf) · [LaTeX](paper.tex) · [Review and checks](verification.md) · [Earlier grid results](../README.md) · [Source problem](https://arxiv.org/html/2505.06590v1#S6.SS4)

Draw a fixed connected simple graph on any set of $n$ points in the plane. Keep the length of every edge in a fixed order. How many different lists must there be?

**Proposed answer for the full power of $n$.** Every sufficiently large planar set gives at least $c_G n^{v-1}$ lists if and only if the graph has no bridge. Here $v$ counts vertices. Deleting a bridge disconnects the graph. For the lower bound all vertices can be required to occupy different points. Even if one specified vertex is pinned, the same order holds at all but an arbitrarily small fraction of the possible pins, with a constant depending on that fraction.

These examples distinguish this from a minimum-degree condition.

| Graph | Vertices | Bridges | Consequence |
|---|---:|---:|---|
| Four-cycle | 4 | 0 | At least a constant times $n^3$ on every planar set |
| Two triangles sharing a vertex | 5 | 0 | At least a constant times $n^4$, even with a typical shared vertex pinned |
| Two triangles joined by one extra edge | 6 | 1 | The grid gives only $O(n^5/\sqrt{\log n})$ |

## What changed

The earlier result counts records on square grids. This proof for the no-bridge case uses arbitrary real coordinates. It bounds how many matching cycles can pass through a pin after a small fraction of drawings is removed. A pair of competing paths can be traced backwards. The exceptional choices come from reflections in lines rich in points. The proof excludes nontrivial chains of such reflections returning to the pin, and bounds the remaining rotations by counting their perpendicular bisectors. A backward selection of extendible drawings allows cycles to meet at a single vertex.

The argument invokes [OpenAI's weak pinned distance theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/Geometry/PinnedDistances/Main.lean) in its uniform ordered-pair form, the Szemerédi–Trotter incidence theorem and elementary geometry. The new theorem and its assembly are written proofs. No Lean verification of them or external peer review is claimed.

## Scope

- The candidate removes the logarithmic losses for cycles in §5.1 of Dewar et al. It supports the order-of-growth interpretation of their Conjecture 6.5. A regular polygon contradicts a literal coefficient of one.
- The original minimum-degree proposal in Conjecture 6.6 already fails on grids. The new theorem proposes the replacement criterion.
- For one bridge the paper transfers any ordinary distinct-distance lower bound. Its sharp corollary uses [Price's preprint](https://hexagonmath.org/2612.03581v1) conditionally.
- With multiple bridges, the sharp general logarithmic lower bound remains unresolved here. Section 7 gives a reduction to maximum pinned distances and an unconditional result under a bound on collinearity. The classical single-distance problem is separate.

To reproduce the computations, run `python3 check.py` and `python3 check_cone.py` with Python 3.10 or newer and assertions enabled. To build the manuscript, run `pdflatex paper.tex` twice in a standard TeX Live environment. The two scripts use only the Python standard library.

## Independent internal review (27 December 2026)

Two independent cold mathematical/source audits passed the immutable [original outside research draft at commit 525ead2](https://github.com/blakestone-x/math/tree/525ead2056f5778ab4cab1eee0974ad42b54cd70/Geometry/Dewar-Frankl-Generalised-Erdos-Distance-Bridge-Obstruction-20261228/arbitrary-plane). Both independently checked the imported OpenAI uniform weak pinned ordered-pair statement, pinned rotation energy, backwards rich-line folds, residual split-cone incidence count, and viable ear assembly. [Audit A](Independent-Cold-Audit-A.md) · [Audit B](Independent-Cold-Audit-B.md). This is internal mathematical review, not full Lean verification, external peer review or settled priority. The original paper, verification files and author attribution are unchanged.
