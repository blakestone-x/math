# Sharp leading recovery-cost constant in the binary K8 obstruction

December 18, 2026. Independently checked. This is about the raw recovery penalty in the specified K8 method, not about the validity of unrestricted K8.

Use the binary law and the 149 K8 rows of 3615 and the accompanying full-box obstruction (theorem.md). The distinguished binary pair (B,C)=(W_{12},Y_1) has joint table M with both diagonal probabilities r=1/4−ε and both off-diagonal probabilities s=1/4+ε, 0<ε≤1/8. All remaining input coordinates are independent fair bits and independent of this pair. The core anchor and singleton weights are one, core pair weights are 6/7, and the four satellite weights for each edge are one; the row weights total 145. An admissible certificate consists of any finite (possibly stochastic) latent vector T making B,C conditionally independent, and coordinate sets F_r assigned to rows with a cover of weight at least four at every latent coordinate. Set E=Σ_r w_r H(T_{F_r}|R_r), with base-two logarithms.

**Theorem.** Among all finite latents producing conditional independence of B,C, the minimum H(T) is h₂(δ_*), where δ_*=4ε/(1+4ε). Moreover the infimum E over the admissible certificates is
```
4h₂(δ_*)+O(ε)=16εlog₂(1/ε)+O(ε)
```
as ε→0. The constants in these bounds are uniform in the cardinalities, subcoordinate assignments and stochastic conditional law of T.

**Exactly optimal latent entropy.** Conditional independence means every positive latent state's contribution to M is a rank-one nonnegative 2×2 matrix with total mass P(T=t). Write its diagonals a,d and off-diagonals b,c. Entrywise domination by M gives a,d≤r and b,c≤s, whereas ad=bc. Since (s−b)(s−c)≥0, b+c≤s+bc/s≤s+r²/s. The state's maximum possible mass is therefore 2r+s+r²/s. Equality is attained by the product matrix (row-major entries r,s,r²/s,r). Its nonnegative remainder from M consists of only one off-diagonal atom of mass δ_*=s−r²/s=4ε/(1+4ε). Both states independently support B,C in their fibers, the second deterministically. Extend them to all inputs by independent fair bits. Every admissible T has maximum state mass ≤1−δ_*. If that mass is ≥1/2, coarse-grain to that state's indicator and use monotonicity of h₂ on [0,1/2] to obtain H(T)≥h₂(δ_*). If the mass is smaller than 1/2, H(T)≥−log₂ max_t P(T=t)>1≥h₂(δ_*). The attaining two-state mixture has exactly that entropy.

**Sharp upper bound for E.** Use this mixture with a scalar latent and assign it to four distinct unit-weight rows; all other assignments are empty. This meets the cover with equality and gives E≤4h₂(δ_*).

**Matching lower bound to O(ε).** Use the preceding full-box theorem, which in this particular binary family gives E≥cH(T) with an ε-uniform constant c>0 for every admissible certificate. It suffices to consider certificates satisfying E≤4h₂(δ_*): the others already satisfy the desired lower bound. For such certificates H(T)≤4h₂(δ_*)/c=O(ε log₂(1/ε)). Put δ=1−max_t P(T=t). For all sufficiently small ε this forces δ≤1/2 by the minimum-entropy bound above, and then H(T)≥h₂(δ). Hence δ=O(ε), uniformly across these certificates: for any fixed sufficiently large D, h₂(Dε)/(ε log₂(1/ε))→D and monotonicity rules out δ>Dε. For every assigned projection A=T_{F_r}, its maximum mass is at least the maximum mass of T, so its dominant-state tail δ_A≤δ.

Each nonzero marginal atom of any row R has probability at least 1/128 under the binary family, since it depends on no more than three input bits and the full input law is bounded below by half the fair-product law. For any finite A, set q_0=P(R|A=a_0) where a_0 is a most likely latent value, and set p=P(R). Pointwise p≥(1−δ_A)q_0, so D(q_0||p)≤−log₂(1−δ_A). Every other posterior on the row's support has KL to p at most 7. The exact average posterior form of mutual information yields
```
 I(A;R) ≤ −(1−δ_A)log₂(1−δ_A)+7δ_A
       ≤ (log₂ e+7)δ_A.
```
This also holds at δ_A=0. The weighted Shearer (fractional-cover) inequality gives Σ w_r H(T_{F_r})≥4H(T): fix an ordering of the latent coordinates, apply chain rule inside each F_r, and lower-bound each conditional coordinate entropy by conditioning on all preceding coordinates. Therefore
```
E = Σ_r w_r [H(T_{F_r})−I(T_{F_r};R_r)]
  ≥ 4H(T)−145(log₂ e+7)δ
  ≥ 4h₂(δ_*)−O(ε).
```
There is no assertion that the upper bound is the exact infimum at each ε, nor an optimizer claim for E. Finally δ_*=4ε+O(ε²) and h₂(x)=x log₂(1/x)+O(x) give the stated leading coefficient.

The exact minimum H(T) is the one-shot common entropy G(B;C). Kumar, Li and El Gamal, [Exact Common Information](https://arxiv.org/abs/1402.0062), Proposition 8, gives its general binary formula; here p=1/2, α=2r and β=2s give the Bernoulli mass (1−r/s)/2=δ_*. The rank-one calculation above is a self-contained rederivation for this table. The proof concerns Shannon entropy of a latent with exact conditional independence, rather than the classic Wyner mutual-information objective. The K8-specific conclusion is the optimal leading raw-recovery cost under arbitrary weighted covers and stochastic multicomponent latent representations.
