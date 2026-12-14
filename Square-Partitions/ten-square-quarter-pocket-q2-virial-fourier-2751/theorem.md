# A single quarter-pocket cannot coexist with two interior chambers in a connected ten-square minimum (2751)

Let \(Q=(0,1)^2\), prescribe ten labels of area \(a=1/10\), and let a global minimizer of internal interface length \(L\) have exactly one geometric chamber per label in its regular open representative. Count each internal interface once and do not count the square walls. In the notation of [2700][2700] and [2747][2747], \(x\) is the number of corner components, and \(q_D\) counts the wall-free chambers outside their corner disks.

**Theorem.** If \(x=1\) and \(q_D\ge1\), the only corner pocket is a one-label quarter-disk and \(q_D=1\). In particular there cannot be two wall-free chambers and a single one-label quarter-disk corner component. The case \(q_D=0\) is not addressed.

The public structural input [2747][2747] says that under \(x=1,q_D\ge1\), the pocket is a single quarter-disk and the count of all original wall-free chambers equals \(q=q_D\in\{1,2\}\). We exclude \(q=2\) by the pressure identity [2671][2671], a Fourier perimeter improvement from [2726][2726], and exact allocation of remaining perimeter slack. No static graph-cover input is used.

## 1. The pocket forces a pressure-residual lower bound

Use the regular stationary representative of [2673][2673]. Suppose \(q=2,x=1\), so [2700, (1) and §2][2700] give nine interior triples, nine wall tips, eighteen internal edges, and pressure oscillation \(<8.66\). Denote by \(C\) the pocket chamber and by \(B\) its original exterior chamber. Set
\[
 P=\sqrt{\pi a},\qquad O=\sqrt{2\pi a}.
\]
The quarter-disk has radius \(r=2\sqrt{a/\pi}=2a/P\) and internal perimeter \(P\). If \(p_i\) are the original pressures, then \(p_C-p_B=1/r=P/(2a)\), from the positively oriented circular interface. Write \(\lambda_i\) for the internal perimeter of original chamber \(i\), so \(\lambda_C=P\) and \(\sum_i\lambda_i=2L\).

For \(\bar p=\sum_i a p_i\), put
\[
 R_i=p_i-\bar p-\frac{\lambda_i-2aL}{4a}.
\]
The identity in [2671][2671], regrouped by these equal-area chambers, gives exactly
\[
 \sum_i aR_i^2
    = XY-N\frac{\sqrt3}{4}
       +\frac{1}{16a}\sum_i(\lambda_i-2aL)^2
    \ \le\ \frac{1}{16a}\sum_i\lambda_i^2-N\frac{\sqrt3}{4},
\]
where \(N=9\) and \(X+Y=L\). This follows by completing the square and then using \(XY\le L^2/4\); the \(L^2/4\) cancels the mean-perimeter term. On the other hand,
\[
 R_C-R_B=\frac{\lambda_B+P}{4a},
 \qquad
 \sum_i aR_i^2\ge a(R_C^2+R_B^2)\ge\frac a2(R_C-R_B)^2 .
\]
The necessary inequality is therefore
\[
             \sum_i\lambda_i^2-\frac{(\lambda_B+P)^2}{2}
                        \ \ge\ \frac{18}{5}\sqrt3 .                    \tag{1}
\]

## 2. Dominant counts and a linear improvement of every reflection floor

For the length estimates only, fill the quarter-disk into \(B\); this removes the one pocket edge and its two tips and changes no triple. The remaining graph is the connected dominant free-wall graph. It has nine geometric groups, seventeen edges, seven tips, and the same nine triples. The filled \(B\) is a corner owner of area \(2a\). The other surviving chambers of area \(a\) are three corner owners, three ordinary one-wall chambers and two wall-free chambers. The traces of \(B\) become one run through its owned corner; the other traces are unchanged. There is one run per wall group, by [2700, §1][2700] and the absence of any other special chamber. The augmented graph with the wall is bridgeless, since the wall is a cycle and each surviving internal edge separates two different faces; no adjacency of original outside chambers has been identified. With maximum degree three it has no cut vertex, hence its chambers have Jordan boundaries, as in [2681][2681]. The relative boundary of a wall group is a proper path between its wall tips; of an interior group it is a closed curve.

Let \(j\) for each group denote its number of true triple corners, not wall corners or tips. Every one of the seven wall groups has \(1\le j\le7\): an interface connecting two tips without a triple would be a whole graph component, and a one-run proper boundary path has one fewer triples than edges, with at most eight incident edges by the absence of repeated geometric adjacencies [2694][2694]. The two interior counts are each at most eight by the same edge bound; for the computation we even allow their lower endpoint to be zero. Their sum is at most eleven. Indeed seven different edges have tips and each of those is incident only to wall groups. An edge with two tips would be a whole component, so these seven are distinct. Of the ten other edges at most one can join the two interior groups, again by [2694][2694]. The sum of the nine true triple counts is exactly \(3N=27\), since every triple has three distinct local chambers.

The ordinary owner, one-wall, filled exterior, and interior groups have relative perimeter floors \(P,O,O,2P\), respectively. These follow by even reflection in the touched sides, with respectively \(k=4,2,4,1\) copies: the filled exterior has area \(2a\) and its own relative perimeter is \(\lambda_B-P\). Each reflected Jordan curve has area \(k\) times the chamber's area and length \(k\) times its relative perimeter. The copies are in separate half-planes or quadrants, adjacent reflected wall intervals join without a seam, and the perpendicular tip condition makes the open-arc tangents continuous at the reflected joins. The actual square corner for an owner becomes interior after reflection. There are exactly \(kj\) corner turns \(+\pi/3\), inherited from the \(120^\circ\) chamber sectors; reflection together with reversal of the orientation preserves their signs. All smooth signed curvatures are at least \(-8.66\).

The base original perimeter sum is \(9P+4O\). Since [2543][2543] gives \(2L<8.459412\), every above-baseline increase is at most \(S=8.459412-9P-4O\). Fix one group of baseline relative perimeter \(b\) and reflective multiplicity \(k\). The Fourier deficit lemma [2726, §1][2726] with \(K=8.66\) gives the closed-curve deficit bound \(t/2-t^2/8\), increasing on \(0\le t\le2\). Its \(t\) is at least
\[
         j t_0,\qquad  t_0=\frac{k(2\pi/3-2)}{Kk(b+S)+2\pi}.
\]
Indeed each corner gives \(2(\pi/3)-4\sin(\pi/6)=2\pi/3-2\), and the reflected length is at most \(k(b+S)\). From the deficit bound and the area of the closed reflection,
\[
      \text{relative perimeter}\ \ge\ b+b\,j(t_0/4-t_0^2/2).           \tag{2}
\]
For clarity, \(b/\sqrt{1-\eta}\ge b(1+\eta/2)\) for the nonnegative Fourier lower bound \(\eta=j t_0/2-(j t_0)^2/8\) (which is strictly below one here). Then \(j\le8\) gives (2). The no-corner \(j=0\) case is the ordinary isoperimetric bound.

The exact rational program encloses \(\pi\) using Machin's formula and alternating arctangent bounds, and takes outward square-root endpoints for \(P\) and \(O\) on the \(10^9\) grid. For each type it takes a lower \(t_0\) using a lower numerator and upper denominator; all such bounds have \(0<8t_0<2\). Equivalently, first substitute this lower \(t_0\) in the monotone Fourier expression and then apply \(j\le8\), so no monotonicity of a polynomial outside that interval is needed. The verifier checks a safe \(0.0014\) lower slope in all four types. The four slope lower endpoints on the \(10^9\) grid are respectively 1514601, 1519186, 1741255 and 1445814. Consequently the following original length floors hold:
\[
 \begin{array}{c|c}
  \text{type} & \text{internal perimeter lower bound}\\ \hline
  C\text{ (the quarter-disk)} & P\ \text{exact}\\
  \text{ordinary owner} & P+0.0014j\\
  \text{ordinary one-wall} & O+0.0014j\\
  B\text{ (before filling)} & P+O+0.0014j\\
  \text{wall-free} & 2P+0.0014j .
 \end{array}
\]

## 3. Exact convex allocation contradicts the pressure bound

For each degree profile, take lower rational endpoints \(P_-,O_-\) in these nine non-pocket length floors. With \(P_+\) the upper endpoint, the left side of (1) is at most
\[
          P_+^2+\sum_{i\ne C}\lambda_i^2
                         -\tfrac12(\lambda_B+P_-)^2 .                  \tag{3}
\]
The nine \(\lambda_i\) range over the real simplex given by the individual floors and \(\sum_{i\ne C}\lambda_i\le8.459412-P_-\). The function (3) is convex in those real lengths (its Hessian has diagonal one at \(B\) and two elsewhere). It is nondecreasing in each coordinate since \(\lambda_B>P_-\). Thus its maximum is attained at a vertex with all residual slack assigned to one non-pocket chamber; it is not necessary to discretize the length variables.

Sort the three ordinary owner counts, the three ordinary single-wall counts and the two wall-free counts separately. These permutations leave the floor and objective data invariant, so this covers all unsorted possibilities. Enumerate wall counts \(1,\ldots,7\), relaxed interior counts \(0,\ldots,8\) of sum at most eleven, and the single filled-\(B\) count determined by total \(27\). The checker verifies all 55,320 profiles and every slack vertex. The exact upper bound in (3) is
\[
       \frac{12464504344384987205}{2\cdot10^{18}} < 6.2323 ,
\]
whereas a downward rational square root for \(\sqrt3\) gives the right side of (1) greater than \(6.2353\). This contradicts (1) and proves \(q_D=1\) under the stated premise.

## Reproduction and scope

Run:

```bash
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

All numerical inputs to the mathematical checks are exact fractions and all profile and vertex comparisons are integers. The [antecedent ledger](antecedents.tsv) pins the public theorem leaves. The result does not exclude \(q_D=0\), does not cover fragmented labels, and does not determine the global minimizing ten-square topology or its length. No novelty priority or external peer review is claimed.

[2543]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2681]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[2694]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[2700]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[2726]: https://github.com/blakestone-x/math/blob/5e09667aad733fa74868cd3a513896a7defa7683/Square-Partitions/ten-square-connected-x2-q1-fourier-defect-2726/theorem.md
[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2747]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
