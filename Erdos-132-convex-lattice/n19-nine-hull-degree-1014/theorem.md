# Nineteen points, exactly nine distances: hull and diameter-degree reductions

Let X be a hypothetical nineteen-point counterexample to Erdős–Pach132 with exactly nine positive distances. The diameter D is rare by the planar diameter-pair bound. Consequently every other distance occurs at least20 times. Since there are171 pairs in total, the number m_D of diameter pairs satisfies m_D<=11. No uniqueness of the diameter pair is assumed.

## Hull bound: h<=17

We use the precise Altman–Fishburn equality classification stated as Theorem9 on page7 of Amit–Claude, *The largest planar seven-distance sets*, v3,6 December2026, https://hexagonmath.org/pdf/2610.00534v3 . A convex h-gon has at least floor(h/2) distances; equality makes it regular for odd h, or regular/a regular(h+1)-gon minus one vertex for even h>=8.

If all19 points are strict hull vertices, the nine-distance equality classification gives R19. Every one of its nine distances occurs exactly19 times, so it is not a counterexample.

If h=18, its hull determines at least nine distances, hence exactly the nine distances of X. It is R18 or R19 with one vertex removed. Normalize the circumradius to1. The remaining point q is in the closed convex polygon and is not one of its vertices. Thus r=|q|<1. This remains true if q is on a polygon edge: every nonendpoint of a chord of the unit circle lies strictly inside the unit disk.

First suppose q is not the center. A circle about q intersects the hull circumcircle in at most two points. Its18 distances to hull vertices must therefore use all nine old lengths exactly twice.

For R18, the sum of its nine distinct squared chord lengths is20. The required sum from q is40, whereas the actual sum is18(1+r^2)<36. Contradiction.

For R19 minus vertex v0, the sum of its nine distinct squared chord lengths is19, giving required sum38. The actual sum is18(1+r^2)+2q·v0 <=18(1+r^2)+2r<38. Contradiction.

For q at the center, the radius1 is an old chord precisely when the polygon size is divisible by6, since1=2sin(pi*j/N) requires N=6j in the chord index range. It is not old for R19, so that case is impossible. For R18 it is old, and R18 plus its center is indeed a nineteen-point nine-distance configuration. Its antipodal distance has multiplicity9; its radius chord has multiplicity36 after adding the center; and the other seven chord lengths each have multiplicity18. It therefore has more than one rare distance and is not a counterexample.

This proves h<=17, including the center exception special to18 divisible by6.

## A general nine-distance saturation theorem

**Theorem.** Any planar set determining at most nine distances and having a vertex of diameter degree at least10 has at most11 points. In particular every nineteen-point nine-distance counterexample has maximum diameter degree at most9.

Normalize the diameter to1 and put its high-degree vertex at the origin. All its diameter neighbors lie on the unit circle and have pairwise distance at most1. They lie on a circular arc of angular span at most pi/3: relative to one neighbor, every other angle can be chosen in[-pi/3,pi/3]; the extreme two angles differ by at most2pi/3<pi, so their distance restriction forces their difference to be at most pi/3.

For k ordered distinct angles on this arc, chord length is strictly increasing with positive angular difference. The k-1 differences from the left endpoint are distinct. Thus k<=10. If k=10, the neighbors already determine at least nine lengths. There are at most nine lengths in the full set and the center-neighbor length1 is among them, so the neighbors determine exactly nine lengths and their largest chord is1. Their angular span is therefore pi/3.

The equality case of the elementary difference bound forces an arithmetic progression of angles. To see this, translate the ten angles so their minimum is0, and let their next member be a>0. The nine positive differences must be exactly the nine positive members of the angle set. Subtracting a from any nonzero member therefore gives another member or0. Iterating shows that every member is a multiple of a and that all preceding multiples occur. There are ten members, so they are0,a,...,9a. Hence a=pi/27.

The forced eleven-point core is the center plus the ten unit-circle points zeta^j, j=0,...,9, where zeta=exp(2pi*i/54). Its nine squared distances are2-zeta^j-zeta^-j for j=1,...,9, with the last equal to1.

## Exact finite-field saturation and lift

Any further point must use only these nine old distances. Select the first three arc vertices, which are noncollinear. Assign its three squared distances in all9^3=729 ways. Subtraction of circle equations gives a unique pair of coordinates in Q(zeta). Thus every possible added point is covered by these finitely many assignments, without guessing any new lengths.

Represent a plane point by circular coordinates(P,Q)=(z,conjugate(z)); squared distance to(a,b) is(P-a)(Q-b). Reduce zeta modulo109 to12, which has exact order54. The checker verifies that the nine old squared lengths have distinct nonzero residues, that the three-anchor determinant is invertible, and that the full forced core has exactly that nine-element residue spectrum.

The729 assignments leave only eight existing-core residues and no additional residue after checking distances to all eleven core sites. To justify discarding a residue equal to an existing core site, observe that each assigned old squared length must equal the corresponding true squared distance to that existing site: injectivity of the old spectrum together with zero proves this, or rules out an anchor collision. Uniqueness of the three-circle subtraction solution then identifies the actual point with that core site. Thus modular residue collisions cannot conceal an additional actual point.

Every further point would survive the modular necessary checks and would therefore be an existing point. The eleven-point core is saturated among all sets with at most nine distances. The result is independent of the nineteen-point multiplicity hypothesis and independent of every n18 forest/unique-diameter reduction.

Run `python degree10.py`. It prints p=109, primitive54th root12,729 trials,eight existing survivors,no additional site.

## Current scope

Proved for the nineteen-point nine-distance counterexample branch: h<=17, m_D<=11, maximum diameter degree<=9. No diameter forest or positive lower bound on diameter cover is claimed. In particular the n18 unique-diameter fact has not been transferred.
