# Attaining every prescribed rank type

Use the hypotheses and notation of the [prefix theorem](theorem.md). Take any integer ranks $3\le j=j(n)=o(n)$. The following constructions have $\Delta=O(\sqrt n+j)$. They realize one occurrence at rank $j$, or any of these large multiplicities when the indicated lower bound on $j$ holds:
$$
 \begin{array}{c|c}
          j\text{ range} & m_j\\ \hline
          j\ge3 & 3n/14+O(\sqrt n+j)\\
          j\ge4 & 3n/7+O(\sqrt n+j)\\
          j\ge5 & 6n/7+O(\sqrt n+j).
 \end{array}
$$
In particular when $j=o(\sqrt n)$ the construction has $\Delta=O(\sqrt n)$.

## 1. Base levels

Start with the [even rings and triangular patch of 1863](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md) on $n+2b$ sites, with $0\le b\le j$ chosen below. Use its even $k=3(n+2b)/7+O(\sqrt{n+2b})$, $\theta=\pi/k$, and radii $R,r$. The outer angles are $2t\theta$, the inner angles $(2t+1)\theta$ for $0\le t<k$. We have $m\sim\theta/2$, and patch sites are in radius $o(1)$ around the center. In the notation of (3) of the prefix theorem the first five distinct lengths and counts are
$$
        \begin{array}{c|ccccc}
        \text{rank} & 1 & 2 & 3 & 4 & 5\\ \hline
        \text{length} & A_0 & A_1=T_0 & B_0 & B_1 & T_1\\
        \text{count} & k/2 & 3k & k/2 & k & 2k .
        \end{array}
$$
Indeed the three lists are decreasing over positive minor angles, and the displayed order follows from their fixed-index comparisons in the main proof, including $T_1>A_2$. Angular separations $\pi$ give $k/2$ antipodal pairs within a ring, and positive subantipodal separations give $k$ within a ring or $2k$ between rings. The patch does not intervene in any of these levels. Each ring site has at most a constant number of neighbors at each listed length and at $m$, uniformly in $n$.

## 2. Moving a level down the list

For the desired large count choose the base rank $s=3,4,5$, respectively, and take $b=j-s$. Write $z$ for the base length of rank $s$ and $z^-$ for the preceding length, so $z<z^-\le1$. No surgery is needed if $b=0$.

Otherwise mark $b$ outer rays at angles $4i\theta$, $0\le i<b$, with unit vectors $v_i$. Since $b=o(k)$ these form a vanishing arc well away from the opposite arc. For each $i$ remove the outer point on the opposite ray $-v_i$ and the two inner points at angular offsets $\pm\theta$ from that opposite ray. The triples are disjoint because successive marked rays have spacing $4\theta$, and none of the marked outer points $Rv_i$ is removed. Each of the first five levels loses only $O(b)=o(k)$ pairs, so all the levels survive. The minimum also survives, already from the patch. No other old distance can move above $z$ by the deletion.

Insert the $b$ points
$$
                   Z_i=-(z+\epsilon_i-R)v_i,
                    \qquad 0<\epsilon_i<z^--z .
$$
Choose the perturbations positive, sufficiently small and pairwise distinct. At $\epsilon_i=0$ the **unique** farthest old point from $Z_i$ is $Rv_i$ at distance $z$: it is the only outer site on that opposite direction, inner sites have smaller radius, and patch distances tend uniformly to $1/2$. For each finite $n$, continuity and finiteness preserve the strict bound $<z$ for all other old sites when the perturbations are sufficiently small. The marked farthest distance becomes $z+\epsilon_i$. These values are distinct from one another and lie strictly between old consecutive levels; no positive uniform lower bound on the sizes of the perturbations is needed.

All new radii tend uniformly to $1/2$. Distances from $Z_i$ to every remaining ring point exceed $m$, since the angular offset is at least $2\theta$ after the triple removal and
$$
              2\sqrt{r(z+\epsilon_i-R)}\sin\theta
                         \sim\theta>m\sim\theta/2 .
$$
Patch distances are also greater than $m$. Between new points the minor angles are at least $4\theta$ and at most $4b\theta=o(1)$ when $b\ge2$. Their mutual distances are thus at least $2\min_i|Z_i|\sin(2\theta)\sim2\theta>m$ and are uniformly $o(1)$, hence below $z$.

Consequently the only added pairs of length at least $z$ are exactly the $b$ marked pairs, all of different lengths strictly between $z$ and $z^-$. The base value $z$ now has rank $j$ with only $O(b)$ of its original pairs lost. There are $n+2b-3b+b=n$ sites. Counts at one and $m$ have fallen by at most $O(b)$; the 1863 lower bound on $n+2b$ sites gives the stated deficit.

## 3. A singleton

Instead use $s=3$ and $b=j-2$ in the same operation. The $b$ new levels in $(z,1)$ are precisely ranks $3,\ldots,j$, each with one occurrence. The same size and deficit accounting proves the claim. The construction range $j=o(n)$ does not enlarge the range of the universal upper theorem.
