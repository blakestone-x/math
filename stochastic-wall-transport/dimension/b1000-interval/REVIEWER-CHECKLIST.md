# Reviewer checklist

## Dependency and execution integrity

- [ ] Confirm the three dependency hashes match the reviewed public
      `b1000-sharp` package.
- [ ] Run `sha256sum -c SHA256SUMS`.
- [ ] Run `python3 -B certify_interval.py --source ...` with assertions enabled.
- [ ] Confirm the full spectral replay reports cutoff `176711340`, 1845 form
      calls, 644 certified blocks, and the expected represented leaves.
- [ ] Reproduce the transcript on a clean checkout and record Python/platform
      versions.

## Dual upper bound

- [ ] Verify that dual feasibility and the spectral cover are independent of
      `B`.
- [ ] Verify `U3(B)=(J+(B²/2)lambda)/I²` with `I>0`, `lambda>0`.
- [ ] Check monotonicity on the positive interval and the directed endpoint
      choice `Bplus`.
- [ ] Independently reconstruct the exact comparison
      `U3(Bplus)<135862713/500000`.

## Physical lower bound

- [ ] Verify the D4 modes are physical, no-slip, incompressible modes in the
      stated periodic geometry.
- [ ] Audit the reflected modal energy and upward rounding `E≤Ebar`.
- [ ] Check that amplitude scaling by `Bminus/sqrt(Ebar)` satisfies the energy
      budget and produces covariance coefficient `Bminus²/(2 Ebar)`.
- [ ] Audit Bernstein positivity and the reciprocal-resistance inequality on
      every exact subcell.
- [ ] Independently reconstruct
      `L4(Bminus)>3396569/12500`.

## Logical scope

- [ ] Verify nesting of feasible sets justifies reusing the `Bminus` trial for
      every larger `B`.
- [ ] Check the exact subtraction gives `47/500000`.
- [ ] Confirm the theorem includes both endpoints and all real `B` between them.
- [ ] Confirm no optimizer-support, uniqueness, rank, or continuation claim is
      made.
- [ ] Treat decimal values and rational fingerprints as diagnostics; proof
      decisions must come only from exact comparisons.
