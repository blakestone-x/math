# Certified numerical bracket for the continuous-time social-connectivity giant threshold

Blake Stone, 23 December 2026.

This computational companion to the exact solution of Benjamini–Hermon Open Problem 8.9 proves

```
0.47 < T_c < 0.49.
```

It first reduces the site kernel in the main spectral theorem to stationary killed M/M/infinity survival as a function of the gap between visit intervals. It then obtains a rigorous interval-grid enclosure using bounded integer arithmetic, exact rational Taylor and Poisson-tail bounds, and positive test-vector inequalities. No floating-point eigenvalue approximation or simulation is needed.

Run `python certify.py` (Python 3 and NumPy). The exact upper ratio at T=.47 is 74053553/74366648, the exact lower ratio at T=.49 is 12240447/12138050. An independent referee reimplemented the calculation in `independent_replay.py`, getting separate exact rational ratios with the same strict signs. Both independent cold audits passed the exact paper and code. Run the independent checker separately. These are internal mathematical and exact computational checks, not external peer review or Lean.

Compile paper.tex with two pdflatex runs. SHA256SUMS pins all files. The source and prior-art scope are those of the main companion theorem; this packet gives a rigorous numerical enclosure, not a separate named open-problem solution.
