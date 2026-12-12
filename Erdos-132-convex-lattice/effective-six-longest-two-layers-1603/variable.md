# A variable-length sparse-anchor principle

This note uses the frame and circle estimates of [batch 1596, §§2–3](../effective-normalized-frames-and-ring-energy-1596/theorem.md). The point is to pay for a *list* of possible anchor lengths in the vector count instead of selecting one common length at the outset.

**Lemma.** Suppose $A$ has $n$ distinct planar points and at most $K\ge1$ positive distances occurring on at most $n$ unordered pairs. Let $P\subset A$ consist of $m$ points in strictly convex position. For each $i\in P$ there is a site $y_i\in A$ with $s_i=|i-y_i|>0$. There are at most $R$ distinct $s_i$. Assume that for every $i$ and half-open interval of length $s_i$, the number of $z\in P$ satisfying
$$
s_z\ge s_i,\qquad |i-z|\text{ in that interval}
$$
is at most $5b$. For $b,q,R\ge1$, we then have $m<n/q$ whenever
$$
n\ge \max(128K,\,2^{168}b^6 q^{18}R^6). \tag{V}
$$
The interval condition is one-sided in the scale: points carrying smaller anchors may be arbitrarily close.

**Proof.** Suppose $m\ge n/q$. The number of ordered $(i,z)$ with $s_z\ge s_i$ is at least $m^2/2$. Let $D_0$ be the realized distances together with zero, so $|D_0|\le n/2+K+1\le n$.

For each possible $s$ partition the nonnegative axis into half-open intervals of length $s$ starting at zero. Discard an eligible $(i,z)$ when the interval of $|i-z|$ for $s=s_i$, together with its two adjacent intervals (ignoring the missing one at zero), contains more than $60bq$ members of $D_0$. At most $n/(20bq)$ intervals fail for each $s$. Thus for each $i$ we discard at most $n/(4q)\le m/4$ choices, leaving at least $m^2/4$ pairs in total.

Let $h_i$ be the direct isometry sending $i,y_i$ to $(0,0),(s_i,0)$, and let $D_i$ be the images $h_i z$ for the retained $z$. For fixed $s_i$ and first distance $|i-z|$, the second distance $|y_i-z|$ lies in the three tested intervals by the triangle inequality. Each pair of distances gives at most two image points. Thus
$$
\Big|\bigcup_i D_i\Big|\le 120 R n b q \le Tm,\qquad T=2^7 R b q^2.
$$

Use the proof of [batch 1596, §3](../effective-normalized-frames-and-ring-energy-1596/theorem.md) with $\sum_i |D_i|\ge m^2/4$ instead of $m^2/2$. Explicitly the two Cauchy bounds become $m^3/(16T)$ and $m^4/(256T^2)$; if $M$ is the maximum number of points of $P$ on a circle the unchanged upper bound gives
$$
m^4/(256T^2)\le16m^{7/2}+2m^2M^2.
$$
We have $m\ge n/q\ge2^{26}T^4$ by (V). Thus the first right-hand term is at most $m^4/(512T^2)$ and $M\ge m/(32T)\ge n/(2^{12}Rbq^3)$. The circle estimate of batch 1596, §2 at $Q=2^{12}Rbq^3$ rules this out under exactly (V). $\square$

**Ordered-interval corollary.** Suppose a chain of sites in strictly convex position has consecutive forward steps with directions in an interval of width $\pi/3$. Select any collection of nontrivial intervals in the chain order whose interiors in *index space* are disjoint, allowing consecutive intervals to share one endpoint. Let each left endpoint be an owner $i$ and the right endpoint be $y_i$, and suppose their chord lengths lie in a list of size at most $R$. Then there are fewer than $n/q$ such intervals under (V) with $b=1$.

Indeed for fixed $i$, on each side the distance to $i$ grows by at least half the length traversed, by projecting each step onto the previous chord direction, or taking the first step at full length. Between two eligible owners $z,z'$ on the same side of $i$ the traversed length is at least the anchor length of the earlier owner in chain order, hence at least $s_i$. Therefore at most two such owners on either side lie in any given half-open distance interval of length $s_i$. Counting $i$ as well gives the required cap of five.
