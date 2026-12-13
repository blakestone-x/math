# Dense globally rare contacts at the ends of a strip

Let $S$ be $n$ distinct planar sites of minimum separation one contained in a closed strip of width $W\ge0$. Write $K=1+W$. A length is rare if realized by between one and $n$ unordered pairs of $S$.

**Theorem.** Suppose
$$
                              n\ge32K^{5/2}.
$$
There are disjoint sets $A,B\subseteq S$, each of size at least $n/(16K)$, such that **every** cross-pair has length occurring on fewer than $9n/10$ unordered pairs in the entire set. In particular:

* At least $n^2/(256K^2)$ unordered pairs have rare length.
* At least $n/(8K)$ pins each see at least $n/(32K^2)$ **distinct** globally rare lengths.

No assumption of a rectangular lattice, generic coordinates, or bounded strip length is made. This is a direct finite estimate; the powers and constants are not claimed optimal.

## 1. Two elementary capacities

Rotate and translate so the strip is $0\le y\le W$. At a site at height $y_0$ and a fixed length $H>0$, the possible targets in the closed right half-plane from that site lie on one arc of length
$$
 H\left(\arcsin\min(1,y_0/H)+\arcsin\min(1,(W-y_0)/H)\right)
                   \le\frac{\pi W}{2}.
$$
Indeed that semicircle is parametrized by angles from $-\pi/2$ to $\pi/2$ with monotone height, the pin lies **inside** the band, and $\arcsin z\le\pi z/2$ on $[0,1]$. By minimum separation successive sites along the arc need arc length at least one. Thus there are at most $1+\pi W/2\le 2K$ targets to the right, and likewise to the left. The full fixed-pin capacity is at most $2+\pi W\le\pi K$, even counting vertical targets twice.

Also, any part of the strip over a closed horizontal interval of length $l\ge0$ contains at most $4K(l+1)/\pi$ sites: disjoint open half-unit-radius disks fit into the expanded rectangle of sides $W+1$ and $l+1$. This includes a vertical segment and handles ties.

## 2. A core and its two tails

Order the sites by horizontal coordinate with arbitrary tie-breaking. Designate the first and last
$$
                         T=\left\lfloor n/(7K)\right\rfloor
$$
as the two tails, retaining all other sites as the core. Write $x_-,x_+$ for the least and greatest horizontal coordinates of the core, and $L=x_+-x_-$. The core contains at least $5n/7$ sites. By rectangle packing,
$$
 L\ge \frac{5\pi n}{28K}-1\ge \frac{n}{2K},
$$
where $n/K\ge32$ and $5\pi/28-1/32>1/2$.

Every length greater than $\sqrt{L^2+W^2}$ must touch one of the $2T$ tail sites. Its multiplicity is therefore at most
$$
                         2T\,\pi K\le (2\pi/7)n<9n/10.       \tag{1}
$$
This is a count on the full set; the core is only a reference set.

Use the end guard
$$
                        g=\frac{W^2}{4L}\le\frac{K^3}{2n}.
$$
Take $A$ to be the sites of the left tail with $x<x_--g$, and $B$ those of the right tail with $x>x_++g$. From each tail the discarded guard sites occupy a closed interval of length $g$, so they number at most
$$
              4K(g+1)/\pi\le 4K/3+2K^4/(3n).
$$
Consequently both $A$ and $B$ have size at least $n/(16K)$: indeed
$$
  1+4K/3+2K^4/(3n)
    \le (1+4/3+1/48)K^{3/2}
    < (9/112)\, n/K
    = n/(7K)-n/(16K).
$$
The initial one allows for rounding $T$.

Every cross-pair now has horizontal separation strictly exceeding $L+2g$, and
$$
                          (L+2g)^2=L^2+W^2+4g^2.
$$
Thus (1) applies, even when $W=g=0$. This proves the asserted complete cross-family and the pair count. At each of the $|A|+|B|$ pins the opposite family lies on a single side, giving at least $(n/(16K))/(2K)$ distinct lengths by the one-sided capacity. All of them satisfy the same full-set multiplicity bound. $\square$
