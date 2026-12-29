# Synchronized growth certificates for Heron beanstalks

Let H_n be the closure of {1,...,n} under positive integral triangle areas and h(n)=sup H_n, with infinity permitted. A 31-node, six-layer exact witness gives h(n)≥A floor(n/68)^64, with A specified exactly in the paper. A separate exact closure computation extends completed finite closures through n=79, compared with the source through 64. H_80 exceeded the size cap: this is **not an infinity proof**.

- [PDF](manuscript.pdf) · [proof](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `node verify-closure.js`: exact witness plus 160,738,214 triple tests, including unfinished n=80; [output](closure-output.txt).
- `node verify-templates.js`: 4,740 exact Heronian triples with sides≤500; all finite common-scale template fixed points empty for the exhaustive multiplier range; [output](template-output.txt).
- Two independent exact closure implementations reproduced every completed size/maximum and the cap-80 outcome, plus independent exact witness and bounded-template checks.
- PDF rendered from manuscript.md using ReportLab/Matplotlib; standalone LaTeX not compiled here. SHA-256 5ab7f3be8fbd06f89abdf731a7b4f0b2c24f6c2427a38a9a71db01f9cc788042.

General finiteness, any infinite H_n, exponent optimality, external referee acceptance and priority remain unestablished.
