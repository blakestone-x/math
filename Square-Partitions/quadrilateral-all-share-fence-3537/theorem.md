# The disk beats every convex quadrilateral at every share

17 December 2026. Exact corollary of Berry et al. and Bogosel–Bucur–Fragalà.

**Theorem.** Let Q be a convex quadrilateral, D the equal-area disk, and \(I_\Omega(c)\) the relative perimeter infimum for volume share \(c\) in the open container \(\Omega\). Then for every \(0<c<1\),
\[
             I_Q(c)^2<\frac{951}{1000}\,I_D(c)^2.
\]
Here relative perimeter counts the internal fence only. This does not identify which quadrilateral has the largest profile at a given share.

**Proof.** By a common homothety the domains have area \(\pi\). Write \(P_\Omega(A)=I_\Omega(A/\pi)\). Complementation lets us take \(0<A\le \pi/2\). One interior angle of \(Q\) is at most \(\pi/2\). The small corner sector and the concavity of the squared profile, as in [B, Proposition 3.2], give \(P_Q(A)^2\le\pi A\) on the entire interval. The same concavity and complement symmetry give \(P_Q(A)^2\le P_Q(\pi/2)^2\): the midpoint is the mean of \(A\) and \(\pi-A\) and the squared profiles there agree. The concavity for polygons is stated explicitly in [BBF, Remark 7(ii), immediately after (13)]; [B, Lemma 2.2] gives the smooth convex case and also discusses approximation.

By [BBF, Theorem 1], the maximum squared bisection perimeter among area-one convex quadrilaterals is \(\alpha_*\), the unique zero on \((\pi/3,\pi/2)\) of
\[
 f(x)=(\pi/2-x)(\tan^2 x+x^2)-x^2\tan x .
\]
Lengths squared scale like area, giving \(P_Q(\pi/2)^2\le\pi\alpha_*\). Set \(b=551/500\). The elementary comparisons in the appendix give \(\alpha_*<b<\pi/2\). From [B, Theorem 3.8], \(P_D(A)^2\ge16A(\pi-A)/\pi^2\). Thus
\[
 \frac{P_Q(A)^2}{P_D(A)^2}
 \le \frac{\min(\pi A,\pi b)}{16A(\pi-A)/\pi^2}
 \le \frac{\pi^3}{16(\pi-b)}<\frac{951}{1000}.
\]
The second inequality follows because the quotient on the first branch increases up to \(A=b\), and on the second branch \(A(\pi-A)\) is nondecreasing up to half. This includes the half-share and is strict after the last comparison. \(\square\)

## Exact rational appendix

The elementary bounds \(333/106<\pi<355/113\) follow, for instance, from Machin's formula \(\pi=16\arctan(1/5)-4\arctan(1/239)\), using alternating sums through index 5 for lower bounds on arctangent and index 4 for upper bounds. Machin's formula follows from \(\tan(4\arctan(1/5))=120/119\) and the tangent subtraction formula on the acute-angle branch. All expressions here use indices starting at zero.

At \(x=\pi/3\),
\[
 f(\pi/3)=\frac{\pi}{18}\left(9+\frac{\pi^2}{3}-2\pi\sqrt3\right)>0,
\]
using \(3<\pi<22/7\) and \(\sqrt3<7/4\). At \(x=b\), put \(s_j=\sum_{k=0}^j(-1)^k b^{2k+1}/(2k+1)!\) and \(t_j=\sum_{k=0}^j(-1)^k b^{2k}/(2k)!\). The alternating bounds give \(s_5\le\sin b\le s_6\) and \(0<t_5\le\cos b\le t_6\). Direct rational comparison gives
\[
 s_5-\frac{19745}{10000}t_6>0,\qquad
 \frac{19746}{10000}t_5-s_6>0,
\]
as can be checked by multiplication by the factorials and powers of \(500\) in the sums. Hence \(19745/10000<\tan b<19746/10000\) and
\[
 f(b)<\Big(\frac{355}{226}-b\Big)
        \Big[\Big(\frac{19746}{10000}\Big)^2+b^2\Big]
        -b^2\frac{19745}{10000}
      =-\frac{475894201}{706250000000}<0.
\]
Since \(\pi/3<b<\pi/2\), the uniqueness in [BBF] gives the claimed root enclosure. Finally,
\[
 \frac{\pi^3}{16(\pi-b)}
 <\frac{(355/113)^3}{16(333/106-551/500)}
 =\frac{296395046875}{311937016636}
 <\frac{951}{1000}.
\]

## Sources and scope

- [B] J. Berry et al., [*The Convex Body Isoperimetric Conjecture in the Plane*](https://scholar.rose-hulman.edu/rhumj/vol18/iss2/2/), Rose-Hulman Undergraduate Mathematics Journal 18 (2017), Article 2. Inputs are Proposition 3.2 and Theorem 3.8; compare Lemma 2.2 for the smooth squared-profile concavity statement. Proposition 3.5 already establishes the all-share parallelogram comparison; Corollary 3.4 treats triangles.
- [BBF] B. Bogosel, D. Bucur and I. Fragalà, [*Symmetry breaking in the polygonal Szegö–Weinberger inequality as \(p\to1^+\): the longest shortest-fence quadrilateral*](https://arxiv.org/html/2609.07929v1#Thmtheorem1), arXiv:2609.07929v1 (September 2026), Theorem 1 and Remark 7(ii). Its area-one bisection result, including its certified numerical component, is used as stated here, not independently reproved.
- The separate general convex question is discussed by B. Bogosel and É. Oudet, [*Longest minimal length partitions*](https://arxiv.org/abs/2102.02891). This note is a literature corollary, not a new proof of either underlying result or a priority claim.