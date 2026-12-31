# Proper Frobenius envelopes: short-twist recognition and noncyclic gain saturation

This package formalizes the mathematical mechanism in the parent
recognition manuscript. It uses actual vector code submodules,
componentwise field automorphisms, integer-indexed Moore vectors, and
submodule sums/intersections. Classical Moore independence on every
consecutive window of length at most N is stated explicitly as
windowIndependent. No cyclic exponent identification is assumed.

## Exact uniform short-twist envelope and recovery

Envelope.lean proves the complete single-positive-twist span saturation
for k≥2, t≥1 and every hook 0≤h<k, including both endpoints. The proof
isolates the nonzero-coefficient tails, with the endpoint cases covered
separately; no finite parameter enumeration is used.

Moore.lean defines actual componentwise semilinear image submodules and
proves their generator spans. source_actual_single_envelope states
that the sum of t+1 conjugates of the actual single-twist code is the
span of the first k+2t Moore vectors, for every nonzero twist.

Recovery.lean proves the independent-window intersection identity via
injective Finsupp linear combinations. source_recovery_line states
that the intersection of L backward conjugates of a proper length-L
Moore envelope (0<L<N) equals the actual line F·g.
source_recovery_converse proves for any subspace S of dimension L that a
candidate g lying in all these backward conjugates, with the stated
Moore-window independence, generates S as the length-L envelope.
source_single_recognition combines exact envelope dimension and actual
generator-line recovery in the proper regime k+2t<N.

## Exact noncyclic multiple-twist saturation

Noncyclic.lean puts the actual arbitrary sparse code into a finite
ordinary-index interval Fin L. Fits explicitly asserts all shifted
pure/hook/tail indices lie in that interval. Its coefficient-map to the
physical Moore-vector span is injective by the independent-window
hypothesis. Every shifted row is exactly the corresponding pin unit or
gain-edge row, with gain -inverse of the shifted coefficient. The
actual total semilinear image sum is exactly the image of the gain
row span under that injective map.

source_noncyl_rank computes the exact dimension L minus the number of
balanced unpinned weak components. source_noncyl_saturation proves the
actual span equality with the full length-L envelope iff that component
type is empty. source_noncyl_recovery gives dimension and recovered
line whenever the full envelope is proper. source_multitwist_coverage
proves the sufficient pure-range/tail-coverage conditions directly.

This is the mathematical saturation and generator-recovery core of the
recognition procedure. Systematic matrix pattern checking is described
in the manuscript; no formal executable recognition algorithm/bit
complexity, norm-based MRD condition, finite-field Moore-independence
infrastructure, or narrow high-k dual corollary is claimed here.

## Dependency and reproduction

MRD/Dual.lean, Trace.lean, Gain.lean and Rank.lean are byte-identical
source dependencies from the preceding public gain-rank formalization.
See dependency-source.txt for the exact public source location and
hashes. Their existing reports are replayed in addition to the new
MRDRec declarations.

Run ./build.sh with Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2, setting LEAN_BIN and
MATHLIB_ROOT and having the imported Mathlib modules built.
All sources are compiled into a fresh temporary olean directory.
A second fresh import checks identical axiom reports; only
propext, Classical.choice and Quot.sound are permitted.
