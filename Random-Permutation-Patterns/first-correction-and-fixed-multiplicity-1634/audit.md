# Independent audit of the first correction and fixed multiplicity atoms

**Internal verdict: PASS**, 2026-12-12. Not a formalization, external
review or priority finding. The proof depends on the previously audited
weighted uniform-host theorem, SHA-256
972ec29f8c8ec717aebdceb23f28612cf507217d96d3693de09bf1cd4d0fff9e.

Frozen candidate SHA-256 values:

* theorem.md: d8ea1cd311b72732242ff18a9b7af5eac3d0337a9202564e3f0c4b99e3e28c91
* verify.py: 6b0653fce9e08436130da3ceb4c2b1ac6dd371093ca3dfd415a15fe1b92d516d
* replay.txt: 9a7465899ce413b8f74a290e86bce57a8be843ec6cbbe776c6fa5a6d2de6e46a

## Reconstruction and attacks

1. **Defect summation.** Start with the ordered-component graph bound
   of the weighted theorem. If two components interlace, the separator
   slot after the earlier component index must be empty. Otherwise a
   shared run also forces a missing separator. Requiring i prescribed
   missing separators removes i bins from the weak composition of f
   fixed labels into c+1 gaps. The union bound over the internal bins
   therefore gives the printed power saving. When u−2c<D,
   f+c≥k−(u−2c) is still linear, so products of these estimates in
   the two orders cost only a polynomial in c times the required
   power of n. The factorial denominator sums even with this loss.

2. **Core coupling under a planted placement.** Relative to f+u sorted
   independent coordinate samples, replacing the fixed slots by a
   uniform f-subset and coupling their label assignment on the
   intersection produces an unconditioned core. It is important that
   neither the initial nor the new slot assignment uses the coordinate
   spacings, and that the fixed *labels* are not conditioned to be in
   a particular relative order. At most u moved and 4u neighbor-affected
   fixed slots can change the one-coordinate test. For a specified fixed
   label this occurs with probability O(1/n); conditional on its slot,
   either successful test still costs O(1/n) by uniform external rank.
   The other independent order supplies the third factor O(1/n).
   The same three factors bound a successful core replacement crossing
   a planted vertex. Both bounds sum over O(n²) candidate pairs.

   A prescribed reduced order of f fixed labels and s specified external
   labels can lift through the marked slots in at most binom(u+s,u)
   ways: interleave the external and marked lists, retaining their
   prescribed gaps relative to the fixed labels. This upper bound is
   valid even if all marked slots share a gap. The two-order inflation
   at most 4^(u+s) is absorbed by the exponential base in the factorial
   tail for the core map. Consequently a nonidentity core map without
   a single replacement is still an O(1/n) exception.

3. **Extra occurrence with a crossing arrow.** Append it to the
   deterministic list of all planted local maps. The old active labels
   are recovered precisely from that prefix by the activity requirement.
   A newly used outside label, or a formerly common fixed label touched
   by the crossing, is in a component meeting the old active set.
   Every entirely new component costs at least two additional vertices.
   Existing runs cannot split by deleting fixed labels and inserting
   newly active vertices. Each new run containing no old vertex costs
   a whole new component, separately in each order. Thus the defect
   rises by at least one. The prefix reconstructs the placement in the
   given host, so the unconditional tuple bound needs no extra factor.
   With no crossing, any extra map must restrict to a nonidentity core
   map. This supplies both directions of the full-template estimate.

4. **Template counts.** Distinct components of the bipartite run graph
   use disjoint runs in both orders and choices therefore multiply.
   Every occupied cell needs two vertices, each component at least
   two local choices. These facts bound the size at fixed multiplicity
   and defect. At defect one the single exceptional component has
   three vertices (one cell) or four (two cells). In the three-vertex
   case, two selected vertices require a monotone triple: otherwise
   their only possible partner fixes the shared rank. For four vertices
   the words of two cells are blocked, nested or alternating. Nested
   choices leave a fixed point. Blocked words give four occurrences;
   alternating words give three for the majority orientation only,
   with degrees 1, 2, 1 in the single-move graph. After dividing by
   the run factorials the six table coefficients are 18, 4, 2, 16,
   8 and 32 in the printed order. Interleavings with independent free
   pairs multiply these weights by the expected Poisson coefficients.

5. **Signed correction and tails.** Linearizing the exact separated-map
   product gives the quadratic falling-basis term with coefficients
   A=1/(2q)+7/(2p), B=2/p. The weighted discrepancy on the exceptional
   event is controlled by the weighted theorem with one extra moment,
   so n times the discarded norm is O(1/L) for M>L. This justifies
   truncation before using the fixed-defect recipe, without any
   uniform-in-template asymptotic assumption. Adding the six residuals
   to the separated contribution gives (2); second-order Taylor
   averaging over the binomial mask size gives (3). At p=1/2 the
   full signed coefficients on 1,2,3,4 are 32,−96,96,−32. Their sum
   is zero and their reciprocal-weighted sum is 8. Thus the first
   correction in the mean is relative to e^−2; it is not a claim of
   concentration. The non-power coefficient 96 differs from the
   single atom coefficient 96 e^−4.

## Finite replays

The frozen checker ran under isolated Python with assertions on,
matching the frozen replay byte for byte. It checked 29,291 exact
planting frequencies, 534,742 placements and 1,524,504 crossing maps.

The separate reverse.py checker starts from comparison matrices in
all hosts through n=5, tries every active subset directly and tests
the planted local class by retaining all maps whose arrows stay inside
that subset or are loops. It recovers 29,022 placements, 2,786 exact
planting frequencies, 49,150 crossing inequalities and all 136 raw
connected exceptional templates. A finite-product derivative calculation
checks both signed measures and reciprocal-weighted corrections at
49 rational probabilities. Run python3 -I -B reverse.py and compare
reverse.txt. These finite checks do not establish the asymptotic limits.
