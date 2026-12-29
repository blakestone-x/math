# Exact minimum arithmetic-progression counts in modular affine mixed-radix sets

For n points in m base-n digits, let Q=(k−1)^m and n=qQ+s. The exact minimum number of k-term APs over the modular affine slopes/intercepts is **Q binom(q,2)+s q**, attained by explicit power slopes. The sharp minimum longest progression length is ceil(n^(1/m)), including ceil√n for the original two-digit sets.

- [PDF](manuscript.pdf) · [proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `node verify-progressions.js`: 71,668 arbitrary rank-two, 4,640 mixed-radix and 3,132 attaining cases. [Output](verification.txt).
- Two cold proof and direct BigInt enumeration audits, including zero slopes, all-n boundary cases and 2,969,395 independent endpoint pairs.
- Korneenko–Metelskii 1993 supplies the classical lattice lower-bound mechanism. The original questioner's December 2026 preprint (DOI 10.5281/zenodo.25624496) could not be retrieved. Presented as an independent all-order exact-count derivation, not a first solution or settled originality claim.
- PDF produced with ReportLab/Matplotlib; standalone TeX not compiled here. SHA-256 c25cf7f9fce3fa39873a1fc19ecc6d6eff1422889883f98462dcea1cd2e51589.

Does not address arbitrary nonaffine rows or extra unit-slope restrictions. No external referee acceptance.
