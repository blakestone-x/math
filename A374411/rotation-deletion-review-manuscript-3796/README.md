# Review manuscript and reproduction

[Read the PDF](review.pdf) for the synthesis of the circular deletion-rigidity program, including the exact cutoff in isolated convergent windows with tail dependence, the bounded-type envelope, the general irrationality-exponent identities, and the golden and arbitrary-cycle results.

```sh
pandoc --standalone --from=markdown+tex_math_single_backslash --to=latex -o review.tex review.md
tectonic review.tex
```

The Markdown, standalone LaTeX, rendered PDF, and BibTeX references are included. The manuscript links to the immutable source proof packets and exact scripts. Run each script from its proof folder with Node.js; finite replays are regression checks, not hypotheses of the theorems.

Internal review draft only. No arXiv or other external submission, historical priority claim, or formal proof certification. The exact asymptotic is not a formula for all slopes and budgets outside the stated conditions, and the separate greedy two-deletion conjecture is not resolved.
