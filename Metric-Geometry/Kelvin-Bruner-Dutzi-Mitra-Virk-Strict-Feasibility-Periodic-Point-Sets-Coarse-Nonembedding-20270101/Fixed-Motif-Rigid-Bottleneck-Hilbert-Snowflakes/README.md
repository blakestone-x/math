# Fixed-motif periodic point sets: rigid bottleneck Hilbert snowflakes

For each fixed dimension d, density κ and motif cardinality bound K, the Euclidean bottleneck metric d_EB on periodic point sets modulo all rigid Euclidean isometries has a bi-Lipschitz Hilbert snowflake embedding for every exponent 0<α<1. There is no bound on packing radius or covering radius. Distortion depends only on d,K,α.

## Mechanism
- Newton identities and lattice nearest-plane reduction give a uniform finite family of short Fourier frames, over an entire interval of amplitude thresholds.
- Outside exceptional thresholds of probability O(d_B/r), exact selected frame trees synchronize, including all tied vectors.
- Exact Gram matrices remove orientations; profiles centered at a uniformly sampled motif occurrence remove translations. Averaging thresholds gives a finite-support invariant probability measure.
- Gaussian kernel means have Lipschitz scale features and a quantitative separation estimate. A single close equal-Gram descriptor pair gives aligned projected profiles and, after suppressing transverse frequencies, invokes the previous oriented reconstruction.
- Dyadic Hilbert direct sums give the snowflake conclusion.

## Source-relative scope
Garber–Virk–Zava, arXiv:2310.07594; journal DOI 10.1007/s41468-026-00258-8, Theorem 2.9 assumes both bounded covering radius and bounded motif count. This result removes the radius cap and proves quantitative snowflakes for the rigid quotient. Question 2.16 itself asks about all lattices and the unrestricted-motif PPS class with both radius bounds, not a separately stated fixed-motif question. Our earlier full-lattice result is relevant to the first half, and Bruner–Dutzi–Mitra–Virk arXiv:2612.50145v1 gives negative results for the latter in the specified parameter regime. No claim covers unrestricted motifs, separable Hilbert range, or α=1.
 
The oriented precursor is pinned at commit da36b478ca24abd77bb3bb39a4d20a31dbdd6fe4, folder `Metric-Geometry/Kelvin-Bruner-Dutzi-Mitra-Virk-Strict-Feasibility-Periodic-Point-Sets-Coarse-Nonembedding-20270101/Fixed-Motif-Oriented-Bottleneck-Hilbert-Snowflakes`. We use its full Gaussian reconstruction theorem as an established input, not as another novelty claim. Widdowson–Kurlin pointwise distance distributions and higher-order isometry invariants (arXiv:2108.04798, 2509.15088v3) are credited as related crystal descriptor methods, not equivalent two-sided bottleneck embedding results.

See paper.tex for complete analytic proof and VERIFICATION.md for verification scope.