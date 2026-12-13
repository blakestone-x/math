# Stability for rare distances on growing concentric shells when $k^7=o(n)$

Let $P$ be $n$ distinct planar sites on $k$ occupied positive radii about a fixed point $O$, with $O$ itself optional. Write $m_i$ for the shell populations, $N=\sum_i m_i=n-\mathbf1_{O\in P}$, $D$ for the number of distinct positive distances and $K$ for the number occurring on at most $n$ unordered pairs. Put
$$
 M=N/k,\qquad L=(k+1)N/4,\qquad J=\binom{k+1}2,\qquad
 B_k=24\binom J2+k+1.
$$
The word *label* will mean a pair of shell indices $ij$ with $i\le j$, not a distance value. A length can occur for several labels.

**Theorem.** All the conclusions of the [growing-shell stability theorem, 1815](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/growing-concentric-shell-extremizers-1815/theorem.md) remain valid with its growth hypothesis $k\to\infty,\ k^{15}=o(n)$ replaced by
$$
                       k\longrightarrow\infty,\qquad k^7=o(n).        \tag{1}
$$
There is no initial condition on populations, spacings or ratios of radii.

Here are the conclusions explicitly. Let $\mathcal H$ be the subgroup of order $H$ of the angle circle $\mathbb T=\mathbb R/(2\pi\mathbb Z)$. After one overall choice of angular origin, call $\mathcal H$ and $\pi/H+\mathcal H$ the aligned grids. A shell is good if it is contained in one such grid and more than half full. Write $d=\sum_{\rm good}(H-m_i)$, and on each remaining shell $j$ let $U_j$ count the distinct cosets of $\mathcal H$ occupied by its angles **or their negatives**, counting a coset only once.

* For fixed $C\ge0$, if $K\le L+Cn$, there is a choice of grids with $H\sim M$, all but $O_C(1)$ shells good, $d=O_C(H)$ and $\sum_{\rm not\ good}U_j=O_C(1)$. Conversely these bounds imply $K=L+O(n)$ with constants depending on the structural bounds. In this regime
$$
 \begin{aligned}
   D-K&=O_C(k^4),\\
   K-L&=\frac n4\left[\frac dH+
      \sum_{\rm not\ good}\left(2U_j-1-\frac{m_j}{H}\right)\right]
                          +O_C(n/k).                           \tag{2}
 \end{aligned}
$$
* For fixed $\varepsilon>0$, if $K-L\le(1/4-\varepsilon)n$ then every shell is in an aligned grid, and at most one is at most half full. One has
$$
     \frac{k-1}{4}(kH-N)-B_k
       \le K-L\le D-L\le\frac{k+1}{4}(kH-N)+J+k.             \tag{3}
$$
If $K-L\le(1/8-\varepsilon)n$ then every shell is good and the lower coefficient in (3) improves to $(k+1)/4$. Both leading thresholds are sharp.
* With or without a prescribed center, the minima of $K$ and of $D$ are $L+O(k^4)$, and each kind of minimizer has $kH-N=O(k^3)$ for some aligned grids as above.

All asymptotic assertions are along (1). This is a result about multiplicities in the sense of [Erdős–Pach #132](https://www.erdosproblems.com/132), not an all-orders answer in the unrestricted plane.

### Scope and dependencies

The leading scale, the coefficients in (2)–(3), the threshold examples and the extraction of a common grid from two pinned lists are from [1815](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/growing-concentric-shell-extremizers-1815/theorem.md). The preceding [fixed-shell result, 1801](https://github.com/blakestone-x/math/blob/bd09f9893b810eb0fd9901b956a80cae78c63f6a/Erdos-132-convex-lattice/concentric-shell-extremizer-stability-1801/theorem.md) has a bounded-error conclusion for fixed $k$. See also [Cinna Davis, §§3–4](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/) for comparison of full radius-pair lists and their overlap in the fixed-linear-distance regime. In particular, small overlap for fixed $k$ implies that all but a lower-order number of lengths are rare: each length confined to one positive label has multiplicity at most $n$, and the center adds at most $k$ exceptional lengths.

The improvement here is in the growing range (1). Instead of bounding every pinned overlap by the size of the global distance set, we count weighted collisions first. Almost every target can then use a small set of popular shifts against one intermediary shell. Pins are never trimmed. We prove the strengthened initial structure, then use only the downstream estimates of 1815, with their scale checks in §5.

## 1. A weighted angular collision estimate

Write $A_i\subset\mathbb T$ for the angles on shell $i$. For the label $ij$ set
$$
 f_{ij}(x)=r_i^2+r_j^2-2r_i r_j\cos x,\qquad
 R_{ij}(x)=\#\{(u,v)\in A_i\times A_j:u-v=x\},
$$
where $r_i$ is the radius of shell $i$. Distances are nonnegative; we use squared values and include zero. Define
$$
     w_{ij}(z)=\sum_{f_{ij}(x)=z} R_{ij}(x).
$$
In particular a self-label uses all ordered pairs including the diagonal.

We use the incidence estimate proved in [1978 §1, intersections and drawing estimate](https://github.com/blakestone-x/math/blob/8873f4e9da38e14a1a6f384c6ec5f41528ee4678/Erdos-132-convex-lattice/heavy-circle-linear-rarity-1978/theorem.md). For **different** labels $ij,ab$, the equation $f_{ij}(x)=f_{ab}(y)$ is $\cos y=\lambda\cos x+\mu$ with $\lambda>0$, $(\lambda,\mu)\ne(1,0)$: the sum of squares and product determine an unordered pair of positive radii. For arbitrary finite shifts in the two coordinates and arbitrary finite points in $\mathbb T^2$, the number of incidences between $Y$ shift labels and $X$ points is
$$
                          O((XY)^{2/3}+X+Y).                  \tag{4}
$$
The constant is absolute. More explicitly, the 1978 drawing bound $I\le4e+17Y$ on each of four simultaneous half-open semicircle subproblems and $e^3\le128X^2Y^2$ when $e\ge4X>0$ give (4). Splitting the first coordinates of points and shifts separately accounts for the possible simultaneous antipodal symmetry. No inverse-cosine branch is chosen, and no restriction excludes endpoints $0,\pi$.

Take the shifts $(-v,-v')\in(-A_j)\times(-A_b)$ and points $(u,u')\in A_i\times A_a$. Each matching pair of ordered realizations gives exactly one such incidence, and conversely. Thus
$$
 \sum_z w_{ij}(z)w_{ab}(z)
   \ll(m_i m_j m_a m_b)^{2/3}+m_i m_a+m_j m_b.
$$
This holds also if the labels share a shell, or one or both are self-labels. Summing over different labels, using $\sum_i m_i^{2/3}\le k^{1/3}N^{2/3}$, gives
$$
 \sum_{\ell\ne\ell'}\sum_z w_{\ell}(z)w_{\ell'}(z)
             \ll k^{4/3}N^{8/3}+k^2 N^2.                    \tag{5}
$$
The exclusion of equal labels is essential.

## 2. A small family of angular shifts

Assume $K\le L+Cn$. As $D-K\le\binom n2/(n+1)<n/2$, there are $D+1=O_C(kN)$ squared values including zero. Put
$$
          \eta=(k^7/N)^{1/6},\qquad
          \delta=\sqrt\eta,\qquad \tau=\eta N/k .
$$
These are positive, with $\eta,\delta=o(1)$ under (1). Call a residue $x$ popular for the ordered shell pair $i,j$ if $R_{ij}(x)\ge\tau$, and denote the set of such residues by $P_{ij}$. The ordering is immaterial up to negation: $P_{ji}=-P_{ij}$.

First use one orientation per label. In $w_\ell(z)$ retain only the contributions from nonpopular residues, writing the result as $w_\ell^-(z)$ and their total mass as $S$. For each label and value, $w_\ell^-(z)\le2\tau$ by the two possible angular residues for a cosine. Cauchy–Schwarz in $z$, followed by (5) for the off-diagonal terms, gives
$$
 S^2\ll_C kN\big(2\tau S+k^{4/3}N^{8/3}+k^2N^2\big).
$$
Consequently
$$
   \frac S{N^2}\ll_C \eta+(k^7/N)^{1/6}+(k^3/N)^{1/2}
                =O_C(\eta).                                  \tag{6}
$$
Indeed $x^2\le ux+v$ for $x,u,v\ge0$ implies $x\le u+\sqrt v$, and $(k^3/N)^{1/2}=\eta^3/k^2$. Counting both orientations increases the mass by at most a factor two.

Order shells by increasing population. Let $Q$ be the shortest prefix with population sum at least $\delta N$; keep the entire last shell of this prefix even if it overshoots. For each shell $h$ put
$$
 F_h=\sum_i\#\{(u,w)\in A_i\times A_h:u-w\notin P_{ih}\}.
$$
Since $\sum_h F_h\le2S$, for some $h\in Q$,
$$
                   F_h/m_h\le 2S/(\delta N)=O_C(\delta N).    \tag{7}
$$
Crucially, the mass strictly below $m_h$ is less than $\delta N$ even if one shell straddles the entire quantile.

Retain as targets only the shells with $m_i\ge m_h$. On each retain the angles $u\in A_i$ for which at least $m_h/2$ of the choices $w\in A_h$ satisfy $u-w\in P_{ih}$. Call the resulting sets $A_i'$ (empty on discarded shells) and write $m_i'=|A_i'|$. Thus
$$
                 0\le N-\sum_i m_i'\le\delta N+2F_h/m_h
                                    =O_C(\delta N).           \tag{8}
$$
Use $p_i=|P_{ih}|$ on the retained shells and $p_i=0$ on discarded shells. Because $p_i\tau\le m_i m_h$ and at most $N/m_h$ shells were retained, we have
$$
      \sum_i p_i\le k m_h/\eta,\qquad
      \sum_i p_i^{2/3}
           \le (N/m_h)^{1/3}(k m_h/\eta)^{2/3}.               \tag{9}
$$
These estimates do not require $m_h$ comparable with the mean population.

## 3. Arbitrary pins, retained targets

For label $ij$ a list uses a pin angle $v\in A_j$ and all targets $u\in A_i'$, or the reverse orientation with pin in $A_i$ and targets $A_j'$. Values are distinct squared distances within a list. Let $V_{ij}$ be the maximum size of the union of two such lists, allowing identical choices. The pin sets are the original sets, even on a discarded shell. Since a given value uses at most two angles from any fixed pin,
$$
                          V_{ij}\ge \max(m_i',m_j')/2.         \tag{10}
$$

Consider a list with targets on $i$ and pin $v$, and another from a different label with targets on $a$ and pin $v'$. For each common value choose one representing pair $u\in A_i', u'\in A_a'$. By retention there are at least $m_h/2$ distinct decompositions
$$
                    u-v=(u-w)+(w-v),\qquad
                    u-w\in P_{ih},\quad w-v\in A_h-v ,
$$
and likewise for the other list. Hence each common value gives at least $m_h^2/4$ incidences with shift labels in $P_{ih}\times P_{ah}$ and points in $(A_h-v)\times(A_h-v')$. The incidence fixes both differences, so different common values never use the same incidence. Applying (4) and dividing, the overlap is
$$
                O\left(\frac{(p_i p_a)^{2/3}}{m_h^{2/3}}
                         +\frac{p_i p_a}{m_h^2}+1\right).
$$
If a target shell was discarded the overlap is zero. For each label choose two maximizing lists. A given target index occurs among these at most $2k$ times. Therefore the sum of pairwise intersections of the chosen unions for distinct labels is at most
$$
 \begin{aligned}
 T&\ll \frac{k^2}{m_h^{2/3}}\left(\sum_i p_i^{2/3}\right)^2
       +\frac{k^2}{m_h^2}\left(\sum_i p_i\right)^2+k^4\\
  &\ll k^{10/3}N^{2/3}\eta^{-4/3}+k^4\eta^{-2}
       =o(kN)
 \end{aligned}                                                \tag{11}
$$
by (9). After division by $kN$ the terms are $\eta^{2/3}$ and $\eta^4/k^4$. The intermediary population cancels.

Define $E_{ij}=V_{ij}-\max(m_i',m_j')/2\ge0$ and extend symmetrically. The total overcount of the chosen unions is at most $T$. Thus $\sum_{i\le j}V_{ij}\le D+1+T\le L+O_C(n)+o(kN)$. By (8),
$$
 \sum_{i\le j}E_{ij}+\tfrac14\sum_{i<j}|m_i'-m_j'|
   =\sum_{i\le j}V_{ij}-\frac{k+1}4\sum_i m_i'
   =o(kN).                                                     \tag{12}
$$
Here $k\to\infty$ is used to absorb $O_C(n)$; the equality uses $2\max(x,y)=x+y+|x-y|$.

## 4. Returning to the full shells

Choose $i$ with $\sum_j(E_{ij}+|m_i'-m_j'|)=o(N)$ by (12). Comparing $m_i'$ with the average of the $m_j'$ gives $m_i'=(1+o(1))M$. For $k-o(k)$ indices $j\ne i$,
$$
           m_j'=(1+o(1))M,\qquad V_{ij}=(1/2+o(1))M            \tag{13}
$$
uniformly. For example if the row sum is $W>0$, remove terms larger than $M\sqrt{W/N}$; keep all if the row sum vanishes.

For **any** $v,v'\in A_j$, the two full pins into $A_i'$ imply
$$
                   |(A_i'-v)\cup(A_i'-v')|\le2V_{ij}.
$$
Both sets have size $m_i'$, and so their intersection has size at least $2m_i'-2V_{ij}=m_i'-o(M)$. This gives at least that many starts $u\in A_i'$ with $u+(v'-v)\in A_i'$ for every difference in $A_j-A_j$. Interchanging the roles gives
$$
 A_j-A_j\subseteq A_i'-A_i'\subseteq A_i-A_i
              \subseteq A_j'-A_j'\subseteq A_j-A_j .
$$
In particular all these difference sets coincide, as do those of all the shells in (13). Every element of the common set has more than half of $A_i'$ as starts. Any two elements have a common start, so their difference is again in $A_i'-A_i'$. This finite set is a subgroup. Its order $H$ satisfies $m_i'\le H$ and $H(m_i'-o(M))\le(m_i')^2$ by ordered-pair counting, so $H\sim M$.

Every element of this subgroup is annihilated by $H$; thus it is $\mathcal H$. The **full** shells $A_i,A_j$ are each contained in one of its cosets. Rotate so that $A_i\subset\mathcal H$. If the coset of $A_j$ is not equal to its own negative, then for any $v\in A_j$ the angle differences $A_i'-v$ lie in a coset disjoint from its negative. Cosine is then injective on this set and $V_{ij}\ge m_i'$, contradicting (13). Hence each of these shells lies in an aligned grid, more than half full.

Now use all original points. Let $g$ be the number of good shells, $b=k-g$, $n_G$ their total population and $n_B=N-n_G$. We have
$$
                 g\sim k,\qquad b=o(k),\qquad
                 n_G\sim n,\qquad d=gH-n_G=o(n),\qquad n_B=o(n),
                                                               \tag{14}
$$
since (13) already provides $k-o(k)$ shells of population at least $(1-o(1))M$. This is precisely the input (8) at the end of 1815 §2. Merely knowing that *most points* of these shells lie on aligned grids would not give this input; the use of unrestricted pins in §3 is important.

## 5. Scale check for the downstream conclusions

We apply the arguments of [1815 §§3–6](https://github.com/blakestone-x/math/blob/0e2c84c957048a2ad0d3a991cae98ace2656c3d9/Erdos-132-convex-lattice/growing-concentric-shell-extremizers-1815/theorem.md) from (14), not the original theorem with its stronger hypothesis. We detail the transfer:

1. The torsion bound in its §3 is independent of all rates: two different labels restricted to one difference coset each have at most $44$ common lengths, or $12$ for torsion offsets, including zero if present. This is where [Beukers–Smyth, §4.1](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7) enters, via the irreducible Laurent polynomial of Newton area two in 1815.
2. Write $U=\sum_{\rm not\ good}U_j$. The selection of $s\le\min(U,k)$ signed cosets in 1815 §4 costs $O(k^4)$ total overlap and yields $4D\ge g(g+1)H+2n_Gs-O(k^4)$. With $s=\min(U,k)$, (14) and $4D\le(k+1)N+O_C(n)$ give $U=o(k)$ because $k^4=o(kn)$. Thus $s=U$. Inequality (11) there gives $4(D-L)\ge kd/2+gUH/3-O(k^4)$ eventually. Since $k^4=o(n)$, $gH\sim n$ and $D-L\le O_C(n)$, this yields $d=O_C(H)$ and $U=O_C(1)$, hence $b=O_C(1)$.
3. In §5 of that proof the count with all original cosets gives $D-K=O_C(k^4)$ and $4K=g(g+1)H+2gHU+O_C(H+k^4)$. The needed absorption $k^4=o(H)$ follows from $k^5=o(n)$, a consequence of (1). Subtracting $4L=(k+1)N$ as there gives (2). The converse uses the same all-coset count. A shell with $U_j=1$ is in an aligned grid and, if not good, contributes at least $1/2$ to the parenthesis in (2); $U_j\ge2$ contributes at least $U_j-1\ge1$ since $m_j\le U_jH$. These give the two thresholds. For aligned grids the exact overlap accounting there gives (3), with the sharper lower coefficient if all are good; none of its finite constants depend on the initial extraction method.
4. Taking $H=\lceil N/k\rceil$ and deleting fewer than $k$ sites in total yields the same upper bound $L+O(k^2)$ for both minima; the grids stay more than half full. Both kinds of minimizers therefore satisfy the stronger threshold, giving the $L-O(k^4)$ lower bound and the stated missing-site estimate from (3). The examples of 1815 §6 taken in its original narrower range still satisfy (1) and witness sharpness. No stronger necessity of the exponent $7$ is asserted.

**Reproduction.** Run `python3 -IB verify.py` and compare standard output with `replay.txt`. The tests concern finite counting and power bookkeeping, not numerical verification of asymptotic statements or the imported external theorem.
