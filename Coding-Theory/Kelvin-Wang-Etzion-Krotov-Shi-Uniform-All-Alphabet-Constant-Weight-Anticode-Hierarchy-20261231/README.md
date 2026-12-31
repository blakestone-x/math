# Exact nonbinary constant-weight anticode hierarchies, uniformly over all alphabets at large length

Let \(s=q-1\ge2\) be the number of nonzero symbols and \(M(n,w,D;s)\) the maximum size of a diameter-\(D\) anticode among length-\(n\), weight-\(w\) words in ordinary Hamming distance.

## Main result
For every fixed positive weight \(w\), set
\[
 C_w=(w+1)(2w^2)^w4^w w!,\qquad N_w=C_w^{w+1}+w^3+3w+1.
\]
For **every** length \(n\ge N_w\), **every** alphabet \(s\ge2\), and \(0\le D\le2w\),
\[
 \boxed{M(n,w,D;s)=\max_{\max(0,D-w)\le h\le\lfloor D/2\rfloor}
 \binom{n-w+h}{h}s^{D-h}.}
\]
The conclusion already holds when \(\min(n,s)>C_w\).

**Every original maximum anticode is canonical**, not merely every compressed one: choose a maximizing \(h\), a mandatory support core of \(w-h\) coordinates, prescribe the nonzero symbols at \(w-D+h\) of them, and leave the remaining chosen support symbols unrestricted. This gives an explicit answer in all relative growth regimes, with length threshold depending only on weight.

The proof uses a zero-preserving signed-pattern reduction, a bounded sunflower decomposition, and an inverse cross-compression argument.

## Further exact results
- Alphabet-independent weighted clique reduction on at most \(\binom nw2^w\) signed patterns, with polynomial weights. This represents all alphabet sizes by one finite polynomial envelope.
- For every \(D<w\), an explicit large-alphabet threshold guaranteeing the exact maximum \(s^D\) and exhaustive single-support structure.
- Alphabet-size monotonicity and strict persistence of extremizer structure after first equality; a linear alphabet threshold at diameter \(w-1\), without claiming universal MDS-CW existence.
- Diameter two: \(\max\{s^2,1+w(s-1),s(n-w+1)\}\), plus structural diameter-perfect code alternatives.
- Diameter three (\(n>w\ge3\), \(L=n-w+1\)):
\[
 \max\{s^3,\ s[1+(w-1)(s-1)],\ s^2L,\ s[(w-1)(s-1)+L],\
 w+1+2w(s-1),\ 3s^2\}.
\]
Both exact small-diameter formulas hold at every alphabet size and have matching constructions.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Pattern checker](verify-patterns.js) · [Diameter-three checker](verify-diameter-three.js) · [Sunflower containment checker](verify-sunflower.js)

## Prior and scope
Wang–Etzion–Krotov–Shi, [arXiv:2503.15116](https://arxiv.org/abs/2503.15116), already describe the canonical hierarchy and prove fixed-alphabet large-length extremality/uniqueness; we prove exact hierarchy maximality and all-original-extremizer classification uniformly over every alphabet at sufficiently large length. This addresses their Section 4 open maximality question in that uniform regime. We fully credit classical Kleitman/Frankl–Füredi/Ahlswede–Khachatrian canonical shifts, Shi–Xia–Krotov's prior fixed-length large-alphabet full-color lifting, Etzion's known diameter-perfect families and constructions, and related prior anticode work. Additional motivation: Etzion [arXiv:2109.00613](https://arxiv.org/abs/2109.00613), Section 7 Problem 9, and Wang–Li–Shi [arXiv:2612.48149v1](https://arxiv.org/abs/2612.48149v1), Question 5.5.

No claim to classify all anticodes at arbitrary small lengths and diameters, or all diameter-perfect codes across every parameter, or solve arbitrary-alphabet MDS/MOA-CW existence. Internally independently audited; external expert review and priority remain provisional.
