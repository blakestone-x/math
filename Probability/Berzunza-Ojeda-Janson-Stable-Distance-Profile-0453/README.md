# Uniform distance-profile convergence for stable conditioned trees

**Scope:** the main rooted functional-limit extension in Berzunza Ojeda and Janson's Problem 16.4 ([published article](https://doi.org/10.1017/S0963548321000304)). This is not a claim to resolve every extension requested in that broad problem.

For a critical nondegenerate Galton–Watson offspring law in the domain of attraction of a spectrally positive stable law of index 1 < α ≤ 2, take the usual random-walk normalization a_n and h_n = a_n/n. Along every admissible tree size n, including periodic laws, the linearly interpolated ordered-pair distance count Λ_n gives the normalized profile f_n(x) = Λ_n(x/h_n)/(n a_n). Jointly with the normalized lexicographic height process, f_n converges in the uniform topology on C_0([0,∞)) to a continuous compactly supported random density of pairwise mass distances conditional on the limiting tree in the corresponding normalized Lévy tree. This includes normal attraction with possibly infinite offspring variance. The density vanishes at zero.

The argument combines classical excursion convergence and the pointed-tree transformation with localized short-window oscillation control in the breadth-first queue and uniform thinness of distance shells around all centers. Unlike an individual height profile, the pair-distance profile averages away the stable jumps.

- [Proof manuscript](Stable-Tree-Uniform-Distance-Profile-Convergence.pdf)
- [LaTeX source](Stable-Tree-Uniform-Distance-Profile-Convergence.tex)
- [Independent internal mathematical audit](AUDIT.md)
- [Independent targeted prior-art check](prior-art.md)

**Status:** independent internal claim-first and full-proof adversarial review passed. Targeted primary-literature and public proof-repository search found no matching stable functional-limit theorem, but priority remains provisional. Not externally peer-reviewed or Lean-certified. Classical height convergence, local times, re-rooting and width estimates are credited in the manuscript. Other aspects of Problem 16.4, including full stable analogues of all moments, regularity, and unrooted models, are not claimed.
