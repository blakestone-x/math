# Lean: constructive upper for minimal permuted circle packings

Source: Bevan–Homberger–Tenner, *Prolific permutations and permuted packings: downsets containing many large patterns*, arXiv:1608.06931v3, Section 5 Question 5.5. The included source-freeze.md is the exact parent manuscript mathematical freeze; see its circle-specific linear-error section. This formalization concerns the constructive upper half of the asymptotic result, not the classical lower packing-density argument, general convex bodies, or limiting density itself.

## Exact formal statement

`BHT.minimum_permuted_disk_upper` proves that for every radius t≥1, the actual minimum integer n≥2 admitting a permuted disk packing in [1,n]² exists and satisfies

    n ≤ 2√3 t² + 16 t + 17.

The plane is Mathlib's `WithLp 2 (ℝ × ℝ)`, i.e. the Euclidean norm rather than the product max norm. A permutation is an actual `Equiv.Perm (Fin n)`; its plotted centers are exactly (i+1,σ(i)+1). `PermutedDiskPacking` means all open metric balls of radius t at these centers are pairwise disjoint. `disks_disjoint_iff` proves equivalence with pairwise center distance at least 2t by the midpoint witness and triangle inequality. `minimum_permuted_disk_upper` includes the minimum's attainment and minimality against every such permuted packing. `circle_upper` separately gives the explicit finite permutation, all center bounds, distances, and pairwise disjoint disks.

## Constructive proof

Take k=ceil(t+1/2), m=2k+1, h=round(√3m/2), n=mh−k. The source lattice columns are (m,1) and (k,h). The determinant is n and the exact identity (1−2h)m+2n=1 gives invertibility modulo n. A permutation is multiplication by 1−2h modulo n transported from ZMod n to Fin n. For any distinct plotted points, the integer differences (x,y) obey x−my∈nℤ. Thus their difference is an actual nonzero lattice vector (mj+kl,j+hl) for integers j,l, without a finite enumeration or a proxy grid.

The ideal triangular vector (j+l/2,√3l/2) has squared norm Q=j²+jl+l²≥1 for every nonzero integer pair. The rounded lattice vector decomposes as m times this ideal vector plus error (−l/2,j+e l), with |e|≤1/2. The error norm is at most twice the ideal norm. Consequently every distinct center distance is at least m−2≥2t. Finally m<2t+4, h≤√3m/2+1/2 and k=(m−1)/2 yield the displayed explicit linear-error determinant bound. All arithmetic, norms, and rounding are proved exactly, no floating-point estimate or native_decide.

## Reproduce

Pinned Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with import dependencies built. It verifies source hashes, compiles four modules in a new temporary directory, matches source axiom reports against a separate fresh import, and rejects warnings/errors or nonstandard axioms.
