# Radius ordering and balanced frames for rare planar distances

Let $A$ be a set of $n$ distinct points in the Euclidean plane. Call a positive distance **rare** if at most $n$ unordered pairs realize it. Let $F_J$ be the graph of pairs at the $J$ largest distinct distances whenever they exist. Put $H=J\log(2J)$.

**Theorem.** Suppose at most $n/128$ distances are rare. For every $J\ge2$ with $F_J$ defined,
$$
e(F_J)\ll n+n^{179/192}H^{5/4}.
\tag{1}
$$
In particular, when $J\to\infty$ and $J=o(n^{13/48}/(\log n)^5)$, all but $o(J)$ of the $J$ largest distances are rare. Among the $\lfloor n^{13/240}/\log n\rfloor$ largest distances at most $O(1)$ are nonrare.

**Corollary.** Without any hypothesis on the distances, the number of rare distances in an $n$-point planar set is
$$
\Omega\left(n^{13/48}/(\log n)^5\right).
\tag{2}
$$
The constants here are **not evaluated**; for a numerical bound with smaller exponent use [batch 1656](../evaluated-quarter-power-rare-distances-1656/theorem.md). This is not a solution for every finite $n$, a formal verification, external review or a priority claim.

## Why two different circle arguments are needed

The [quarter-power proof in batch 1640](../rare-distance-quarter-power-growth-1640/theorem.md) used a circle cap of order $n^{3/4}$ in two places. A common record at two noncongruent triples forces a test point onto a degree-two locus. Separately, within a congruence class, coincident inverse frames force the owners onto a circle. The sharper conic estimate of [Natarajan and Sheffer (2026)](https://doi.org/10.1007/s00454-026-00872-4) leaves arbitrary **concentric** circles exceptional. A direct replacement of both caps by $O(n^{2/3})$ would not be justified.

We address the first use by retaining only records with a consistent weak ordering of the owner and test radii. A collision on two large circular loci would swap these radii, and the tie case cannot yield different shapes. For the second use we choose partner sites adaptively. With order $s^2$ available oriented pairs we can reduce the multiplicity of each prescribed shape and common normalized center by that factor while increasing the rank width by only order $\sqrt s$.

The argument below uses [batch 1640](../rare-distance-quarter-power-growth-1640/theorem.md), including its incidence and selection lemmas. For the earlier qualitative and quantitative context see [Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) and [Davis's rate argument](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/).

## Proof

Argue by contradiction along a sequence where the ratio of the left side of (1) to its right side tends to infinity. Writing $D=e(F_J)/n$ we have
$$
D\to\infty,\qquad H^5/D^4=o(n^{13/48}).
\tag{3}
$$
The hereditary bound [1640 (S2)](../rare-distance-quarter-power-growth-1640/selection.md) gives $D\ll H$, whence $H=o(n^{13/48})$ and $H/D=o(n^{13/192})$. Also $H/n^{1/20}\to\infty$ since otherwise on a subsequence [1640 (1)](../rare-distance-quarter-power-growth-1640/theorem.md) would imply $D=O(1)$.

Let $s=\lceil n^{1/48}\rceil$. We show in [selection.md](selection.md) that for some $d\ll H$ we can find $m$ owners $P$, $q=n/m$ and a positive integer $B$ with
$$
q\ll\sqrt{dH}/D,\qquad B\asymp H^2/d,\qquad
X:=Bq^4\ll H^5/D^4=o(n^{13/48}).
\tag{4}
$$
Each owner has a disjoint ordered triple with that owner first. For at least $m^2/2$ ordered pairs $(i,z)\in P^2$ the distances to the triple at $i$ from the test point $z$ have rank width $O(q\sqrt{Bs})$. Ranks are in the increasing list of all realized distances including zero, of size at most $n$ by the rarity hypothesis.

Apply [the radius-order lemma](radii.md) to these triples and tests. Retain the more numerous of the two weak radius orders relative to the center $O$ defined there, recording the three distances for at least $m^2/4$ pairs. For each owner let $B_i$ be its **set** of remaining records. Since two distinct circles with distinct centers meet in at most two points (and zero radii are harmless),
$$
\sum_i |B_i|\ge m^2/8,\qquad
\left|\bigcup_i B_i\right|\le Tm,\quad T\ll Bs q^3.
\tag{5}
$$
Indeed the first distance has at most $n$ choices and the next two ranks are within $O(q\sqrt{Bs})$ of it. The radius-order lemma ensures $|B_i\cap B_j|\ll n^{2/3}$ for two different ordered shapes, even when many owner sites lie on circles about $O$.

[The frame calculation](frames.md) applies the partner quotas from the selection argument, which continue to hold under any record deletions. It contradicts (4)–(5), proving (1).

Each nonrare distance contributes more than $n$ edges. Divide (1) by $n$ for the prefix claims, using $(13/240)(5/4)=13/192$ for the shorter prefix. For (2) we may suppose at most $n/128$ distances are rare, as otherwise it is immediate. Choose $J=\lfloor c n^{13/48}/(\log n)^5\rfloor$ for sufficiently small fixed $c>0$. This prefix exists for large $n$ since two fixed centers give $n\le2t^2+2$ for $t$ positive distances. Dividing (1) by $Jn$ gives $o(1)+O(c^{1/4})$, so fewer than $J/2$ of the top distances are nonrare eventually.

**Reproduction.** Run `python3 verify.py` without optimization. The finite tests cover radius swaps including ties, partner labels, adaptive depletion, packing, rank widths and exponents. They do not replace verification of the proofs or their stated inputs.
