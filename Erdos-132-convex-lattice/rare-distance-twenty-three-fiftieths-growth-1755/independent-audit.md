# Independent transfer review: 23/50

**Verdict: pass.** This is a review of the classical mathematical
transfer, not a formal verification or independent external review.
It covers the asymptotic prefix estimate and the divergence of the
minimum rare-distance count divided by $n^{23/50}$, not any finite
threshold or a resolution of all sizes.

Source hashes (SHA-256):
```
5e9a3c613e6497d29fe369789abe265b684e2d6b6b17608b3e29cb5f1c286b18  theorem.md
ede32197b51a20b0cf8b0093283a76e812ae18ad303cc5adad30bfea089c1013  verify.py
6aa213fd576c6d66c0756ae54353b2a1cd7507ac9e5588558e446f6e28ab15b1  replay.txt
```
A fresh Python run with assertions matched the replay byte for byte.

## Checks of the inherited inputs

1. **Pool and displacement.** In 1703 §2 the degree choice,
   simultaneous direction choice and support-graph trimming use
   $H_0/D=O(L)$, not the old upper power on $J$. Circle deletion
   costs $o(n/L)$ and does not remove witnesses from the original
   support tests. Lemma 3's slope sandwich applies also after taking
   subsequences, using a nonviolating intervening point at gap
   $2B+2$. Positive scalar product of successive long increments
   gives the rank inequality of 1751. Its two parameters are
   $O(B)$; with at most $n$ distances its bound is
   $O(B+nB/\sqrt m)$. Dividing by $m$ gives at most
   $n^{-1/25+o(1)}$, sufficient for $\beta=1/30$.
   Smaller growing prefixes are within the theorem of 1740.

2. **Rebuilt shells.** The dyadic shell subset can have only
   $m'\gg n/L^7$ sites, rather than the stronger lower bound in
   the setup of 1712. The reconstruction in 1738 §2 is what
   justifies this: the group loss and steep losses use only
   $B=o(m')$, its active-column and packing bounds are inherited
   after rebuilding the groups, and the remaining $n/m'$ factors
   cost $n^{o(1)}$. In particular the upper size $n^{11/50}$,
   even rounded up, is eventually below $2^{-18}B$. In both
   rows $\zeta<\rho_-$, giving the ellipse weight cap $n^2$;
   $r=O(m')$ gives the radial cap $n^3$ with room.

   I recomputed the shell maxima by affine endpoint substitution.
   Write $x=\alpha-\zeta$, $u$ for the occupancy power,
   $v$ for the union power, $r$ for the radial frame power.
   The bounds imply $0\le v\le x/2$ and
   $1-x+v\le r\le1$. In the pulled-back radial comparison the
   total weight, maximum weight and target powers can be taken
   as $2r+1-u,u+v,2r+1-v$, respectively. For nonradial ellipses
   the point, total weight, maximum weight and target powers are
   $1+(\alpha+\zeta)/2,2+\zeta-u,u,2+\zeta$. Substitution at the
   endpoints of $u,v,r$, including the specified powers three
   and eleven of the first two radial ratios, gives the following
   maxima for extraction, radial, nonradial, respectively:
   ```
   13/250    -11/500   -31/25000    -47/200000
   11/50     -1/100    -9/20        -437/12500
   ```
   The coincidence cost in the upper row of occupancy is
   $3/4+23/50-1-11/50=-1/100$ as a power. Neither the old
   $\alpha$ nor the old numerical shell theorem has been assumed.

## The two distinct uses of terminal classes

3. **First restriction.** One pin from 1731 (3) requires at most
   $n^2$ frames, at most $n$ distances and the stated aggregate
   density, not injectivity of owners or a threshold above
   $2\sqrt m$. At density $\gg L^{-2}$ its count loss is at
   most $O(\eta L^2)$ and the new density is $\gg L^{-3}$.
   Under $\rho-e\ge\kappa$, trimming only if necessary to the
   largest $\lfloor n^\kappa\rfloor$ sets leaves frame count
   $n^{\kappa+o(1)}$, not merely a lower bound, without losing
   average density or increasing the union. The shell mass
   $o(n/L^6)$ is $o(dm)$ because $m\gg n/L$. Thus 1752
   (theorem hash
   `e07441437c7aa9c2dcb11bc3e1d36dba62b68fb646ca2643915ad522e825bf2c`)
   applies at $A=83/125,E=73/700,T=91/200,G=4957/10000$.
   In particular $T+2E-A=-3/7000$ and $S=A+T-1=119/1000$.
   Both strict epsilon inequalities in 1752 (4) check with the
   fixed $1/50000$. This excludes the equality case too.

4. **Second restriction.** Start again before that preliminary pin.
   If trimming to power $49/50$ is active then
   $49/50-2h=197/350>G$; otherwise the assumed $\rho-2e>G$
   gives the required strict margin directly. The resulting
   power $C$ is strictly below $2G$, so freezing at $n^G$
   costs at most twice the retained count in memberships.
   Deleting the associated coincidence points and upper shells
   costs $o(dm)$ per membership in a uniform upper bound.
   There are no marked incidences for this coincident cutoff.
   The first new pin therefore bounds every inverse class by
   $n^G$ by distinct preimages on one positive-radius circle;
   subsequent restrictions cannot increase the class sizes.
   This uses only §§1–2 of 1752, not its terminal theorem at
   these new exponents. Five pins suffice uniformly since
   $2e_5\le73/5600<1/60$. The loss in frame power is at most
   $2e-2e_5$, so after multiplying the motion bound by
   $n^{2e_5+o(1)}$ its right side tends to zero.

## Collision test and scope

5. Collinear extraction has $2\alpha-\sigma-1<0$ and
   $(\alpha-\sigma)/2<h$. For noncollinear triples the ordered
   normalized shape uses one orientation only in obtaining
   the motion restrictions. The dyadic count of each shape
   and record is taken before the orientation choice, hence
   $e\le\rho-\nu$; the short first-rank windows apply to the
   three fixed normalized noncollinear anchors. Returning to
   both orientations in the full layer preserves the bound
   $2D_*$ for each opposing shape and record. The first
   placement is fixed in 1745 (3), as needed for dimension three.
   The same-shape upper difference is $\nu-\kappa<0$.
   For each other term I used the piecewise affine envelope
   $\nu\le\min(\rho,(\rho+G)/2)$, obtaining the maxima
   $-52/125,-1/10000,-501/68750$. Strictness along the common
   limiting subsequence suffices; no uniform gap in the first
   difference is claimed. Finally two fixed sites guarantee
   the required prefix exists at the contradiction scale
   $O(n^{23/50})$, and each nonrare length contributes more
   than $n$ pairs. This gives the stated unrestricted corollary.
