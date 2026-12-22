# Fractional-power asymptotic for the ordinary DP-color function
 
**Theorem (independently internally audited).** There exists a finite connected simple graph G with clique fundamental group C6 such that, along the progression q divisible by 6, its normalized ordinary DP-color function has an expansion
 q^(−n) P_DP(G,q) = Σ_{j=0}^{49} A_j q^(−j) − K q^(−148/3) + o(q^(−148/3)),
where every A_j is rational, A_0=1, K=18·24^(−4/3)>0, and 148/3=49+1/3 is not an integer. In particular it is not even asymptotic to any polynomial (with arbitrary real coefficients) up to errors smaller than order q^(n−148/3), despite all its first 50 integer-power coefficients being rational. This is stronger in a different direction than the irrational coefficient / algebraic-field examples. Exact rounding details not needed for this fractional exponent.
 
## 1. Construct the degenerate quartic minimum
 
Use the audited [the quartic optimizer](../algebraic-degree-optimizers-4470/pure-cubic.md) signed-hub formulas, L13 balanced modules, d0=12, Γ=C6 marks a=g³,b=g²,c=ab. Separate even4 c-test and balanced odd7 a,b score stage force zero fixed labels for c and exhaustive disjoint a,b fixed profiles in every large minimizing flat action along q divisible6. Denote r=Fix(a)/q; on this face Fix(b)/q=1−r, centered opposite marks ±X, X=1_a−r. Grid feasible within O(1/q) at every r∈[0,1] by mixing pure orbits sizes3 and2 in blocks of6.
 
For the optimizer, choose precisely the paired (+++−),(---+) four-arm hubs of [the quartic optimizer](../algebraic-degree-optimizers-4470/pure-cubic.md), arms of path shift zero. Their combined normalized action-dependent log first occurs rank48 and has coefficient −2μ4=6r⁴−12r³+8r²−2r. Add one ordinary opposite-mark pair of balanced modules with neutral path length24 (same helper as [the quartic optimizer](../algebraic-degree-optimizers-4470/pure-cubic.md)), first log variable rank48, coefficient −μ2=r²−r. Combined coefficient is
 6r⁴−12r³+9r²−3r = 6(r−1/2)^4−3/8.
The whole paired-hub factor is exactly 1−2λ⁴ μ4−4λ⁶ μ3²+λ⁸ μ4²; it is invariant under r↔1−r, since μ_j(1−r)=(-1)^j μ_j(r). The opposite pair factor depends only on μ2 and is also exactly symmetric. Thus all later coefficients of their normalized log are symmetric polynomials in r.
 
Now attach a separate unary **even 50-cycle** marked a. Its single-cycle count is (q−1)^50+F(a)−1, so after q-only factor normalization its log first variable is rank49 coefficient +r. (Could alternatively choose odd/even/sign to get any nonzero derivative.) This preserves all earlier coefficients. Separate gadgets by neutral bridges length >50, add long generator cycles and use the existing audited collar locality through rank50 to realize clique π1=C6 without changing action-dependent normalized log through cutoff. Flat minimizers guaranteed by finite-group linear repair. Stage integer-gap dominance applies because individual optimizer nonnull cycles have rank≥12. Any q-only factors, including bridges and decorations and face-stage counts, have rational analytic expansions near t=1/q=0; these factors do not affect derivative in r at rank49.
 
Hence the normalized log count for all face actions has uniform expansion
 ℓ(t,r)=A(t)+t^48[6(r−1/2)^4+t B(r)+O(t²)],
where A(t) is a convergent rational-coefficient analytic term collecting constants (including −3/8 at rank48), B(r) is rational polynomial and B'(1/2)=1. The last equality follows from exact symmetry of the first two optimizer factors and rank49 unary +r; any rational constant moved between A and B harmless. All earlier coefficients independent of r and rational. Uniform error follows from fixed finite IE polynomials / exact conditional formulas on compact r∈[0,1], with q-normalization leading1.
 
## 2. Exact scaled minimization
 
Let s=r−1/2, b=B'(1/2)=1. Subtract A(t)+t^49 B(1/2) and divide by t^48. The remaining objective is
 F_t(s)=6s⁴+t b s+O(t s²+t²)
uniformly on interval [−1/2,1/2] (Taylor polynomial B and uniform remainder).
A feasible grid point with s=O(t) gives F_t=O(t²). Thus any minimizing s satisfies
 6s⁴≤C t|s|+C t²
for a fixed C (absorbing t s² into t|s| since |s|≤1/2). This implies s=O(t^(1/3)): if |s|≤t^(1/3) clear; otherwise t²≤t|s| for small t and divide by |s|. Write x=s/t^(1/3) bounded. Then uniformly on bounded x,
 t^(−4/3) F_t(t^(1/3)x)=6x⁴+x+O(t^(1/3)).
Feasible grid mesh O(t) in s becomes O(t^(2/3)) in x, so every fixed x is approximated and the eventual minimum converges to min_{x∈R}(6x⁴+x). This has unique minimizer x_*=-24^(−1/3), value −18·24^(−4/3). Consequently minimizing log count equals
 A(t)+ t^49 B(1/2)−18·24^(−4/3) t^(48+4/3)+o(t^(48+4/3)).
The integer-power coefficients through49 are rational because A rational Taylor and B(1/2) rational. Exponentiating preserves the first fractional coefficient: normalized count's leading term1, analytic factors contribute only integer powers (next integer50 is higher than 148/3), and squared fractional errors higher order. This proves stated expansion.
 
## 3. Scope and audit
The graph is effective and finite, same C6 face topology as audited quartic/quintic examples. This proves a genuine noninteger power, not merely alternating residue coefficients or irrational coefficients. All asymptotics stated on q≡0 mod6, sufficient to refute polynomial-type asymptotic to this order. No external publication or priority claim. Fresh independent cold audit passed exact symmetry, even-cycle sign, and uniform minimizer scaling/grid. External review outstanding.