# Exact two-convergent rotation cutoff across the crossover

18 December 2026. Independently cold audited. This proves an exact cutoff on both sides of the transition between two competing convergents, extending the isolated formula of [3794](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/A374411/exact-isolated-convergent-window-3794/theorem.md). No unrestricted cutoff claim.

## Statement

For a convergent denominator \(d\ge2\), with next denominator \(S\), let
\[
 L_d=\|d\theta\|,\quad \alpha_d=\|S\theta\|/L_d,\quad
 m_d=k-d+2,\quad J^{(d)}_j=jS+\lceil j\alpha_d\rceil d,\quad
 M_d=\max_{1\le j<m_d}(J^{(d)}_{m_d-j}-J^{(d)}_{-j}).
\]
We use \(M_d\) whenever \(k\ge d\); the definition does not require \(k<S\).
Let \(p,q,Q\) be consecutive convergent denominators with \(2\le q\le k<Q\). Write
\[
 r=\min(p,q-p)\ge2,\qquad \delta=\|p\theta\|,\quad
 L=\|q\theta\|,\quad A=\lfloor(k-p)/q\rfloor,\quad
 \sigma=\delta-AL,\qquad N=\max(M_q,M_r).
\]
If \(p<q/2\) then \(r=p\); if \(p>q/2\) then \(r=q-p\) is the denominator immediately before \(p\), because the continued-fraction coefficient taking \(p\) to \(q\) is one. Assume the usual strictly increasing consecutive convergents with nearest-integer errors, which suffices here since \(r\ge2\). Thus the two quantities \(M_q,M_r\) both refer to actual convergents.

Let \(H_n(w)\) be the minimum number of ambient orbit labels in a clockwise length-\(w\) arc with endpoints off the size-\(n\) orbit. If
\[
 H_N(\sigma)\ge h_0:=\max\{\lfloor k/2\rfloor+1,\ k-(q-r)+2\},
 \tag{1}
\]
then the exact eventual translation-rigidity cutoff is
\[
                  \boxed{R_\theta(k)=\max(M_q,M_r).}
\]
The explicit sufficient condition \(N\sigma\ge h_0+2A+1\) follows from the convergent length discrepancy \(<2\) in [3778](https://github.com/blakestone-x/math/blob/ae46191d307994d4eb6c29da5a78e31c50c2beac/A374411/cutoff-irrationality-exponent-3778/theorem.md), by writing \(\sigma=\delta-AL\).

In particular along any sequence of windows with \(q\to\infty\), \(p/q\to\gamma\in(0,1)\setminus\{1/2\}\), \(k=q+s\) with fixed integer \(s\ge0\), and the partial quotient taking \(q\) to \(Q\) asymptotic to \(cq\) for a fixed \(c>0\), the exact formula holds eventually **on both sides of the crossover and on the equality line**. The case \(\gamma=1/2\) is not covered by this exact assertion; see [the normalized crossover proof](crossover.md) for its limiting formula. No claim is made outside condition (1) in general.

## 1. A denominator-wise endpoint lemma

The unimodular short-arc lattice identity from 3794 works for any \(d\) and its successor \(S\): orient angles so their errors are \(L_d,-\|S\theta\|\). Then the label differences in the strict clockwise arc of length \(L_d\) from a label are exactly \(J^{(d)}_j\), \(j\ne0\). Consequently the last-size swap construction gives \(R_\theta(k)\ge M_d\) for **every** \(k\ge d\), not just \(k<S\). At \(n=M_d-1\), choose a maximizing \(j\), put \(x=-J^{(d)}_{-j}\), and swap \(x,x+d\). The short arc has exactly \(m_d-2\) labels; they do not overlap the \(d-1\) numeric middle labels by convergent best approximation. This takes exactly \(k\) deletions in each subset. The numerical ranks and circular slots agree. Their sums differ by \(d<n-k\), since \(M_d\ge m_d S+d\) and \(S>d\), ruling out translation. This proves the lower bound in the theorem by using both denominators.

For the upper lemma, suppose \(n\ge M_d\) and two equal patterns have a subset \(U\) with a numeric deletion run of at least \(d\), and a gap in \(U\) whose angular length exceeds its match by \(t L_d\) for some positive integer \(t\). We claim this is impossible. Choose \(d\) consecutive labels of the deletion run; at most one can lie in a length-\(L_d\) generic subarc of any retained gap, by best approximation below \(d\). Any such subarc therefore contains at most \(m_d-1\) ambient labels. If the longer gap has clockwise endpoints \(z,y\), then \(z+d\) is out of range: otherwise a length-\(L_d\) arc starting immediately after \(z\) contains at least \(m_d\) labels. This includes the just-entered \(z+d\); if fewer than \(m_d-1\) strict interior short-arc lattice steps were available, some negative step \(J^{(d)}_{-j}\) and positive step \(J^{(d)}_{m_d-j}\) would both be unavailable, forcing \(n < J^{(d)}_{m_d-j}-J^{(d)}_{-j}\le M_d\). The backward version forces \(y-d\) out of range. Thus
\[
 z>n-d,\qquad y\le d .
\]

All \(m_d-1\) angular deletion labels \(z+J^{(d)}_{-j}\), \(1\le j\le m_d-1\), are present in the ambient range and strictly inside the longer gap. Indeed the smallest is at least
\[
 M_d-d+1-(m_d-1)S-\lfloor(m_d-1)\alpha_d\rfloor d\ge S-d+1>0,
\]
using \(M_d\ge m_dS+(\lceil m_d\alpha_d\rceil-1)d\). The largest is less than \(z\). Their numeric spacings are at least \(S>d\); thus at most one can be \(\le y\). At least \(m_d-2\) are numerically between \(y,z\). Also the designated numeric deletion run is entirely between those endpoints: each endpoint is retained, and neither outside portion has room for \(d\) labels. Its overlap with those short-arc deletions is at most one. There are thus at least \((m_d-2)+d-1=k-1\) deletions numerically strictly between \(y,z\). This also gives at least \(k-d+1\) such deletions since \(d\ge2\). The matching rank endpoints can consequently span at most \(z-y+d-1\) in the other subset. Angular shortening by \(tL_d\) forces their ordered raw difference to be \(y-z-td\), by irrationality, requiring span at least \(z-y+d\), a contradiction. In particular this endpoint argument does not require \(S>2d\).

## 2. Classifying a putative collision

Fix \(n\ge N\); the point-count bound (1) persists by nesting. Since two generic \(\sigma\) subarcs would cost more than \(k\) deletions, retained gaps have length at most \(2\sigma\le2\delta<1/2\) (here \(r\ge2\) forces \(q\ge5\)). Let \(e_i\) be the displacement between matched labels at numeric rank \(i\). Its range is at most \(k\), as a difference of two nondecreasing omission sequences in \([0,k]\). As in the one-residue-pair proof, orient angles with signed errors \(-\delta,L\) at \(p,q\). For a difference \(0<d\le k\), decompose \((d,\text{nearest integer to }d\theta)\) in the unimodular basis at \(p,q\), so \(d=cp+bq\) and the error is \(-c\delta+bL\). If \(c\ge2\), then \(b\le A\) and the error has magnitude at least \(2\sigma\); if \(c\le-2\), then \(b\ge1\) and the same holds. Neither is allowed for a matched gap difference, whose absolute size is strictly below \(2\sigma\). If \(c=0\) the difference is a multiple of \(q\); if \(c=\pm1\) its residue is \(\pm p\), and angular signs are respectively negative and positive, with magnitude at least \(\sigma\). Negative \(d\) reverses the signs.

If there are no nonmultiple angular changes, all displacements are congruent modulo \(q\). A nontranslation produces a numeric run of length at least \(q\). That subset has a larger gap since the gap sums agree and a nonconstant displacement changes at least one by irrationality. The change is a positive multiple of \(L\) without wrap, because \(\lfloor k/q\rfloor L<\delta<1/2\). The lemma with \(d=q\) excludes this.

Otherwise there are at most two nonmultiple changes: each requires a \(>\sigma\) gap in one subset, and each subset can supply at most one as \(H_n(\sigma)>k/2\). The sum of changes in displacements is zero modulo \(q\); hence exactly two occur, with opposite residues \(p,-p\), since \(q\nmid2p\). They have opposite angular signs, so each subset has a \(>\sigma\) gap, and the displacement residues take exactly two values at cyclic separation \(p\).

If some consecutive numeric ranks differ in displacement by at least \(q-r\), one subset has a deletion run of at least \(q-r\). Choose \(q-r\) consecutive labels in that run. At most one of them lies in the length-\(\sigma\) generic subarc of that subset's \(>\sigma\) gap (numeric differences are \(<q\), so angular separation is at least \(\delta\ge\sigma\)). Those deletions cost at least \(H_n(\sigma)+(q-r)-1>k\), impossible by (1). Therefore every nonzero step between consecutive numeric rank displacements must be \(+r\) or \(-r\): changes within one residue have magnitude at least \(q\), and changes between the two residues have least magnitude \(r\) and next magnitude \(q-r\). Since there are only two residues and \(q\nmid 2r\), the nonzero steps must alternate signs; the actual displacements take exactly two values at distance \(r\). A numeric jump forces a deletion run of length at least \(r\) in one subset, and the larger gap supplied by that subset exceeds its match by \(L_r\). Reflect both patterns together if needed to orient the earlier \(r\) step positively; the matched gap lengths are unchanged. Apply the endpoint lemma with \(d=r\) to finish.

For the discrepancy sufficiency in (1), write a length-\(\sigma\) arc as a length-\(\delta\) arc minus \(A\) consecutive length-\(L\) arcs. Each is a convergent length with discrepancy \(<2\), so \(H_N(\sigma)>N\sigma-2(A+1)\ge h_0-1\).

## 3. Exact formula for the whole fixed-excess crossover

In the stated asymptotic range \(A=0\) eventually, so \(\sigma=\delta\sim q^{-1}\). Also \(L_r/\sigma\to1\) whether \(r=p\) or \(r=q-p\). For any denominator \(d\), its determinant identity gives \(M_d=m_d/L_d+O(d)\). Thus \(M_r\sigma/q\to1-\rho\) with \(\rho=\min(\gamma,1-\gamma)<1/2\), whereas \(h_0/q\to1/2\): the second term \(k-(q-r)+2\) tends to \(\rho q\). With \(N\ge M_r\), the sufficient discrepancy gate holds eventually. This proves the exact max formula regardless of the relative size of \((s+2)c\) and \(1-\rho\).

The normalized earlier theorem is \(R_\theta(q+s)/q^2\to\max\{(s+2)c,1-\rho\}\), and by this theorem the precise finite winner is the larger short-arc lattice scale, including at equality of the limiting constants. It remains possible that other modes matter outside condition (1), including \(\gamma=1/2\) where this gap argument does not enforce the numerical budget.

## Reproducibility

Run `node check.cjs` for exact quadratic-field short-arc sweeps, guard evaluations, and witnesses. For q=21 and k=21 the earlier-convergent example has exact cutoff 299 although the main-window candidate is only 215; the checker tests the collision at 298, not merely one at 230. It also checks the golden examples of [the diagonal corollary](golden-diagonal.md). No finite replay replaces the endpoint argument.
