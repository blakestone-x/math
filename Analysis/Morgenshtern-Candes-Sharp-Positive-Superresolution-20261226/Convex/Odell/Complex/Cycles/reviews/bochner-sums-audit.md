# Review of absolute sums inside a Bochner space

I checked bochner-sums.tex, SHA-256 e9e467683e2855713a8b4a7ab33525e0aaa74e84288b6a84d1bc23e877ccaafc, against cycles-sums.tex, bochner.tex, bochner-adaptive.tex and bochner-absolute.tex. No gap found. Three pdfLaTeX passes on a scratch copy of the integrated main document gave a 42-page PDF without warnings or errors.

## Adversarial checks

* Lines 4–34. Fixing a unit vector in each nonzero summand embeds E isometrically, and the normalized coordinates embed each summand. The maps on Bochner spaces follow by composition. For sufficiency, the earlier absolute-sum theorem gives representability and dual separability for E(Y_j) by the constants in the assumed Bochner models. The coefficient space ℓ₂ and all the L₂(Y_j) are representable, hence so is their Hilbert sum. The dual identifications hold by separability. At a vanished coordinate the arbitrary choices of unit direction may be fixed once for each j. Measurability follows from coordinate continuity and normalization off zero.
* Lines 36–75. The deficit is exactly (1−B(v))+∑w_j(1−Re z_j). The cutoff construction in the absolute-basis theorem supplies a uniform lower bound on every selected head weight wherever χ is positive and h is below the patch threshold. Thus the displayed weighted real deficit bound holds there. Above the threshold the left side is at most two and the patch constant may increase. A zero cutoff is harmless. In the scalar case the singleton head works with constant cutoff one. For the imaginary comparison the omitted sum costs at most δ√(2h), and changing weights on the head costs at most 3δ√(2h). Both coefficients are absolute. Inactive directions at zeros cannot enter an active head for small h because of the lower bounds.
* Lines 77–94. The norm map b↦B into the positive coefficient sphere is contractive, by coordinate norm inequalities and unconditionality. First assign the earliest patch measurably, discard high labels to the dummy on a set of small r²-mass, then approximate the finite partition by dyadic sets to an accuracy paying for the largest of the remaining K². This is countable selection of patterns and does not assume a uniform bound over all patch constants. The r²-mass of matched labels is at least 1−δ². Since λ is a pointwise probability, the transferred row has norm exactly one. Its definition is independent of every test vector.
* Lines 96–115. Positivity is essential for the cutoff comparison. Even with completely different global endpoint phases, testing at v gives 2−‖B+D‖≤(1−B(v))+(1−D(v))≤h+h′. The contribution of χ(B)−χ(D) is controlled with the lesser of the two amplitudes. The bound 6g follows from r²≤2ra+(r−a)², h≤2 and ‖r−a‖₂²≤2g. Hence the unnormalized transfer differs by at most C_PΔ. Normalization is Lipschitz on the indicated annulus.
* Lines 116–144. The transferred bridge has norm one in Z because λ is a pointwise probability and the chosen u_j have norm one, including at zeros. It is the same bridge for the two incidences, which matters for the cycle argument. For the second endpoint the symbols U and V are generally different. Changing U² to UV in the real deficit costs at most ‖U−V‖₂(2∫U²D₀)^{1/2}=O_P(Δ²). The imaginary part has the same estimate by Jensen and the disk inequality. The constant term changes quadratically since both scalar amplitudes have norm one.
* Lines 146–157. The r²-weighted original imaginary integral is O(g), by subtracting the ra-weighted integral and applying Cauchy–Schwarz. On unmatched labels, |χ²∑λ_j Im z_j|≤√2 K√h, so (bochrare) and ∫r²h≤6g give O(δ√g) with an absolute coefficient. On matched but large-deficit points the bound by weighted measure costs only O_P(g). The matched small-deficit part uses the absolute coefficient noted above. Crucially, normalization divides by a number at least 1−δ², so no dependence on the pattern is introduced into the coefficient of δΔ.
* Lines 159–174. The target square-root costs per edge are at most 2√C_P Δ, so the accuracy of the Z cover can be chosen separately for each countable pattern. The target cover is pulled back once on the rows, then the window is reduced on each resulting patch. Because the target gaps are strictly inside the corresponding windows, radial limits justify the unit bridges in every finite cycle. Source and target arguments are both short by the diameter bounds, so the individual phase perturbations give a real angular estimate without any multiple of 2π. Summation proves the test with a uniform O(δ) accuracy. All choices of windows and diameters are allowed by the criterion.

## Independent derivation by separate coordinates

Before seeing the Hilbert-sum proof, I derived the following coordinatewise variant. It also explains why an exceptional set must be weighted by its own patch constant. Use the same cutoff, head probabilities, pattern and notation for a row H. For each coordinate in the finite union of the pattern heads put
\[
 L_j=r\chi(B)\sqrt{\lambda_j},\quad
 \alpha_j=\int L_j^2,\qquad
 A_j=L_j/\sqrt{\alpha_j}\quad (\alpha_j>0).
\]
Group by the support of the α_j and refine into countably many pieces so there are fixed positive weights q_j summing to one on that support with |q_j−α_j|≤3δ α_j. This is possible because ∑α_j lies between 1−δ² and one. The new component row is A_j ξ_j in the dual of L₂(Y_j). Further refine to have positive lower bounds for nonzero α_j.

For a bridge x, denote the rotated own-amplitude reading by Z_j=∫A_j² z_j. The real comparison gives
\[
 \sum_j\alpha_j(1-\Re Z_j)\le C_P g.
\]
The same matched and unmatched estimates as above give
\[
 \left|\sum_j\alpha_j\Im Z_j\right|\le C\delta\sqrt g+C_Pg,\qquad
       \sum_j\alpha_j|\Im Z_j|\le C\sqrt g+C_Pg.
\]
For the second inequality use the absolute local sum bounded by C√h on the matched small-deficit part, with the other two parts controlled as before. The bound with absolute values lets one replace α_j by q_j without multiplying the term of order √g by a pattern-dependent constant. Since nonzero α_j are bounded below on the given piece, each real deficit is O_piece(g). Taylor expansion of the argument now gives
\[
           \left|\sum_j q_j\operatorname{Arg} Z_j\right|
                    \le C\delta\sqrt g+C_{\rm piece}g .
\]

For the edge H,H′ use the common bridge A_j^H u_j in L₂(Y_j). The amplitude comparison yields ‖A_j^H−A_j^{H′}‖₂≤C_piece Δ. Replacing the second endpoint's own-amplitude squared by the product changes its complex reading by O_piece(Δ²). Indeed the constant contribution is −‖A_j^H−A_j^{H′}‖₂²/2 and the centered contribution follows by Cauchy–Schwarz from ∫(A_j^{H′})²|z′_j−1|²≤2(1−Re Z′_j). Use the component cycle covers at sufficiently small piece-dependent accuracy, refining by their finite product, and combine the component angle inequalities with the fixed q_j. The aggregate source error is CδΔ+C_pieceΔ² per edge. Shrinking the window gives the claimed estimate.

The draft proof eliminates the support refinement, strictly positive component lower bounds and q_j approximation by using one unit row in the Hilbert sum. The two calculations agree.
