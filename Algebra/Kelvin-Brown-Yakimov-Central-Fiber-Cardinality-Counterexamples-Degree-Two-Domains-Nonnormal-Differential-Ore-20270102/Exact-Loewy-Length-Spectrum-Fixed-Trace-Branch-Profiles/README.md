# Exact Loewy-length spectrum with a fixed trace-branch profile

**January 2, 2027 · internally audited research · external review pending**

[Complete manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification record](VERIFICATION.md)

The [preceding trace-profile theorem](../Exact-Trace-Branch-Multiplicity-Profile-Classification/paper.tex) determines exactly which simple dimensions and branch multiplicity matrices can occur at a central fiber of a prime affine PI algebra finite over its center. This companion determines the exact possible nilpotency indices of the Jacobson radical of the **full** central fiber.

| Admissible trace-branch profile | Possible Loewy lengths |
| --- | --- |
| One branch, one full-degree simple, multiplicity one (Azumaya) | Exactly \(1\) |
| Any other admissible profile | Exactly \(2,3,4,\ldots\) |

Here the Loewy length of a finite-dimensional algebra is the least positive integer \(h\) for which its Jacobson radical has zero \(h\)-th power. Every allowable length is realizable by an affine **domain** finite over its center, over any algebraically closed field, including when the characteristic divides the PI degree.

The proof thickens one matrix factor in a prescribed trace-branch pinch using a curvilinear jet. It preserves all the original trace-center points and **integer multiplicity rows** even without proving that the characteristic coefficients generate the thickened ambient center. A nonzero off-block class in the conductor conormal module establishes the exact lower radical power; a separate product argument proves the next radical power vanishes.

The length-one exception is classical Artin/Azumaya theory. The new content is the entire non-Azumaya fixed-profile spectrum, not a claim to have invented nodal conductor gluing. No bound on non-Azumaya radical length is possible from the profile alone.

No claim that the center can be held fixed, that the full central-fiber algebra can be prescribed, or that these conclusions extend to non-algebraically-closed base fields. No formal theorem-prover or external peer-review claim.

## Reproduce the typesetting

```sh
sha256sum -c MANIFEST.sha256
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
```

The mathematical argument is entirely symbolic; there is no numerical test substituted for proof. The checksum manifest checks the archived PDF before rebuilding (new PDF metadata may alter byte hashes).
