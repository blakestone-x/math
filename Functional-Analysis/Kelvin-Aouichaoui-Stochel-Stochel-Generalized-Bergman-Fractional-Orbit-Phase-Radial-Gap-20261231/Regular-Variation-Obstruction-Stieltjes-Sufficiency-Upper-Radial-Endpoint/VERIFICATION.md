# Verification and scope

Two independent nonauthor analytic reviews passed the three theorem scopes and their common interpolation lemma. Both reviews reconstructed the argument, checked the primary source and the prior scalar order-two theorem, and found no mathematical blocker. The paper requires no numerical tests or computer-assisted inequalities.

## Checked steps

- **Constant addition and interpolation:** source Proposition 2.5 and Lemmas 2.1/2.3 apply to a normalized subnormal contraction; bounded even moments force a Hamburger representing measure to lie in ([-1,1]). Pushing forward by the square map produces a positive measure on ([0,1]). Its positive-integer moments suffice for Blaschke uniqueness in a far half-plane, without assuming the initial Hamburger measure is supported on nonnegative numbers. A holomorphic differential identity then rules out simple zeros at nonintegral exponents without continuing a fractional-power branch through a zero.
- **Regular variation:** a real-axis ratio limit gives local boundedness in the complex right half-plane. Montel's theorem and uniqueness on the positive real axis yield compact-uniform convergence to the principal negative power. Rouché's theorem preserves a simple zero for index greater than two.
- **Upper endpoint:** positive support with upper endpoint strictly below one has a logarithmic measure with positive lower endpoint. Its exponential tilts concentrate there, including uniform control against any fixed exponential tail weight; an atom at this endpoint is not required. The resulting compact-uniform exponential limit produces a simple zero in the right half-plane.
- **Sufficient density class:** Bernstein and Tonelli give order-two Stieltjes transforms. The classical logarithmically completely monotone theorem yields all positive powers as completely monotone. The original radial-zero atom is restored separately at moment zero. In the weighted-shift case each tilted basis measure is a probability and the arbitrary vector mixture is handled by positive sums of Stieltjes representing measures, not an unjustified pointwise infinite density limit.

## Source and prior boundaries

- [Aouichaoui–Stochel–Stochel, arXiv:2612.00488v1](https://arxiv.org/html/2612.00488v1), submitted November 30, 2026: Proposition 2.5, Lemmas 2.1 and 2.3, Theorem 1.6, Corollary 10.3, Lemma 11.1 and Examples 11.2–11.3. Subnormality, constant addition, sharp invertible test, and earlier examples are credited.
- [Berg–Koumandos–Pedersen, arXiv:1905.04131v2](https://arxiv.org/pdf/1905.04131), Theorems 1.1 and 2.1 and Example 2.3: Steutel–Kristiansen order-two result (1994) and earlier scalar higher-order two-pole complex-zero mechanism. These are prior, not claimed new.
- [Benhida–Curto–Exner MID papers](https://arxiv.org/abs/1710.10683) and [sequence conditions](https://arxiv.org/abs/2009.07797): powering shift weights or basis moments is not the same property as positivity for all vectors.
- [Pinned generalized Bergman/lower-gap companion](https://github.com/blakestone-x/math/tree/42d656b8b499d0ceb61b75f0ff89f99907daa643/Functional-Analysis/Kelvin-Aouichaoui-Stochel-Stochel-Generalized-Bergman-Fractional-Orbit-Phase-Radial-Gap-20261231) already provides the exact generalized Bergman phase and lower-gap dichotomy. The present extension uses arbitrary regular variation, upper-endpoint necessity, and a general sufficient radial density class.

Targeted recent and older literature searches found the credited antecedents and adjacent operator regularity literature, but no equivalent general all-vector operator statements. This is not an unconditional novelty or priority guarantee. Review is internal analytic verification, not external peer review or formal proof-assistant verification. The source is complete enough for ordinary independent mathematical review; no computation is necessary to reproduce its arguments.

Root compiled final LaTeX twice and visually checked all 5 pages. PDF SHA256 `ff54092f158a320f03243fcf0b1cd42cdf0a7417ebf9207a0134e128a291c86a`.
