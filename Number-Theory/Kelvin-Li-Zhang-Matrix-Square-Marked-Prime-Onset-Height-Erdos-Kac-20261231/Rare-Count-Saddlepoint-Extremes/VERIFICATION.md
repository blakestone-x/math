# Verification and provenance

Analytic candidate: exact rare counts, conditional bulk and geometric mean, conditional Poisson extremes and Fréchet maximum, finite-height transfer. No claimed first saddlepoint or conditional-Bernoulli method. Hayman 1956 DOI10.1515/crll.1956.196.67; Cantón–Fernández–Fernández–Maciá 2021 DOI10.1007/s40315-021-00420-6 and modern Khinchin-family work DOI10.1007/s00009-023-02579-9; Hájek 1964 and Boistard–Lopuhaä–Ruiz-Gazen 2012 DOI10.1214/12-EJS736; Loughran–Sofos arXiv1711.08396v2 §4.1.3 related tail bounds. Li–Zhang arXiv2612.48474v1 Thm1.1/Cor1.2 dependent classification. No claim of externally established novelty.

## Reproduce

Run `node checker.js` with any recent Node.js (no dependencies). Exact finite arithmetic only. Author actual V8 run and unchanged independent cold replay:
- 6 prime-product models, 270 polynomial tilt coefficient equalities.
- 7,680 fixed-count subset law invariances.
- 48 consecutive coefficient ratio inequalities.
- 1,890 rest-tail convolution identities.

The exact checker tests finite algebra underlying the tilting argument; the asymptotics are established by the manuscript, not by numerical tests. PDF compiled twice and visually inspected; root raw Node replay independently matched all counts.

## Independent checks

First cold independent PASS: complete analytic reconstruction of prime sums, local CLT, tilted exact-count laws, bulk/log profile, PPP transfer by tail subset total variation, and finite-height rare event transfer; exact unchanged replay matched all counts. Classical fixed-count tilting prior explicitly incorporated. Second independent root review: FULL PASS, independent mathematical and exact-evidence review. The root receipt confirms the sharp saddlepoint/log law, conditional bulk and extreme process and the finite-height transfer scope. Both internal reviews cleared; external review remains pending.

Original source and rolling-90-day/older prior checks included prime-zeta symmetric reciprocal sums, rare-count saddlepoints, conditional Bernoulli extremes, current repository and recent source versions. No exact combination identified; priority remains provisional. Not formally machine-proved and not externally refereed.
