# Effective local rigidity at both five-mark endpoint lattice classes

Dec 19 UTC. Independently internally audited. Use the sheared gauge of 3920, the endpoint representatives \(B_i=A_i/10\) of 3941, and \(t=2s\). Both \(A_i\) are in the 3941 theorem, where their entries are specified column by column. Suppose a physical basis \(B=A/10\) is \(K_s\)-admissible. If \(0\le t\le 1/12\) and \(\|A-A_i\|_\infty\le1/20\) in entrywise max norm for either \(i=1,2\), then
\[
 |\det A|\ \ge\ 280+16t+\sum_{j=1}^6 h_j,
\]
where \(h_j\ge0\) are the unscaled smooth facet residuals defined below. In particular every such class neighborhood excludes a strictly better critical lattice for \(0<s\le1/24\). This conclusion is conditional on basis proximity after continuing coordinate reflections and a unimodular basis change, not a uniform global exclusion at any shape.

Use the six coefficient vectors \(e_3,e_2,e_1-e_2,e_1-e_2+e_3,e_1,e_1+e_3\), in this order, as in 3941. The signed 18 forms of four times the gauge are \(F(t)=(\pm4,\pm2,\pm4),(\pm4,\pm(2+t),0),(0,\pm(4-t),\pm4),(0,\pm4,0)\), with independent signs where applicable. For each contact coefficient \(m_j\) exactly one scaled form \(F_j(0)\cdot A_i m_j=40\) is maximal, and every other form is at most 32. In the claimed neighborhood each form moves by at most \(30r+3(8+r)/12<4\), \(r=1/20\), since \(\|F(0)\|_1\le10,\|F'(0)\|_1\le1,\|m_j\|_1\le3,\|A_i\|_\infty\le8\). The active form therefore stays unique. Put \(h_j=F_j(t)\cdot A m_j-40\). Admissibility implies \(h_j\ge0\).

Write \(L_0\) for the six-row matrix on row-major entries obtaining the selected \(F_j(0)\cdot A m_j\), and \(L_1\) for the six coefficient rows of their \(t\)-derivatives. Let \(E=A-A_i\), \(u=L_0E=h-tL_1(A_i+E)\). The accompanying exact checker records \(J\) and \(T\) with \(L_0J=I,\ L_0T=0\). In the indicated free positions, \(J\) has zero entries and \(T\) is the identity. Thus \(E=E_T+Ju\) with \(E_T=T d\), \(d\) the three free entries of \(E\). In particular \(\|d\|_\infty\le r,\ \|E_T\|_\infty\le9r\). The signed determinant \(D=\epsilon\det\) uses \(\epsilon=+1\) in class 1 and \(\epsilon=-1\) in class 2. Its Taylor polynomial about \(A_i\) is \(280+\mu\cdot L_0E+P_2(E)+P_3(E)\), where \(\mu=(4,4,3,3,4,3)\), \(P_2(E)=\epsilon\,\mathcal T(A_i,E,E)/2\), \(P_3(E)=\epsilon\det E\), and \(\mathcal T\) is the symmetric six-term determinant polarization. The linear \(t\) slope \(-\mu\cdot L_1A_i\) is 48 or 44. Also \(\|L_1A_i\|_1\le14\) and \(\|L_1E\|_1\le4r\).

The tangent polynomial \(D(A_i+Td)\) has zero tangent gradient at \(d=0\) and an affine Hessian in \(d\). At all eight corners \(d_j=\pm1/20\) its Hessian is positive definite in each class: exact minimum leading minors of the matrix equal to 160 times that Hessian are \((1856,3180544,3158507520)\) and \((1856,3189760,3206283264)\). The entire box is their convex hull and hence the Hessian is positive definite there. Thus \(P_2(E_T)+P_3(E_T)\ge0\).

For every column \(J_j\), the checker verifies
\[
 \frac12\sum_l|\mathcal T(A_i,J_j,E_l)|
 +\frac12\sum_v|\mathcal T(A_i,J_j,T_v)|\ \le22,
 \qquad \|J_j\|_1\le2,
\]
where \(E_l\) are the nine entry units and \(T_v\) are the columns of \(T\). Expand the quadratic difference via \(\mathcal T(A_i,Ju,E+E_T)/2\) to obtain \(|P_2(E)-P_2(E_T)|\le22r\|u\|_1\). For the cubic, integrate its cofactor gradient along the segment from \(E_T\) to \(E\); each cofactor is at most \(2(9r)^2\) in absolute value along that segment. This gives \(|P_3(E)-P_3(E_T)|\le324r^2\|u\|_1\). With \(C=22r+324r^2=191/100\),
\[
 D(A)\ge 280+(3-C)\sum h_j+
 [44-16r-C(14+4r)]t
 \ \ge\ 280+\sum h_j+16t.
\]
The last coefficient is \(44-13961/500>16\). As \(D(A)>0\), it is the absolute determinant. This argument is exact on the closed neighborhood and shape window.

Run the companion JavaScript checker with Node. All certificate arithmetic is integer, storing doubled tangent columns and eightfold right-inverse entries. Its identities, derivative estimates and Hessian corner tests are exact.
