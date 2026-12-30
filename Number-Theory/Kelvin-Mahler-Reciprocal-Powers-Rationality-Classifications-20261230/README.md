# Rationality obstructions for Mahler reciprocal powers

This manuscript gives exact rationality and transcendence classifications for specific first-order Mahler series and lacunary binary recurrence sums. It answers the three questions in Section 6 of [Mukhopadhyay, Rout and Srinivas, arXiv:2612.42003v1](https://arxiv.org/abs/2612.42003) in the stated distinct-real-root, nondegenerate setting.

## Results

1. If \(h(z)=z^J/H(z)\), \(H(0)=1\), \(\deg H\le J\), \(J\ge1\), then the normalized solution of \(F(z)-aF(z^d)=h(z)\), \(a\ne0\), \(d\ge2\), is rational exactly for \(d=2\), \(a=2\), \(H=1+z^J\); it is then \(F=z^J/(1-z^J)\).
2. For arbitrary complex \(b,c\), nonzero complex \(a\), integer \(d\ge2\), and \(m\ge3\), the Mahler series for \(h=(z/(1+bz+cz^2))^m\) is transcendental over \(\mathbb C(z)\).
3. For nondegenerate distinct-real-root binary integer recurrences, all reciprocal-power sums of the stated form, including shifted lacunary indices \(hd^k+\ell\) and nonzero algebraic coefficient recurrences with nonzero trailing coefficient, are transcendental for \(m\ge2\) except precisely the square case \(m=2,\ |B|=1,\ d=2,\ b=0,\ g_1\alpha^\ell=g_2\beta^\ell,\ a_k=\lambda4^k\) with nonzero algebraic \(\lambda\). The unshifted square exception and its explicit algebraic values are prior results of the source paper; the shifted condition and higher-power/dependent-integer completion are the new scope.

A coefficient recurrence with finite transient may be handled with the corresponding eventual equality in the exceptional case. A finitely supported coefficient sequence gives a finite algebraic sum and is excluded from the transcendence claim. No claim for repeated roots, complex equal-modulus roots, degenerate Binet forms, arbitrary coefficient sequences, or nonlacunary sums.

## Files and context

- manuscript.tex: complete mathematical proof.
- manuscript.pdf: typeset version.
- VERIFICATION.md: scope of analytical verification and prior-art comparison.

The proof combines a multiplicity-weighted pole bound with diagonalization of principal parts in logarithmic local coordinates. The source square classification, Binet representation, recurrence decomposition, pole-counting and Mahler specialization framework are prior. The general rational-solution algorithms of Chyzak–Dreyfus–Dumas–Mezzarobba and the discrete-residue methods of Arreche–Zhang are prior; this is an explicit family classification, not the first Mahler summability test. Nishioka (1997) and Kurosawa (2015) treat first-power reciprocal sums, including shifted indices or algebraic weights, and are credited separately. Three internal analytic reviews independently examined the proof. The manuscript uses substantial AI assistance, is not externally peer reviewed, and makes no claim of certified first priority.