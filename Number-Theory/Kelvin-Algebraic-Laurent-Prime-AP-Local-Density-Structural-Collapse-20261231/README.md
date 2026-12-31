# Prime-plus-Laurent sequences: an exact local density dichotomy

**Scope:** arbitrary fixed finite signed mixtures of integral single-generator Laurent and polynomial sequences, including Fibonacci, Lucas, Pell, and polynomial functions of integer powers. All exponents are positive; optional pairwise distinctness. 

A finite modular test characterizes the arithmetic progressions in which the represented integers have relative lower density zero. In the zero case the count is only O(log^h X), even allowing arbitrary cancellations among h independently varying indices. In the positive case the lower density is at least a constant times the fraction of valid exponents in any frozen one-coordinate fiber; in particular at least c 2^{-Dr}, where r is the number of odd prime divisors of the progression modulus and D is the largest Laurent polynomial fiber-degree bound. Constants depend on fixed expressions, not the progression.

The main proof device is a uniform row-product estimate that handles large multiplicative orders without incorrectly dropping additive residue-count errors. An all-archimedean S-unit inequality supplies the cancellation-safe exceptional count.

**Structural scope clarification:** if an expression uses only one real algebraic generator and has rational values on every exponent in a fixed progression, the generator after taking a suitable power has degree at most two; it is a positive integer in the ordinary integral polynomial case, or a norm-one real quadratic unit in the unit Laurent case. Thus the arbitrary algebraic-degree formulation is not a theorem about genuinely independent multiple recurrence roots.

- [Manuscript](main.pdf) and [LaTeX source](main.tex)
- [Verification record](VERIFICATION.md)
- Exact quadratic modular diagnostics: `node verify.js`

### Prior and limits
Ballot–Luca already proved a global recurrence Romanoff theorem (Acta Arith. 161 (2013), 33–46, DOI 10.4064/aa161-1-3), including weighted maximum rank and row techniques. This result is a local quantitative arithmetic-progression theorem in the stated subclass, not a broader global positivity result. Wang arXiv:2506.12047v1 gives simultaneous Fibonacci/Lucas avoidance constructions; its uniqueness problem is open here. Chen–Li's 2025 Fibonacci minimum-modulus avoidance results are credited, with publisher abstract checked but full text unavailable. Evertse's S-unit theorem and Chen et al.'s sieve lemma are indispensable prior tools. The result was internally independently reviewed; external priority, acceptance, and peer review remain unestablished. No claim for general multiple-generator recurrences, repeated-root factors, sharpness of the exponent gap in degree>1, or exact empty progressions.

[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

[General integral recurrence follow-on](../Kelvin-Ballot-Luca-Romanoff-All-Integral-Linear-Recurrences-Global-Local-20261231/README.md) proves global positivity and local trichotomy for arbitrary root multiplicities with precise coprime-prime scope. The single-generator power bound in number of odd primes here remains stronger in its restricted class.
