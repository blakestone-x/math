# A \(2/3\) power trace lower bound for every list of planar directions

This **supersedes the variation-only obstruction** in lower-cycle.md. No restriction on spacing, frequency or recurrence of the directions is needed. The proof covers every level-homogeneous lacunary binary tree. The general node-dependent case remains open.

Use the Walsh implementation in lower-cycle.md. Retain \(H\ge h/2\) levels with one fixed coordinate of magnitude at least \(1/\sqrt2\), freeze unused bits, take slopes \(s_i=u_{i,2}/u_{i,1}\) in reverse order. These all belong to \([-1,1]\). The scalar martingale starts at \(W=1,Y=y\) with \(|y|\le3\). At each step choose a predictable fraction \(0\le t\le1\), bet \(a_i=tW\), update
\[
 W'=W+tW\varepsilon_i,\qquad Y'=Y+s_i tW\varepsilon_i
\]
with an independent fair sign. At zero capital the process freezes. I prove
\[
 \mathbb E W_H\log W_H\gtrsim H^{2/3}(1+\mathbb E|Y_H|)
\]
for some strategy when \(H\) is large. The crucial repair is a **uniform gap to a concave majorant**.

Give a reward \(Wr(t)\) where \(r(t)=\min(t,4t^2)\). Since the mean of \((1\pm t)\log(1\pm t)\) is at least \(t^2/2\), the expected total reward is bounded by eight times the terminal entropy. Let \(M\) be the supremum of the expected reward divided by \(1+\mathbb E|Y_H|\) over all strategies and \(|y|\le3\), enlarged to at least one. For the last \(j\) steps let \(F_j(z)\) be the optimal expected total reward minus \(M\mathbb E|Y_H|\) starting at \(W=1,Y=z\), defined on the entire real line. Then \(F_0(z)=-M|z|\) and for \(s=s_{H-j+1}\)
\[
 F_j(z)=\max_{0\le t\le1}\left[r(t)+
 \sum_{\pm}\frac{1\pm t}{2}F_{j-1}\left(s+\frac{z-s}{1\pm t}\right)\right].
\]
This follows by pathwise homogeneity in the current state. The minus term at \(t=1\) means \(-M|z-s|/2\), continuous since \(-M|z|\le F_j(z)\le j-M|z|\) by skipping and Jensen. \(F_j\) is \(M\)-Lipschitz since the stakes are independent of \(z\) for fixed controls. It is at most \(M\) on \([-3,3]\) by skipping prior steps.

Let \(V_j\) be the least concave majorant on the line. It lies between the same two cones and hence is \(M\)-Lipschitz. It is affine locally wherever \(V_j>F_j\), since on a short such interval one can replace it by its chord while still dominating \(F_j\). I claim that
\[
                 0\le V_j-F_j\le 1/6
\]
uniformly. At \(j=0\) this holds. Given it at \(j-1\), form \(U\) by the same recursion with old value \(V_{j-1}\) and reward \(t\). This is jointly concave in \((z,t)\) before maximization since each branch term is a perspective of a concave function. Therefore \(U\) is concave and \(V_j\le U\). At a fixed \(z\) choose the largest maximizing \(t\) of \(U(z)\). If \(t\ge1/4\), the rewards agree and the old error costs at most \(1/6\). Otherwise at least one branch argument is a contact point of the old envelope. Indeed if both were in noncontact intervals, their perspectives would be locally affine in \(t\), so an interior maximizer could be increased. At \(t=0\) the two arguments coincide and the one-sided derivative would equal one, also impossible. The contact branch has weight at least \(3/8\). Thus the old error costs at most \((5/8)(1/6)\) and changing the reward costs at most \(\max(t-4t^2)=1/16\), totaling \(1/6\). This proves the claim.

Now \(V_j\) are increasing since one can skip the prepended direction. The increment \(D_j=V_j-V_{j-1}\) satisfies \(D_j(s)\ge5/6\), because at \(s\) full betting gives \(F_j(s)\ge1+F_{j-1}(s)\). Put \(A_j=\int_{-3}^3 D_j,\ B_j=\int_{-2}^2|D_j'|^2\). Either \(D_j\ge1/3\) on \([s,s+1]\), or its first drop to \(1/3\) takes distance at most \(3A_j\). Hence \(1\lesssim A_j+\sqrt{A_jB_j}\). Areas telescope to \(O(M)\). With the nonnegative piecewise-linear cutoff \(\zeta\) equal to one on \([-2,2]\), zero outside \([-3,3]\), integration by parts gives
\[
 \int\zeta(|V_j'|^2-|V_{j-1}'|^2)
 =\int\zeta|D_j'|^2-2\int\zeta D_j\,dV_{j-1}''-2\int\zeta'D_j V_{j-1}'
 \ge B_j-2M A_j .
\]
The second derivative of a concave function is a nonpositive measure. Therefore \(\sum B_j\lesssim M^2\). Summing the drop estimate gives \(H\lesssim M+M^{3/2}\), as required.

Finally use exactly the Walsh matrices of lower-cycle.md. The leading input trace norms are at most \(2\) and \(3+\mathbb E|Y_H|\), with \(O(h\rho)\) errors since \(\mathbb E a_i\le1\). The leading output is half \(\mathbb E|\sum\sigma_i a_i\varepsilon_i|\). For \(W^*=\max W\), the expected entropy is bounded by \(2\mathbb E(W^*-1)\), by integrating the first crossing estimate \(\mathbb E(W_H1_{W_H\ge t})\le2t \Pr(W^*\ge t)\) over \(t>1\) against \(dt/t\). The discrete scalar Burkholder–Davis–Gundy inequality at exponent one gives
\[
 \mathbb E(W^*-1)\le C\mathbb E\sqrt{\sum_i a_i^2}
 \le C'\mathbb E_\sigma\mathbb E|\sum_i\sigma_i a_i\varepsilon_i|
\]
by ordinary Khintchine. Hence one deterministic choice yields the full trace gain. For an elementary BDG proof, let \(U_i=W_i-1\), \(U^*=\max|U_i|\), \(S^2=\sum_i a_i^2\). Stop at first \(|U_i|>\lambda\). Keep only later increments for which the cumulative post-increment square sum is at most \(\delta^2\lambda^2\), a predictable condition. This martingale has terminal second moment at most \(\delta^2\lambda^2\Pr(U^*>\lambda)\). On \(S\le\delta\lambda,\ U^*>2\lambda\) its maximum exceeds \((1-\delta)\lambda\) by the overshoot bound. Thus \(\Pr(U^*>2\lambda)\le\Pr(S>\delta\lambda)+\delta^2(1-\delta)^{-2}\Pr(U^*>\lambda)\). Integrate at \(\delta=1/4\). Khintchine follows from the second and fourth moments.
