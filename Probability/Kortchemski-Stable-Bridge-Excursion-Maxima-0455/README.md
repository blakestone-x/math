# Exact moments and sharp tails for the suprema of the normalized stable bridge and excursion

**Scope:** the remaining five explicit distribution and moment quantities in Igor Kortchemski's paper [Sub-exponential tail bounds for conditioned stable Bienaymé–Galton–Watson trees](https://doi.org/10.1007/s00440-016-0704-6), published §5 p36 (and the excursion-maximum upper expansion requested on p12). This companion to the largest-jump manuscript covers, for each fixed 1 < α < 2:

- All fixed real moments of order p > 1 for the one-sided normalized bridge maximum S and normalized positive excursion maximum R, via convergent scalar real quadratures using the Mittag–Leffler function. Exact means are a bonus.
- The small-value tail of S, asymptotically ε^α / Γ(α).
- The small-value tail of R, asymptotically (αρ/p_1(0)) ε^(−α−1) exp(−ρε^(−α)), where −ρ is the first negative real zero of E_(α,α).
- The sharp large-value tail of R, asymptotically α² times the largest-jump upper tail, and a full generalized Poincaré expansion with exponents j+αm (not solely integers).

**Prior art and scope:** Kortchemski's Theorem 12 / Corollary 13 already give the CDF and upper-tail equivalent of the *one-sided bridge maximum*, not the excursion maximum. Dort–Goldschmidt–Miermont (2024), Corollary 1.6, give the logarithmic excursion-maximum equivalent and high-order moment asymptotics. Chi (2020) gives the killed interval kernel via scale functions and Mittag–Leffler residues, and Bertoin, Lambert and Kolb–Savov establish the principal root and spectral decay. These are credited as inputs. This companion gives sharp *normalized bridge/excursion maximum* formulas from those mechanisms; no new killed-kernel or spectral-gap claim is made. The broad discussion of possible dualities with the height process in §5 is not claimed solved.

- [Proof manuscript PDF](Stable-Bridge-Excursion-Maxima.pdf)
- [LaTeX source](Stable-Bridge-Excursion-Maxima.tex)
- [Independent claim-first cold audit](AUDIT.md)
- [Prior-art gate](PRIOR-ART.md)
- [Checksums](SHA256SUMS)

**Status:** independent claim-first and full-proof internal mathematical review passed. Targeted primary literature and public proof-repository searches found no matching terminal normalized formulas; priority remains provisional. Not externally peer-reviewed or Lean-certified.
