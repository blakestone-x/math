# Weighted-tree Narayana sums at high translation

A partial asymptotic answer to Colin Defant's [Question 9.4](https://arxiv.org/html/2611.13479v2), for a fixed weighted tree on r vertices, fixed positive integer base and edge weights, and a growing common integer offset N.

- Every fixed outer Bessel cluster splits according to the spectrum of an explicit symmetric weighted tree matrix. Simple matrix spectrum ensures eventual real simple zeros within each fixed cluster.
- The fraction of real zeros tends to one for all such trees. Their empirical distribution converges to the classical single-Narayana density 1/(π√(-x)(1−x)), x<0.
- For r≥2, the nonreal-root count is O(N^(1−1/(2r−1))), even with multiplicities.

The proof combines independent lattice allocations, first-order Bessel asymptotics and a matching determinant, and Jacobi asymptotics with a tree disk-automorphism recursion. The endpoint estimate uses the Jacobi differential equation. The single-polynomial limit density was already established by Kostov, Martínez-Finkelshtein and Shapiro (published 2009; preprint arXiv:0804.1028); Defant's unit forest theorem, Appell identity and earlier Narayana results are credited.

This is not a full solution of Question 9.4: finite-offset real-rootedness, log-concavity, optimal rate and roots of varying trees are not established here.

Files: manuscript.tex and VERIFICATION.md. Two independent internal mathematical reviews passed all three statements; no numerical computation is required for their proofs.

