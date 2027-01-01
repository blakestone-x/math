# Cyclic Fibonacci sequences on finite abelian prime-power groups

This contribution answers the prime-primary portion of the question in Brown et al., [Cyclic Fibonacci sequences](https://arxiv.org/abs/2612.51022v1), Section 6, and also gives an exact existence test for composite rank-two groups with equal radicals of their invariant factors. A generating sequence means that the initial pair generates its ambient group; cyclic means that no value repeats in the minimal state period.

- For each odd p≠5, a primitive scalar seed modulo p^k is decided by the finite Pisano plateau, a derivative test, and one matrix-power congruence; hypothetical Wall–Sun–Sun plateaux are included.
- Primitive scalar CF sequences never exist modulo 2^k; modulo 5^k they exist exactly at k=1, on the nonzero eigenline.
- Every generating pair in C_{p^a}×C_{p^a} is cyclic. For unequal exponents the high-coordinate derivative determines the odd p≠5 case; p=2 is always negative, and p=5 admits an exact seed criterion.
- On rank-two composite groups C_m×C_n with m|n and rad(m)=rad(n), each local obstruction is rescued exactly if another prime's base period supplies its last prime-power factor. This is a necessary-and-sufficient synchronization criterion, not merely sufficient CRT gluing.

The source's maximal unit-coprime scalar lift theorem, Pisano plateau, classical universal-zero prime criterion, and CRT scalar sufficiency/results are explicitly credited. This does not settle the unequal-radical composite groups, the open infinitude questions on scalar seeds, or arbitrary nonabelian groups.

## Files

- paper.tex / paper.pdf: complete analytic proof and references.
- checker.py / checker-output.txt: dependency-free exact diagnostic.
- VERIFICATION.md: mathematical audit and evidence scope.

No absolute priority, externally accepted paper, or formal proof assistant claim is made.

[PDF](paper.pdf) · [Editable LaTeX](paper.tex) · [Verification](VERIFICATION.md)
