# Two rare distances at every planar order from 5 through 22 (3052)

**Theorem.** For every integer $n$ with $5\le n\le22$, any set of $n$ distinct points in the Euclidean plane determines two different positive distances, each occurring on at least one and at most $n$ unordered pairs of the original points.

This is a synthesis of classical small cases and explicit finite-order proofs, not an assertion for larger orders, an all-orders solution, or a priority claim. In particular it neither assumes nor proves an asymptotic result.

**The two smallest orders.** Call a realized distance rare if its original multiplicity is at most $n$. The classical Hopf–Pannwitz bound makes the diameter rare. For $n=5$, if there are three or more distances then a failure would require two non-diameter classes of at least six pairs each, which exceeds the entire ten-pair budget. The planar two-distance classification [EF96] leaves the regular pentagon, whose two distances each occur on five pairs. A five-point equidistant set is impossible in the plane. For $n=6$, the same classification forces at least three distances. A failure would therefore have exactly three distances, with multiplicities $1,7,7$ and the unique occurrence belonging to the diameter. Delete either endpoint of that original diameter. Each other class survives since deleting one vertex removes at most five pairs. Thus both five-point subsets are regular pentagons by [EF96]. Their four shared vertices determine the same circumcircle; one shared vertex on that circle determines the same regular pentagon. This contradicts deleting different endpoints. These two small cases are due to Erdős and Fishburn [EF95].

**The rest of the interval.** The following cases use their original orders throughout.

| Original order(s) | Public proof |
|---|---|
| 7 through 13 | [3056], the small-order synthesis using exact few-distance classifications and counts. |
| 14 through 16 | [Finite14-16], using the explicitly named classification of Amit and Claude and the original pair counts. |
| 17 | [992], the original 17-point proof. |
| 18 | [1013], the original 18-point proof. |
| 19 | [2560], the original 19-point proof. |
| 20 | [2675], the original 20-point proof. |
| 21 | [3050], the complete original 21-point synthesis. |
| 22 | [3044], the complete original 22-point synthesis. |

Each row gives the two distances with the same inclusive upper bound $n$ on the number of their original pairs. No rarity assertion is transferred from a subset at another order. The rows and the two smallest cases exhaust the claimed interval. ∎

**Scope and credit.** This joins proofs with different authors and methods. It does not imply that each finite case is new, peer-reviewed, or Lean-formalized. At order four, the planar configuration of two unit equilateral triangles sharing an edge has five unit pairs and one diameter pair, so the lower endpoint cannot be extended to four.

Proof replay: `sha256sum -c 3052.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the complete integer case list and direct-pin structure, not the substantive classifications. See each pinned proof for its own exact verification scope.

[Finite14-16]: https://github.com/blakestone-x/math/blob/58fcc02a77b5705ca145f48edd0199ef94964a2b/Erdos-132-convex-lattice/finite-n14-16/README.md
[992]: https://github.com/blakestone-x/math/blob/af0f4801f50373f4708790503132d84605aae240/notes/Fathom-proof-batch-2026-12-11-992utc.md
[1013]: https://github.com/blakestone-x/math/blob/9cfbbb087823f2a8e56d383f288c1a25af310dfa/Erdos-132-convex-lattice/n18-complete-1013/theorem.md
[2560]: https://github.com/blakestone-x/math/blob/b941e04631667f5c4c82a2aaa0eaa15f4829ef98/Erdos-132-convex-lattice/two-rare-distances-nineteen-sites-2560/theorem.md
[2675]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-rare-distances-twenty-sites-2675/theorem.md
[3050]: https://github.com/blakestone-x/math/blob/197ade0c59d66248923ad34fadfeebe248943f54/Erdos-132-convex-lattice/n21-complete-3050/theorem.md
[3044]: https://github.com/blakestone-x/math/blob/1bffef79369556537083f1547b83e55e2152623a/Erdos-132-convex-lattice/n22-complete-3044/theorem.md
[3056]: https://github.com/blakestone-x/math/blob/582661c67e1709e9f299f5ab2a1d2a4f5c1dad86/Erdos-132-convex-lattice/n7-through-n13-exact-recount-3056/theorem.md
[EF96]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf (Theorem 1, p. 116, and diameter bound recalled in §2)
[EF95]: https://doi.org/10.1016/0166-218X(94)00046-G (§5, pp. 145–146)
