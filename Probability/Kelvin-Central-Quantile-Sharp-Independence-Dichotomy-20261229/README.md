# Sharp central order-statistic bias under fixed k-wise independence

**Status:** two independent full cold proof audits and a third audit of the higher-k argument; second source/prior gate completed. Provisional originality, no external referee acceptance.

For any fixed central quantile p∈(0,1), rank j=np+O(1), and fixed k≥2, worst-case absolute signed uniform order-statistic bias is **Theta(n^(-3/4) log n) for k=2 or 3**, and **Theta(n^(-3/4)) for all fixed k≥4**. Exact three-wise wavelet counts match the log upper, and a bounded-density polynomial-orthogonal tilt matches the four-wise upper for every fixed higher order. Smooth inverse quantile transforms inherit the rates; a Lipschitz kink gives a bounded-density iid counterexample. The theorem answers the original median higher-wise question and extends it to all central quantiles. No growing-k or optimal leading constant claim.

[Proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `python verify-three-wise.py` and `python verify-fixed-k.py` to reproduce exact conditional covariance, cubic, bin-rank and projection constraints. Independent exact checks used distinct p and n values. Known Kemperman factorial-moment framework and prior order-statistic distribution/moment bounds credited. The proof is analytic; numerical tests are supplementary. PDF rendered with ReportLab/Matplotlib; standalone Pandoc LaTeX not compiled here.
