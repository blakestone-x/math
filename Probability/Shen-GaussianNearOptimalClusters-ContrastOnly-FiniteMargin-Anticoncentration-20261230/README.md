# High-order Gaussian cluster anti-concentration without regression sign conditions

For arbitrary Gaussian scores with p coordinates, if every k-coordinate zero-sum contrast has smallest singular value at least σ>0, the probability of k scores lying within η of their maximum is at most

C_k [η (W+M)/σ²]^(k−1), capped at one,

where W is the Gaussian width of the score slopes and M their enclosing radius. In particular the bound has only (log p)^((k−1)/2) dependence when the slope norms and contrast conditioning are controlled. It holds at every margin, with no regression sign conditions, no mean restrictions, and no requirement of full covariance nonsingularity.

The proof combines the [exact face coefficient](../Shen-GaussianNearOptimalClusters-ExactFaceExponent-ConditionalTieGeometry-20261230/manuscript.pdf), an elementary proximal weighted Gaussian face estimate, and a new independent-uniform-jitter comparison. Constants may depend on k, and are not claimed optimal.

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex)

[Companion: lower contrast rank and complete exponent spectra](../Shen-GaussianNearOptimalClusters-GoodSubsetContrastRanks-CompleteExponentSpectrum-20261230/README.md)
