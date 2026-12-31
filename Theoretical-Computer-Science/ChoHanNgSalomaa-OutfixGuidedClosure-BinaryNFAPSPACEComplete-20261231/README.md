# Binary NFA outfix-guided closure is PSPACE-complete

Answers Cho–Han–Ng–Salomaa's explicit NFA complexity question in Section 6 of [Outfix-guided insertion (2017)](https://doi.org/10.1016/j.tcs.2017.03.040).

A binary-NFA universality reduction proves PSPACE-completeness, including the single-symbol outfix variant and both one-sided variants. The key witnesses are the host 1010 and donor 0w1, producing the forbidden word 10w10.

- [Proof](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Source and proof checks](VERIFICATION.md)
