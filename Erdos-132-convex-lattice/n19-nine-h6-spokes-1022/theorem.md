# Equal-radius boundary incidence bound

Let A be a finite set of a>=2 distinct plane points and r>0. Suppose a finite noncollinear set I is contained in K=intersection_{u in A} closed_disk(u,r). Let S be the number of sites p in I with |p-u|=r for at least one u in A, and let E count all such incidences. Then

    E <= S+a.

## Proof, including multiple contacts and inactive disks

The convex body K has nonempty interior: it contains the nondegenerate triangle spanned by three points of I. For u in A, its contact set C_u=boundary_disk(u,r) intersect K is either empty, a single point, or one closed circular arc. To see connectedness, write a point on the circle as u+r w, |w|=1. Membership in the disk of any other center v is equivalent to

    w dot (v-u) >= |v-u|^2/(2r)>0.

Each condition restricts w to a closed arc of length strictly less than pi. If their intersection is nonempty, choose a common direction and unwrap around it; all arcs are intervals and their intersection is an interval. Thus C_u has the claimed form. Nonempty positive-length arcs have disjoint relative interiors, since two different equal-radius circles cannot coincide on an arc. They occur once each in the cyclic boundary of K; write b for their number. At least two positive arcs occur, since one full circle cannot lie inside a different disk of the same radius.

There are exactly b junctions between these positive arcs. A singleton contact C_u contributes its one label at one junction: it cannot occur in the interior of a positive arc, since the equal-radius circles would then have to be internally tangent with distinct centers, which is impossible. Let z be the number of singleton-contact disks, so b+z<=a.

At a junction carrying t singleton labels, the incidence multiplicity is 2+t. Its excess over one is 1+t. A point in an arc interior has incidence multiplicity one. Therefore the sum of (multiplicity-1) over all boundary junctions is b+z<=a. Summing only at the supported sites of I can only decrease that value. E-S<=a, proving the assertion.

## Application to n=19, exactly nine distances

Use the previously proved facts: every pair at the second-largest distance d with a nonextreme endpoint has its other endpoint among the diameter-active strict hull sites A; no pair of nonextreme sites has distance D or d; and the number S of d-supported nonextreme sites is at most13. All nonextreme sites lie in every radius-d disk centered at A, because they cannot participate in a diameter pair. If the nonextreme set I is noncollinear, its d-spoke count is at most13+a. Hence

    m_d <= 13+a+e_d(H),
    e_d(H) >= 7-a,

where e_d(H) counts hull-to-hull pairs at distance d, using m_d>=20.

For h=6 there are thirteen nonextreme sites, all six hull sites are diameter-active, and I is noncollinear: thirteen distinct collinear sites already determine at least twelve distances, contradicting nine distances. Consequently an h6 counterexample must have a hull-to-hull d pair. This closes the no-hull-d-edge sector only, not the general h6 case.

More sharply, let t be the number of the thirteen nonextreme sites with no d-spoke. Then S=13-t and

    e_d(H) >= t+1.

If e_d(H)=1, equality is necessary everywhere: t=0, S=13, E=19, m_d=20, every one of the six disks has nonempty contact with K, and every junction between its positive boundary arcs is an actual nonextreme site. This last equality characterization permits singleton-contact disks and does not assume generic intersection geometry.
