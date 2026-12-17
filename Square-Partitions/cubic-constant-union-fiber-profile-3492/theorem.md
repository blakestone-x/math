# Exact three-phase profile with constant occupied axial fiber length in the cubic torus

## Statements and scope

In the unit cubic three-torus consider three labels \(A,B,E\) of prescribed volumes \((\mu/2,\mu/2,1-\mu)\), \(0<\mu<1\). Count each interface once. Assume that along some coordinate direction **the length of \(A\cup B\) is exactly \(\mu\) on almost every fiber circle**. The individual fiber lengths of \(A,B\) are not prescribed and need not have the same support. Then the minimum is
\[
                  \min\{3,\ 2+(\sqrt{15}/2)\mu\}.                 \tag{1}
\]
Put \(\mu_0=2/\sqrt{15}\). Above \(\mu_0\) the only minimizing geometry is the Double Slab. Below \(\mu_0\) the only other geometry, described next, minimizes, and at \(\mu_0\) both do. These statements are up to translations and coordinate choices, with sets understood modulo null sets.

For the second geometry, choose \(x\) along the fibers, \(y\) transverse to them and \(z\) the remaining passive coordinate. Set \(d_0=8\sqrt{15}/7\). The length \(a(y)\) of \(A\) in the fiber rises linearly from \(0\) to \(\mu\) on an interval of length \(\mu/d_0\), stays at \(\mu\) on an interval of length \(1/2-\mu/d_0\), falls linearly to \(0\) on another interval of length \(\mu/d_0\), and stays at \(0\) on the rest. On the oriented \(x\) circle take the occupied interval to start at \(c-a(y)/8\), take its first \(a(y)\) units to be \(A\), and the next \(\mu-a(y)\) to be \(B\). Reflecting the \(x\) circle gives the reversed order. This geometry has two linear-exchange ramps and is not the Cylinder String.

The constant-length condition is a restriction of the admissible class, not an unrestricted cubic classification. The next consequence applies without requiring the occupied lengths to be constant.

**Robust gate.** Let \(\sigma(y)=|(A\cup B)_y|\) along a chosen coordinate direction and \(s_*=.52\). Suppose \(\mu\le .544\), with the same equal small volumes. If \(s_*\le\sigma<1\) a.e. on the base, then \(P\ge3\), with equality only for the coordinate Double Slab along that direction. Thus a non-slab partition at or below both model scores in the cubic crossover range would need, in every coordinate direction, a positive-area set where \(\sigma<.52\) or where \(\sigma=1\). More generally, if
\[
             \int(\sigma-s_*)_+\le .02496 ,
\]
then
\[
             P\ge3-|\{\sigma<s_*\}|-2|\{\sigma=0\}|-2|\{\sigma=1\}|.          \tag{1a}
\]
The gate is an explicit test for variable fiber lengths; it does not prove that every global competitor passes the test.

## 1. Pairwise flux gives a scalar split problem

Fix an eligible \(x\) axis and set \(a(y,z)=|A_{y,z}|\), \(t=a/\mu\); then \(0\le t\le1\), \(t\in BV(T^2)\) and \(\int t=1/2\). For an interface \(i,j\) push \((|\nu_x|,-\nu_{\rm base})\) to the base, orienting \(\nu\) outward from \(i\). Its first component is the fiber count \(N_{ij}\) by BV slicing; let \(F_{ij}\) be the signed vector second component, so \(F_{ji}=-F_{ij}\). The pushed perimeter bounds the variation of this unit-vector pushforward. In distributions,
\[
      Da=F_{AE}+F_{AB},\qquad F_{AE}+F_{BE}=D| (A\cup B)_{y,z}|=0.
\]
Thus \(Da=(F_{AE}-F_{BE})/2+F_{AB}\), including its singular part.

If both small labels occur on a fiber, all three labels occur since \(\mu<1\). Then \(N_{AE}+N_{BE}\) is even and at least two. When it is two there is at least one \(AB\) transition. For \(0\le p\le1\), pair the horizontal components on \(AE,BE,AB\) in directions \((p/2)e,-(p/2)e,pe\), respectively, where \(e\) is the direction of \(\nabla a\). Pair the count components with the complementary positive unit components. The derivative charge is \(p|\nabla a|\), and the count charge is at least
\[
                   2\sqrt{1-p^2/4}+\sqrt{1-p^2}.
\]
Indeed when there are at least four exterior counts their first terms alone are at least \(4\sqrt{1-p^2/4}\), which is larger. When just one small label occurs the elementary count is at least two, and \(\nabla a=0\) a.e. on these endpoint sets. On the singular part the sum of pair perimeters dominates \(|D^s a|\) by the signed identity above and the triangle inequality.

Define
\[
 p_0=\sqrt{15}/4,\qquad G(p)=2\sqrt{1-p^2/4}+\sqrt{1-p^2}-2,
 \quad H_\mu(d)=\sup_{0\le p\le p_0}(\mu p d+G(p)).
\]
Here \(G\) decreases from 1 to exactly zero on \([0,p_0]\), by the displayed formula. We have proved
\[
       P\ \ge\ 2+\mathcal S_\mu(t),\qquad
       \mathcal S_\mu(t)=\int_{\{0<t<1\}}H_\mu(|\nabla t|)
                                        +\mu |D^s t|(T^2).         \tag{2}
\]
The baseline 2 was charged on every fiber; the two endpoint sets in \(t\) have no further base-potential cost.

## 2. Exact lower bound for the split at the critical mass

Put \(m(v)=|\{t>v\}|\), \(r=|\{t=1\}|\), \(R=|\{t>0\}|\). Thus \(r\le1/2\le R\) and \(\int_0^1 m(v)\,dv=1/2\). Let \(g\) be the scalar square-torus perimeter function \(g(q)=2\min(\sqrt{\pi q},1,\sqrt{\pi(1-q)})\), with strict plateau equality only for coordinate bands, as recalled and proved in [H, §1].

For any affine \(b(q)\le p_0 g(q)\) on \([r,R]\), put
\[
                    p_q=\max(0,b(q))/g(q)
\]
if \(g(q)>0\), and \(p_q=0\) otherwise. The range-dual inequality is
\[
       \mathcal S_{\mu_0}(t)\ \ge\
            \mu_0 b(1/2)+\int_r^R G(p_q)\,dq .                     \tag{3}
\]
Here positivity of \(b\) itself is unnecessary. To prove (3), use \(p(v)=p_{m(v)}\) as the gradient dual choice at level \(v\). Pairing by a primitive of \(p(v)\), with slope at most \(p_0<1\), and applying BV coarea gives the charge \(\mu_0\int_0^1 p(v)P_{T^2}(\{t>v\})\,dv\), which is at least \(\mu_0\int_0^1 b(m(v))\,dv=\mu_0 b(1/2)\). The singular cost in (2) pays this weighted variation even at jumps. For the offset, the non-atomic part of the law of \(t\) maps under descending mass rank \(m(t)\) to Lebesgue measure on \([r,R]\) outside the intervals skipped at atoms. This follows from the decreasing rearrangement: at rank \(q\) the inverse level \(v\) satisfies \(m(v)\le q\le m(v)+|\{t=v\}|\). On each skipped rank interval at an interior level atom, \(\nabla t=0\) a.e. on that level and \(H_{\mu_0}(0)=1\) pays the entire average of \(G(p_q)\le1\). The offsets at the pure endpoints are not counted. This proves (3), independently of regularity or of the number of jumps.

**Central range.** If \([r,R]\subset[1/\pi,1-1/\pi]\), use \(b=2p_0\). As \(g=2\) and \(G(p_0)=0\), (3) is \(\mathcal S_{\mu_0}\ge2\mu_0p_0=1\).

**Analytic corner.** Suppose \(r,w=1-R\le.01\). Use half the chord of \(g\), so \(b(q)=\sqrt\pi[(1-v)\sqrt r+v\sqrt w]\) for \(v=(q-r)/(R-r)\), and \(p_q\le1/2<p_0\) by concavity of \(g\). The convex loss \(1-G(p)\) lies below its endpoint chord on \(0\le p\le1/2\), giving \(1-G(p)\le(6-\sqrt{15}-\sqrt3)p<.4p\) for \(p>0\). By symmetry, \(\int_0^1 q/g(q)\,dq=\int_0^1(1-q)/g(q)\,dq=1/4+1/(2\pi)\). Also \(v\le q/.98,\ 1-v\le(1-q)/.98\), and \(v,1-v\ge.49\) at \(q=1/2\). The coefficient of each \(\sqrt r,\sqrt w\) in the net affine gain minus offset loss therefore exceeds
\[
         \sqrt\pi\left(.516\cdot .49-\frac{.4(1/4+1/(2\pi))}{.98}\right)>.14 .
\]
The reduced interval costs at most \(r+w\le .1(\sqrt r+\sqrt w)\) compared with a full interval of offset 1. Thus (3) is strictly greater than 1 except at \(r=w=0\). There \(b=0\) gives baseline 1. Equality requires \(t=1/2\) a.e.: \(H_{\mu_0}(d)>1\) for \(d>0\) by the small positive \(p\) test, and no positive singular variation is possible at equality. The connected torus then makes \(t\) constant.

**Exterior rectangles.** Outside the central and analytic ranges, reflect the rank interval by \((r,R)\mapsto(1-R,1-r)\) if needed so that \(r\le1/\pi<.319,\ R\ge1/2\). The checker attached proves strict \(>1\) in (3) on the complete rectangle \(0\le r\le.319,\ 1/2\le R\le1\) away from the analytic corner. It uses exactly the range machinery of [H, §5], with the following substitutions:
* square profile \(g\) as there, and use \(\lfloor Qp_0\rfloor\) to form downward upper-endpoint allowances for the witnesses \(b(r),b(R)\), ensuring \(b\le p_0g\) everywhere by concavity;
* evaluate \(b(1/2)\) downward over the full parameter rectangle and multiply by the directionally correct lower or upper rational bound on \(\mu_0\);
* on each of the 512 normalized subintervals, enclose the physical level range and bound the ratio from above using the minimum endpoint lower \(g\) and maximum affine endpoint numerator, clipping at an upper bound for \(p_0\). Use the two downward square roots of \(1-p^2/4\) and \(1-p^2\) for a lower offset, clipped **below** at zero since actual \(G\ge0\) on the admissible range. The lower length factor \(R_0-r_1\) is valid for this nonnegative offset.

The arithmetic scale remains \(Q=10^8\). Machin's bound verifies the same directed \(\pi\) bound as in [H]. The bounds \(.96824583<p_0<.96824584\), \(.51639777<\mu_0<.51639778\) are checked by integer squares. A deterministic finite coarse witness lattice and a finer lattice around the best four candidates give a witness or fail explicitly; the acceptance computation checks the whole rectangle, not a sample. The parameter mesh step is .005 (shorter on a final subinterval), giving 6,396 strict rectangles, plus four entirely analytic rectangles. The least strict gap from 1 is \(514560/10^8\). Products fit signed 64-bit before division: the \(g\) computation clips the square at \(4Q^2\), affine/ratio products are at most \(2Q^2\) in absolute value, and averages are divided before multiplication by interval length. A square-root library call only proposes the integer root, checked against neighboring squares. Reflection covers the other exterior region since \(g(1-q)=g(q)\) and the affine mean evaluation is at \(1/2\).

This proves \(\mathcal S_{\mu_0}(t)\ge1\) for every admissible \(t\). For \(\mu\ge\mu_0\), the capped scalar integrand and its singular coefficient increase with \(\mu\), so \(\mathcal S_\mu(t)\ge1\). For \(\mu<\mu_0\), put \(\alpha=\mu/\mu_0\). Since \(G(p)\ge0\) for every retained \(p\), one has \(H_\mu(d)\ge\alpha H_{\mu_0}(d)\) and the singular coefficient scales exactly. Therefore \(\mathcal S_\mu(t)\ge\alpha=2\mu p_0\). This proves the lower bound (1) for all \(0<\mu<1\).

## 3. Attainment and all equality geometries

The Double Slab with interfaces normal to \(x\) has constant \(a=\mu/2\) and area 3. The stated ramp construction has a pure or mixed occupied interval of constant length \(\mu\) on every fiber, and exact labeled volumes by the symmetric ramp and plateau lengths. On a mixed ramp the two \(E\)-boundary speeds are \(|a'|/8=\sqrt{15}/7\) and the \(AB\)-boundary speed is \(7|a'|/8=\sqrt{15}\). The area per unit \(y\) there is \(16/7+4=44/7=2+p_0d_0\), and it is two elsewhere. The transition spans have total length \(2\mu/d_0<1\), and all boundaries meet continuously where a phase disappears. Thus this geometry has area \(2+2\mu p_0\). No smooth unconstrained stationarity is asserted at its ramp junctions.

If (2) is sharp at \(\mu=\mu_0\), the rank range must be central or the exact analytic corner, by the strict comparisons above. If \(\mu>\mu_0\), any central range has direct lower bound \(2\mu p_0>1\) for its split cost, so only the corner can minimize. If \(\mu<\mu_0\), equality in the scaling bound forces equality at \(\mu_0\) for the same \(t\); the constant corner is then excluded by its split cost 1, so the range is central. At a constant minimizing \(t=1/2\), equality in all fiber counts forces exactly three transitions and projected-area equality forces all interface normals to point along \(x\). Hence the cluster is the Double Slab.

In a central equality case use the constant \(p=p_0\) in the projected proof. Since \(p_0<1\), equality forces zero singular projected perimeter: the charged singular part is at most \(p_0|D^sa|\), bounded by \(p_0\) times the singular perimeter. On mixed fibers there are exactly two exterior counts and one \(AB\) count, because the extra-count bounds are strict at \(p_0\). Equality in the pushed measure norms and the unit-vector pairing requires the common projected directions from §1. In particular the two exterior boundary slopes relative to the direction of \(\nabla a\) have magnitude \(\sqrt{15}/7\), and the \(AB\) slope has magnitude \(\sqrt{15}\), as the horizontal-to-axial normal ratios \(p_0/2\,/\,\sqrt{1-p_0^2/4}\) and \(p_0/\sqrt{1-p_0^2}\) give. Both outward-gradient fluxes on the two \(E\) contacts are thus equal and opposite, and the \(AB\) contribution adds with the proper sign. Hence
\[
                         |\nabla a|=\sqrt{15}/7+\sqrt{15}=d_0
\]
almost everywhere in the mixed region. These conclusions also follow by testing the projected vector measure with the unit dual directions, where equality of integrated norms gives saturation on almost every surface point. In the pure fibers the perimeter saturates count two, hence both interface normals point along \(x\).

The coarea equality requires the superlevel sets of \(t\) to be coordinate bands. Every intermediate value is approached in measure, since otherwise the \(W^{1,1}\) function \(t\), which has both pure sets of positive measure in the central range, could be continuously truncated across a missing value interval to make a nonconstant \(W^{1,1}\) function of zero gradient. It also has no interior level atom by its nonzero gradient on the mixed set. Thus almost every intermediate area lies strictly in the scalar band's range. The bands have one orientation by nesting, so \(a\) depends on one base coordinate \(y\) and not \(z\). Absolute continuity in \(y\), the two tails of nested intervals and the slope equation give exactly two ramps of length \(\mu/d_0\). The mean fixes each pure interval's length to \(1/2-\mu/d_0\).

The projected normal directions give zero \(z\) component on every interface, including the pure base fibers and with no discarded singular area. The entire cluster is therefore independent of \(z\). In each mixed \(x\) circle the one occupied interval is divided once into \(A,B\), so on each connected ramp the label order is constant. For completeness the interval endpoints can be lifted locally to Lipschitz functions of \(y\): the projected component variation is absolutely continuous with bounded density by the exact normal ratios, and BV slicing then bounds slice mismatch by a constant times \(|\Delta y|\). Nearby intervals' endpoint changes are controlled by their \(L^1\) mismatch. This also matches the union intervals across the pure–mixed boundaries. If \(A\) comes first in positive \(x\) coordinates, the equality slopes force the occupied starting point's derivative to be \(-a'/8\); if \(B\) comes first the sign is reversed. Indeed the \(AB\) coordinate is, respectively, that start plus \(a\) or plus \(\mu-a\), and the projected sign on the exterior face of \(A\) is fixed by the sign of \(a'\) in the dual. Thus the start moves by \(\mu/8\) in magnitude over each ramp and is fixed in the pure intervals. If the order switched between ramps, its total change around the \(y\) circle would be \(\pm\mu/4\), not an integer. Periodicity therefore forces the same order in both ramps and integrates the start to \(c-a/8\) or its reflection. This recovers precisely the stated ramp geometry.

## 4. Variable union length: proof of the robust gate

Write \(a=|A_y|,\ b=|B_y|\), \(\sigma=a+b\), and \(\omega=a-b\) in the chosen direction. Set
\[
       t=\frac12+\frac{\operatorname{clip}(\omega,-s_*,s_*)}{2s_*},
          \qquad s_*=.52 ,
\]
where \(\operatorname{clip}\) truncates to its indicated interval. The exact flux identity now used is
\[
                        \tfrac12D\omega=(F_{AE}-F_{BE})/2+F_{AB} .
\]
It requires no assumption on \(D\sigma\). On the open middle range \(0<t<1\), its absolutely continuous part is \(s_*\nabla t\); the Lipschitz chain rule gives \(s_*|D^s t|\le|D^s\omega|/2\). With \(s_*\le\sigma<1\), both small labels occur in the middle range, because \(|\omega|<s_*\le\sigma\), and E occurs there as well. Thus the exact same dual as in §1, with \(\mu\) replaced by \(s_*\) in the split integrand, gives \(P\ge2+\mathcal S_{s_*}(t)\). In the endpoint ranges \(t=0,1\) the base count is at least two since the fiber is occupied and not full; we do not need either small label actually to vanish there.

Even without those bounds on \(\sigma\), the same proof loses at most one additional unit of area density where \(0<\sigma<s_*\): in the middle of the split range a one-small-label fiber may lose the single \(AB\) offset \(\sqrt{1-p^2}\le1\), with both exterior counts still charged. At \(\sigma=0\) the total target density is at most 3 and the derivative charge there is zero a.e.; at \(\sigma=1\) the loss is at most 2. For the latter claim, if \(0<t<1\) then both small labels occur, and the two \(AB\) transitions pay their horizontal charge and count offset \(2\sqrt{1-p^2}\). The baseline-plus-split offset demanded is \(2\sqrt{1-p^2/4}+\sqrt{1-p^2}\), with difference at most 2. If \(t\) is an endpoint the base demand is just two. No additional loss is required on the singular part. Summing these establishes
\[
          P\ge2+\mathcal S_{s_*}(t)-|\{\sigma<s_*\}|
                             -2|\{\sigma=0\}|-2|\{\sigma=1\}|.
\]

Since \(\int\omega=0\), clipping gives
\[
      \left|\int t-\tfrac12\right|
          \le\frac{\int (|\omega|-s_*)_+}{2s_*}
          \le\frac{\int(\sigma-s_*)_+}{2s_*}.
\]
Hence the integral hypothesis in (1a) gives \(\bar t=\int t\in[.476,.524]\). When the fibers satisfy the gate's pointwise hypotheses, \(\int(\sigma-s_*)_+=\mu-s_*\le.024<.02496\).

For every \(\bar t\in[.476,.524]\) the scalar split functional satisfies \(\mathcal S_{s_*}(t)\ge1\), with equality only at the constant function. To see this, repeat (3) with \(s_*\) in place of \(\mu_0\) and \(b(\bar t)\) in place of \(b(1/2)\). The proof of the rank offsets is unchanged. In the central range, \(b=2p_0\) gives the strictly larger value \(2s_*p_0>1\). In the nearly pure corner \(r,1-R\le.01\), the half chord gives each square-root gain coefficient at least
\[
 \sqrt\pi\big(.52\cdot.466-.4(1/4+1/(2\pi))/.98\big)>.12 ,
\]
using the same convex-loss estimates from §2. The interval shortening loses at most \(.1(\sqrt r+\sqrt{1-R})\), so this is strict except at \(r=0,R=1\), where equality forces a constant as before. Outside the central and analytic ranges, use the second mode of the same checker, which now encloses the affine evaluations over the full new mean interval rather than at \(1/2\). The other tail still follows by reflection because the mean interval is symmetric about \(1/2\). This mode checks 6,716 full rectangles plus four analytic corner rectangles and its minimum strict gap from 1 is \(762293/10^8\).

This proves (1a) and the robust gate. In its equality case \(t\) is a constant in \([.476,.524]\), so it is strictly between its clipping thresholds, and \(\int\omega=0\) then gives \(t=1/2\). All fibers have the three labels in positive lengths. If \(P=3\), the lower bound from the number of transitions alone makes every interface normal point along \(x\) and almost every fiber consist of three intervals. The cluster is a coordinate Double Slab.

## Dependencies and reproduction

- [H] [Exact Double Slab–Cylinder String crossover for axially separated labels](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md), square scalar profile and the directed rectangular proof format. The additional split offset, threshold and equality classification are proved here.
- Companion `verify.py` SHA-256 `046ac455fc57b638e0ee3e829ac218d97eff5b8332147b9644757f0b2986b656` and `replay.txt` SHA-256 `cbe8fce33a3cfb9c756ddd5d0846ed818dc40371d4a2c89902de572f0afaffc1`. Run with NumPy and assertions enabled; no inputs, sampled phase assumptions or optimizer are used.

This restricted theorem does not identify the global cubic phase diagram. No historical priority or external verification is claimed.
