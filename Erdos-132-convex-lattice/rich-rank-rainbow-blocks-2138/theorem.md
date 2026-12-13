# Simultaneous disjoint representatives of rich distance ranks

In a set $S$ of $n\ge5$ distinct planar points order the distinct positive distances $d_1>d_2>\cdots$. A rank $i$ is **rich** if more than $n$ unordered pairs realize $d_i$, and rare otherwise. The diameter $d_1$ is rare. Fix an integer $K\ge2$; requests through rank $K$ refer only to realized ranks. All edges chosen in a conclusion below are pairwise vertex-disjoint, also across the different ranks. A block at a rank means a specified number of edges at its length.

**A. Unconditional.** Suppose $n\ge3K(K+1)$. Fix **any** diameter pair in advance. It extends to a matching containing a representative of every rich rank through $K$. In fact put
$$
                h=\left\lfloor\frac{n-6K}{3K(K-1)}\right\rfloor\ge1.
$$
Every requested rich rank except possibly one can receive a block of $h$ edges, and even the exception gets one edge. The rich ranks may be processed in order of increasing individual maximum matching size, with arbitrary tie breaks; the only possible exception is the first.

**B. Necessary condition on a counterexample.** If at most one distance in $S$ is rare, put
$$
     M=\max\{K(K+1),34(K-1),85\},\qquad
     q=\left\lfloor\frac n{3M}\right\rfloor .
$$
There is a matching with **$q$ edges of every rank through $K$**, including the diameter. Here the diameter block is not prescribed. For $K\ge32$ the denominator is simply $3K(K+1)$. This is a conditional structural restriction, not a proof of the two-rare-distances conjecture.

## Matching budget and inputs

Let $\nu_i$ be the maximum size of a matching of length $d_i$ alone and $a$ the number of sites belonging to diameter pairs.

| Input | Scope used here | Consequence |
|---|---|---|
| [Individual matching bound, 2135, (1)–(2)](../individual-distance-rank-matchings-2135/theorem.md) | Any planar set; sum over rich ranks only | Inequality (1) below |
| [Global thresholds, 1971, (1)](../global-rare-distance-thresholds-1971/theorem.md) | Every planar set with $n\ge5$; used only in B | $n<34a-37$ and $n<85\nu_1-37$ under B |

For the second row, the actual matching threshold in 1971 is $85\nu_1-53$ at odd $\nu_1$ and $85\nu_1-37$ at even $\nu_1$. Both give the indicated strict bound by contraposition.

List the rich ranks through $K$ as $i_1,\ldots,i_l$ with $\nu_{i_1}\le\cdots\le\nu_{i_l}$. Write $v_r=\nu_{i_r}$. For every $1\le r\le l$ the first input gives
$$
 (r-1)n+a+r
 \le 3\sum_{j=1}^r(i_j-1)\nu_{i_j}
 \le 3v_r G_r,\qquad
 G_r=\frac{r(2K-r-1)}{2}.                                   \tag{1}
$$
Indeed those $r$ lengths have at least $r(n+1)$ edges in total, their combined excess over the matching terms is at most $n-a$, and the largest possible sum of $r$ distinct integers in $[1,K-1]$ is $G_r$. A matching of size $v$ loses at most $z$ of its edges on forbidding $z$ sites. This simple transfer is used throughout.

## Proof of A

If $l=0$ there is nothing to add. A rich label distinct from the diameter always has an edge avoiding both prescribed endpoints. Otherwise among the $n-2$ remaining sites, at most two can meet both endpoints at that distance by circle intersection; the prescribed pair itself does not contribute. This gives at most $n$ edges. Choose one avoiding edge for the first rich rank.

At step $r\ge2$, the diameter, the first representative, and the preceding full blocks use $4+2(r-2)h$ sites. If fewer than $h$ edges of a maximum matching at the current rank are left, then
$$
       v_r\le (2r-3)h+3
            \le 2r+2(r-1)(h-1).
$$
For $2\le r\le K-1$,
$$
 \frac{2rG_r}{r-1}
 =\left(r+1+\frac1{r-1}\right)(2K-r-1)
 \le(r+2)(2K-r-1)\le K(K+1).
$$
The last difference is $(K-r-1)(K-r-2)\ge0$ for integer $r$. Also $2G_r\le K(K-1)$. Thus
$$
 \frac{3v_rG_r}{r-1}\le3K(K+1)+3(h-1)K(K-1)
                      =6K+3hK(K-1)\le n,
$$
contradicting (1). Taking the block and continuing proves A.

## Proof of B

If $q=0$ the claim is empty. For $n\ge5$ at least two distances are realized, so under B the first rich rank on our list exists. From (1) at $r=1$ and the second input,
$$
 v_1\ge\frac{a+1}{3(K-1)}>\frac{n}{102(K-1)}\ge q.
$$
Take $q$ edges at this rank first. A maximum diameter matching can then supply $q$ edges avoiding them because $\nu_1>n/85\ge3q$.

At the $r$th rich rank for $r\ge2$ we have used $2rq$ sites. It suffices to have $v_r\ge(2r+1)q$. To see this, note
$$
 \frac{(2r+1)G_r}{r-1}
 =\left(r+\frac32+\frac{3}{2(r-1)}\right)(2K-r-1)\le M .
$$
For $r\ge4$ the first factor is at most $r+2$, as needed by A's quadratic inequality. At $r=2,3$ the products are $5(2K-3)$ and $21(2K-4)/4$, both at most $34(K-1)$. Hence $3(2r+1)qG_r\le(r-1)n$, and (1) gives the claim. This proves B.

## Localization and scope

For context see [Erdős, Lovász and Vesztergombi on the graph of large distances](https://users.renyi.hu/~p_erdos/1989-22.pdf) and the convex-layer convention in [Clemen, Dumitrescu and Liu](https://arxiv.org/pdf/2505.04283v5). The following elementary observation is only an interpretation. Peel convex hull vertices iteratively, starting at depth one. For every pair of rank $i$ its endpoint depths $u,v$ obey $u+v\le i+1$. In fact a point of depth $u>1$ is a nontrivial convex combination of vertices of layer $u-1$; strict convexity of squared distance to the other endpoint gives a replacing vertex strictly farther away. Repeat to depth one, then do the same with the other endpoint. The $u+v-2$ strict increases require that many distinct larger distances. Thus all requested edges lie within the first $K$ layers, with at least one end of each in the first $\lfloor(K+1)/2\rfloor$ layers. No novelty claim for the layer observation or optimality claim for the constants is made.
