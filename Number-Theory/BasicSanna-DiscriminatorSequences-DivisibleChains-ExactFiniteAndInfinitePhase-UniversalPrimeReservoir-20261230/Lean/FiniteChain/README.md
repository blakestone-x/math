# Exact finite discriminator-chain characterization

This Lean development proves the finite iff for actual integer discriminator sequences. Under (d_0=1), (d_nmid d_{n+1}), and (d_nge n+1), the exact smallest separating moduli on every finite prefix can be realized if and only if each strict quotient is a prime power. The necessity holds for arbitrary integer sequences; the construction returns a strictly increasing realization.

It includes the actual residue-equivalence bridge, common-endpoint collision witness, prime-power necessity, finite unused-residue plateau selection, and prime-deficit witnesses using a factorial reservoir. Infinite recurrence, the static-prime phase, global forest deficit and universal prime reservoir remain prose.

## Reproduction

Use Lean 4.30.0-rc1 and matching pinned Mathlib. Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh`. Independent clean replay: 28 declarations, 56 matching source/import axiom reports.
