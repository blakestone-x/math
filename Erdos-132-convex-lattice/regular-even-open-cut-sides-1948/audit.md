# Independent mathematical review: open cut sides (1948)

**Final PASS, exact scope.** I reviewed theorem.md **52ff981013fed4d1af49c1ca13f770322c05047fa3bef5511ffc6fccd909d96b**, verify.py **a3681caf7152339a6768e71d4276d5589f32f7620670c2d026beb456910e7d57**, replay.txt **6e8b29ed1d5b09bb3f5963c08902df3990bb7436920a9029b3236e7345c893ec**. The cold run of the supplied checker reproduces replay.txt. This is an internal audit, not a formal proof or an external review.

## Inputs and pin

I applied only the contact count in §1 of corrected 1938 (theorem SHA-256 **e77a264172615f32fb305c45d8a2667307f2f5400bd5f1ca222b2632bc9c7d92**) and the two-list radial conclusion of 1933 (theorem SHA-256 **6252d4776ee5c93f4ee5e5faf6ee4f50af63de49ed89e257c54a345e91d5ce10**). The boundary alternative also uses the no-interior conclusion of 1921, checked against theorem.md Git blob **f85b9ef6e36a5243d2dc25d30a1a65b4eb1331a2**: here $2R\cos\theta<1$ follows from the increasing radius equation at $r=1/2$, and the contradiction supplies the strict unit count. A site of $B$ off the boundary must be a cut endpoint; if those do not exist and $i=0$, all sites outside $A$ lie on the boundary. Otherwise $i\ge1$ in this branch. The integer inequalities $2g>h+i$ and $h\ge3$ guarantee $g\ge2$ generally and $g\ge3$ in the second branch, including $h=3$.

All cut neighbors stay within one pair of opposite gaps. At most four boundary cut sites in that pair use the four available active contacts, and subtracting their degrees (at least one each) leaves capacity $2m+f-2\le4m$ for $m\ge1$ interior cut sites. In the other branch every nonempty productive cut graph has minimum degree one: positive degrees, with total strictly below twice its number of vertices.

## Angular order and strict comparison

For $XP$ horizontal the closed half-lens bound is strict because every remaining point has horizontal coordinate strictly between the cut endpoints. An axial third site is therefore at distance below one from every other site including $X,P$; no member of $A\cup B$ is lost to that line. The sides split every diameter. This argument concerns the two open sides, not an angular interval that might stop short of the desired list.

For List I all unit witnesses cover all list sites and both endpoints. After adding the chosen witness $T$ of the pin, another unit witness could fail only at an antipodal active pair; all active witnesses are on the opposite open side, excluding this. Retained cut sites cannot have $X$ as a mate. A mate can be $P$, and the argument uses only one copy when $T=P$. Every witness added as a hull point is a cut endpoint or active vertex, hence strictly exposed. For List II all the points used in ordering lie on the full strict hull. A target active vertex has an auxiliary *unit* witness at the point of radius $1-R$ toward its antipode, between zero and the antipode because $R>1/2$. Every nonactive site's disk covers that segment, and every active site is within one by the triangle inequality. The target alone need be on this auxiliary circle.

The pin, intermediates, target and its pin witness are in cyclic order, unchanged under reversing the two senses together. This also handles a reversed List I ending at $W=X$: its witness $Z=P$ is valid even when it coincides with $T$. All other list points are on the chosen open side, while $T$ is on the other side or at the terminal endpoint $P$. Strict exposure precludes collinear triples. In particular $w=\alpha p+\beta v$ with both coefficients positive. The pin disk forces $\angle(p,v)<\pi/2$. A weak reversal $|v|\ge|w|$ would then imply $\beta<1$ by perpendicular components. Exposure gives $\alpha+\beta>1$. The witness disk gives
\[
 2z\cdot(p-w)\ge |p|^2-|w|^2>0,\quad
 2z\cdot(v-w)\ge |v|^2-|w|^2\ge0.
\]
Multiplying by $1-\beta,\beta$ respectively and adding would imply $(1-\alpha-\beta)z\cdot p>0$, impossible since $|z-p|\le|p|$ implies $z\cdot p\ge0$. This verifies both strict inequalities without any assumption of equal radial lengths.

## Two full-list circle tests

From $s_++s_-=b-1-d$ and $s_\pm\le L-2$ one has $u\ge b+2-d-L$. There are at most $L-2$ lengths in either list, as all are strictly subunit. Thus $L-u-1<k+i+d-3$ and the integer upper bound for the surplus is $3k/2-1$. Substitution gives $u>88.5k+17$. For $u\ge44s+16$, both cuts after $\lfloor u/2\rfloor$ and one place later leave at least $22s+7$ positions on each side. Reversing the first block produces strict cross monotonicity; hence 1933 applies to all positions. Each pair of corresponding circles is fixed by at least three retained noncollinear sites, and the moving point then forces coincidence of the two concentric circles.

An interior $X$ precludes coincidence with any active support circle. Otherwise all other productive pairs retain one whole gap on each side, since $X,P$ sit in opposite open gaps on the strict hull. The own gap of $X$ and two such other gaps would all require one active support center, which cannot serve three different open gaps. Thus the retained noncuts cost at most $2h$ sites, because the opposite side has $h$ active vertices. With deletion of $X$ and addition of $h$ actives the second size exceeds $88k+16$ and its surplus is at most $2k$. The three distinct active sites needed to identify the diameter circle are present even at $h=3$. Only the pair of gaps containing $X,P$ could have lost any cut endpoints. A second productive pair supplies the contradiction.

## Diagnostics

Run **python3 -IB independent.py** and compare **independent.out**. The joint 1944/1948 review script uses two-dimensional Fourier–Motzkin elimination on 33,057 integer quadrilateral sectors, including 1,553 forbidden weak reversals, and checks 206,032 extremal two-split dimensions for 1948. These finite tests complement, not replace, the analytic proof.
