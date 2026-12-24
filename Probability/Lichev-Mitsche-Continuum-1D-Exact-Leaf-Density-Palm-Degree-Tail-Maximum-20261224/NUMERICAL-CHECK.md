# LM continuum d=1 leaf simulation check (not proof)
Primary arXiv2108.13014v3 lines59,68–81: leaves degree exactly1, n independent uniform positions on torus T_n^1 (rescale to unit circle), independent iid uniform arrival times equivalent to deterministic sequential iid positions. Torus metric shortest circular arc. Source §7.2 reports empirical 4551.7 leaves per n=10000, SD34.32. Exact rational enclosure N200 from derived recurrence: 0.4728019219≤limit≤0.4728019521. Checker exact integer denominator 43274 bits. This is an asymptotic value, not directly an exact finite-n expectation.
First independent quick simulation reverse time deletion sorted positions measured zero-children fraction (root degree1 correction ≤1/n), 30 runs n10000 mean .47262. Second independently implemented direct online insertion in sorted iid positions via Fenwick rank selection of nearest earlier circular predecessor/successor; counted actual degree=1 including possible root, 53-bit SplitMix64 uniforms. Results:
[
  {
    "n": 2000,
    "reps": 100,
    "mean": 0.473375,
    "sd": 0.005984143610198088,
    "sem": 0.0005984143610198088,
    "min": 0.459,
    "max": 0.493
  },
  {
    "n": 10000,
    "reps": 100,
    "mean": 0.4726799999999999,
    "sd": 0.0026626105516006186,
    "sem": 0.00026626105516006185,
    "min": 0.4641,
    "max": 0.479
  },
  {
    "n": 50000,
    "reps": 20,
    "mean": 0.4728509999999999,
    "sd": 0.0011418816419447794,
    "sem": 0.0002553324973647602,
    "min": 0.47104,
    "max": 0.47444
  }
]
At n10000 this is mean 4726.8 leaves, SD26.6261, 100 trials. At n=2000 and50000 means agree with exact asymptotic within ordinary simulation sampling error. Thus numerical discrepancy with published empirical value appears robust to finite n, algorithm direction, and leaf convention, but their simulation algorithm is not given and we make no claim explaining the discrepancy or of author-confirmed correction.

Root reproduction on 24 Dec 2026: the exact integer checker was rerun with Node.js and printed 0.4728019219 <= limiting leaf fraction <= 0.4728019521, integer denominator bit length 43274. This certifies the stated enclosure only, not an explanation of the finite-sample discrepancy.
