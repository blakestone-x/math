# Exact determinant-character basis threshold

**Status:** full resolution of Ha–Hai Remark 6.5 for the stated rank/truncation range, independently analytically audited; external review and priority provisional.

[Four-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md) · [Exact rank-two checker](check_rank_two.py) · [Actual results](exact-results.txt)

For q=p^e>2, n≥2, m≥n, and 1≤h≤q−2, the proposed determinant-relative Dickson basis in [Ha–Hai arXiv:2612.45713v1 Remark 6.5](https://arxiv.org/html/2612.45713v1) holds **if and only if h≤q−1−q/p**. Every character in the complementary interval has an explicit element of strictly greater degree. This proves the full threshold for every nonprime field, not just a single counterexample. For instance, q=4, n=m=2, h=2: the relative invariant x_1^14 x_2^14 has degree 28 versus the proposed degree 10.

The low interval uses the source parabolic argument extended with Lucas's theorem and the [Chen–Pan–Ren generic deformation](https://arxiv.org/abs/2612.32811v1), adapted to relative characters to prove independence. All individual determinant-relative monomials are classified as well. The prime-field case and determinant h=1 case are source prior. No claim on the high-character Hilbert series, main Lewis–Reiner–Stanton conjectures or stable-ideal Conjecture 6.16.

Run `python check_rank_two.py`; build manuscript with pdflatex twice.
