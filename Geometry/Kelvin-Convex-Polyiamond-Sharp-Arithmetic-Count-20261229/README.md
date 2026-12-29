# Sharp arithmetic order of convex-polyiamond shape counts

For the number c(k) of convex polyiamond congruence classes of area k, uniformly

**c(k) ≍ k ∑_{d|k} χ₄(d)/d.**

Thus the optimal uniform lower and upper scales are k/√loglog k and k√loglog k, both attained up to constants along explicit squarefree prime products. In particular c(k)/k has liminf 0 and limsup ∞. This significantly sharpens the earlier square-root lower bound; it is not an exact leading asymptotic or a partition construction.

- [PDF](manuscript.pdf) · [proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- [Exact verifier](verify-counts.js): `node verify-counts.js` → 2,968 residues, 140 Euler-factor identities, 5,678 oriented tuples, all pass. [Output](verification.json)
- Two independent mathematical audits, including 7,731 further residue checks and 39,328 oriented tuples with zero-side cases.
- Roldán, Trump, He and Tóth credited; [prior Roldán companion](https://github.com/ErikaRoldanRoa/sophie-taeuber-arp-problem) documents earlier solutions of perfect and sublinear-defect partition questions. No claim on those questions.
- PDF rendered with ReportLab/Matplotlib; standalone LaTeX not compiled in available environment. SHA-256 d30e4be1f399678dfd634e844b97f926bb8122fad7ebb9426c5cc9fa666aa7ae.

Internally independently reviewed, not external referee acceptance or settled priority.
