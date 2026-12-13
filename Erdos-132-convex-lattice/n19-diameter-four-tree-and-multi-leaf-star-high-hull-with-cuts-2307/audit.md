# Independent mathematical review of 2307

**PASS on the exact three files.** Nineteen distinct sites, at least
twelve strict hull vertices and at least nine active endpoints, one
diameter-four tree (graph diameter four **edges**), a separate star
with at least two leaves, and at least one cut. The conclusion is
the stated disjunction: at least one of the unit and minimum lengths
is rare. This is an internal nonauthor check, not formal verification
or external peer review.

* theorem.md 422be7539d959528f30c469ac87b9f8eb69382ec4824cdce3ab15e8a97f89832
* verify.py 52e21fb704ce21c34e3716d56edc9c9f625c89b954bd9bbd914972bcd0fb0e79
* replay.txt 1b56ba2a9deab78fb8f502c303377d1ccbb0e2d4010d1b5993cd7e5000eb8b03

I did not contribute to the submitted proof or its code. Its author
confirmed no input from my own ten-hull or two-path research. They
identified their own narrower 2303 investigation as background; I
neither assumed nor used 2303. Both terminal arguments are explicit
and complete here.

## Geometric and citation checks

I checked the direct inputs at dbc4137f03d35c208495fb8eb2623bcbf4227971:
1960 (03b0a91b), 2234 (757631dc), 1030 (e2b3ec50), 2156 (18295b94),
2106 (2b5bf439) and 2221 mixed (3c56c36c), by git blob prefix.
Only the order argument at the beginning of 2234 §2 is needed:
crossing disjoint diameters, lexicographic order and the gaps of
the full row and column sets prove it without that paper's third-rank
restriction. The cut gives the two chains directly via 1960. The
same-side lens observation of 2156 §1 uses only the other component
and the unit-versus-diameter separation, not its pruning-credit
inequality. In particular every seam of the eight retained vertices
is strictly shorter than one. The pairwise bounds in 2106 §1 are
applied only before its extra assumption on leaf siblings.

A repeated-step interior letter occurs in just one diameter cell.
Removing all such letters shortens each maximal run to one step
and leaves the alternating paths, with the whole pivot list intact.
Conversely the pivot path extends at each end by one leaf (two leaves
at a singleton), and a longest path has no additional internal
vertices. The two pivot counts therefore really are three and one.
There are eight retained letters, not eight original actives. The
crossing test yields the stated induced three edges and hence
D≤2/√3<1.16. In each fan all the intermediate mates lie strictly
inside every unit disk centered at an isolate by short-arc clipping.
This does not erase any active marks from the count: the 1960
bound uses a=8+u and deficiency u on the *original* cells.

There are at least two isolates, so the degree bound in 1030 applies.
For each retained disk the certificate F violates exactly that disk
or is additionally tight at a second named center; the inequalities
follow from FZ²=(1−h)²D²+hVZ² and
FW²≤1−h+h²D². Entry from a common strict interior point yields
a positive arc. Thus each real double is at a transition between
successive retained disks. The four seams can contribute at most
four doubles; each occupied jump removes its two ordinary gaps
because both support segments would have to cross the cut. This
accounts for all actual supports and allows arbitrary numbers of cuts
initially, including disconnected cut cells.

## Counts and equality

The unit count is bounded by 17−u−i+r+s+o. Inserting s+o≤11−u−i−c
gives 2(u+i)≤8+r−c, hence i≤2. Without a selected seam,
u+i≤1−r, impossible. A selected span below one gives m<w by
the near intersection, since the opposite one is more than √3
from the pivot. Thus both components and the scale genuinely
satisfy case (a) of the mixed theorem. The cover correction on I
pays for its possible sole internal edge; every minimum edge from
an active to B is in a matching, with image supported only by its
mate(s). This excludes cuts and ordinary doubles from those images.

The original active minimum count is at most u+1−[h>0]:
between the leaf siblings in each of the four groups only consecutive
pairs on the short arc can be minimal. Thus q≥9−2i and
u+c+o≤2+i, whereas s≤4 gives o≥u+i−r−1. Subtracting gives
2u+c−r≤3. Since c≥2r and u,r≥1, equality requires u=r=1, c=2,
s=4, o=i−1, q=b−c−o, k=1 and both sibling credits. In particular
all four selected seams really are matched at their respective
unique pivots. No comparison between different short labels is needed.

The direct diagnostic and my independent run agree on 124 unit rows.
The two final populations have (i,b,o,q)=(1,9,0,7),(2,8,1,5).
Each permits exactly the ordered pendant distributions
(2,0,1,2), (1,0,2,2), (1,0,1,3). For both first rows of placements
the two original star leaves must be a minimum pair, giving shared
seam span m, whereas the nonleaf pair 45 has span >w. The originally
omitted leaf has not been ignored in counting those credits. For
the three-leaf star, both consecutive gaps must be minimum, making
the retained extreme chord at most 2m. Equal seam spans and the
signed squared-distance identity then give p≤8m², strictly below
√3m since m<w<√3/8, but p>√3m. I checked the identity by expanding
the bilinear coefficients, and the strict constants by squares.

I reran the author diagnostic byte-for-byte and separately generated
2,856 original run-length diagrams for all allowed u, both first-step
directions and both star orientations, checking mark upper bounds
before omitting leaves. The supplementary independent.py and
independent.txt reproduce that check and the count saturation;
run Python 3.8 or newer with assertions. No held input is needed.
