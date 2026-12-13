# Independent review: 1953 V2, angular rigidity and the monotone open side

**PASS on §§1–3 except for the separately reviewed degree-one selection.** Exact files: theorem.md **ee980146ec9e66728eda807fe5e2c28de7c48d3c054016a771d098affd789ac5**, verify.py **91195438fa59dc162a83e7da28e3702a14665959cead56c8234f25dbe9d8ba4e**, replay.txt **f4a40d899624770cedcdd55c1cc978fa34c448c41c25b64c4a31332a95e69299**. The supplied cold verifier matched. I separately reached the same degree-one repair as the author, so this memo leaves that repair and the final rounding gate to a noncontributing referee. The initial draft's strict even bound for a single diameter is not used. This is an internal mathematical audit, not a formal or external verification.

## Two overlapping cuts and one choice of rotation

The calculation uses the *global* count of positive distances, so the cross table of either split has at most $L=u-1+s$ entries. Its dimensions both exceed $22s+6$. The chain hypothesis, reversing the first block, makes the table strictly increasing in either argument, with noncollinear triples by strict convex position. Thus 1933 (theorem SHA-256 **6252d4776ee5c93f4ee5e5faf6ee4f50af63de49ed89e257c54a345e91d5ce10**) places both entire blocks on concentric circles. Three fixed sites in each determine the same respective circles on moving the cut one place, so the transferred site forces equality.

One only uses the **first split's** step rotation for the stride count. Its inverse on the reversed first block becomes the forward step in original order, exactly the forward step of the second block. No step compatibility with the other split is assumed. On each block of $v$ sites the at least $v-3-3s>0$ good starts cover at least $v-1-3s$ strides, since the last start contributes two further stride indices above all the starts. This and the one untreated join give at most $6s+1$ bad strides.

## Off-circle test

An off-circle, noncentral $Z$ gives strictly positive distances to the chain and each length occurs at most twice there (distinct circle centers). The base pin supplies $u-1$ different positive lengths, so at most $2s$ indices go unmatched. The cyclic lift is directed with absolute span strictly below $2\pi$; either direction works. There are at most two interior turning positions. Deleting strides with an internal turn and cutting at turns on listed sites gives at most three strictly monotone runs, also if a deleted stride contained both turns. Each ordered matched pair of neighbors in a run has a nonzero signed index increment. The intervals of crossed output strides in a given run are disjoint, even with holes in the matches, by strict order of the matched indices. A turn shared by two runs shares a vertex, not an edge.

The respective debits are two turn strides, $4s$ incident to unmatched indices, $6s+1$ wrong input strides, at most $3(6s+1)$ touching wrong output strides and at most $3(u-2)/6$ with absolute output increment at least six. This leaves at least $u/2-28s-6\ge41$ eligible strides; ten signed choices force five different starts at the same signed increment.

I independently eliminated the output angle. For the chosen increment let $C=\cos(e\theta)$, $S'=\sin(e\theta)$, $c=\cos\theta$, $s'=\sin\theta$, and $b=\rho/r$. Necessarily $C\ne1$ since the output sites differ, and $s'\ne0$ by 1933. With homogeneous half-angle coordinates $(x:y)$ for each input phase, set
\[
 D=x^2+y^2,\quad X=aD+b(x^2-y^2),\qquad
 Y=aD+b(c(x^2-y^2)-2s'xy).
\]
Here $a=(1-b^2)/2$ and $X/D,Y/D$ are the two cosines required by the distance identities (4). Therefore
\[
    (CX-Y)^2+(S')^2(X^2-D^2)=0 .
\]
The sum of the $x^3y$ and $xy^3$ coefficients is $8a(C-1)b s'$, nonzero when $\rho\ne r$. This homogeneous quartic has at most four distinct real projective zeros, including a possible point at infinity. Thus five distinct input phases are impossible, also in the half-turn case $S'=0$. This confirms the manuscript's separate first-harmonic and invertible-matrix arguments without dividing by $S'$. In the latter, the first harmonics are indeed $2M^{\mathsf T}d$; the purely quadratic terms cannot contribute to them.

The possible center adds pairs only at the radius. Every other length has at most two partners per circle site, hence no more unordered pairs than the number of circle sites. The chain itself supplies many more than the three distinct lengths needed.

## General, not necessarily regular, side

The oriented-diameter lifting proof is valid: a decrease of second coordinates between two different rows gives $i<i'<j'<j<i+m$, so four distinct endpoints in nested rather than alternating order. This is excluded since the diagonal sum strictly exceeds the sum of two opposite sides in a strictly convex quadrilateral. Over a period ending at the translate of its initial pair, each step therefore costs at least one unit of a total increment $2m$.

Given the separately selected endpoint $X$ of cut degree one with mate $P$, the strict closed half-lens bound rules out every other unit neighbor on the same open side and every non-endpoint partner on the line. All chosen witnesses are on the opposite side or at $P$; any two are at distance at most one by that bound or the unit disk at $P$. Each chosen disk contains all listed points and both endpoints, and exposes its corresponding list point. Each added witness is itself exposed by its mate's disk on the whole set because the mate is not active. Thus adjoining it preserves the cyclic order of the list along the chosen arc, including the reversed comparison when the target is $X$ and its own witness is $P$.

In the paper's translated notation, a weak reversal would give $z=\alpha p+\beta v$ with $\alpha,\beta>0$, $\beta<1$ by the strict acute-angle ordering and perpendicular projection, and $\alpha+\beta>1$ by exposure. Combining the strict comparison $w\cdot(p-z)>0$ and the weak comparison $w\cdot(v-z)\ge0$ with weights $1-\beta,\beta$ yields $(1-\alpha-\beta) w\cdot p>0$, inconsistent with $|w-p|\le1=|p|$. This uses no polygon or regularity assumption.

## Diagnostics

Run **python3 -IB independent.py** and compare **independent.out**. The separate checker exercises 1,180 exact off-radius binary quartics (20 antipodal output jumps), 110,766 folded signed-match tests with turns on sites and between sites, and the loss endpoints. These diagnostics do not substitute for the general proof.
