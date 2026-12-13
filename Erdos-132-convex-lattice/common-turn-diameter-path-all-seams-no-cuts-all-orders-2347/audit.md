# Independent audit: a common-turn path with every seam occupied, no cuts

**PASS for the exact 2347 source below.** Internal nonauthor review, not external peer review or formal verification. I contributed no proof or code to this packet. I checked the analytic arguments against [2333 at the cited revision](https://github.com/blakestone-x/math/blob/30f22a5fd706a619ae85b01a107706c01e355b64/Erdos-132-convex-lattice/common-turn-diameter-chain-distance-amplification-2333/theorem.md), and independently rebuilt the support, resonance and example calculations. This audit makes no assertion about a path with missing witnesses, unit cuts, or an angle outside the stated range.

SHA-256 in alphabetic concatenation order:

    replay.txt   7a5a32a0e6edbd248711f2d3248218c52ed1470fb9bfb499be7e1fce6c490ece
    theorem.md   b13362cb95bcae46da6e0aeaad87ea661881f79e75dff7fd80c9beab93288987
    verify.py    3dd7e0245e4bddf4c0798f42e312770fa9bcd5daf221f225cb1225357f378239
    aggregate    c05cd90b155107d826c8f1d7f2d654ca5499f2c95fb32da93acebfd2e8733eee

The supplied Python replay matched byte for byte with assertions enabled.

## Supports and original-site counts

The common-turn identity and the full list of mixed chords in 2333 apply directly, without its auxiliary assumption used to deduce an angle bound from another component. Here the angle bound is explicit. In particular the largest active chord below one is strictly smaller than $C_1=\gamma D$ by 2333 §4; $C_1^2=B^2-(1+\gamma)t^2$. Each unit seam witness is the radial inner choice, not a second active site. All the mixed shifts by three are real and each is counted once with the witness distinguished.

Following the circle from index zero gives the odd indices in decreasing order and then the positive even indices in decreasing order. The two parity transitions give precisely the two exceptional gaps, with four distinct terminal supports. For either radius the origin is interior to every active disk. Along a ray the farthest centers are those angularly nearest the opposite ray, giving exactly single arcs and the indicated double junctions. Each arc lies on the short branch: clipping its circle by even one other equal-radius active disk gives an interval shorter than a semicircle. Thus clipping by an isolate disk containing two arc points puts the intervening open arc in the strict interior: its dot-product threshold is positive for a radius $d<1$ on the unit circle and also for equal radii at distinct centers on the $d$ circle. A concentric smaller disk contains no arc point.

The radius bound on an isolate follows by taking the convex combination of the disk squares from the first three actives, whose three central gaps are below $\pi$. At a seam, $f'(x)=D^2-2R+2Rx>0$. With $x_0=(1-2R)/(D^2-2R)$, I get $1-x_0=(D-1)(3D+1)/D^2$ and
$$D^{-2}-f(x_0)=(D-1)^2(1+D-D^2)/D^2>0.$$
Hence $\eta>x_0$. The strict slack of the interpolated upper square below $d^2$ is $(D^2-2R)(\eta-x_0)>0$. This works for virtual seam points even opposite a unit contact and at $d=B$.

At a terminal support the two next angular distances are $2\theta+\beta$ and $2b-\beta$, both in $(0,\pi)$ for an open-arc point. Equality forces $\beta=b-\theta>\theta$. The deficit in the square to the seam neighbor is $4\rho r\sin\theta\sin(\theta+\beta)$, already $1-B^2$ at $\beta=\theta$ and strictly increasing thereafter since $\theta+b<\pi/2$. The same comparison on both sides excludes exceptional doubles. At an interior support a tie instead needs offset zero, unique per support. If $d=B$, the admissible open terminal arc starts at $\theta$; the distance across the exceptional gap then strictly increases, since $r'/r<\tan\beta<\cot(b-\beta)$. Thus there are at most two active-single pairs per terminal support at equality, and none at interior supports there.

Using $L-3$ active units and two contacts on each of $L-2+h$ doubles, unit richness is exactly $i\le L-6+h$. No-cut is essential to apply the diameter bound on isolate subgraphs. An isolate partner of a witness $X_j$ at $d$ must see $P_j$ at one, by strict interpolation from $|T|^2\le1-R<d^2$. Thus only the terminal two witnesses can contribute: the two bounding witnesses of an interior support see $X_j$ below $d$, and any open single there is clipped. The terminal singles contribute at most $4-2h$ sites. With $i_0$ unsupported at both levels and $y$ exceptional pin doubles, the active-pin count is $i-i_0+k+y$. At most $i-k+6-h$ sites can support an isolate pair at $d$; the diameter bound on those sites gives a combined bound $2i+8-h$. For $d>B$ the remaining count is at most $s+L-4$, giving $\mu(d)-N\le i+6-L-2h\le-h$.

For $d=B$ there are instead $2(L-4)$ mixed shifts and at most eight active-single pairs. Richness yields $N\le2L+2i+7-h\le4L-5+h$. Clipping on the inner boundary, with its virtual seam endpoints strictly within $d$ of every isolate, leaves at most $4-2y$ single-contact pins, $y$ exceptional double pins and $i_0$ zero-contact pins as isolate-pair endpoints. Combining with the nonpin endpoints and active-pin pairs gives $i+k+10-h$, hence $s\le k+11-2h$. Neither calculation changes the underlying population or distance rank.

## Lower ranks and the example

For $L=6$ use the ten actual entries of 2333 §2, not a nonexistent fourth witness-witness shift. For $L=7,8,9,10$ the initial full bands give 10, 13, 13, 16 entries, respectively. At seven add $s_5$ strictly between $s_4$ and $C_3$. At nine, $\pi/2>12.5\phi$ gives $\sin6\phi<\cos(6.5\phi)$; monotonicity of $\tan x/x$ and $6.5^2-5^2>5^2-3^2$ give $\cos(6.5\phi)/\cos5\phi<\cos5\phi/\cos3\phi<\gamma$. This separates the whole sixth band from the fifth, its sole possible overlap. At ten the seventh band is full and can meet only the sixth; their unequal maxima prohibit complete coincidence. All five lower counts suffice at $N\le4L-3$ by the pair count in 2333 §6. For $L\ge11$ the nonresonant lower bound $3L-14$ suffices.

When $Q$ is odd integral, fold the index phases modulo $Q$ in units of $2\theta$. Only indices summing to $Q$ can represent the same chord. The three available index ranges end at $L-1,L-2,L-3$, and after removing the two top ranks one obtains the stated sum of three minima minus two. The first insufficient order in the short-count branch is $3(Q-1)+1$; even at maximal $i$ this forces $s\ge3g+6-2h$ and so $k\ge3g-5\ge7$. An actual seam pin therefore exists. Whichever its interior index, the longer of its two path directions supplies every shift from 4 through $\lfloor L/2\rfloor$.

For each such shift, $T_j^2-C_j^2$ interpolates between $u^2>0$ and $B^2-C_1^2>0$. Also $u>t$ and $u+t<2\sqrt3(D-1)$ by rationalizing with $z<d$ and $d>1/D$. Since $s_4^2/\rho=8(D-1)\cos^2\theta\cos\phi>2\sqrt3(D-1)$ and the shift angles are at least $4\phi$, one gets $T_j<M_j$. The new values are strictly inside distinct full bands, none band three. An index reflected across $Q/2$ merely repeats existing entries. This adds $\lfloor L/2\rfloor-3$ values, raising the order threshold to at least $4L+3g-10>4L-3$. With both lower top ranks rich the new rare length must be below $d$.

For the illustrative family the seven added seam pins have distinct phases and smaller radius than every witness. Each contributes two and only two $B$ contacts, with no unit or diameter pair. The strict barrier also excludes pin-pin and witness-pin ties. Thus $N=2L+5,\ \mu(1)=3L-7>N$ for $L\ge13$, and $\mu(B)=2L+6=N+1$. This disproves a forced top-three witness in the stated class, not the two-rare conclusion.

## Reproduction

Run the [independent diagnostic](independent.py) with assertions via
`python3 -IB independent.py | cmp - independent.txt`.
It checks 656 terminal mask readings and 2,179,232 pin populations, and reconstructs 1,950 odd-angle cases via modular phases, including 30,680 possible pin placements in the 507 rows needing new bands. For $13\le L\le26$ it sets $\tan(\theta/2)=1/(3L)$, iterates the rational cosine recurrence, brackets both radial scales by rational bisection and checks all three layers. There are 1,596 layer-separation tests and 1,081,410 choices of the seven added indices. These are finite diagnostics; the proof for unbounded order is analytic.
