# Actual finite hierarchical radii, shell cardinalities, and Green-power convolution

Formal companion to the upper-critical infinite-variance BGT hierarchical occupation theorem, exact source Bojdecki-Gorostiza-Talarczyk-Dawson-Gorostiza-Wakolbinger-Milos-Hierarchical-InfiniteVariance-UpperCritical-Large-AllRatioLaws-Exact-GreenPower-Summability-Stable-Levy-Field-FreshEquilibrium-Companion-20261228.md, §6. This checks the finite mathematical three-region convolution inequality on the actual hierarchy and exact combinatorial shell weights. It does not check the infinite-rate asymptotic, nonlinear Laplace equation, or stable process limit.

## Actual geometry and cardinalities

Configurations are actual functions Fin d→A where A is an arbitrary finite additive commutative group; the source's cyclic hierarchy is the specialization A=ZMod M. Radius is max(index+1) over nonzero coordinates, zero at the origin. Theorems characterize radius≤k by all coordinates ≥k being zero, and prove radius(x−y)≤max(radius x,radius y), with equality at the larger radius whenever distinct. No abstract ultrametric hypothesis stands in for the actual geometry.

An explicit prefix-extension/restriction bijection gives the ball cardinality q^k for k≤d, where q=card A, and consecutive ball difference gives shell cardinality q^k−q^(k−1) for 1≤k≤d. The explicit ZMod M theorems prove the source exact M^k and M^k−M^(k−1). Actual radial sums over a ball are f(0)+Σ_{j<k}(q^(j+1)−q^j)f(j+1) and above a radius k are Σ_{k≤j<d}(q^(j+1)−q^j)f(j+1).

## Actual radial convolution bound

For arbitrary nonnegative radial f,g, define convolution(x)=Σ_y f(radius(x−y))g(radius(y)). Theorem `radial_convolution_split` gives the exact split into the three regions radius(y)<k, =k and >k with k=radius(x), using the proven radius identities. The true equal-shell sum is bounded by the ball sum under the injective map y↦x−y; the image lies in the ball by the actual ultrametric inequality. Combining gives

convolution(x) ≤ f(k)Σ_{|y|<k}g(|y|) + g(k)Σ_{|z|≤k}f(|z|) + Σ_{|y|>k}f(|y|)g(|y|).

The theorem `radial_power_green_bound` specializes f=g and the other factor to g^p with actual real power and nonnegative g. The theorem `shell_green_power_bound` goes further and expands all three sums in actual shell weights for k>0. This is the finite exact underlying inequality in the critical Green convolution proof. Passing to infinite hierarchy and estimating weighted radial sums by asymptotic λ_j and critical R_k are audited prose, as are probabilistic branching, full temporal stable law and any topology of convergence. No novelty claim for classical ultrametric geometry or elementary shell counting.

## Replay

Rename frozen files HierarchicalShell.lean, Check.lean, build.sh in same directory. Run LEAN_BIN=/path/to/lean HIERARCHICALSHELL_DEPS=/path/to/.lake/packages bash build.sh. Wrapper verifies exact Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight other pinned dependencies; prebuilt imports required. Fresh source-object and separate importer author replay EXIT0, 29 distinct declarations /58 total axiom reports (28 full standard propext, Classical.choice and Quot.sound; 1 Quot.sound only), zero warnings, errors, admissions or custom axioms. This is local pinned replay, not public CI or independent expert review; Independent replay completed (see below).

SHA-256 module f3b1b3d3456e732b0dc48531946435c8861d4a7211f3d6250ecc49e3347ef589 (11,412 bytes), importer 1b89bdc19505ac7a42bc99d06d8137d2762fc0add6c6b0fcc83c793b7ec9f580 (2,681 bytes), script 88d3ee53eb759b7d17fe4f561d907f602444cd64c9eaad6580bd26c499fa0015 (1,653 bytes). Combined author log SHA-256 22870a0836cf8381e515a3ef128c3730f867dbc24ad9ed938904edc1b2042efe.


## Independent fresh-object replay, 28 December 2026

Exact SHA-256 verified for both input files and build script. Pinned Lean 4.30.0-rc1 compiler and Mathlib artifacts; separate proof object and importer both exited 0. 29 proof declarations, each checked twice. 28 reports per compilation use exactly propext, Classical.choice and Quot.sound; one uses Quot.sound only. Module SHA f3b1b3d3456e732b0dc48531946435c8861d4a7211f3d6250ecc49e3347ef589, importer log 8f4652403bf1e1db9b68df02a2f9a065a5d1640d0cda4938717d133e8eec8150; module log ade62f2b193151a103ceba9070ef0d318cd32c87b05778e51b589c58fd9917b7. No warnings, errors, admits, sorry or custom axioms. [Module checks](module.log) and [importer checks](importer.log). This is a pinned local replay, not public CI or external peer review. The full stochastic/mesh-uniform theorem remains prose.
