# Standalone exact certificate at B = 13.2879

[Dimension paper](../Dimension.pdf) · [Fresh adversarial audit](132879-adversarial-audit.md) · [Second objection review](132879-objection-review.md) · [Review synthesis](final-objection-synthesis.md)

## Result

For the fixed-shape stochastic transport optimization defined in the
dimension manuscript, this package certifies

\[
  N_2(13.2879)\le 1.775608697777
  <1.775608697882\le N_3(13.2879).
\]

The unrounded certified gap, multiplied by \(10^{12}\), lies between
106.305024313268792 and 106.305024313268793. This is an internally reviewed
computational theorem, not external peer review.

## Clean verification

Run, without Python optimization,

```sh
python verify.py > verify.txt
```

The verifier checks the SHA-256 identities and complete structure of both
integer JSON witnesses before using them. It then performs every proof
assertion with `fractions.Fraction` and integer arithmetic. The saved
`verify.txt` is a clean successful transcript from Python 3.12.16.

The three-dimensional lower certificate integrates two cubic Hermite profiles
exactly. It rounds the energy upward once, bounds reciprocal conductivity
using exact Bernstein controls and a geometric remainder, and inverts the
resulting upper resistance bound.

The planar upper certificate constructs an explicit rational step function
and proves the associated fourth-order form positive for every integer radius
1 through 22. The assertion \(\max g^2<23^2\) handles every remaining radius.
Local forms are rounded downward and assembled by exact Schur complements.

## Adversarial correction

An independent objection review found that an earlier verifier glued local
Hermite matrices in cell-dependent coordinates
\((w_0,h w'_0,w_1,h w'_1)\). Because the integer mesh has two unequal cell
lengths, that assembly was invalid. The current `lower_local_form` applies the
exact congruence

\[
  A_h\mapsto\operatorname{diag}(1,h,1,h)A_h
       \operatorname{diag}(1,h,1,h)
\]

before fixed-point rounding. Hence every cell is assembled in the common
physical coordinates \((w_0,w'_0,w_1,w'_1)\). A fresh exact replay passes all
22 frequency classes. Its smallest terminal diagonal is
15286774191765525935589348844.

## Witness identities and provenance

| File | SHA-256 |
|---|---|
| `132879.json` | `bee410f830abc2435e2e65e7566d01284e009077d8b496bbca5027185ae93078` |
| `dim3-132879.json` | `0a6f7fb9914d2da84c4abd799c2a84652fda744b65ff1b5cadd25485cc2a3427` |

The JSON files, not the floating-point optimizer, are the proof witnesses.
`generate.py` records the discovery procedure. On the current platform the
exact command

```sh
python generate.py --budget 13.2879 --label 132879
```

reproduced both files byte for byte under Python 3.12.16, NumPy 2.3.5, and
SciPy 1.17.0; `generate.txt` records the run. Floating optimizer output can be
platform-dependent, but this does not affect verification of the saved
integer witnesses.

## Files

- `verify.py`: standalone exact verifier, including structural assertions.
- `verify.txt`: clean full verification transcript.
- `132879.json`, `dim3-132879.json`: self-contained integer witnesses.
- `generate.py`: optional floating-point discovery generator.
- `generate.txt`: generator versions, invocation, diagnostics, and hashes.

