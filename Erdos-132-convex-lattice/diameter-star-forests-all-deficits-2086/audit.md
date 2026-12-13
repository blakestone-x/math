# Independent internal mathematical audit: star-forest synthesis (2086)

**Verdict: PASS** on theorem.md SHA-256
f5617b74a537541a0747fe0667c076522983088a9203cf163f5a60dcb49b2eb7.
I read the three referenced immutable GitHub versions and compared
the theorem bytes to the corresponding local reviewed packets:

* 2046 at 6093914190a20eb685762ac83acb88f01cc84946:
  4f25ff377ce65b08ff7523163c6aa77b5b9be5a5593c4a7aea3dbaaecdd85651.
* 2083 at f9930486f4ea30a6b5165c3af9e697f49f920ef7:
  0b1fdd418bc7dfa1be99a68079fefda72a7f8fdd2a79320684b5d7f74e452473.
* 2057 at e0373f02967c8bc4fedeecae2aa024596c1bd885:
  0b328dedd2e8d99c65974cd896834f445405cfb8697fbf6a9e537afa2781bce8.

## Geometry and pruning

In the closed upper half of the unit lens at a cut, replacing the
lower site by the farther cut endpoint can only increase both
absolute coordinate differences. Thus a diameter must cross the
axis. Every lens point projects between the endpoints and equality
requires that endpoint itself, so the crossing is inside the cut
segment. Cut endpoints have their own strict unit witnesses. The
cyclic cut and active order therefore holds even through adjacent
leaf blocks. Every other diameter or cut must split the pivot from
all its leaves and cannot end in an internal leaf gap. Keeping both
extreme leaves preserves the carrying gaps and the partition of
cuts, hence ℓ. The matching transversal has at least three lengths:
after the mate there are two successive nonmates on the strict
angular scan, the second distance strictly smaller than the first.

Fix a leaf interval and a site X distinct from its pivot U. Taking
scalar products from U gives
2 UX · UL ≥ |UX|² > 0 for every actual leaf L, so the interval
can indeed be unwrapped inside the open cosine semicircle. The
angular second derivative of the displayed squared distance is
strictly positive. Both endpoints are within one of X, even if X
itself is a leaf. Thus interior leaves have no unit contact.
A d-contact at an interior leaf forces a *strictly larger* distance
at one of its immediate angular neighbors, also for uneven angular
spacing. That neighbor must be an extreme at unit distance.
For either end the subtraction fixes 2wx = w² + 1 − d² < 2.
With y ≤ 0 this places X strictly outside the radius-D disk at U.
The remaining half-plane leaves at most one intersection, not two.
The test was for all original sites, hence the two-per-star loss
is valid simultaneously: adjacent pruned stars cause no extra
exception, and for three leaves one simply takes the union of two
tests at the same removed leaf. Duplicate counting could only
overestimate the loss.

## Literal retained ranks

No unit or cut is lost; every remaining active still has a diameter.
The retained unit count exceeds the smaller order. For d′ = d use
the literal low-deficit hypothesis at that rank or the matching
bound. For d′ < d the count at the old rank is zero. At the new
rank exactly the required sum estimates are supplied by the two
fork regimes, including equality, or the all-edge theorem. No
claim of preserving the low-deficit inequality at d′ is needed.
The pruned forest has b′ = 0, and restoring at most 2q pairs gives
2(n − u) − ℓ + 2q = 2n − ℓ − 2b. The unpruned high-deficit
branch is exactly 2046. The conclusion is conditional on μ(1) > n
for the sum and concerns whole star forests with h ≥ 4.

Signed: independent flagship reviewer, 2026-12-13.
This is internal analytic review, not external or formal verification.
