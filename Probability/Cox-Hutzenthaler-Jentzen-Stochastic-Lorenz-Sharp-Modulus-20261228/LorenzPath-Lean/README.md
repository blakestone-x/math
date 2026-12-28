# Lean verification: actual deterministic Lorenz transformed trajectories

The formal module `LorenzPath.lean` proves the deterministic analytic trajectory estimates underlying the source-specific stochastic Lorenz modulus manuscript, published research candidate at 63a049c8069fc74ebd2e96e29b10b041f1f53da7, `Probability/Cox-Hutzenthaler-Jentzen-Stochastic-Lorenz-Sharp-Modulus-20261228/README.md`. The source is the actual continuous trajectory after the common multiplicative-noise integrating factor, not a surrogate polynomial. The Lean statements assume an interval trajectory satisfying `ODEOn` pointwise in the derivative sense:
```
u' = a(v-u),
v' = (b-Gw)u-v,
w' = Guv-cw.
```
Here G is a common positive scalar factor when required. No stochastic existence, Itô calculus, Brownian path probability, pathwise stochastic growth exponent, stochastic modulus, or original open problem in its entirety is claimed formalized.

## Exact formal scope

* `lorenz_energy_derivative`: exact cancellation of all nonlinear cubic cross terms in E=u²+v²+w². `lorenz_energy_bound`: E(t)≤E(0)exp((a+b)t) for nonnegative parameters. `uniform_axis_bound` gives |w|≤(1+z)exp((a+b)T/2), for the exact perturbed initial state (ε,0,−z), 0≤ε≤1.
* `weighted_derivative`, `weighted_coefficient`, `weighted_rate`, `weighted_transverse_bounds`: weighted energy u²+(v/s)², with G≤s² and |w|≤R, giving growth in s rather than the potentially quadratic raw G bound.
* `axis_solution` is exact for the comparison axis; `integrating_factor_derivative` and `abs_growth_bound` control w-w_axis. `nonlinear_upper_bound` combines them and proves, for each t∈[0,T],
  |G(t)u(t)|+|G(t)v(t)|+|G(t)(w(t)+z exp(−ct))| ≤ 2s³ ε exp((a+b+R)sT/2)+T exp(cT)s⁵ ε² exp((a+b+R)sT).
  This is an actual deterministic trajectory estimate in the transformed system under its stated nonnegative-factor bounds.
* `negSquare_deriv`, `min_zero_mul_self`, `cooperative_nonnegative`: the nonnegative quadrant is invariant for the two-coordinate linear cooperative dynamics with q∈[0,Q]. Actual negative-part energy proof, without postulating positivity.
* `scalar_exp_lower`, `shifted_exp_lower`, `first_coordinate_lower`, `cooperative_amplification`: if q(t)≥m on [t0,T], ell>0 and ell²=am, then u(T)+(a/ell)v(T)≥ε exp(−at0+(ell−max(a,1))(T−t0)). This is a weighted positive comparison lower estimate, not a claim to have formalized the source's particular hyperbolic-function representation.
* `feedback_axis_negative` proves a genuine nonlinear feedback bound: when the physical transverse squared norm remains ≤r², the factor G≥g0>0, and exp(cT)r²T/(2g0)≤z/2, then w(t)≤−(z/2)exp(−ct). It follows from the exact integrating-factor derivative, |xy|≤(x²+y²)/2, and monotone comparison.
* `nonlinear_threshold_reached` combines the preceding without assuming the desired sign of w, positivity of u,v, or a posteriori growth: if g0≤G≤S, G≥M>0 on [t0,T], and ell²=a(z/2)exp(−cT)M, then the same small-feedback condition and strict amplification inequality
  r(1+a/ell)<M ε exp(−at0+(ell−max(a,1))(T−t0))
  imply existence of t∈[0,T] with r²≤(Gu)²+(Gv)². This actual nonlinear hitting conclusion is specific to the exact transformed Lorenz dynamics and proves the deterministic amplification mechanism needed by the paper.

## Reproduction

Author clean standalone verification: Lean 4.30.0-rc1, compiler commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The provided build script also verifies eight supporting package commit IDs. Supply those exact packages with their compiled Lean libraries (e.g. via the pinned Mathlib cache) and set `LORENZ_DEPS` to their package-directory root, `LEAN_BIN` to the pinned compiler. Place the three files in one directory as `LorenzPath.lean`, `Check.lean`, `build.sh`, then execute `bash build.sh`. The script creates a new temporary directory, compiles the module object and separately imports that object from Check. Source and importer each print axioms for all 21 declarations, 42 reports total. All 42 contain only propext, Classical.choice, Quot.sound. Author build EXIT0, zero warnings/errors/admissions or custom axioms. No native-decide computation. This is a local pinned verification, not a public CI claim; independent director replay of exact source and standalone importer in a fresh directory passed 21+21 standard-only reports with no warnings/errors.

Exact SHA256:
* LorenzPath.lean, 26893 bytes: 9609e5f1681a52977543864fa8c4a44abbe3f9516796981c58d56559e099ac0d
* Check.lean, 1800 bytes: 654431711e83da0f5903714d12b9cdb526931596b7939bb656d5813c0c6643f9
* build.sh, 1628 bytes: dd630431f593eaa3fa5b21fe2f4d960f30e0102e0fb1aa432ec8ff1d9a747c10
* Author combined transcript: 35fcbb48b61492322c7e0b83c70f0352bc714507255d8ef04cdc968fe40d40fa

Independent director transcript SHA256: proof 9b0d6d5024c32fbc1a1dfdafc55c411ceab2c52233769e3b1f208cbc6e9774ae; importer 2b468bb05b04b3a03bfa68a48668bc434f4f15d0ba7f64bc298e3da24dd6c170.
