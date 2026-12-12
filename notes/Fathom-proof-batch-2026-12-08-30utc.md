# Fathom proof batch 30: eight-concyclic exclusion

## Erdős–Pach #132

**Computer-assisted theorem.** If a 17-point planar configuration has eight points on one circle, then it has two distinct distances each occurring on between 1 and 17 unordered pairs. Equivalently, any 17-point counterexample to the [rare-distance conjecture](https://www.erdosproblems.com/132) must have at most seven points on each circle. This does not settle the unrestricted 17-point problem.

- [Main theorem and universal angular relations](../Erdos-132-grid/eight-universal-relations.md)
- [Weighted rank-one classification](../Erdos-132-grid/eight-infinite-angular-structure.md)
- [The aperiodic/periodic reduction](../Erdos-132-grid/eight-circle-aperiodic-cutoff.md) and [three-triangle cutoff](../Erdos-132-grid/eight-three-triangles.md)

The last case has an aperiodic 17-element angular difference set and no antipodal differences. Its universal relation group has rank zero or one. In rank zero, the determinant bound gives cyclic order at most 128 and the exact enumeration leaves 14 palettes. Their geometric checks exclude any off-circle point other than the center. In rank one, five dense progression masks and the two middle-triangle endpoint phases up to conjugation have no allowable noncentral attachment. The previously checked nine-concyclic bound handles any further point on the anchor circle.

### Reproduce the new exact checks

From `Erdos-132-grid/`, using Python with SymPy and any C++17 compiler:

```sh
g++ -std=c++17 -O3 verify_eight_universal_rankzero.cpp -o /tmp/verify_eight_universal_rankzero
/tmp/verify_eight_universal_rankzero > /tmp/eight-rankzero-palettes.txt
python verify_eight_universal_rankzero_geometry.py /tmp/eight-rankzero-palettes.txt
python verify_eight_universal_rankone_geometry.py
python verify_eight_square_two_pairs_full.py
python verify_eight_three_pairs_endpoints.py
python verify_eight_three_triangles.py
```

The C++ palette enumeration and the symbolic placement tests use exact arithmetic. Earlier lemmas and their checkers are linked inline from the manuscripts. No novelty or editorial acceptance claim is made.
