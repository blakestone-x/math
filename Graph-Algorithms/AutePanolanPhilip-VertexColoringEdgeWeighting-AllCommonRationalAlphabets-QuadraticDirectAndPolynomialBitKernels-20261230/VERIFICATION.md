# Verification

Independent mathematical audits reconstructed both directions of the marking-and-replacement kernel, the mixed-sign candidate interval separation, the polynomial grid argument, and the Frank–Tardos sign-preserving bit bound.

Primary comparison: the companion arXiv:2609.27719v1 uses the marking procedure, establishes Theorem 3.3's cubic {0,1} vertex kernel and Corollary 4.4's indirect polynomial {1,2} kernel, and already establishes treedepth hardness, which is not claimed here. The direct quadratic reduction and general common-alphabet scope are the contributions. The exact source and focused current/historical searches were checked in the existing repository and WRS index.

The finite checker is supplementary: run `python verify.py` to reproduce `verification.log`. It brute-tests original and reduced graphs, verifies exact rational candidate-family bounds, and independently constructs large-alphabet weightings by avoiding the last-variable roots of the linear factors. It does not implement the classical Frank–Tardos theorem.
