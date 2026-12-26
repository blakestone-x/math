# Sharp adiabaticity bound for coupled-qubit Otto strokes: monotonicity necessary, arbitrary protocols can invert populations

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `ef4409114e3ce4581e09e6916104bb9fdcda41b3e436e203b6d8c9a1ed987d28`. No external peer review or settled priority.
Independently internally audited mathematical solution, 26 December 2026. Primary Cleverson Cherubim, Thiago R. de Oliveira and Daniel Jonathan, "Nonadiabatic coupled-qubit Otto cycle with bidirectional operation and efficiency gains", arXiv:2201.01664, DOI10.1103/PhysRevE.105.044120, directly inspected May 3 2022 PDF, §II.A Eqs (2),(3),(7)–(9), §III.A p5 conjecture immediately after Eq15, §IV p8 and Appendix B p12. The authors ask whether the sudden-quench adiabaticity coefficient P0 is a lower bound for every monotonic field protocol, and suggest it might hold even for arbitrary protocols. We prove the first claim and disprove the second, even when field takes values only within the positive endpoint interval. More generally, exact sharp infimum under any total variation budget for the instantaneous eigenstate polar angle is given below. This is an exact finite-dimensional unitary model result, not a measured heat engine or physical device result. Priority provisional; no first quantum-control-geometric-bound or controllability claim.

## 1. Source model and exact scope
Consider source Hamiltonian H(t)=Jx σ1xσ2x+Jy σ1yσ2y+h(t)(σ1z+σ2z), with fixed Jx,Jy and h1>h2>0, field h(0)=h1, h(T)=h2. The source's convention selects the even-parity eigenstates ε1,ε4 and idle odd-parity Bell states ε2,ε3. Assume a=|Jx−Jy|>0 (the source's noncommuting case). An h-independent conjugation if needed flips the sign of off-diagonal term, giving the effective even-sector Hamiltonian
 H_e(h)=aσ_x+2hσ_z=E(h)n(h)·σ,
 E(h)=sqrt(a²+4h²), n(h)=(sinφ,0,cosφ), φ(h)=atan2(a,2h).
Indeed this is the 2×2 matrix with diagonal entries 2h,-2h and off diagonal Jx−Jy. The idle sector does not couple to it, so crossings against idle levels do not affect this transition. In the positive endpoint interval, φ1=φ(h1)<φ2=φ(h2) both in (0,π/2). Denote δ=φ2−φ1∈(0,π/2). The density matrix of ε1(h) has Bloch vector −n(h); ε4 has +n(h). Source P(T) is squared overlap between ε1(h2) and the evolved ε1(h1), its Eq8. Eq9 gives
 \[
 P_0=\frac{1+n(h_1)\cdot n(h_2)}2
     =\cos^2(\delta/2).
 \]
The identities are valid across crossings of parity-separated sectors. If a=0 and h positive, H_e commutes for all h and P=1=P0, so only a>0 is of interest. No thermalization assumptions needed for this individual transition.

**Theorem.** For every piecewise C¹ or absolutely continuous h(t) with finite total variation of φ(t)=φ(h(t)), put L=TV(φ;[0,T]). Then
 \[
 P(T)\ \ge\ \cos^2\!\left(\frac{\min\{L,\pi\}}2\right).
 \tag{1}
 \]
This holds also for finite jump-and-hold protocols with instantaneous jumps (state continuous across field jumps). In particular every monotonic protocol obeys P(T)≥P0, exactly as conjectured, because L=δ. The inequality also holds for the reversed monotone stroke.

**Sharp budget classification.** For every fixed a>0, h1>h2>0, every B≥δ, the infimum of P(T) over all smooth protocols h:[0,T]→[h2,h1] with fixed endpoints, arbitrary finite T>0, and TV(φ)≤B is exactly
 \[
 \inf P(T)=\cos^2\!\left(\frac{\min\{B,\pi\}}2\right).
 \tag{2}
 \]
For finite piecewise constant jump-and-hold protocols allowing instantaneous endpoint switches, the value is attained. In particular inf P=0 for arbitrary smooth bounded nonmonotonic protocols, for every genuinely noncommuting endpoint pair. This is a sharp variation constraint, not a time-optimal-control theorem and not an assertion that every smooth minimizer attains the infimum. The arbitrary-protocol conjecture is false even for h constrained to the endpoint interval and no added controls. Smooth isolated pulses are enough to violate it. No claim that a fixed positive time or imposed derivative bound achieves infimum.

## 2. Rigorous bound by angle tracking
Write r(t) for the unit Bloch vector evolved from r(0)=−n(h1), and g(t)=−n(h(t)) the instantaneous lower-level Bloch vector. The unitary equation gives
 \[
 \dot r=2E(h)n(h)\times r
 \]
(\hbar=1 as source; a change of time units does not affect argument). Let \(\vartheta(t)=\arccos(r(t)\cdot g(t))\) be the spherical distance, in [0,π]. We claim \(\vartheta(t)\le TV(\phi;[0,t])\).

One direct proof uses a rotating frame: let R_y(φ(t)) be rotation about y with R_y(φ)e_z=n, and x(t)=R_y(−φ(t))r(t). Then x(0)=−e_z and
 \[
 \dot x=2E(h)e_z\times x-\dot\phi(t)e_y\times x.
 \]
Remove the rotation about e_z by defining y(t)=R_z(−\omega(t))x(t), \(\omega(t)=2\int_0^t E(h(s))ds\). Then
 \[
 \dot y= -\dot\phi(t)\,[R_z(-\omega(t))e_y]\times y,\qquad
 |\dot y(t)|\le |\dot\phi(t)|.
 \]
The spherical geodesic distance from −e_z to y(t) equals that to x(t) because the removed rotation fixes −e_z, and equals \(\vartheta(t)\) by the first frame rotation. It is bounded by the length of the absolutely continuous curve y. Thus \(\vartheta\le L\), and intrinsically ≤π. Squared pure-state overlap equals (1+r·g)/2=cos²(ϑ/2), which is decreasing on ϑ∈[0,π], proving (1). This proof avoids differentiation of arccos at either pole. The same proof is the elementary projective-geodesic bound on Eq7: off-diagonal norm \(a|\dot h|/(a²+4h²)=|\dot\phi|/2\), so projective speed at most half angle variation. Standard geometric quantum speed-limit machinery is not new; see e.g. J. Anandan and Y. Aharonov, Phys. Rev. Lett. 65 (1990) 1697–1700, DOI10.1103/PhysRevLett.65.1697.

For jumps, during every constant-field hold r rotates around n, preserving current error θ. At a jump the state r remains fixed while g moves along the meridian by |Δφ|. Spherical triangle inequality raises θ by at most |Δφ|. Sum proves (1) for piecewise constant jumps mixed with absolutely continuous segments. This also supplies alternate elementary monotonic proof: approximate continuous protocol by constant steps with no excess variation and use continuity of unitary propagator against L¹ Hamiltonian changes. Smooth h reverse endpoints has same L; source microreversal Eq6 also proves same P for reverse stroke.

## 3. Exact attaining jump-and-hold sequence for any variation budget
Fix δ≤B, take A=min(B,π) (δ<π). Construct a finite angle sequence
 \[
 \phi_1=u_0,u_1,\ldots,u_s=\phi_2,\quad
 u_j\in[\phi_1,\phi_2],\quad \sum_{j=1}^s |u_j-u_{j-1}|=A.
 \tag{3}
 \]
Such a sequence exists explicitly: write (A−δ)/2=kδ+w with integer k≥0 and w∈[0,δ). First take k full round trips φ1→φ2→φ1, then if w>0 a partial round trip φ1→φ1+w→φ1, then the final leg φ1→φ2. These remain in the interval and have exactly A variation.

Use field inverse map h=a/(2tan u_j), all positive. We realize every jump in (3) instantaneously with prescribed intervening holds. In the xz plane write every Bloch vector on the circle as r=(sin v,0,cos v), angle modulo2π. At current field angle u, ground vector lies at v=u+π. Let signed error e=v−(u+π) chosen along the construction with |e|≤π. Initially e=0. At jump u→u+d, r unchanged, so e' = e−d. Immediately before this jump, if necessary use a half-turn about n(u) to reverse the sign of e, ensuring e has sign opposite d. A half-turn about axis n(u) maps plane angle v→2u−v modulo2π; hence e→−e modulo2π. Such a hold has duration exactly \(\pi/(2E(h(u)))>0\) and uses only permitted Hamiltonian. If e=0 or sign already correct, no hold is needed. Then after jump
 \[
 |e'|=|e|+|d| .
 \]
By induction partial |e| equals partial accumulated variation, never exceeds A≤π, so there is no signed angle ambiguity except at final antipode, where error is π regardless. At last endpoint \(\vartheta=A\), thus P=cos²(A/2), matching (1). Additional initial/final holds at endpoints preserve overlap. This explicit construction is a special two-axis rotation argument and does not require abstract optimal-control controllability or an infinitely long protocol.

For smooth admissible h, replace each instantaneous jump in angle sequence by a monotone C∞ ramp of duration η>0, flat to all derivative orders at both ends, using u(t)=u_start+(u_end−u_start)b(t/η) with a standard smooth increasing step b:[0,1]→[0,1]. This leaves total variation exactly A and field in [h2,h1]; retaining constant hold durations unchanged creates a globally smooth protocol. For the ramp unitary U_r one has \(\|U_r-I\|\le\int_0^\eta \|H_e(u(s))\|ds\le \eta E_{\max}\), directly integrating \(\dot U_r\) and using unitarity. A telescoping product over finitely many ramps gives operator-norm deviation ≤sη E_max from the attaining jump-and-hold protocol. Therefore P of these smooth protocols tends to cos²(A/2), proving sharp infimum (2). If A=δ, this is simply quench approached by fast smooth monotone ramp, so no contradiction with strict inequality for finite duration in some models. If A=π, P→0 and all sufficiently small positive η give P<P0. This yields smooth counterexamples for every positive endpoint pair h1>h2 and every a>0, even for the specific Fig2 parameter values of the original paper.

## 4. Concrete simple counterexample and thermodynamic consequence
For a short exact witness, choose a>0, φ1=π/12, φ2=5π/12 so δ=π/3. Then h1=a(2+√3)/2, h2=a(2−√3)/2; pick e.g. Jx=2a,Jy=a, both positive. Define jump-and-hold field h1→h2, hold at h2 duration π/(2E2), jump h2→h1, hold at h1 duration π/(2E1), jump h1→h2. Three jumps each of polar angle π/3 yield L=π. In the Bloch circle, ground starting angle φ1+π changes via first half-turn to 2φ2−φ1−π modulo2π; second half-turn sends it to 3φ1−2φ2+π, equal to φ2 because π=3δ. The final state is precisely +n(h2), i.e. ε4 rather than ε1. Hence P=0 while P0=cos²(π/6)=3/4. Smooth it as above to get strict violation for finite positive ramps, without h exceeding endpoints.

Original §III.A Eq13 decomposes expansion work:
 \[
 W_{2\to1}=f^{(2)}\big(E_2-E_1+2(1-P)E_1\big)
          =f^{(2)}(E_2+(1-2P)E_1),
 \]
where E_j=ε4^{(j)}=sqrt(a²+4h_j²) and f^{(2)}>0 for any finite positive bath inverse temperature. Thus expansion extracts work (negative W) iff P>(1+E2/E1)/2, exactly Eq15. Since P0>(1+E2/E1)/2 for h1>h2>0,
 \[
 P_0-\frac{1+E_2/E_1}{2}
 =\frac{4h_1h_2+a^2-(4h_2^2+a^2)}{2E_1E_2}
 =\frac{2h_2(h_1-h_2)}{E_1E_2}>0,
 \]
every monotone stroke in the paper has expansion work negative, establishing the proposed monotone thermodynamic implication for all durations. For arbitrary allowed h, the above smooth protocols approach P=0, so W_{2→1}>0, i.e. energy is injected rather than extracted during this nominal expansion. This does not violate second law; it is enhanced irreversible excitation under driven nonmonotonic control. Other cycle claims that assume P≥P0 should retain a monotone/variation restriction. We do not claim every particular efficiency figure invalid, nor a contradiction to the source numerical monotone examples. The original discussion Appendix B condition for finite threshold remains justified by P≥P0 for monotonic strokes; arbitrary protocol extension is not generally licensed.

## 5. Priority and method boundaries
Source direct PDF https://arxiv.org/pdf/2201.01664 §III.A p5 states the monotone conjecture and tentative arbitrary extension, §IV p8 restates absence of examples dipping below P0, Appendix B p12 repeats unrestricted speculation. Exact endpoint equations (2),(3),(8),(9),(15) checked. Live current blakestone-x/math code search exact source ID 2201.01664 returned no matches before investment; private notes exact ID search zero. Conventional direct searches by source ID, authors, source conjecture and coupled-qubit adiabaticity monotone protocol found original and related adiabatic control literature; no exact later resolution identified. Source search result DOI for published record to be confirmed before external release. Prior Suzuki and Nakazato, "Analytic estimation of transition between instantaneous eigenstates of quantum two-level system", arXiv1803.09472, Sci. Rep. 8 (2018) 16847, DOI10.1038/s41598-018-35741-5, develops analytic transition parametrization; standard adiabatic/eigenframe and projective geometric length estimates are credited, as is standard half-turn SU(2) kinematics. We do not claim these techniques are newly discovered. Distinct source response is exact monotone/all-protocol dichotomy and sharp total-angle-variation budget over same physical field interval. Priority not settled; independent review required. No external edits, no hardware performance, no communication.
