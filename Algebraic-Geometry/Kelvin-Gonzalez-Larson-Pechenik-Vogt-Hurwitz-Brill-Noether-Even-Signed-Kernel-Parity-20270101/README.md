# Even signed kernels and exact colored parity in Hurwitz–Brill–Noether monodromy

Source-relative refinement of the recent González–Larson–Pechenik–Vogt preprint (arXiv:2612.47556v1, 30 December 2026). Their alternating lower bound on the permutation group of transpose pairs is the key external input. We show that all colored generators are even on the sheet set at size at least six. When every color has a fixed tableau, the full even binary pair kernel follows, with the precise quotient selected by a mod-4 transposition-count test. We also establish an exact orientation criterion that handles some fixed-tableau failures, and prove unconditional exact combinatorial monodromy for all ordinary self-transpose nonhook diagrams of width w≥3 with k≥2w.

The exact parity and fixed-tableau tests use polynomially many bit operations in the rank for fixed k, without enumerating the sheet set. The JavaScript checker reproduces path counts and the four exceptional tested affine orientations. Run `node checker.js` from this directory. The expected output is in `checker-output.txt`.

The result is about the combinatorial group; it bounds the geometric monodromy group but does not identify it in every case. The source's binomial and hypercube groups are not claimed new. No peer review or formal proof-assistant verification is claimed; independent internal analytic checks and exact finite diagnostics are described in VERIFICATION.md.

Primary: https://arxiv.org/abs/2612.47556v1; containment construction https://arxiv.org/abs/2612.47565v1. Related earlier cactus group work: https://arxiv.org/abs/2506.16561v1.

All statements concerning geometric monodromy are over characteristic zero, as in the primary source. The finite permutation-group statements are combinatorial.

