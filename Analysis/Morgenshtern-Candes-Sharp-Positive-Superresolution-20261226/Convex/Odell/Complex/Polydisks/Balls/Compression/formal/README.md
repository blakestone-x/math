# Algebra of the real and complex patches · 27 December 2026

[Lean source](Cubic.lean) · [Build and axiom audit](check.sh) · [Receipt](receipt.txt) · [Proof with surrounding analysis](../paper.pdf)

With Mathlib at 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf and its dependencies available, run from the parent directory

~~~sh
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

Lean 4.37.1. Each of the nine declarations reports only propext, Classical.choice and Quot.sound. The script uses a fresh source directory, compiles with warnings as errors, requires the object file, scans for placeholders and checks the exact axiom report of every theorem.

The first five identities are evaluation at a contact, the cubic Taylor remainder, positive diagonal and triple combinations and the moving-center identity. The next three check a recursion on products and the exterior calculation. In the exterior estimate the gap parameter must be nonnegative. That hypothesis was missing in an initial formal statement and is explicit now. The manuscript uses a strictly positive gap. The last theorem checks the numerator of the complex reading with a signed imaginary shift. Replacing the shift by its opposite gives the other sign.

This is a partial formalization. It does not verify the geometric realization of the arcs, the coefficient bounds or positivity accounting, the Gaussian analysis, uniform sampling, or either main theorem.
