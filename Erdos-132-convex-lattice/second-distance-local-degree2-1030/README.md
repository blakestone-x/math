# A degree-two constraint at diameter-inactive sites

## Abstract local theorem

Let X be a finite planar set whose two largest distinct distances are D>d. Let p and q be two distinct sites of X, both diameter-inactive (neither belongs to a pair at distance D). Then p has at most two distance-d neighbors that are diameter-active.

Consequently, if X has at least two nonextreme sites, every nonextreme site has distance-d degree at most two. In the n=19, h=6 branch this closes all sectors containing a nonextreme site with three or more d-neighbors. It does not close the full h=6 case and requires no classification of thirteen-point seven-distance sets, no forest assumption, and no Hall assumption.

## Proof

Translate p to the origin. Let N be its diameter-active distance-d neighbors. For u in N, |u|=d and |q-u|<=d, because q is diameter-inactive. Hence

    q dot u >= |q|²/2 > 0.

Thus all sites of N lie in a common open semicircle of the radius-d circle about p. Suppose there are three of them, A,B,C, in angular order in that semicircle. Write alpha and beta for the successive positive angular gaps A-to-B and B-to-C. Their sum is less than pi.

The chord AC is strictly longer than AB and BC, since chord length is strictly increasing with angular gap below pi. Thus neither AB nor BC can equal D. They are at most d, so

    0 < alpha <= pi/3,    0 < beta <= pi/3.

Since B is diameter-active, choose Q in X with |Q-B|=D. We have 0<rho=|Q-p|<=d: p is diameter-inactive, and Q=p would give |Q-B|=d.

First suppose both |Q-A| and |Q-C| are at most d. On the radius-d circle about p, membership in the radius-d disk about Q is exactly

    cos(theta-angle(Q)) >= rho/(2d) > 0.

It is therefore one connected closed arc of length strictly less than pi. Since it contains A and C, it contains their shorter connecting arc, and hence B. This contradicts |Q-B|=D>d.

Therefore at least one of |Q-A| and |Q-C| equals D. By symmetry assume |Q-A|=D. The perpendicular bisector of AB passes through p, so Q lies on the radial line through the midpoint of the short arc AB.

If Q is on the midpoint's positive ray, then

    |Q-A|² = d² + rho² - 2*d*rho*cos(alpha/2) < d²,

because rho<=d and cos(alpha/2)>=cos(pi/6)>1/2. This is impossible. Therefore Q is on the opposite ray. The angular offset of C from the short-arc midpoint of AB is

    gamma = alpha/2 + beta <= pi/2.

Consequently

    |Q-C|² = d² + rho² + 2*d*rho*cos(gamma) > d².

The only distance in X greater than d is D, so |Q-C|=D. The two distinct circles centered at p and Q, with radii d and D, now both contain A,B,C. Two distinct circles cannot have three intersection points. This contradiction proves |N|<=2.

## Nonextreme-site corollary

A farthest point from a fixed site must be a strict hull vertex, by strict convexity of squared Euclidean distance. In particular every diameter endpoint is a strict hull vertex, so nonextreme sites are diameter-inactive.

If a nonextreme p satisfies |p-u|=d and u were diameter-inactive, all distances from u would be at most d. Then p would be a farthest point from u, contradicting nonextremality. Therefore every d-neighbor of a nonextreme p is diameter-active.

If a second nonextreme q exists, the abstract theorem applies and bounds the entire d-degree of p by two. The h=6, n=19 case has thirteen nonextreme sites, so this hypothesis certainly holds. Nonextreme includes points on hull sides that are not strict vertices.

In particular no three hull sites can share a sole nonextreme d-neighbor. The degree-two conclusion is stronger than this sole-neighbor restriction and does not require the previously proved cover bound.

## Relation to earlier work

Katalin Vesztergombi, [On large distances in planar sets](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987), 191–198, already examines an inner point with at least three second-distance neighbors in the proof of the global multiplicity bound (pp. 192–194), including a circle-intersection contradiction. The present statement isolates an explicit two-inactive-site hypothesis and supplies the local proof above. No priority claim is made for the geometric idea or the exact formulation.

## Verification scope

The argument above is an elementary geometric proof. `verify.py` checks the exact squared-distance identities, the positivity decomposition, and the rational angle bounds used in it. It is an algebraic companion, not a formal proof-assistant verification or a numerical search. Run `python verify.py`.
