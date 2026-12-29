# Hardness of ancestor identification under every fixed degree of independence

For each fixed k >= 2, the expected-cost threshold decision problem is NP-complete on simple depth-two DAGs with a single uncertain ancestor, unit test costs and polynomially listed rational priors with k-wise independent Bernoulli(1/(2m)) outcomes. The construction preserves every low-order moment using a Möbius perturbation and gives the exact objective B + theta(MLVC - Mn).

Source: Lee–Jang–Runger, arXiv:2612.41590v1, Section 5; full mutual independence policy construction is their Theorem 5. General correlated testing and MLVC hardness are prior art, credited in the manuscript.

- manuscript.pdf: full proof
- manuscript.tex: editable source
- verify.js: exact integer finite sanity checker (Node.js)
- verification.json: actual run output
- VERIFICATION.md: independent audits and priority scope

AI-assisted independent research; external peer review is not claimed. No approximation or growing-k claim.


- [Lean finite Möbius and first-hit core](lean/README.md): 12 checked declarations, including lower moment preservation, joint assignment identity and max-rank conversion. Full NP reduction remains audited prose.
