# Verification

Two independent mathematical reconstructions passed the pointwise product formula, exact Möbius inversion, all-prime primary factorization, intrinsic image rank, and trivial-group boundary cases. The author and independent exact checkers are separate implementations.

Author actual exact execution: 23 primary group types, 55,675 actual automorphisms, 468 distinct actual subgroup support checks, 468 pointwise counts and 468 exact Möbius counts, all passed using BigInt.

Independent actual exact execution: 23 types, 229,500 endomorphisms, 55,675 automorphisms, 468 actual subgroup support comparisons, 468 pointwise counts and 468 exact Möbius counts, all passed. The independent checker uses explicit quotient cosets and cardinality ratios to compute the intrinsic ranks; it enumerates actual supergroups with elementary quotient for inversion. It found 370 realized actual subgroups. Two older rank-two cardinality distributions also matched: C4×C8 at orders 1,2,4,8,16,32 gives counts 0,32,40,46,9,1; C3×C9 at orders 1,3,9,27 gives 27,57,23,1. Run the dependency-free JavaScript with Node.

Prior scope: source Obreja–Tărnăuceanu arXiv:2611.07224v1 treats existence of exact fixed subgroups, rather than explicitly asking for counts. Earlier Hayat–López-Aguayo–Abbas (2018, DOI 10.3390/sym10070238), Ali–Hayat–Li (2019, DOI 10.12988/ija.2019.9618), and Hayat–Ali (2016) rank-two case calculations are credited. Checco et al. (2010) abstract accessible, full text not accessible; no negative inference. Senden arXiv:2205.15740 determines cardinality support, not claimed here as new. Standard automorphism matrices and classical Hall subgroup Möbius inversion are prior. Targeted prior searches located no exact arbitrary-rank, actual-subgroup formula, not an absolute priority guarantee.

The source-level contribution is a companion formula, not a separately solved source question. No external review, formal proof-assistant verification, nonabelian result, or efficient whole-lattice enumeration is asserted.

