# Seven real coordinates are necessary

**Internally reviewed theorem proposal, 13 December 2026.** External specialist review, proof-assistant verification, and priority confirmation remain pending.

Let \(F_s:\mathbb T^3\to\mathbb R^M\) be real pure-shell eigenmaps for \(s\in\{32,33,441,2466,2467\}\), with \(-\Delta F_s=sF_s\) and \(F_s(x)\cdot F_r(x)=\delta_{sr}\). Then

\[\boxed{M\ge 7}.\]

There is no restriction on Fourier support size. This closes the larger-support gap left by earlier finite enumerations. It does **not** prove seven coordinates suffice; ten suffice by assigning one cosine--sine plane to each shell.

## Proof architecture

1. In \(\mathbb R^6\), the oriented cofactor supplies a sixth pointwise unit column.
2. A doubled-frequency outer-product argument proves that this cofactor is itself a pure eigenmap on the largest shell. Every frequency on the second-largest shell is therefore a midpoint of a chord of the largest shell.
3. For shells 2466 and 2467, the midpoint condition forces a zero coordinate. Exact arithmetic gives only 24 signed permutations of \((0,21,45)\), with minimum squared separation 882.
4. This separation forces coefficient-space orthogonality. A unit positive-shell field in at most three real coefficient directions must be a single antipodal pair.
5. A second cofactor and a two-dimensional rotation identity show that the second-largest column cannot be a single pair in any codimension-one distinct-shell frame.

The manuscript proves the general completion theorem and a spacing criterion yielding the displayed lower bound.

## Reproduction

```sh
python3 -B check.py | cmp - replay.txt
sha256sum -c SHA256SUMS
```

The exact replay checks finite lattice arithmetic; it does not replace the analytic Fourier proof.

## Review boundary

Two independent internal reconstructions and a hostile objection review passed. They separately checked complex bilinear outer products, Hermitian Parseval saturation, the signed-support induction, global orientation, and the Laplacian product identity. No external mathematician or proof assistant has checked the result.

Applying the theorem to wall transport also depends on the existing finite-budget reduction from the certified \(B=100\) optimizer to these five pointwise orthonormal pure-shell covariance columns. Under that reduction, at least seven real drivers are necessary. Existence at rank seven remains open.

## Files

- `Completion.pdf` and `Completion.tex`: manuscript and source.
- `check.py` and `replay.txt`: exact arithmetic replay.
- `independent-reconstruction.md` and `hostile-review.md`: verification records.
- `literature-boundary.md`: scoped prior-art boundary.
- `SHA256SUMS`: release manifest.
