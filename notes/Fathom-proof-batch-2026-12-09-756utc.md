# The translated Dakota word on {1,2,3} has no shifted Hankel zero through order 8192

Use Lunnon's Dakota word in the coding from the existing [integer-lifts manuscript](../Shallit-Hankel/integer-lifts.tex): start at \(1\), iterate \(1\mapsto13,\ 2\mapsto23,\ 3\mapsto14,\ 4\mapsto24\), and code the states by \((0,1),(1,-1),(0,-1),(1,0)\), respectively. Add 2 to each letter. The resulting fixed positive alphabet is \(\{1,2,3\}\), with no parameters fitted to the cutoff.

**Verified finite statement.** Every shifted Hankel determinant of this word is nonzero for order \(1\le n\le8192\), at **every** starting position of the infinite word. This is a finite-order result, not an all-order proof or a claim about the distinct ternary morphism in [Section 4 of Cora and Jeffrey Shallit's paper](https://arxiv.org/html/2612.10148v1#S4).

## Complete factor coverage

The exact adjacent pairs of states are \(13,14,23,24,31,32,41,42\). Start with \(13\) and repeatedly take all adjacent pairs in the images of the current pairs under the displayed substitution; the eight listed pairs form the closure. Inductively this covers every adjacent pair in every finite iterate from 1, and every generated pair is actually witnessed in some iterate. Every factor of length at most \(2\cdot8192-1\) is contained in two neighboring blocks obtained by 13 substitution steps and the two-letter coding, each block of length \(16384\). Thus it suffices to check the eight concatenated pair blocks. Overlaps between these blocks are counted again in the replay; the total does not assert that all tested matrices are distinct.

## Exact modular certificate

For a finite pair block let \(h_{n,s}\) denote its shifted determinant and put \(h_{0,s}=1\). Desnanot–Jacobi gives
\[
 h_{n,s}h_{n-2,s+2}=h_{n-1,s}h_{n-1,s+2}-h_{n-1,s+1}^{\,2}.
\]
For each pair block the verifier selects a prime and demands that **every** determinant residue through order 8192 be nonzero at that prime. It aborts the trial at the first zero residue, rather than dividing through it or interpreting it as a zero integer determinant. On a successful trial, induction guarantees every denominator is invertible and identifies the computed residue with the integer determinant. Simultaneous inversion by prefix products is only an efficiency improvement: divide the product of all denominators by one suffix at a time to obtain each reciprocal.

The [standalone JavaScript verifier](../verify/dakota-fixed-three-756.js) verifies primality by trial division and uses integers below \(2^{53}\) for all modular products. The [separate C++ replay](../verify/dakota-fixed-three-756.cpp) uses exact 64-bit integers and Fermat inversion. The [replay output](../verify/dakota-fixed-three-756.out) covers 201,334,784 matrices per pair, or 1,610,678,272 positions-and-orders including overlaps. Orders greater than 8192 are not certified here.
