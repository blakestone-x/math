# Exact second-variation obstruction to excluding isolated fence cycles

**Scope.** On a smooth strictly convex planar wall of positive curvature, consider a differentiable local branch of proper orthogonal circular caps with constant arc length \(L>0\), endpoint normal angles \(\theta,\gamma\), \(0<u=\gamma-\theta<\pi\), and positive wall-arclength velocities \(v_0,v_1\). The global proper fixed-length successor of batch 3686 supplies such a branch whenever its chord-law arcs are genuine inside caps. Every arc has a nonnegative area-constrained second variation with exactly one-dimensional kernel, the slide along the branch. This applies at every isolated rational return, irrespective of its multiplier or return order. Individual-fence instability cannot exclude those cycles. It does not prove existence of those cycles, global minimality of the arcs, or local wall-shape maximality.

The circular minor arc makes angle \(2x=\pi-u\), curvature magnitude \(k=2x/L\). Write \(\kappa_i=1/R_i\) for the wall curvatures. The standard free-boundary second variation, e.g. [Bayle–Rosales (3.6)](https://www.ugr.es/~crosales/papers/profile_comp.pdf) in the Euclidean specialization, is
\[
 Q(\phi)=\int_0^L(\phi'^2-k^2\phi^2)\,ds-\kappa_0\phi(0)^2-\kappa_1\phi(L)^2,\qquad \int_0^L\phi=0 .
\]
For endpoint data \(a=\phi(0), b=\phi(L)\), put \(z=k(s-L/2)\), \(m=(a+b)/2\), \(\ell=(b-a)/2\), and
\[
 \Phi=m\frac{\cos z-\sin x/x}{\cos x-\sin x/x}+\ell\frac{\sin z}{\sin x},\qquad \psi=\phi-\Phi.
\]
The denominator \(\cos x-\sin x/x<0\) because \(\sin x-x\cos x\) starts at zero and has positive derivative. This \(\Phi\) has the desired traces and zero integral; \(\Phi''+k^2\Phi\) is a constant. Integration by parts kills the mixed interior term (zero traces and zero integral of \(\psi\)). The endpoint quadratic form of the bulk term on \(\Phi\) is obtained by taking the boundary pairing \([\Phi\Phi']_0^L\): its eigenvalues on the antisymmetric and symmetric directions are respectively
\[
 A_-=k\cot x,\qquad A_+=\frac{k\sin x}{\sin x/x-\cos x}.
\]
The remainder \(\int(\psi'^2-k^2\psi^2)\) is at least \((1-(kL/\pi)^2)\int\psi'^2\), by the Dirichlet Poincaré inequality. This is strictly coercive because the arc is short of a semicircle.

With \(C,D\) from the differentiated contact law (3686/3972), use \(C+D=A=L\tan x/(2x)\) and \(D=L(2x\csc(2x)-1)/(4x^2)>0\). The identity \(2\csc(2x)=\tan x+\cot x\) gives \(C-D=L(1-x\cot x)/(2x^2)>0\), so \(A_-=1/(C+D)\), \(A_+=1/(C-D)\). Thus the bulk endpoint matrix after imposing zero mean is \((C^2-D^2)^{-1}\left(\begin{smallmatrix}C&D\\D&C\end{smallmatrix}\right)\). If \(b_0,b_1\) are the positive angular velocities, the differentiated law gives
\[
 v_0=Cb_0+Db_1,\qquad v_1=Db_0+Cb_1,\qquad \kappa_i=b_i/v_i.
\]
Subtract the diagonal wall terms. For instance \(C v_0-(C^2-D^2)b_0=Dv_1\), yielding the exact formula
\[
 Q(\phi)=\int_0^L(\psi'^2-k^2\psi^2)\,ds+
 \frac{D}{C^2-D^2}\left(\sqrt{v_1/v_0}\,a+\sqrt{v_0/v_1}\,b\right)^2.
\]
It follows that the only kernel has \(\psi=0\) and \((a,b)\) proportional to \((v_0,-v_1)\). These opposite signs are the signed normal speeds of the sliding branch: the oriented arc tangent points inward at its first contact and outward at its last, while both walls move positively. This branch is area-preserving: first variation of constant length on orthogonal arcs is signed nonzero curvature times derivative of cap area. Its velocity lies in the constrained Hessian kernel, since the branch consists of constrained stationary cap curves at this common area. It is nonzero because its traces are nonzero, hence spans the one-dimensional kernel.

A proper orthogonal minor arc with no given branch has a direct complete second-variation test: with \(E=C^2-D^2\), the symmetric matrix has diagonal \(C/E-\kappa_0,C/E-\kappa_1\) and strictly positive off-diagonal \(D/E\). Thus it is stable iff \(C-E\kappa_i>0\) for both \(i\) and \((C-E\kappa_0)(C-E\kappa_1)\ge D^2\); strict determinant implies no kernel. A separate cold audit reconstructed the contact identities and the endpoint form from the Euclidean free-boundary index form. The result is about fixed-wall second variation only.

**Next viable distinction.** The exact square depends only on one arc and the first derivative of the local sliding law. To constrain an isolated return one must exploit compatibility between different caps, e.g. competitors at equal areas with other endpoint pairings, or wall-variation information beyond single-cap stability; multiplying or summing these nonnegative forms within the unchanged-wall problem cannot infer a return multiplier of one.