# A strict midpoint-defect charge for the isolated-chord seam

Retain the hypotheses of [batch 791](isolated-seam-minimum-791.md) in the 17-point Erdős #132 residual, and let \(d,s,t\) be the second-largest, smallest and third-largest distances, respectively, after normalizing diameter to \(1\). Write \(Q,H,A,B,\sigma\) for the corresponding staircase and incident-chord charges. When referring to the third-distance packing, use the hypotheses and notation of [batches 793](isolated-third-distance-793.md) and [795](isolated-projective-packing-795.md): \(p,q\) are the numbers of used isolated endpoints on the two banks, \(c\) is the number of their nonempty chord components, and \(\tau_t\) is the lower separation between distinct components.

**Theorem.** Set \(K=d^2+2s^2-1\). When \(K\le0\), use the original \(\widehat\beta=\beta_s\) of batch 791. When \(K>0\), put
\[
 C=d-s^2/d,\quad \beta_s=\arccos C,\quad
 \lambda=\frac{d\sin\beta_s}{1+d},\quad
 X_0=\lambda\bigl(\sqrt{\lambda^2+K}-\lambda\bigr),\quad
 \widehat\beta=\arccos\!\left(\max\{0,C-X_0/d\}\right).
\]
In the latter case \(\widehat\beta>\beta_s\). Each isolated second-distance chord pays at least \(\widehat\beta\) on each boundary of the diameter staircase. Consequently the stronger seam is
\[
 AQ+BH+2\widehat\beta+(p+q-2)\sigma
             +(c-1)(\tau_t-2\sigma)<\pi .
\]
Without a third-distance charge, omit the last term.

## Proof of the new boundary charge

Take an oriented unit diameter vector \(u\) and an isolated length-\(d\) chord vector \(v\) at a seam boundary, oriented as in batch 791. Let \(\delta\in(0,\pi)\) be their angular difference and \(w\) their midpoint difference. Their mixed and same-role displacement norms respectively are the lengths of \(F\pm w\) and \(G\pm w\), with \(F=(u+v)/2,\ G=(u-v)/2\). All mixed lengths are \(\le d\), and all same-role lengths are \(\ge s\). Thus
\[
 |F|^2+|w|^2+2|F\cdot w|\le d^2,\qquad
 |G|^2+|w|^2-2|G\cdot w|\ge s^2.
\]
Writing \(X=d^2-d\cos\delta-s^2\) and subtracting yields
\[
 X\ge 2\bigl(|F\cdot w|+|G\cdot w|\bigr),\qquad
 |w|^2\ge s^2-|G|^2=(K-2X)/4.
\]
The new bound is needed only when \(K>0\), for which batch 791 gives \(\delta\ge\beta_s\). If \(\delta>\pi/2\), the claim is immediate. Otherwise, expressing \(w\) in the dual basis to \(F,G\) and applying the triangle inequality shows
\[
 |F\cdot w|+|G\cdot w|\ge
 \frac{|\det(F,G)|}{\max(|F|,|G|)}|w|
 \ge \frac{d\sin\beta_s}{1+d}|w| .
\]
Indeed \( |\det(F,G)|=d\sin\delta/2\), \(\max(|F|,|G|)\le (1+d)/2\), and sine is increasing from \(\beta_s\) to \(\pi/2\). Hence \(X\ge\lambda\sqrt{\max\{0,K-2X\}}\). If \(X<K/2\), squaring gives \(X\ge X_0\); if \(X\ge K/2\), this holds since \(X_0<K/2\). Substituting into the expression for \(X\) gives \(\delta\ge\widehat\beta\), including the assertion that no \(\delta<\pi/2\) can qualify if the cosine upper bound is nonpositive. Since \(C>0\) (as \(s\le t<d\)), \(X_0>0\), and \(\beta_s<\pi/2\), the improvement is strict. Summing with the unchanged interval charges proves the theorem.

## A strict exclusion not given by the preceding seams

In the ten-edge case with two single-edge isolated components, take \(d=19/20,\ t=91/100,\ s=13/50\). These parameter values satisfy the preceding projective packing inequality and the old seam \(2Q+H+2\beta_s+\tau_t<\pi\) (old left side approximately \(3.10859\)). The new left side is approximately \(3.17858\), so it excludes these parameters. This is a comparison of necessary inequalities, not a realization claim.

For exact checks, \(C_t=t/d\) in \(\tau_t=2\arccos C_t\). The angles \(\arccos((1+d)/2),\arccos d,\beta_s,\tau_t/2\) are bracketed respectively by \((.224,.225),(.317,.318),(.497,.498),(.291,.292)\); all follow by the alternating cosine bounds through degrees 6 and 4 on the rational endpoints. This makes the old sum \(<3.116<223/71\). For the new sum, \(\lambda>.232\) by squaring its formula, and \(K=.0377\). Thus \(X_0>.0163\) since \((.0163)^2<(.232)^2(K-2(.0163))\). It follows that \(C-X_0/d<\cos(.532)\), again by the degree-six lower cosine bound, and the new sum is \(>3.176>22/7\).

## Rigidity at the projective lower limit

If \(c\ge2\) and \(t/d=\cos(\pi/(2c))\), then all components consist of a single chord, and their endpoints are the vertices of a regular \(2c\)-gon whose diameters are the chords. Indeed batch 795 gives \(c\tau_t\le\pi\), while this value of \(t/d\) gives \(\tau_t\ge\pi/c\). Equality in the packed inequality therefore leaves no incident steps. All projective gaps are \(\pi/c\). For adjacent directions (reversing one at the wrap), the two mixed intercomponent distances have squared mean \(d^2\cos^2(\pi/(2c))+|w|^2\le t^2\), forcing the midpoints to coincide. Thus the directions are evenly spaced and the endpoint claim follows.

Every active vertex must lie in the intersection of the radius-\(d\) disks around these regular endpoints, since no edge involving an isolated endpoint has length \(1\). With the common midpoint as origin and \(\gamma=\pi/(2c)\), for any active point of radial distance \(R\) there is an isolated endpoint within directional angle \(\gamma\) of the opposite ray. Its distance is at least \(\sqrt{R^2+d^2/4+Rd\cos\gamma}\). Thus every active point has \(R\le d(\sqrt{3+\cos^2\gamma}-\cos\gamma)/2\). The presence of a unit edge requires twice this radial bound to be at least \(1\). This rigidity concerns the equality case only; the full 17-point problem remains open.
