# A ten-slot seam obstruction with virtual ranks and extra diameter components (2706)

A positive distance in an $n$-site planar set is rare if it occurs on at most $n$ unordered pairs. Normalize the two largest distances to $D_0>1$ and one. A selected seam consists of two diameter edges $UL,UR$, $L\ne R$, and a diameter-isolate $Y$ with $YL=YR=1$.

**Theorem.** For $n\ge21$, if there is a selected seam and the diameter graph has **at least four** nontrivial components, then either there are two distinct rare distances or there are **at least eleven** distinct positive distances. In particular the two-rare conclusion holds under these geometric hypotheses at both $n=21$ and $n=22$.

This extends the scope of [2699][b99] by checking its proof, not applying its narrower theorem to a subset. No site is deleted to change the richness threshold. We give a fresh integer certificate with ten slots, including potentially unused slots. A separate upper bound on the reciprocal seam length is unnecessary. No claim is made for fewer components or unrestricted orders.

## 1. The geometric data and padding

Suppose neither alternative holds. By [2199][forest], the diameter graph is a forest and the third largest length $d_0$ exists and satisfies $d_0^2>1-p_0$, where $p_0=D_0^2-1$. Every distance below the diameter occurs more than $n$ times, so the successive ratios are at most two, the first at most $\sqrt{2+\sqrt3}<1.932$, by [1319][ratio].

If fewer than ten positive lengths occur, insert enough **distinct** numbers strictly between the two smallest actual lengths to obtain ten. No inserted value is assumed rich or even realized. Splitting a multiplicative jump into factors larger than one only decreases it. Thus the first ratio cap still holds and all remaining ratios are at most two. The largest two slots remain the original two. Slot 7, indexing increasingly from zero, is at least $d_0$: even for just three original lengths it can only move upwards. These facts, not occurrence of every slot, are the only rank input to the envelopes below.

Put $x=LR,\ q=UY$. As in [2699, §§1–2][b99], a diameter in another component crosses both spokes in their interiors: all diameter endpoints are strictly exposed, and disjoint diameters not crossing would violate the strict quadrilateral diagonal-sum inequality. Thus $L,R$ are on the same side of that diameter, and the two diagonals joining across components have sum at most two but greater than $D_0+x$. Hence $0<x<1$. This strict chord bound also holds for any two mates of a pivot. The near unit-circle intersection is forced because the farther intersection has distance greater than one from $U$, whereas $Y$ is an isolate. Thus
$$
 q=\sqrt{D_0^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 p_0=2q\sqrt{1-x^2/4}+q^2 .
$$
The first expression increases strictly in $x>0$ up to one, so the strict minimum condition of [2699][b99] follows automatically: the minimum is at most $q<\sqrt{D_0^2-1/4}-\sqrt3/2$.

Choose one diameter in each of **three** other components. Their directions modulo $\pi$ avoid the small gap between the two spokes, since each chosen edge crosses both and is parallel to a positive multiple of one spoke minus a positive multiple of the other. In the resulting five-direction list, the four other gaps $\theta$ join different components and satisfy $2D_0\cos(\theta/2)\le2$ by exchanging the heads of the two oriented diameter vectors. Consequently
$$
 8\arctan\sqrt{p_0}+x/D_0\le\pi,\qquad
 p_0\le3-2\sqrt2<.172,\quad D_0<1.1 .
$$
If $q\ge1/11$, then for $x\le1/2$ we get $p_0>2(.96)/11+1/121>.172$; for $x>1/2$ we get $p_0>.16$ and $8(.4-.4^3/3)+.5/1.1>22/7$, impossible.

Divide lengths by $q$. Use
$$
 M=1/q>11,\quad D=D_0/q,\quad X=x/q,\quad f=\sqrt{M^2-X^2/4},\quad
 H=f+1,\quad P=2f+1=D^2-M^2.
$$
We have $.86<D-M<1$ by $M+f/M\le D<M+1$. The scaled slots are $\lambda_0<\cdots<\lambda_8=M<\lambda_9=D$, with $\lambda_7^2>M^2-P$. The actual lengths $1,X$ occupy indices $q_i,x_i$ in $0,\ldots,7$, possibly the same one.

Take $U=(0,0),Y=(1,0),L,R=(H,\pm X/2)$. Every site $T=(a,\pm b)$ other than $U,Y$, with $b\ge0$, gives $r=UT,\ s=YT$. If the smaller and larger contacts to $L,R$ are $\ell,g$, then
$$
 r^2-s^2=2a-1,\qquad \ell^2,g^2=D^2+r^2-2Ha\mp Xb .
$$
Both contacts cannot equal $D$ since the other intersection has distance $2H>D$ from $U$. For $g\le M$,
$$
                  a\ge1+(r^2-1+Xb)/(2H),\qquad r\ge1,             \tag{1}
$$
the latter by $a\le r$ and $2Hr-r^2<2H-1$ for $r<1$. If $g=D$, then $2Xr\ge2Xb\ge P$ and $r>\sqrt3/2$ since $X<M$ and $f>\sqrt3 M/2$. In that case averaging the contacts gives $r^2-s^2\ge(r^2-1/2)/H>0$. This lower bound also follows from (1) in the other case. Therefore $0<r-s\le1$.

## 2. Word coverage before any upper bound on $M$

Let $e_i$ be the first $j$ with $\lambda_i-\lambda_j\le1$. Then $e_0=0$, $e_i$ is nondecreasing, $e_i\le\min(i,8)$. Each of the $n-2\ge19$ actual radial records $(i,j)$, meaning $r=\lambda_i,s=\lambda_j$, has $e_i\le j<i$; every pair of indices allows at most two sites. Thus $\sum_i(i-e_i)\ge10$. Virtual slots enlarge the available record set; they impose no required records.

Compute scaled upper bounds $A_i$ starting at $A_0=1$ (the seam length occurs). Take the ratio cap times the preceding upper bound, also taking the minimum with $A_{e_i}+1$ if $e_i<i$. For lower bounds $C_i$ seed the last three slots at $9.89,11,11.86$, the rest at zero. Indeed $d_0^2>1-2/11-1/121=98/121>.89^2$ gives
$$
 (1-d_0)/q<(2+q)/(1+d_0)<1.11 .
$$
This applies even if slot 7 is virtual since $\lambda_7\ge d_0/q$. Descending, propagate $C_i/2$ into $C_{i-1}$ and $C_i-1$ into $C_{e_i}$ when $e_i<i$, taking maxima; finally take prefix maxima. The scaled lower bound holds throughout. Also $C_j/11$ for $j\le8$ bounds the **original** length below: it holds for the seeds up to slot 8, propagates by the ratio and $q<1/11$, and the first step from slot 9 is safe because its half does not raise slot 8 and $q\lambda_{e_9}\ge D_0-q>1-.14q>1-.14/11$. Reject $C_i>A_i$.

The following caps bound populations in prefixes $0,\ldots,i$.

* Add possible record weights in row $i$ to the preceding cap, starting from zero. Initially each allowable record costs two. Write $t=e_9$. Within $t,\ldots,8$ no record is possible: these slots lie above $M-.14$ and at most $M$, hence above $.8D$, while for $r\ge.8D$
$$
             r-s\ge(r^2-1/2)/(2Hr)>.39 .
$$
* On $k$ slots at least $.8D$, the internal record weight is at most $\lfloor k^2/2\rfloor$. Indeed a doubled record has reflected separation $2b\le D$, so $(2a-1)/(2r)\ge\sqrt{39}/8-1/(1.6D)>.71$ bounds $r-s$ below. In a triangle of occupied pairs a doubled pair must be the longest since $.71+.39>1$. Removing its two ends costs at most $2+2(k-2)$, giving the bound by induction; without doubled pairs use the simple edge count. Apply to each suffix $j,\ldots,i$ of the prefix with $5C_j\ge4\cdot12$, $j<i$, since $D_0<1+q<12/11$. Add the earlier prefix cap and all possible crossing weights into the suffix.
* If $A_i<.85\cdot11$, then $r<H$, so the ordered contacts to $L,R$ identify a site uniquely on the $U$ side of $LR$. Each contact is at least $D-r$. Count $k$ eligible slots with $A_j+A_i\ge11.86$ and cap by $k^2-2$. Both $D,M$ occur in this overcount since $A_i\ge1$. The two constant contact pairs are reserved for $U,Y$.

These tests use the integer grid $1/1024000$ with downward halving of lower bounds. Of 11,934 words, 10,283 have enough possible records and just 82 pass these tests with final cap at least 19. **All 82 have $A_8\le17$**, a checked consequence, not a search restriction. Thus $M\le17$ and $1<H\le18$.

## 3. Remaining interval tests

On each word, enumerate all $q_i,x_i$ with the interval for $\lambda_{q_i}$ containing one, setting it to one. The upper and lower slot bounds start the search. Any test not imposed at a given step only relaxes these necessary conditions. Four passes per box impose rank order, the ratio caps, the word inequalities ($\lambda_i-\lambda_{e_i}\le1$ and $\lambda_i-\lambda_{e_i-1}\ge1$ when defined), the formulas for $f,H,P,D$, $D-M\in[.86,1]$, and $\lambda_7^2\ge M^2-P$. For $u=\sqrt P/M$ we also require
$$
                   8(u-u^3/3+u^5/5-u^7/7)+X/D\le22/7
$$
by the angular bound and the alternating expansion at $0<u<1$. We relax strict inequalities as necessary and restore monotone lower and upper endpoints. Older, wider metric intervals still contain every solution.

Row 9 counts at most $\min(2(9-e_9),x_i+2)$ sites. Indeed the disk about $Y$ of radius $M$ confines the mates of $U$ to the short arc from $L$ to $R$, along which distances to $L$ are distinct and at most $X$, including zero. For other rows use $r+s\ge1,\ 0\le r-s\le1$ and
$$
           a=\tfrac12(1+(r-s)(r+s)),\qquad
           b^2=\tfrac14((r+s)^2-1)(1-(r-s)^2).
$$
Require possible positive contact slots with $\ell\le M,\ g\le D$; if $r=M$ then $g\le M$ since otherwise two mates of a pivot have chord $M$. Unless $g=D$ is possible, require $r,a\ge1$ by (1). Allow weight two only if the reflected separation $2b$ can be a slot. Reapply the prefix caps with these weights, allowing two for each row-9 crossing record in a high block. Test high membership by the interval inequality $\inf\lambda_j\ge .8\sup D$. For $\sup\lambda_i<\inf H$ count eligible contact slots using $\sup\lambda_j+\sup\lambda_i\ge\inf D$. Remove $D$ from the count before squaring if $2Xr<P$ throughout, as a diameter contact would require $2Xb\ge P$. Otherwise subtract the reserved pair $(D,D)$ after squaring. Subtract $(M,M)$ only for $\sup\lambda_i\ge1$, when $M$ is included by $D-M<1$.

The three chosen edges give the two ordered flanks of [2699 §2][b99]. In detail, crossing both spokes puts one endpoint on the open convex hull arc from $U$ to $L$ avoiding $R$, strictly above $UY$, and the other on the corresponding lower arc toward $R$. Here $a>1/2$ by $r>s$, so the exterior side of the upper spoke indeed has positive ordinate, and similarly below. Their matching reverses the two orders read from $U$ because all chosen edges cross. For successive entries $V,W$ and their respective mates $V',W'$, use the cyclic orders $U,V,W,W'$ and $V,W,Q,V'$ for $Q=L,R$. Both quadrilateral diagonal sums give
$$
                UW-UV>D-M>.86,\qquad QV-QW>D-M>.86,
$$
since the other diagonals join different components. Thus $\ell,g$ decrease by more than $.86$. Averaging squared contacts gives
$$
 2H(a_W-a_V)>.86\left(r_W+r_V+\tfrac12\sum_{Q=L,R}(QV+QW)\right)
                         \ge 2(.86)D ,
$$
so $a$ increases by more than $.86$. These sites have $\ell<g\le M$ and satisfy (1). Using $a_W\le r_W$, (1) at $V$, and monotonicity of $r^2-2r$ for $r\ge1$, we obtain
$$
 s_W^2-s_V^2>
 (r_V+.86)^2-r_V^2-2(r_V+.86)+2+(r_V^2-1)/H
 \ge (H-1)(1/H-.14^2)>0
$$
by minimizing the quadratic and using $H\le18$.

Require capacity at least six among possible flank sites. To build chains, clip the possible contacts to ordered distinct slots $\ell<g\le M$ using the earliest and latest possible indices, raise the lower bound on $a$ by (1), and cap $b$ by $b^2=r^2-a^2$. Each directed neighbor link requires increasing indices in both coordinates, the four $.86$ gaps in $r,a,\ell,g$, and the same-side distance from coordinates $(a,b)$ to overlap a slot at most $M$. List every composable two-link path. Some pair of middle entries and some pair consisting of a head and a tail must admit the opposite-side distance $D$, now using $(a,b)$ and $(a',-b')$. Repeating one record in such a pair requires weight two. Testing these separately can only enlarge the alternatives.

The [checker](verify.py) uses arbitrary-precision integer endpoints on the $2^{-16}$ grid. Lower endpoints round down, upper endpoints up, with integer square root and one extra upper grid unit for square roots. A surviving box is bisected on a widest slot among $0,\ldots,8$ with common midpoint, since $D$ is determined by $M,X$. If the widest has width at most one grid unit or depth reaches 100 the verifier fails rather than discarding a survivor. The [replay](replay.txt) gives 1,008 roots and 3,982 splits, maximum depth 19; the 4,990 leaves consist of 2,729 bound, 1,096 population, 375 flank and 790 prefix rejections. This is the required contradiction.

Finally, at $n=21,22$ failure with eleven or more positive lengths would require at least $4+10(n+1)>\binom n2$ pairs, since there are at least four diameters. Hence the two stated orders follow without assuming a palette size.

[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[b99]: https://github.com/blakestone-x/math/blob/82aa43ea9b84f57c7e17f1e12e81e693ee0d17a6/Erdos-132-convex-lattice/twentyone-four-component-selected-seam-2699/theorem.md
