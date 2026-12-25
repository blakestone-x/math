# Actual Lean verification: full real-root density and star treewidth certificates

Exact source `/agent_notes/Cox-Duffy-Actual-Real-Root-Density-Treewidth-Full-Combined-Lean419-20261225.lean` 13377 bytes SHA256 458850ff7b2db082899638edbe17b6f3df5ea3ffae538e0bbf358a41a02fe45d.
Imports CoxDuffyComplexDensity.lean exact 15171B SHA847b94f029e0eb737e6d7f3997637a015c50d0e5d1b332c0b0a64375b9454dc3, which imports CoxDuffyOrientedColoring.lean exact21077B SHA ceade0b59bb2c054c22265f2467d60e0bcb864de1c33134006f900d5acf4f3d3. Use exact files and prior receipts, not unstated dependencies.
Mathematical manuscript /agent_notes/Cox-Duffy-Oriented-Chromatic-Polynomial-Complex-and-Real-Root-Density-Full-Section3-Resolution-Review-20261225.tex.

## Full combined checked scope
- `all_density_and_width` proves both Dense complex rootSet and Dense realRootSet, and explicit star-shaped bag certificates for every gadget and its single universal-source graph, with maximum bags of sizes 3 and 4 (thus widths ≤2 and ≤3). StarDecomposition is defined precisely by covering all vertices, every underlying edge, and connected-star bags condition: if a vertex lies in two distinct bags then lies in the central bag. On the star tree this condition exactly gives connected bag occurrence. Each bag from source construction is checked, and source addition inserts the new vertex into every bag and proves all four properties. This is an explicit tree-decomposition certificate, not a Mathlib general treewidth invariant; no higher-width claim. All graphs have explicit increasing rank, which implies acyclicity and prohibits loops/antiparallel arcs.
- `actual_real_density` proves actual dense real roots of the family sourcePolynomial m 0 j for arbitrary natural m,j, exact finite-color counting semantics for the recursive Option vertex type and iterated universal-source arcs for every integer k+j with k≥4, and increasing rank for each graph. `iter_poly_count` is even proved for arbitrary m,n,j; the falling product is exactly the factor from j source additions, by reverse-index finite product bijection. Thus the real roots are zeros of genuine oriented chromatic polynomials; not merely limits of complex roots.
- Alternative real proof eliminates derivative/MVT: for L(x)=log(1+1/x), H(x)=log(x+2)/L(x), use elementary exact log bounds L(x)≤1/x and L(x)−L(y)≥(y−x)/(y(x+1)). Prove full finite difference H(y)−H(x)≥(y−x)/2·log(x+2) for y≥x≥1. For any real target ξ and any ε>0 choose natural shift j making x=1+j−ξ sufficiently large; on [x,x+ε/2] H grows by >1. Integer ceil and IVT give a genuine real y with H(y)=m, exact exponentiation yields gadget root 1−y, the shifted polynomial has root 1+j−y at distance <ε. Every step, including continuity, log identities, bounds, root equality and density quantification, is checked.
- The previous complex module proves full complex density via strict inverse function theorem, and the earlier base module proves full explicit sixteen-vertex root in requested interval. Taken together three Lean modules check all named Section 3 conclusions and their graph/width witnesses. Generic uniqueness of polynomial matching infinitely many natural color counts is classical, not separately formalized. Mathematical priority and human review remain separate; no external validation is claimed.

## Reproduce
Official Lean4.19.0 release commit 6caaee842e94, Mathlib pinned c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual local OLEAN build and separate import exit0, no warnings, 10 #check and 5 #print axioms all standard [propext, Classical.choice, Quot.sound]. No placeholders or extra axioms. Local Grind warning disabled only for explicit star finite case proof, whose output is kernel checked. Not public CI.
Build the two dependencies first using their receipts. Save this exact source as CoxDuffyRealDensity.lean, compile using `lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean -o CoxDuffyRealDensity.olean CoxDuffyRealDensity.lean'`; independent import with project directory in LEAN_PATH:
```lean
import CoxDuffyRealDensity
#check CoxDuffyRealDensity.all_density_and_width
#check CoxDuffyRealDensity.actual_real_density
#check CoxDuffyRealDensity.real_density
#check CoxDuffyRealDensity.HH_growth
#check CoxDuffyRealDensity.HH_to_root
#check CoxDuffyRealDensity.iter_poly_count
#check CoxDuffyRealDensity.iter_gadget_acyclic
#check CoxDuffyRealDensity.treewidth_certificates
#check CoxDuffyRealDensity.star_gadget
#check CoxDuffyRealDensity.source_star
#print axioms CoxDuffyRealDensity.all_density_and_width
#print axioms CoxDuffyRealDensity.actual_real_density
#print axioms CoxDuffyRealDensity.HH_growth
#print axioms CoxDuffyRealDensity.iter_poly_count
#print axioms CoxDuffyRealDensity.treewidth_certificates
```
