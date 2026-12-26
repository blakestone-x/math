# Lean verification of the local spectral rank argument

26 December 2026

[Block.lean](Block.lean) formalizes nine statements used in the multivariate rational prediction argument of spectrum.tex. The main statement is LocalRigidity.blockRigidity. It is a conditional theorem about a nonzero finite-dimensional complex block with specified comparison and separation estimates. The finite-dimensional argument includes the dimension bound, existence of an assigned true site, exact unit modulus in every coordinate, and vanishing of all mixed centered-shift products of length at least the block dimension. The full off-grid prediction theorem is not formalized.

## Mathematical interface

Let \(E\) stand for one joint generalized eigenspace and \(V\) for the ambient space. The code takes an isometric linear inclusion \(J:E\to V\) and an ambient linear map \(G:V\to V\) satisfying \(\|y\|\le g\|Gy\|\). No invariance of \(E\) under \(G\), orthogonality of different blocks, or bounds on spectral projection norms are assumed.

For the block indexed by \(w\), let \(S\) be its finite set of assigned true sites. Each \(t\in S\) has unit coordinates \(X_j(t)\) satisfying \(|w_j-X_j(t)|<\rho\). Each entry \((j,z)\) of the list far is one excluded site's chosen coordinate and coordinate value, with \(|w_j-z|\ge\rho\). The commuting centered shifts \(N_j\) satisfy \(N_j^R=0\) and \(\|N_j x\|\le B\|x\|\). Write
\[
 Q=\prod_{(j,z)\in{\rm far}} ((w_j-z)I+N_j),\qquad
 q=\left(\left((1+B)/\rho\right)^R\right)^{\#\mathrm{far}} .
\]
The comparison hypothesis is
\[
 \|GJQx-WLx\|\le\varepsilon\|x\|,\qquad
      L:E\to\mathbb C^S,\quad W:\mathbb C^S\to V .
\]
This is the factorization of the comparison matrix restricted to the block. One coordinate of \(L\) per assigned site suffices for the rank estimate. The theorem assumes \(qg\varepsilon<1\), \(0<\rho\le1\), a positive gap greater than \(3\rho\), and the alternative that a coordinate off the unit circle has \(\big||w_j|^2-1\big|\) at least that gap. It concludes
\[
     \dim E\le |S|,\qquad S\ne\varnothing,\qquad |w_j|=1\ \text{for all }j,
     \qquad N_{i_1}\cdots N_{i_l}=0\quad(l\ge\dim E).
\]

## Verified implications

* **inverseFactor** proves \(\|x\|\le ((1+B)/\rho)^R\|a x+Nx\|\) when \(N^R x=0\), \(|a|\ge\rho\) and \(\|Ny\|\le B\|y\|\). It applies induction to \(Nx\) using \(a Nx+N^2x=N(a x+Nx)\). **inverseProduct** multiplies such bounds along any ordered list. This estimate uses a slightly different numerical factor from the geometric sum in the manuscript. It still suffices there. With \(B\le2^{A^8+1}\), \(R,\#\mathrm{far}\le A\), \(\rho=2^{-J_0^2}\) and \(J_0=A^{24}\), one has \(\log_2 q\le A^2(J_0^2+A^8+2)<J_0^3\) for \(A\ge2\). The parameter substitution is by hand.
* **dimensionBound** proves injectivity of \(L\) from the comparison estimate and the two inverse inequalities. Any nonzero \(x\in\ker L\) would satisfy \(\|x\|\le qg\varepsilon\|x\|<\|x\|\). The dimension bound follows by linear algebra. This argument works even when the assigned type is empty.
* **rankDrop** proves that left multiplication by a commuting nilpotent strictly decreases the rank of a nonzero product. Equality of the two ranges would persist for every power of that nilpotent and hence force the original range to be zero. **mixedVanishing** iterates this strict decrease. It proves the bound for every ordered list, without assuming a simultaneous triangularization theorem.
* **arithmeticGap** takes a finite list of nonzero complex values indexed with multiplicity, at most \(d\) entries of norm at most \(B\ge1\). If multiplication of their product by a positive real \(D\) gives Gaussian integer real and imaginary coordinates, every entry has norm at least \(1/(DB^{d-1})\). The proof obtains the unit norm lower bound from a nonzero integer coordinate. For the characteristic-polynomial application \(D=D_1^{2d}\). This lemma supplies the quantitative product inequality separately. It does not derive the spectral list or its integrality from the input matrices.
* **circleOfGap** proves the exact unit-modulus conclusion from a nearby unit value and the squared-modulus alternative. **chartCount** separately proves disjointness of near-site assignments for separated centers and the resulting bound on the sum of their local multiplicities by the number of sites in an enlarged chart. Its input includes containment in that enlarged chart.
* **blockRigidity** assembles the factor and product inverse estimates, rank argument, existence of a site, circle test and mixed vanishing in one theorem, with the hypotheses stated above.

## Uncovered parts

The formalization assumes the block spaces and their restricted shifts. It does not construct the rational Hankel extension, prove the polynomial interpolation or matrix comparison from the measured data, derive the generalized eigenspace decomposition, analyze Kronecker spectra or prove their denominator bounds. The numerical substitution into the gap and smallness assumptions, the exact identification of a chart's index set with geometric positions, the finite binomial expansion for negative frequencies, and the passage from jets to the stability inequality remain outside the Lean statements. There is no formal proof of bit complexity, the additive-precision algorithm, or the final switch.

## Reproduction and axiom audit

Use Lean 4.37.1 and the Mathlib Git revision printed in [receipt.txt](receipt.txt). The six imports are listed at the start of the Lean source. On a checkout of that revision with its pinned toolchain, the following cache command acquires their compiled dependencies if needed.

~~~sh
lake exe cache get Mathlib.Analysis.Complex.Basic Mathlib.LinearAlgebra.FiniteDimensional.Lemmas Mathlib.LinearAlgebra.Dimension.Constructions Mathlib.Tactic.Linarith Mathlib.Tactic.Ring Mathlib.Tactic.Positivity
~~~

Run the following from this directory, giving the path to the built Mathlib checkout.

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script verifies the checkout revision, prints the toolchain and SHA-256 hash of the Lean file, and builds a fresh object with warnings promoted to errors. Each of the nine theorems has a separate axiom report. The script requires exactly propext, Classical.choice and Quot.sound in every report. These are propositional extensionality, classical choice and quotient soundness. It also checks for unfinished proofs and added axiom declarations.
