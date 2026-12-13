# Two concentric shells when one angular difference set is a subgroup

**Theorem.** Let $A,B$ be nonempty finite sets on two concentric circles of different positive radii, with populations $a=|A|\ge b=|B|$. Include their center if desired: $\epsilon\in\{0,1\}$ records this choice and $n=a+b+\epsilon$. For $n\ge5$, assume that the angles $U$ of $A$, taken in $\mathbb T=\mathbb R/(2\pi\mathbb Z)$, satisfy
$$
                         U-U\text{ is a subgroup of }\mathbb T .
$$
Then two distinct positive distances each occur on at most $n$ unordered pairs. The larger shell here means the more numerous one, not necessarily the one of larger radius.

**Consequences.** The conclusion holds in either of these situations:

1. $A$ occupies more than half of a regular grid on its circle, with arbitrary holes subject to that inequality.
2. Even without any grid hypothesis,
   $$
                    4\lfloor n/2\rfloor+2<3a .
   $$
   In particular $a>2b+4$ suffices both with and without the center.

The first condition concerns a finite cyclic grid, not density in a general arc. This is a finite-order result toward [Erdős #132](https://www.erdosproblems.com/132), not a claim for all two-shell configurations. We use the exact regular-shell proof and finite certificate of [2016](../one-regular-concentric-shell-2016/theorem.md), hereafter the regular-shell theorem. Its theorem and checker were used at SHA-256 `2e12d96843941efbfe5ac148258c6d900b6e6394ceac278b395153cf4ccd7cf4` and `ba0e04f71b4244b066247a54f794d2091bdf9e28054a353a9cf4d13a201ac041`, respectively.

## 1. Cosets and mixed lengths

Normalize the radii of $A,B$ to $1,t$, respectively. Let $V$ be the angles of $B$, and $H=U-U$ of order $h$. A finite subgroup of the circle of order $h$ is exactly the regular grid of step $2\pi/h$: all its elements are annihilated by $h$, and there are precisely $h$ possibilities. Rotating both shells, take $U\subset H$. Thus $h\ge a\ge2$, and **every** chord of the full $h$-grid is realized in $A$, even if many sites are absent.

Suppose the conclusion fails. By the diameter and pair counts of §1 of the regular-shell proof, the diameter is then the sole rare value, and the number $L$ of distinct positive distances satisfies $L\le\lfloor n/2\rfloor\le a$. If $L=n/2$, the diameter has multiplicity exactly one, by equality in $(L-1)(n+1)+1\le\binom n2$.

Let
$$
  \Omega=(U-V)\cup(V-U).
$$
The mixed squared distance at angle $w$ is $1+t^2-2t\cos w$. If $d$ mixed lengths occur, then
$$
  |\Omega|=2d-|\Omega\cap\{0,\pi\}|\le 2L\le 2a ,
$$
because the two exceptional angles are precisely the fixed points of negation. Every occupied $H$-coset in $\Omega$ contains at least $a$ distinct angles, since each contributing translate $U-v$ or $v-U$ is entirely inside that coset and has size $a$. This uses **distinct residues**, not representation counts. Thus either one or two cosets occur.

## 2. One occupied coset

The coset must equal its negative. Hence $V$ lies on the aligned or half-step $h$-grid, with offset $f=0$ or $1/2$ in step units. Write $q=\lfloor h/2\rfloor$ and
$$
 y_j=2-2\cos(2\pi j/h),\quad 1\le j\le q,\qquad
 x_m=1+t^2-2t\cos(2\pi(m+f)/h),\quad 0\le m\le\lfloor h/2-f\rfloor .
$$
All $y_j$ occur, whereas the $x_m$ merely **contain** the mixed list. Every $y_j$ with $j<q$ is nondiametral and must equal some $x_m$ or a center value $1,t^2$: the within-shell multiplicities sum to at most $a+b\le n$ by circle intersection.

This is precisely the necessary condition of §3 of the regular-shell proof, with $k=h$. To see why holes cannot invalidate the use, let $e\le2$ indices be skipped because of center values. The remaining $q-1-e$ increasing matches have offsets $m-j$ between $-1-e$ and $1+e$ by their order in the **full** mixed list, whether or not all its entries occur. For $t<1$ each shift permits at most one match by the opposite endpoint signs of the sinusoidal difference, giving $q-1-e\le3+2e$. For $t>1$ the shifts are negative and each permits at most two matches, so $q-1-e\le2(1+e)$. Hence $h\le21$. For $7\le h\le21$ the regular-shell certificate in §4 already excludes this necessary condition, allowing both center values freely.

For $2\le h\le6$ the present checker extends the small-order enumeration of that proof: it takes **both** nonempty subsets of the respective grids, requiring only $a\ge b$, and both choices for the center subject to $n\ge5$. No test for fullness of $U-U$ is needed when enumerating this superset. Every squared pair length is a polynomial of degree at most two in $t$ over the cyclotomic field of order $2h$. For each nonzero difference of labels, discard factors at $0,\pm1$. Split any quadratic with a proper linear gcd against another remaining difference; otherwise a quadratic's two roots yield exactly the same equality partition, by the gcd test. Group by remainders for each retained factor and also test the generic partition. This includes every allowed real ratio; see the regular-shell certificate for details. Counting actual unordered pairs in each class gives at least two realized rare values in every test. Run `python3 -B verify.py` with Python 3.10+ and SymPy 1.14.0 and compare stdout to `replay.txt`. Columns after “small” are $h,2f$, number of equality partitions, number of subset/center configurations, and total tests.

## 3. Two occupied cosets

Now $|\Omega|=2a$, each occupied coset has exactly $a$ members of $\Omega$, $0,\pi$ are absent and $d=L=a$. In particular **every** distance is mixed, and $n=2a$ or $2a+1$. The two cosets are interchanged by negation or are both fixed.

If $n=2a$ then either $b=a$ without the center or $b=a-1$ with it; in both cases $b\ge2$. In the interchanged case each $U-v$ covers the $a$ residues in its coset and gives every mixed length exactly once since the opposite residues are in the other coset. Each mixed count is therefore $b$. In the fixed case each occupied coset contains some $U-v$ (because it is fixed under negation), and such a translate fills its entire portion of $\Omega$. Each represented distance there occurs twice from that pin since neither fixed angle occurs. In both cases every distance has multiplicity at least two, contradicting uniqueness of the diameter pair.

Suppose $n=2a+1$. Then $b=a$ and the center is included. Put $G=\{w:U+w=U\}$ of order $g$. This is a finite subgroup contained in $H$ and $U$ is a union of full $G$-cosets, so $g\mid a$. If $U-v,U-v'$ lie in the same $H$-coset, each fills the same portion of $\Omega$, hence $v-v'\in G$. There are at most two such $H$-cosets, each accounting for at most $g$ choices in $V$. Thus $a=b\le2g$. When $a=g$, the regular-shell theorem applies. Otherwise $a=2g$, and both $U,V$ are unions of two full $G$-cosets. If $V$ is regular apply the regular-shell theorem with the shells interchanged.

For even $g$, both shells contain antipodes. The larger-radius shell then supplies a diameter strictly exceeding all mixed distances. If $g=1$, we have $a=b=2$ and $n=5$ with the center. Since $U$ is not regular, the subgroup $U-U$ has three elements, and the two angles of $U$ are separated by $2\pi/3$. The two center lengths exhaust $L=2$. Thus at any pin of $B$ the cosines toward the two angles of $U$ must belong to $\{t/2,1/(2t)\}$. If distinct their product is $1/4$, the maximum product at separation $2\pi/3$, attained only with equal positive cosines when both are positive. If equal and positive both are $1/2$. In either event $t\ne1$ rules this out.

It remains to treat odd $g\ge3$. Every mixed value has multiplicity $a=2g$ among the mixed pairs: this was proved above for interchanged cosets, and for fixed cosets there are exactly $g$ pins filling each, with two representations per pin for its values. For either shell's angle set $W$, the multiplicity of a chord at minor angle $0<\theta<\pi$ is $|W\cap(W+\theta)|$; at $\pi$ halve the count. A shift outside $G$ can match at most one of the two cosets, giving at most $g$ pairs. Indeed matching both would interchange them, so twice the shift would belong to $G$ and the union would be a coset of the subgroup of order $2g$, already excluded. Thus at most $(g-1)/2$ values on either shell have within-shell multiplicity greater than $g$, by counting nonzero shifts of $G$ up to sign.

Except at the two center values, a nonrare length must have within-shell multiplicity greater than $g$ on at least one shell: otherwise its total would be at most $2g+g+g<n$. So there are at most $g+1$ nonrare values, strictly fewer than $L-1=2g-1$. This last contradiction proves the theorem.

## 4. Deducing the two consequences

If $U$ occupies more than half a grid coset then it meets its translate by every grid element, so $U-U$ is the whole grid subgroup. For the other consequence, under the counterexample hypothesis $|U-U|\le2L+1\le2\lfloor n/2\rfloor+1$, including zero. The stated inequality makes this strictly less than $3a/2$. We recall the elementary difference-set argument used in the [fixed-shell proof, §1](../concentric-shell-extremizer-stability-1801/theorem.md). For $w=u-v\in U-U$, the two subsets $U-u,U-v$ of $U-U$ overlap in more than $a/2$ elements. Adding $v$ to their intersection gives more than $a/2$ starting sites $z\in U$ with $z+w\in U$. Any two differences therefore have a common starting site, proving closure under subtraction. Hence $U-U$ is a subgroup, contradicting the theorem.

For $n=a+b+\epsilon$ the exact inequality is $a>2b+2\epsilon+2$ if $n$ is even and $a>2b+2\epsilon$ if $n$ is odd, which gives the asserted uniform sufficient condition. No implication is made for the reverse population ordering unless one can choose the more numerous shell as stated.
