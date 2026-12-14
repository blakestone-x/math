# The connected retained nine-path case at order 22 (3043)

**Theorem.** Let $S$ contain 22 distinct planar points. Suppose the original diameter graph consists of one tree with an edge, together with isolates, and retaining its extreme diameter mates at every pivot suppresses only true intermediate leaves and leaves a path on nine vertices. Then two distinct positive distances each occur on at most 22 original unordered pairs. Original cuts, omissions, pins, minimum bands, and selected spans are unrestricted.

**Proof.** A second-largest distinct distance exists: four planar points cannot be mutually equidistant, since three displacement vectors based at one would have positive-definite Gram matrix. Normalize this second distance to one, let $D$ be the diameter and $m$ the original minimum. If an original unit pair joins two original diameter-isolates (a cut), use [3002]. Suppose there is no cut and fewer than two distances are rare. Let $i$ be the original number of diameter-isolates with no unit partner.
 
* If $m<D-1$, use [2986], whose retained-nine scope includes all original true leaf fans.
* For $m\ge D-1$ and $i\le1$, use [3032]. Its retained order bound is met by nine, and $21\le22\le9+15$. At order 22 its length cap is automatic.
* For $m\ge D-1$ and $i=2$, use [3036]; here $22=9+13$, and the length cap is likewise automatic at order 22.
* For $m\ge D-1$ and $i\ge3$, use [3040] with the original cut-free hypothesis. It includes the boundary $m=D-1$.

Every possibility contradicts failure. Each cited theorem works on the original points; the retained tree describes incidences but does not change a multiplicity. ∎

This is a synthesis for one original diameter-tree topology. It does not resolve other retained orders, unrestricted order 22, or the full Erdős–Pach conjecture.

Proof replay: `sha256sum -c 3043.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the structure of the frozen reference table; the case proof is above.

[2986]: https://github.com/blakestone-x/math/blob/5743bd141d481ea75b8ddeb38887254fe3d546f5/Erdos-132-convex-lattice/n22-no-cut-retained-nine-ten-strict-minimum-2986/theorem.md
[3002]: https://github.com/blakestone-x/math/blob/f5ff61ecff94d5886218f3e09004f7d7e39ca0b7/Erdos-132-convex-lattice/n22-any-actual-cut-3002/theorem.md
[3032]: https://github.com/blakestone-x/math/blob/5e7e1bc100aec75346bfb39f2694a596732dee57/Erdos-132-convex-lattice/connected-one-pin-matched-chord-3032/theorem.md
[3036]: https://github.com/blakestone-x/math/blob/799ca51c62e43a041bcd375c356a0715fccb0e9b/Erdos-132-convex-lattice/two-pin-nine-boundary-3036/theorem.md
[3040]: https://github.com/blakestone-x/math/blob/830a791eb1d4db56cca8ca3df519914dc8502022/Erdos-132-convex-lattice/n22-p9-normal-high-pins-3040/theorem.md
