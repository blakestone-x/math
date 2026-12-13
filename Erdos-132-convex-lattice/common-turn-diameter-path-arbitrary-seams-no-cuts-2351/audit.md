# Independent audit of the arbitrary-seam common-turn theorem

**PASS on the exact 2351 source below.** Internal nonauthor audit, not external peer review or machine formalization. I did not contribute code or proof to this packet. I independently reviewed its full-seam predecessor and checked that the [cited 2347 theorem](https://github.com/blakestone-x/math/blob/3b490196b131baea917787ae852711db0ec807ad/Erdos-132-convex-lattice/common-turn-diameter-path-all-seams-no-cuts-all-orders-2347/theorem.md) is byte-identical to that reviewed version. I also checked the [2333 comparison and band hypotheses](https://github.com/blakestone-x/math/blob/30f22a5fd706a619ae85b01a107706c01e355b64/Erdos-132-convex-lattice/common-turn-diameter-chain-distance-amplification-2333/theorem.md). This proof drops the seam occupancy assumption, not the single-path, common-turn, marked three-step chord, no-cut, scale or angle assumptions.

SHA-256 in alphabetic concatenation order:

    replay.txt   af689d2aaa03c4c6e11e93e2a76f2e776fe1e063575bfaa2462c978863ddf687
    theorem.md   ce6031e3842eb69f791e8108e333ded0a9476aecbc13271dbaf5d85ca314fbd6
    verify.py    06e22c576cdc8b2d537e0950b5f9a6a3a52b840ac334b930f9f047e90df9ee8e
    aggregate    9d0f123365db8ee615e8c9290889abdd1c526177c85b2651242d19bd5c8b0dce

The author diagnostic gave an exact replay match.

## Exceptional endpoints and pin counts

The first three actives surround the origin strictly. The parity runs between index zero and the smallest odd index in circular order give precisely the two exceptional gaps. Their midpoints are opposite for even $L$ and separated by $\pi-\theta$ for odd $L$. The radial endpoint increases with gap half-width $b$, since the disk equation $r^2+2\rho r\cos b+R=1$ has positive radial derivative there. At even $L$ the larger half-width exceeds $3\theta$ and $r(3\theta)=\rho$ by the marked three-step chord; the other radius exceeds $1-\rho$. At odd $L$ substituting $\rho/D$ in that equation gives the threshold
$$
 \sin^2(b/2)>\frac{(D-1)(D^2+3D+1)}{4D^2}.
$$
The ratio to $\sin^2\phi$ is compared with $D+3+D^{-1}$ as claimed: $11\phi/4<\pi/6$ and $(11\sqrt3/8)^2>28/25+4$. Thus in each parity the two exceptional doubles would be more than one apart. Hence $h\le1$.

With $L-3$ unit path chords and no unit between isolates, richness gives $i\le a+h-4$, so $a\ge3$. A shift of at least three steps exists in one direction from each interior index even at $L=6$. The third rank of the original set is therefore at least $B$. The four boundary indices are distinct; precisely their occupied members lose a mixed shift. Thus there are $2a-p$ mixed pairs at $B$. Writing $z=4-p$ for the number absent among those four indices gives $r_0\le z\le r$, $r_0\le2$ and $z\le4$, whence $\Delta=z+r_0\le\min(2r,r+2,6)$.

For the $d$-junctions the strict interpolation margin is $(D^2-2R)(\eta-x_0)>0$, since $D^{-2}>f(x_0)$ and $d>1/D$. This excludes every isolate contact at $d$ with a seam junction of $K_d$, even a virtual one. The new point about the virtual unit junctions also checks out. If an isolate sees $P_j$ below one, both $P_j$ and the origin are within $d$ and the origin strictly so. Otherwise the isolate lies on the unit arc supported there. For $2\le j\le L-3$ its bounding points are the potential copies at $j-1,j+1$; their distances to $X_j$ equal $E<B$. Short-arc clipping gives strict inclusion, with no need for either bounding copy or $X_j$ to be a site. The two centers of clipping differ since $t>0$.

Counting only missing brackets that can matter, there are $2-h+r_0$ possible exposed unit endpoints. They give at most two incident singles each; adjoining $h$ exceptional doubles and $2-r_0$ actual outer copies yields $6-h+r_0$ nonpin candidates. This remains an upper bound if one arc loses both ends. For a pin on a $K_d$ arc, both seam ends are protected even without any actual copy. Only the $4-2y$ terminal extremes can add singly contacting pins to the isolate graph. With no cuts, all isolate ties at $d$ form a diameter graph on the participating vertices. The first count adds $i-k$ possible pins to the nonpins and at most $i+k+2$ active-pin edges. The second adds $i_0+y+4-2y$ possible pins and exactly $i-i_0+k+y$ active-pin edges. These reproduce (5) and (6) at the original population.

## Two third-rank branches

A terminal single cannot tie both active neighbors: equating their angular distances gives $b-\theta>\theta$, where the seam neighbor is already strictly below $B$. The exceptional double itself is beyond this threshold at both incident ends. A nonterminal double contact of a single requires offset zero, at most one per support. If $d>B$ and no such double contact occurs, $2i+8-h+r_0+s-N\le4-h+r_0-L\le0$. If one occurs, the strict comparison (8) follows from
$$
D\left((D+1)(2-7(D-1)/(3D))-(2/D-1)(3D+1)\right)
=(D-1)(8D-1)/3>0.
$$
Here $\rho\ge D/2$ and $t<2(D-1)/\sqrt3$ give strict lower control of $\gamma$. Every potential unit seam is now a strict bracket. Replacing the nonpin count by $4-h$ pays for the at most $L-4$ extra active-single pairs with a margin of at least $2+h$.

For $d=B$ an open nonterminal single would create a forbidden length between $d$ and one. On the terminal arcs the possible offset starts at $\theta$. Across the exceptional gap the squared distance increases strictly because $r'/r<\tan\beta<\cot(b-\beta)$. Thus at most eight active-single pairs count in total, not eight extra **sites**. With the mixed count $2a-p$, the two upper bounds for $F$ and $i\le a+h-4$ give
$$
 N\le4L-5+h-4r+\Delta\le4L-2-3r,\qquad
 s\le k+11-2h-r+\Delta.
$$
No missing junction has been added to $N$.

## Missing bands and the resonance threshold

The mixed distances include $M_0$ from any occupied index. Starting at one of the two extreme occupied indices realizes shifts up to $L-2-\min(u,v)$, since the nearer endpoint loss on that side is $\min(u,v)$ and $u+v\le r$. Thus at most $\lfloor r/2\rfloor$ mixed indices are lost. Positive differences from the first occupied index retain $a-1$ distinct copy-copy *indices* among $1,\ldots,L-3$, allowing a loss of at most $r$, including a possible loss of index one. Active indices are unchanged. Distinct lost numerical values inject into lost slots even if their full-model multiplicities were larger than one. In particular subtracting $\delta=\lfloor3r/2\rfloor$ is safe **after** applying the full odd-angle minimum formula.

The small and nonresonant full-model bounds are at least $2L-3$, so $2(b_0-\delta)+4$ covers the upper bound on $N$. In the remaining odd case, put $g=Q-L\ge4$. If the threshold is insufficient then
$$
N\ge3(Q-1)-2\delta+1,\quad
s\ge3g+6+2r-2\delta-2h,\quad
k\ge3g-5+(r\bmod2)-\Delta\ge1.
$$
The last inequality still gives **one actual pin** when $g=4$, $r$ even and $\Delta=6$. The choice of pin is free; it need not match an occupied unit seam. Every location admits shifts through $\lfloor L/2\rfloor$ along one direction. Comparing with the full model, $T_j^2-C_j^2$ interpolates between $u^2$ and $B^2-E^2$, both positive, and $T_j^2-M_j^2<0$ by the $s_4$ bound. These are comparisons of numbers, not occupancy assumptions. A reflected odd-angle index repeats only the same band entries. The new values are strictly inside distinct bands other than band three, so none overlaps even a *missing* model label. They add $\lfloor L/2\rfloor-3$ distinct lows beyond the retained ones. The new threshold exceeds the population upper bound by at least $3g-8>0$, proving the scoped conclusion.

## Reproduction

Run the [independent calculation](independent.py) with assertions via `python3 -IB independent.py | cmp - independent.txt`. It uses bitsets of actual pair separations, and separately maps unions of those bitsets into phase classes modulo odd $Q$. Across the 261,155 masks with at least three occupied indices for $6\le L\le19$, it checks 2,177,890 folded slot counts. It also reconstructs 1,302,936 original populations, checking 1,361,260 resonant endpoint states, of which 381,960 require the radial-site check. These are diagnostics, not a finite cutoff for the analytic proof.
