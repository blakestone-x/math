# Exact recurrence criterion for smooth sublinear Rademacher walks

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Proof and source checks](VERIFICATION.md)

For a positive, eventually differentiable step envelope `a(x)=o(x)` with logarithmic derivative `xa'(x)/a(x)` bounded above and away from zero, a Rademacher walk visits every open interval infinitely often exactly when the tail integral

`∫ x^(-5/6) a(x)^(-2/3) dx`

diverges. Otherwise its absolute position tends to infinity almost surely. The probability of a hit in `[N,2N]` has exact order `min(1,N^(1/6)/a(N)^(2/3))`, giving a sharp critical logarithmic correction threshold: `a(x)=x^(1/4)(log x)^β` is recurrent exactly for `β≤3/2`.

The result extends the exact-power classification of DannyExperiments Q1600 and addresses a broad smooth-envelope class of Bhattacharya–Crane–Johnston Problem 1. The earlier power-case Fourier and clustering methods are explicitly credited; the new criterion uses conditional dyadic hit-event probabilities and works even without regular variation.
