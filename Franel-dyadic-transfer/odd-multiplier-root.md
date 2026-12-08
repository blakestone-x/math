# Odd multiplier at each binary Wiesner tie

For every q ≥ 3, set m = 2^q−3q+2 and E = 2^q−1. The literal natural Franel sum F_q(r) is the sum of powers of the entries of the Pascal row of length 2^q. For each positive odd natural d, the completed residue value F_q(1+2^m d) is divisible by 2^E. The map d ↦ F_q(1+2^m d)/2^E, where this is the full Franel sum and not the increment from r = 1, is a 2-adic isometry on the odd integers. It extends by compatible residues to the odd completed dyadic integers. It has a unique odd zero d*, congruent to 5 modulo 8. For every odd completed x and every k, its normalized Franel value vanishes at precision k if and only if x and d* agree at precision k. For natural d this implies the original unnormalized valuation is E plus the finite first differing bit from d*. No result about non-dyadic row lengths or analytic differentiability is claimed.

Replay the complete frozen 36-module binary tie DAG already described in the [tie replay note](binary-equality-tie.md), then:

```sh
export LEAN_PATH=.
lean -j1 -o OddDyadicIsometry.olean OddDyadicIsometry.lean
lean -j1 -o OddMultiplierRoot.olean OddMultiplierRoot.lean
```

- `OddDyadicIsometry.lean` imports `BinaryEqualityTie`. The generic finite lift tests the two representatives a and a+2^k at each precision. Isometry makes their images distinct at level k+1 and equal at level k, so exactly one is zero at the new precision. The assembled compatible residues give the unique zero of the extension. Generic endpoint axiom reports contain only propext and Quot.sound.
- `OddMultiplierRoot.lean` imports `OddDyadicIsometry`. It applies the all-exponent pair valuation after subtracting exactly E powers of two, then uses the exact order-2 normalized d=1 case to deduce d* ≡ 5 mod 8; no new finite residues are assumed. Endpoints: `WiesnerOddMultiplier.multiplier_unique_zero`, `multiplier_root_mod_eight`, `multiplier_distance_to_root`, `natural_multiplier_distance`, `natural_multiplier_exact_order`, `natural_multiplier_finite_distance`. Main axiom reports contain only propext, Classical.choice, Quot.sound.

A stock Lean 4.24.0 clean replay of both modules against the fresh source-only 36-module outputs completed exit 0 (38 compiled modules total). SHA256: OddDyadicIsometry `587212e9c9dc67595f6624155cbb5ec9b1396f1c7d0d79c1730092405e075d86`; OddMultiplierRoot `ad695d5e12dd3836d31482af6e1932a450ad71d5358ac043e2949dd89b2abb95`. The separate [`verify_odd_multiplier_root.py`](verify_odd_multiplier_root.py) passed 294 direct modular checks based on actual natural binomial powers for q = 3…8; these checks are not premises of the Lean proofs.
