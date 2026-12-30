# Rational cycles of reversible quadratic Hénon maps

**Result.** For both signs in $H_{\delta,t}(x,y)=(y,-\delta x+y^2+t)$, write $t=-a/B^2$ in reduced form when rational periodic points exist. Every rational periodic coordinate has denominator $B$. If the maximum absolute scaled coordinate $M$ exceeds $6B^2$, every periodic orbit is one of ten explicit affine words, independent of $B$. All such periods are at most four. In particular this applies to every orbit whenever $t<-36B^2-12B$.

For each prescribed $B$, the remaining cases are reduced to the explicit finite box $|a|\le36B^4+12B^3$, $|Bx_i|\le6B^2$. This is an exact finite reduction, not a computational assertion that the entire conjecture has already been checked for all denominators.

An elementary companion bound for the total number of rational periodic points is $\min\{(8B+2)^2,100r_B(a)^2\}$, where $r_B(a)$ is the number of square roots of $a\bmod B$; hence at most $400\cdot4^{\omega(B)}$. The qualitative bad-prime-dependent boundedness is prior (Pezda 1994, explicitly cited by Ingram); no new qualitative or sharp-constant claim is made.

## Prior and scope

- [Krumm, arXiv:2612.45454v1](https://arxiv.org/abs/2612.45454v1), Section 3.1 and Theorems A/B: the negative-sign Ingram conjecture, exclusion of Galois-invariant period five (concurrent Shmalo result credited), and positive-sign exclusion of rational period eight. The present result concerns rational points only and does not settle unbounded denominators, arbitrary Galois-invariant cycles, or the full conjecture.
- [Ingram, arXiv:1111.3609](https://arxiv.org/abs/1111.3609), Lemma 7.2, Proposition 1.6 and Section 7: square denominator and height bounds, bounded-parameter checks, and a fixed-parameter finite algorithm.
- Pezda, *Cycles of polynomial mappings in several variables*, Manuscripta Math. 83 (1994), 279–289: qualitative boundedness cited by Ingram.
- [Ferudun, EulerSolve AMR-152-0049](https://eulersolve.org/papers/amr-152-0049/), unrefereed 2026 preprint: related short-period existence constructions. These, and Krumm's examples, are not claimed as new.

Rolling 90-day and older literature searches located the above related work but did not locate an equivalent universal fixed-denominator tail theorem. This is not an absolute priority guarantee.

## Files

- `manuscript.tex` / `manuscript.pdf`: proof and exact table.
- `check_tail.js`: exact six-symbol triple enumeration, with explicit table assertions.
- `check_tail_independent.py`: independent state-successor enumeration, with count assertion and printed exact rows.
- `VERIFICATION.md`: scope and independent analytical and computational review.

Run `node check_tail.js` and `python3 check_tail_independent.py`. Neither needs third-party packages.

**Complete integer-parameter companion:** [both-sign exact classification with sharp periodic-point maxima](Integral-Parameters-Complete-Classification/README.md).
