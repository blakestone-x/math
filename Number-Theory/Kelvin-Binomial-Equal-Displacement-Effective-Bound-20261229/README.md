# An effective quadratic cutoff for equal-displacement repeated binomial coefficients

For every integer t≥2, 1≤k≤n−2t, equality C(n,k)=C(n−t,k+t) implies **n<15t²/8**. This answers the effective-finiteness subproblem posed by Jenkins (§4, INTEGERS 16 (2016), A69) in the stated domain. Exact finite certificates additionally rule out all 2≤t≤60. The general nonexistence and Singmaster problems remain unproved.

This draft credits the recent [MathOverflow 518426 question](https://mathoverflow.net/questions/518426), where a canonical-position-only quadratic idea and finite computation were reported. Four independent proof reviews and two full exact search implementations verified the result internally. Priority and external review remain open.

- [PDF](manuscript.pdf) · [manuscript](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `node verify-t18.js`: 102,935 rows, 1,208,762 exact comparisons, zero solutions. [Output](verification-t18.json)
- `node verify-t60.js`: 3,612,924 rows, 11,192,055 exact comparisons, zero solutions. [Output](verification-t60.json)

PDF rendered from manuscript.md using ReportLab/Matplotlib; LaTeX source not compiled in available environment. SHA-256 d11d65f99ba528a3137374491b4226506f68b67307a69c139ae84229736876a2.

No external referee, Lean proof, unrestricted repeated-binomial finiteness, or priority claim.
