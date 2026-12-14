# A cut arm and two selected sides, without a scale or gap restriction

This is the local computer-assisted lemma for the [one-occupied-jump
theorem](theorem.md). The construction extends [2337, §§2–3 and 5][2337].
Here neither a numerical cap on \(p=D^2-1\) nor a lower bound on
the minimum in terms of \(D\) is assumed.

**Eight-site lemma.** Suppose nineteen distinct planar sites have
all distances in
\[
  0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<\lambda_9=D,\qquad
  \lambda_{r+1}\le2\lambda_r\quad(1\le r\le7).
\]
Take six of them in strictly convex cyclic order \(W,N,T,R,S,Z\)
up to reflection, and two further sites \(X,Y\). The prescription
\[
 WR=NS=D,\qquad WS=ZT=RZ=WT=XW=XN=YR=YS=1
\]
with **all other pairs among these eight strictly below one** is
impossible. No extra conditions are needed at the other eleven sites.

## 1. The two selections

Write \(a=WN,\ b=RS\). Ptolemy gives
\[
 D^2\le ab+WS\cdot NR<ab+1.
\]
Consequently \(u=p/(ab)\in(0,1)\) and \(D<\sqrt2\).
Every low distance is at least \(1/128\) by the palette. We use
the full closed box \(a,b\in[1/128,1],\ u\in[0,1]\), with
\(p=abu,\ D^2=1+p\).

Orient the cycle positively. Set \(F(t)=\sqrt{1-t^2/4}\) and
\[
 S=(0,0),\quad W=(1,0),\quad
 i=(a-ub)/2,\quad j=(b-ua)/2,\quad
 g=\sqrt{1-i^2},\quad q=\sqrt{1-j^2}.
\]
Subtracting the prescribed radius equations yields
\(N=(1-ai,ag),\ R=(bj,bq)\); the positive heights follow from
the cyclic order. On the whole primary box
\(|i|,|j|\le1/2\), so \(g,q\ge\sqrt3/2\).
The unit intersection is
\[
       X=(1-ai/2-F(a)g,\ ag/2-F(a)i).
\]
The alternative has first coordinate at least
\(1-1/4+3/4=3/2\), contrary to \(SX<1\). Exchanging \(a,b\)
and reflecting across the vertical line of abscissa \(1/2\)
gives \(Y\), with the sign similarly fixed by \(WY<1\).

To avoid cancellation let \(s=ub/2=a/2-i\),
\(t=(i+a/2)/(g+F(a))\). Then \(g-F(a)=st\) by the
difference of squares. Thus
\[
 X_y=s(F(a)+at/2),\qquad
 2X_x=SX^2=s^2(1+t^2).
\]
The square identity follows also by writing the vector \(X\)
as the difference of the two unit vectors \((1,0)\) and
\((ai/2+F(a)g,\ F(a)i-ag/2)\); its squared norm is
\((a/2-i)^2+(g-F(a))^2\).
The eight low slots on the first six sites \(W,N,R,S,X,Y\)
are \(WN,RS,XY,NR,WY,SX,RX,NY\). Besides direct distances
use
\[
 WY^2=2(1-Y_x),\qquad
 XY^2=1-2X\cdot(Y-W),\qquad
 NR^2=1+2p+2ab(ij-gq).
\]
The middle identity uses \(SY=XW=1\), and the last follows
by expanding \(N-R\) and using \(2ai=a^2-p,\ 2bj=b^2-p\).

## 2. Widening the arm

Let \(z=WZ,\ v=p/z,\ r=R-W\); write \(\mathcal J\) for rotation
through a positive right angle. Here \(WR=D,\ RZ=1,\ WZ=z\),
so the triangle \(WZR\) alone gives
\[
        D\le1+z,\qquad 0<v\le z+2,\qquad -2\le z-v\le1 .
\]
In particular \(F(z-v)\) is defined even on the closed outer
faces. This replaces the former bound \(v\le z+\sqrt3\), which
would require a minimum assumption.

Write \(E=(Z-W)/z\). Subtracting \(RZ^2=1\) from \(WR^2=D^2\)
gives \(r\cdot E=(z+v)/2\). Since the order \(W,R,Z\)
is positive and \(D^2-(z+v)^2/4=F(z-v)^2\), we have
\[
 \begin{aligned}
 D^2 E&=(z+v)r/2+F(z-v)\mathcal Jr,\\
 Z&=W+zE,\qquad T=W+zE/2-F(z)\mathcal JE .
 \end{aligned}
\]
The sign for \(T\) follows from \(WT=ZT=1\) and the order
\(W,T,Z\). Intersect two evaluations of the offset \(zE\),
using \(zF(z-v)=\sqrt{z^2-(z^2-p)^2/4}\) in the second.
In the basis \(E,\mathcal JE\), \(r\) has coordinates
\(((z+v)/2,-F(z-v))\). Hence
\[
                 RT^2=v^2/4+(F(z)-F(z-v))^2 ,
\]
also intersected with the direct squared distance. Add the ten
low slots \(WZ,RT\) and all eight pairs from \(Z,T\) to
\(N,S,X,Y\), for eighteen in total.

## 3. Certificate

[ca.cpp](ca.cpp) is obtained from the [public eight-site
program][ca] by the [exact source diff](changes.diff).
[grid.hpp](grid.hpp) is byte-identical to the [public header][grid].
The changes are:

* remove the rejection for \(1000p>159\);
* remove the calculation of the weak minimum threshold and
  its rejections on the initial eight and final ten slots;
* replace \(v\le z+\sqrt3\) and \(z-v\ge-\sqrt3\) by the
  triangle bounds of §2.

There is no other use of either former bound. The coordinates
are bounded for the population test because \(S=0\) and
\(D<\sqrt2<3/2\) by §1. The positive denominators in the
primary formulas are bounded below by one or by the chord
floor \(1/128\). The widened argument of \(F\) is clipped
to \([-2,1]\), so zero radicands remain admissible.

### Domain cover and rank tests

Start with the primary box of §1. At depth \(d\) test the eight
initial slots. From depth six also test \(z\in[1/128,1]\) with
up to \(d+1\) bisections; the primary box can be rejected by
this part only if every subinterval fails. In a primary box
still surviving, bisect all three primary intervals and visit
all eight children. Children are closed and share their dividing
points. Any survivor at depth fourteen is counted as unresolved
and causes a nonzero exit.

Each squared low interval is intersected with \([1/16384,1]\).
Sort by upper endpoint. If one interval ends at \(l\) strictly
before another begins at \(h\), the actual slots require at least
the smallest positive number \(k\) of steps with \(4^k l\ge h\).
Propagate the longest such bound along increasing chains, starting
at zero for the smallest possible low, with a mandatory final step
or steps to the unit rank. More than seven steps is impossible.
Separately choose intervals greedily by earliest finish with each
new lower endpoint strictly above the previous chosen upper endpoint.
Their values are distinct. Eight chosen lows are impossible.

### Capacity with known low ranks

Only at terminal \(z\)-subintervals, use the population test for
seven chosen lows at \(d\ge8\), or six at \(d\ge10\).
Append squared unit and diameter intervals to the chosen list.
These intervals contain the corresponding actual labels of any
realization; a list with six chosen lows misses at most one label
in the nine-slot palette. Fix three specified anchors among the
eight sites. For each of the eleven other sites:

1. If both distances to the first two anchors are known, enumerate
   their ordered labels. For two centers \(A,B\) separated by
   \(\ell\), write \(e=(B-A)/\ell\) and
   \(h=(r+\ell^2-s)/(2\ell)\) for assigned squared radii \(r,s\).
   The two candidates are \(A+he\pm\sqrt{r-h^2}\mathcal Je\).
   This covers the entire seven-low case.
2. With one potentially missing label, try also the other cyclic
   pairs of anchors with known radii, requiring the remaining
   anchor to use the missing value. This covers two known radii
   when the first two are not both known.
3. For just one known radius, the other two distances are equal.
   Project the known center onto their perpendicular bisector
   and take both circle intersections on that line. Explicitly
   with unknown-distance anchors \(A,B\), known center \(C\)
   and known squared radius \(r\), the projection offset along
   \(e\) is \(h=((A+B)/2-C)\cdot e\); use
   \(C+he\pm\sqrt{r-h^2}\mathcal Je\).
4. If all three are unknown, reserve one position for their
   circumcenter. Even for collinear distinct anchors this
   overestimates rather than underestimates the capacity.

If an anchor separation has interval lower endpoint below \(1/256\),
defer the bound. Otherwise, check distances from each generated
rectangle to all eight measured sites. A distance forced missing,
either by its role or by disjointness from every known interval,
must agree with the same possible missing low square for that
point. Ambiguous distances may be treated as known. Use the
coordinate clip justified above. For fixed actual values, each
assignment and sign has capacity at most one. Two candidate
rectangles may be replaced by their hull if its diagonal is
strictly less than \(1/128\), since two distinct sites cannot
then occur in the union. Retaining unmerged duplicates only
increases capacity. Reject if fewer than eleven positions are
available. No condition among the eleven additional sites is used.

### Arithmetic and results

With \(G=2^{36}\) or \(2^{40}\), intervals have signed integer
endpoints divided by \(G\). Multiplication tests all four
end-products with signed 128-bit intermediates and directed floor
or ceiling, including for negative values. Squaring uses a zero
minimum across zero. Reciprocals use integer division on positive
denominators with checked lower bounds. Square roots use the
nonnegative portion, an integer-corrected floating seed and one
extra grid unit on top. Endpoints have checked absolute size
below \(2^{61}\); sums fit signed 64-bit and products signed
128-bit integers. In the rank-step loop at most seven shifts by
two bits are needed because the lower floor is \(1/16384\).
All assertions remain enabled.

[verify.py](verify.py) builds in separate temporary directories.
It uses the exact 36-bit source, then changes only the grid
exponent to 40, then also changes the anchor order. These are
sensitivity checks on the same method, not independent proofs.

| Grid bits | First three anchors | Primary visits | Max depth | Axis calls | Unresolved |
|---:|:---|---:|---:|---:|---:|
| 36 | \(X,Y,Z\) | 172,641 | 10 | 1,574,405 | 0 |
| 40 | \(X,Y,Z\) | 172,641 | 10 | 1,574,405 | 0 |
| 40 | \(Z,T,Y\) | 174,857 | 12 | 1,617,215 | 0 |

The closed boxes cover all the required parameters, and no
unresolved box remains. This proves the lemma. \(\square\)

[2337]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/theorem.md
[ca]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/ca.cpp
[grid]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/n19-weak-cuts-two-multiedge-trees-and-one-edge-2337/grid.hpp
