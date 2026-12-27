# Formal negative answer to Rondoš and Sobota, Question 4.6

**27 December 2026** · [Final theorem](Answer.lean) · [Paper §5](../paper.pdf) · [Axiom and source receipt](receipt.txt)

`OrderedBalls.negative` gives a particular nonmetrizable compact Hausdorff L, a compact Hausdorff K, existence of a real linear isometric embedding of C(L) into C(K), and nonexistence of any such embedding sending each pointwise nonnegative function to a pointwise nonnegative function. The constructions and all instances are supplied in the files. There is no unresolved hypothesis requiring the user to produce a space, operator, coordinate family or Ramsey principle.

* [Cuts](Cuts.lean) takes all antitone maps from the real line to [0,1] with the product topology. Step functions separate any two coordinates at distance one. Separability of C(L) for compact metrizable L would contradict the disjoint open balls around these coordinates.
* [Geometry](Geometry.lean) lists sufficient operations on K. [Dual](Dual.lean) constructs them on the closed unit ball of the weak dual of C(L) and gives the evaluation isometry. Mathlib supplies weak-star compactness and a norming functional.
* [Compact](Compact.lean) gives a uniform contraction estimate and a finite coloring in one variable uniform over two other variables. [Interchange](Interchange.lean) proves the Ramsey extraction and sums the reversed inequalities along the segment. The obstruction here uses fixed high and low thresholds.
* [Obstruction](Obstruction.lean) converts a positive isometry on the supplied functions to exactly this forbidden family. [Answer](Answer.lean) instantiates the result.

## Replay

Use a Mathlib checkout at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf` with its dependencies and build cache, and Lean 4.37.1. From this directory run

```sh
set -o pipefail
bash check.sh /absolute/path/to/mathlib4 | diff -u receipt.txt -
```

The [script](check.sh) compiles the seven files into a fresh temporary directory with warnings as errors. It checks the final dependency line, counts reports and rejects proof holes or extra declarations of axioms. All 21 reports give only propext, Classical.choice and Quot.sound. The ordinary trust assumptions on the Lean kernel, imported Mathlib build and toolchain apply. The certificate concerns the indicated real example only. It does not cover the ordinal example, the full separability theorem, the zero-dimensional construction, or the Banach lattice extensions.
