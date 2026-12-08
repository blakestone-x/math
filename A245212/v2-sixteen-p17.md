# Dyadic exponent sixteen: \(p=17\) exact ceiling-run and inverse-ray replay

**Theorem.** No \(65536\cdot17^b q^c r^d\), \(17<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212). The [adaptive resonant reduction](v2-sixteen-p17-adaptive.md) proves \(b\le160\) and leaves 51,851 \((b,q)\) supports. This note closes those supports. The [checker](verify_v2_sixteen_p17.js) repeats the adaptive cuts and the earlier [ordinary mixed procedure](v2-five-three-odd-prime.md) in the positive-gap and late branches. In its bounded negative-gap branch it replaces per-exponent equality tests by a run jump and an exact inverse.

## Last-base ceiling and affine interval

For fixed \(b,q,c\) let \(H,S,U\) be the exact multiplicative values of the remaining cofactor \(65536\cdot17^bq^c\). Define \(E=2U-H\); a solution needs \(E>0\). With \(D=d+1\), let \(g=DE-S>0\), \(N=(D-1)H+S\). The [exact last-prime ceiling](v2-eleven-high.md) is \(r=\lceil N/g\rceil\). As in the [dyadic exponent twelve affine screen](v2-twelve-p13.md), \(q<r\le R\) is equivalent to \(N-qg\ge1,\ Rg-N\ge0\). These are integer affine inequalities in \(D\). Intersect them with \(\max(2,1+\lfloor S/E\rfloor)\le D\le d_{\max}+1\); when \(c\ge k\) further require \(D\le k\) by the uniform two-exponent branch. The resulting interval contains every admissible last exponent. Any exceptional \(r\mid2U_0\) is, as before, handled separately at fixed support.

## Jump over the entire inclusive run of the same ceiling

On \(g>0\), the derivative of \(N/g\) with respect to real \(D\) is
\[
 \frac{EH-(E+H)S}{(DE-S)^2}.
\]
Its sign is constant. More directly, take the current \(D\) in the admissible interval, and its exact ceiling \(r\). Write
\[
 u=rg-N,\qquad s=rE-H ;
\]
then \(0\le u\le g-1\). At \(D+j\) for integer \(j\ge0\), the upper slack for retaining ceiling \(r\) is \(u+s j\); the lower integer slack for the strict condition \(N>(r-1)g\) is
\[
  g-u-1+(E-s)j .
\]
The last base remains exactly \(r\) if and only if both slacks are nonnegative. Hence the inclusive endpoint of this run is the upper admissible endpoint, clipped by:
\[
 D+\left\lfloor\frac{u}{-s}\right\rfloor \quad(s<0),
 \qquad
 D+\left\lfloor\frac{g-u-1}{s-E}\right\rfloor \quad(s>E).
\]
For \(0\le s\le E\), neither slack decreases. The two decreasing cases are disjoint since \(E>0\). Equality of the upper slack with zero is allowed; the subtraction of 1 in the lower slack encodes the strict lower endpoint. Thus every integer in the run, including the clipped final value, has that ceiling. The next iteration starts at one plus the inclusive endpoint, so no possible exponent is skipped. The checker also compares this formula to direct enumeration on small integer affine cases.

## Recover at most one admissible exponent from each surviving ceiling

For a ceiling \(r\), reject even \(r\) and reject \(r\nmid H+S\), a necessary original congruence modulo a genuine last prime. Using \(h_r(d)=L_r-S_r(d)/(r-1)\), the remaining normalized equality is
\[
 T=Z S_r(d),\qquad T=2U(r-1)-rH,\quad Z=(r-1)S-H.
\]
If exactly one of \(T,Z\) is zero, or the nonzero signs differ, there is no solution because \(S_r(d)>0\). Otherwise, in the nonzero same-sign case,
\[
 \frac{L_r}{S_r(d)}=\frac{D}{1-r^{-D}}\in(D,D+1)
\]
since \(r^D>D+1\) for \(r\ge3,\ D\ge2\). There is therefore at most one possible exponent factor on the whole run:
\[
 D_*=\left\lfloor\frac{rZ}{(r-1)T}\right\rfloor .
\]
If both \(T,Z\) are negative the quotient is still positive, so BigInt truncation gives its floor. We test exact equality only when \(D_*\) lies in the closed run, not just at the first or last endpoint. If \(T=Z=0\), the ray equality holds at every exponent; the checker tests its first value directly rather than discarding it. No such degeneracy occurs in this replay. Composite ceilings may remain after congruence screens, but it is safe to test them by the same exact algebraic formula: no tested equality occurs.

## Exact scope and counters

| Range \(b\) | Supports replayed | Admissible \(D\) values | Distinct ceiling runs | After modular divisibility | Exact inverse tests |
|---|---:|---:|---:|---:|---:|
| 1–40 | 5,867 | 1,675,739 | 1,588,623 | 1,423 | 207 |
| 41–80 | 15,002 | 12,953,913 | 12,311,506 | 4,895 | 463 |
| 81–120 | 22,535 | 41,641,611 | 39,194,734 | 10,373 | 775 |
| 121–160 | 8,447 | 33,244,876 | 30,995,754 | 6,669 | 452 |
| 161–165 (redundant final cutoff control) | 0 | 0 | 0 | 0 | 0 |
| Total | 51,851 | 89,516,139 | 84,090,617 | 23,360 | 1,897 |

The pre-interval rectangles contain 157,232,705 candidate values; the bounded replay avoids them via affine intersections. There are also 16,232,219 ordinary mixed exponent pairs and 69 late pairs, none reaching equality. Run the Node.js 18+ source with one of the literal argument pairs `1 40`, `41 80`, `81 120`, `121 160`, `161 165` (optional `--progress`). The separate adaptive checker proves that no higher \(b\) support remains through the linear-log cutoff \(b\le727\). Guards raise errors rather than silently truncating any admitted range.
