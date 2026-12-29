# Diagonal coverage in a four-ray Wythoff-like game

**Status:** complete resolution of the stated bijection conjecture, independently internally audited; not external peer review.

For nonnegative integer pairs (a,b) with a+b divisible by three, legal moves subtract positive integer multiples of (3,0), (0,3), (2,1), or (1,2). Let P be the normal-play losing positions. We prove that (a−2b)/3 is a bijection P → ℤ. Every negative value −m occurs by level (a+b)/3 ≤ 400000m.

[Original MathOverflow question 519988](https://mathoverflow.net/questions/519988/a-wythoff-like-game-are-all-negative-integers-attained), December 25, 2026: the author had proved injectivity and nonnegative coverage. The new proof proves the missing negative coverage via an outer-pair monotonicity lemma and contracting count. It also supplies a finite linear search bound.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [independent verification](VERIFICATION.md) · [exact Python check](check.py) and [output](check-output.txt).

No closed form, optimal search coefficient or Sprague–Grundy characterization is claimed. Priority search is bounded; no external acceptance claimed.
