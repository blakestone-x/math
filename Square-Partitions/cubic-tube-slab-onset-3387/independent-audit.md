# Independent internal audit: tube–slab onset

**Date:** 2026-12-17 UTC  
**Text:** *The unique onset of the slab lens and the tube–slab transition layer*  
**SHA-256:** `55f61ecbc0932f874d53dff31647ca972995a535863999ab88e3c24512507b22`  
**Verdict:** PASS. This is a separate internal AI check of the mathematical argument, not external peer review or a formal proof. The detailed check below concerns §§2–4, with a consistency review of §§1, 5 and 6.

## 1. The weighted planar inequality

[Lawlor, Definition 6.1 and Theorem 9.1](https://arxiv.org/pdf/1212.4580) apply in Euclidean space to the piecewise smooth competitors. For positive \(e\), the tensions \(1,p,p\) satisfy strict triangle inequalities, and the proposed tangent sum is
\[
 ((2p\cos\theta-1)\sin\gamma,(1-2p\cos\theta)\cos\gamma)=0 .
\]
The major left arc and two minor caps have the stipulated common endpoints. The cap on the left is inside the major segment for small \(\gamma\). With \(D(u)\asymp u\) near zero, \(D(\pi-\gamma)\asymp\gamma^{-2}\), the area ratio at \(\gamma=C_0\sqrt{e/\theta}\) is bounded below by a constant times \(C_0^2e\). The constants are uniform as \(\theta\) tends to zero because \(e/\theta^3=O(M)\). Choose \(C_0\) first; then \(\gamma/\theta=O(C_0\sqrt M)\). Thus the intermediate value argument is valid even at nearly degenerate tension. The major area differs from \(f\) by \(O(l^2\gamma)=O(e\sqrt M)\), with no loss of uniformity. The two cap projections onto their common chord each have length \(l\); hence the Wulff and major-chord bounds cancel precisely one \(l\).

[Braides, Conti and Garroni, Theorem 2.1 and Corollary 2.4](https://arxiv.org/pdf/2105.14530) apply to a finite label set in a bounded Lipschitz square and to the constant symmetric weights at the fixed value of \(p\). A compact exterior collar allows truncation by averaging. Local convergence in measure with bounded finite labels suffices for the areas there. For \(e>0\) the approximating areas have \(M_j=e_j k_0/k(q)\to M\) with \(p,q\) fixed. The zero-area case is handled separately.

## 2. Tube cut and constants

Cutting out the exterior tail adds at most twice the trace area to the sum of the retained partition perimeter and the removed union perimeter. If \(2(-w')>w^{2/3}\) almost everywhere while \(w>0\), \(w^{1/3}\) decreases faster than \(1/6\), incompatible with a vanishing initial value over a fixed width unless extinction occurs. The resulting gap is strict:
\[
 (36\pi)^{1/3}-1>3.8>3.3>\sigma .
\]
The single-volume bounds and \(w=o(1)\) give \(w=O(v)\) and \(P(E')=O(v^{2/3})\). Vertical variation cannot increase across a cylinder with horizontal normal. The limiting tube already pays its full perimeter in the horizontal component, forcing the residual axial variation to vanish. For the small chamber, planar slicing gives \(\sqrt{\operatorname{ess\,inf} e}\le\int\sqrt e=O(v^{2/3})\).

## 3. Dual estimate and the sharp leading term

The two dual vectors have norm at most one because \(z^2+\xi^2=1\) and \(z^2p^2+q^2\le1\). On the two small-chamber interfaces the bulk field has jump \(1/2\), so its additional cost is at most \(\|\xi\|_\infty P(E')/2\). Only the projected **horizontal** interface variations need be absolutely continuous in \(t\), which follows by slicing and the indicator-measure identities. Assigning \(q=q_*\) on a null set carrying \(D^s e\) therefore leaves the horizontal integral unchanged and pays the full singular contribution required by the chain rule.

On \([.28,.36]\), \(G\le2.127\) and \(|G''|\le5.982\). The net bulk coefficient \(.68\pi^2-3>3.7\) pays the mixed error after completing the square. The primitive \(Q\) gives the correct jump estimate even where the slice area jumps from zero: the singular bound uses its global Lipschitz constant. Layer integration gives \(2Q(M)=M|K|/k_0\), so the minimized quantity is
\[
  \inf_{x>0}\{2v'/\sqrt x+|K|x\}
       =3|K|^{1/3}(v')^{2/3},\qquad x=M/k_0.
\]
The error lost at the minimum slice is \(O(v^{4/3})\). The strict tail gap above absorbs \(O(w)\) on reversing the cut. These arguments include \(M=0\) by direct omission of small-chamber terms.

## 4. Scope

The tube comparison cancels first-order surface distortion by reflection. The axial atom supplies an independent volume-correction direction in §5; normalization by \(v\) avoids singular second-derivative estimates. The two quadratic supports on the non-slab side give the one-sided slope, while coexistence uses separation from slabs and compactness, not presumed uniqueness of the competing branch. The theorem does not specify the exact competing finite-volume geometry or an explicit small-volume threshold.
