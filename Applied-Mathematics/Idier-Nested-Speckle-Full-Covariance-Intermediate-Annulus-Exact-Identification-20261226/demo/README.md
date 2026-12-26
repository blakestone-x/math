# Synthetic two-bin calibration: seeing an otherwise invisible object mode

![Synthetic cross-bin calibration](synthetic-crossbin.png)

This transparent, reproducible **synthetic** example illustrates the cross-block mechanism of the parent ideal covariance theorem. It is not microscopy data, a performance claim on an optical device, or a new theorem count.

On a 64-point periodic grid let H(k)=(5−|k|)/5 for |k|≤4 (zero otherwise), the nonnegative object be 1+a cos(qθ), |a|≤0.2, and the nonnegative illumination 1+0.8 cos(2θ+φ), with φ independent uniform and hidden. The detector sees the convolution of the product with transfer H. For q=5 the mean image is flat, but the two raw Fourier bins −2 and 3 are A exp(−iφ) and B exp(−iφ), A=0.24 and B=0.08a. Their cross product is exactly .0192a. The contrast is beyond the mean passband and the illumination-difference cutoff, but inside the combined support. At q=7 neither sideband lies inside the detector band; every noiseless frame equals the flat-object control.

The direct normalized DFT replay checks 19 phases at each contrast −0.2, 0, +0.2. It recovers −.00384, 0, +.00384 at q=5, and exactly zero within roundoff at q=7. In a separately specified synthetic noise model—independent centered complex noise in the two bins with E|noise|²=σ², independent frames and phase—the per-frame complex cross-product mean squared error is (A²+B²)σ²+σ⁴, and the real-part variance is at most this. With σ=.02, |a|=.2 and 32 frames, Chebyshev bounds the wrong-sign probability by .049385. The seeded simulation illustrates the distribution, not a real sample-size requirement. Shared additive noise instead gives a positive cross-product bias σ², also replayed here. Gain error, cross-bin correlation, motion, actual support measurements and calibration remain crucial for experimental work.

[Replay code](synthetic_crossbin.py) · [Numerical report](replay.txt). Run with Python, NumPy and Matplotlib. No claim that spatial variance cannot carry Fourier covariance information; structured/random grid illumination is prior, e.g. Barbault et al., QSM 2024 JF3A.3. The example is intentionally one two-bin population-statistics calibration fixture.
