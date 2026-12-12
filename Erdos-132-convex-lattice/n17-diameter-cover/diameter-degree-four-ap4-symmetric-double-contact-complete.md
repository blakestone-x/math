# No symmetric double-contact crossing of an equally spaced four-anchor star extends to seventeen points

**Theorem.** In the seventeen-point degree-four case, suppose the four anchor rays have equal consecutive angle gaps. A true crossing \(PQ\) cannot simultaneously be reflected about the arc bisector and have both opposite extreme diameter contacts. This does not exclude asymmetric double contacts or symmetric crossings without both contacts.

The [middle-old](diameter-degree-four-ap4-symmetric-double-contact-middle-old.md) and [near-old](diameter-degree-four-ap4-symmetric-double-contact-near-old.md) arguments cover a nonunit arc incidence equal to an old chord. It remains to treat the case where all three nonunit incidences at each endpoint are novel.

## Four known anchor levels and a radial collision split

Use anchors at \(-3u,-u,u,3u\), \(0<u<\pi/18\), and coordinates \(P=(h,-1/2), Q=(h,1/2)\), \(h>0\). Write \(S_j=4\sin^2(ju)\) and \(F(\gamma)=5/4+h^2-2h\cos\gamma+\sin\gamma\). The identity \(F(3u)=1\) is
\[
 h^2-2h\cos3u+1/4+\sin3u=0 .
\]
The three other values \(F(-3u),F(-u),F(u)\) are distinct by monotonicity. They add three novel levels to \(S_1,S_2,S_3,1\), and the radial value \(h^2+1/4\) either coincides with one of these seven or completes an eight-label palette.

If there is a collision, the radial diameter is excluded by degree four, \(S_1<1/4\), and the [old \(S_2\) radius argument](diameter-degree-four-ap4-old-radial-s2.md) applies without assuming any particular novel pattern. Thus the collision is either with \(S_3\) or with some \(F(\gamma)\) for \(\gamma=-3u,-u,u\). The first condition gives \(h=(S_3+\sin3u)/(2\cos3u)\) after substituting the contact equation; the other three give \(h=(1+\sin\gamma)/(2\cos\gamma)\). For each rational expression, factor the numerator of the contact equation and retain every exact phase factor with a root in \(0<t<9/100\), where \(t=\tan(u/2)\). Exclude any \(S_3=1\) factor as outside the strict anchor span. Each of the four collision rows has one remaining factor, but exact computation gives just six distinct support lengths in each of those fields. This contradicts the assumption of three distinct novel arc levels. No sign or realization claim about those six-label fields is needed.

## The complete eight-label palette

Assume instead the radial value is distinct. The eight distances for any extension are already known from the seven references. Let \(C=\cos3u\), \(B=1/4+\sin3u\), and work in \(\mathbb Q(t)[h]/(h^2-2Ch+B)\). The checker verifies that \(C^2-B\) is not a square by an odd irreducible valuation, so this is a quadratic field and the norm of \(a+bh\) is \(a^2+2Cab+Bb^2\).

Enumerate the \(8^3=512\) squared-radius assignments to the first three noncollinear anchors. Solve their difference equations using the rational anchor coordinates. The un-subtracted first equation is a necessary equality in the quadratic field, and its norm gives a polynomial in \(t\). For an identity row, use a reference where none of the eight palette differences is identically zero; try all eight norms at that reference. If every reference has some identity label, retain the row without exclusions. Factor and count real roots in the overinclusive interval \(0<t<9/100\). For each phase factor, use the original equations and require a **common** \(h\) for every reference. A nontrivial linear equality gives \(h=-a/b\) in the phase field, which is checked against the exact contact quadratic; all such quotients must agree. An all-wildcard reference imposes no restriction. Also test that the eight palette labels are distinct at any retained \(h\), and reject factors with \(S_3=1\).

Exact replay checks 425 phase-factor trials, rejects 61 by the strict-span condition alone, and leaves **zero** compatible assignments for an eighth point. This covers the full eight-label case without fixing a physical phase or assuming measured coordinates.

Together with the two nonunit-old packets, this proves the theorem.

**Replay.** Python 3 and SymPy:
`python diameter-degree-four-ap4-symmetric-double-contact-seven-labels.py | diff -u diameter-degree-four-ap4-symmetric-double-contact-seven-labels-replay.txt -`
and `python diameter-degree-four-ap4-symmetric-double-contact-eight-labels.py | diff -u diameter-degree-four-ap4-symmetric-double-contact-eight-labels-replay.txt -`.
