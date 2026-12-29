# Even-length extremality of exchangeable signed walks

**Status:** internally independently audited theorem; not an unrestricted solution of the odd-length problem or external peer review.

For every positive magnitude vector of length n randomly permuted with independent fair signs, the probability of all weakly nonnegative partial sums is at most Γ((n+1)/2)/(√π Γ((n+2)/2)), strictly below √(2/(πn)). For even n this is the simple symmetric walk probability and equality requires equal magnitudes. This proves the even case of Balister–Donderwinkel–Groenland–Johnston–Scott [Conjecture 6.1](https://arxiv.org/pdf/2301.07022), and its stated finite universal upper bound for every length. Exact odd optimum remains unresolved. The proof uses a weak cycle correspondence, Haar-character marks, GEM(1) and a mixed-moment representation, followed by Hölder.

- [Manuscript PDF](manuscript.pdf) · [editable LaTeX](manuscript.tex)
- [Verification](VERIFICATION.md) · [exact checker](check.py) · [recorded output](check-output.txt)

Run `python check.py` using Python 3. This tests finite instances, not the analytic proof. Source and classical ingredients are credited; first priority has not been established.
