# Independent review of the area-constrained free-beam law

**PASS on the corrected second version only**, in the specified marked topology and norm. Rejected the first candidate: an independently derived edge-force system did not give its bending modulus. That candidate had used a weaker straight-edge coefficient as an equality. The corrected version uses the exact coefficient throughout, with consistent changes to the cell vector and leading constant. The underlying finite positivity arguments use lower bounds, as explained separately in the straight-edge erratum.

Exact inputs (SHA-256):

* theorem.md: 2c584b7588f399c95122da186640952cb1fb980318ae4874a2fcb1c535f83200
* verify.py: 3e2f1a5695ac75a32e60c84a3f2553f25f04c755da3252843962fbd18f7fb128
* replay.txt: 219c0e77a7036fb16104ca186170517777ac99023143260e5a174fb7c3d28023
* Aggregate over the three sorted checksums: 356dbcde3dcb9a97fc71d9d9933ac92c1d6c2798d988120b514ee55d11c2d130.

The submitted standard-library checker reproduced its complete output. The accompanying independent script solves the endpoint-force system with symbolic $\lambda$, rather than inserting the proposed vector and checking a quadratic matrix at three points. It also brackets the coefficient by different trigonometric tests. Use **python3 -IB independent.py** with SymPy.

## 1. Edge reduction and cell solution

Use the notation of the submitted theorem. Write the polarized integral form on an edge with endpoint values $U,V$, scaled integral $\mu$, against test values $u,v$, scaled test integral $\eta$. Work in the units $\sqrt3\,Q$. On a straight edge of length $\sqrt3 h$ change arclength to $s=\sqrt3 z$. A minimizing field with $-u_{zz}=f$ satisfies
$$
 f=\frac{12}{h^3}\left(\mu-\frac h2(U+V)\right),\qquad
 u_z(0)=\frac{V-U}h+\frac{fh}2,\quad
 u_z(h)=\frac{V-U}h-\frac{fh}2.
$$
The polar form is $u_z(h)v-u_z(0)u+f\eta$ by integration by parts. Thus the discrepancy square has coefficient 12, not 4. The difference, $8(\mu-h(U+V)/2)^2/h^3$, is nonnegative and zero on just the affine-integral data, which include all rigid data even at the half bridges. The positivity and kernel transfer of 1843 is valid with this extra term. On the true bulk minimum, however, affine-integral data must not be presumed.

On the counterclockwise unit arc of length $2\pi/3$ solve $-u_{ss}-u=f$ with solution
$$
 (U+f)\cos s+\tfrac{2V+U+3f}{\sqrt3}\sin s-f,\qquad
             f=\frac{3(\mu-U-V)}{6-2\lambda}.
$$
The scaled outward endpoint forces are $-U-2V-3f,-2U-V-3f$, with integral multiplier $3f$. The script adds the bilinear endpoint products separately. It uses the central normals $z_k$, spoke normals $z_{k+1}-z_k$ on inward spokes, and exterior normals $z_{k-1},z_{k+1}$, reversing the segment orientations of the submitted code. The mixed cut correction is the polarization of $-\sigma(6A(b_T-b_B)-3W(b_T+b_B-2b_M))$; the opposite sides telescope. At the cut tips themselves the horizontal velocities are separate, and both actual endpoint terms remain.

Solving for nine reflection-sector entries and one unknown load multiplier with 34 **independent test coordinates** plus unit load gives exactly the table in §2 of the corrected theorem and
$$
              \Gamma=(1510+620\lambda)/(227+64\lambda).
$$
The imposed zero midpoint velocities are a permissible gauge in this sector; more importantly, no tests are thrown away in that gauge. Direct substitution into all 34 symbolic equations confirms that the load uses only the change in $W$. Thus there is no cost linear in the velocity edit at a shared cut. Subtracting the optimal vector times the imposed load and using the already certified positive semidefinite true local form proves the lower bound, without needing symmetry of a general competitor.

The straight translation Gram matrix is $\sqrt3\operatorname{diag}(3,2)$ in physical horizontal/vertical coordinates. On each unit arc a constant translation has $u^2+u'^2$ equal to its squared speed, and the ten true vertices count once, not the two artificial bridge midpoints. Hence the vertical mass is $10+2\sqrt3+4\pi/3$. The first positive root is bracketed independently between $4.73004074486270402602$ and $4.73004074486270402603$. The resulting leading constant lies between **13.968459061060483 and 13.968459061060484**. These are rational enclosures, not floating fits.

## 2. Comparison spaces and free ends

The beam quotient is on $H^2(0,1)$ modulo affine functions. The orthogonality of the right-hand side against both affine tests removes both potential Lagrange multipliers. Integrating by parts allows independent endpoint values and slopes, so the natural conditions are zero second and third derivatives, not clamping. At $\tau>0$ the boundary matrix after the left conditions has determinant $2(1-\cos\tau\cosh\tau)$ and a nonzero entry $\cosh\tau-\cos\tau$. Its eigenspace is one-dimensional at each such root. The stated lobe argument excludes every earlier root and gives linear growth of $\tau_k$.

The scaling $R(X)=JX/(\sqrt3 n)$ approximates the vertical translation sampled at the left end of every bulk interval to $O(1/n)$ in the cell norm: a shift by one cell changes that sample by exactly $1/n$. In the norm divided by $n$, the three rigid Gram columns consequently tend to a positive separate horizontal block and the Gram matrix for the two vertical affine motions. The two terminal masses contribute only $O(K^2/n)$ for an $L^2$-bounded function with derivative of order $K^2$ by the one-dimensional supremum inequality. Left Riemann errors are bounded by $1/n$ times the $L^1$ derivative of each of the three test integrands. This proves the projection comparison (9); it does not assume that the discontinuous comparison field is globally admissible.

## 3. Upper and lower transfer, uniform in the indicated index window

Write $K=\tau_k$, $\delta=K^2/n$. For the upper transfer, orthogonality in the first $k$ modes controls $\|f''\|_2,\|f''''\|_2$ by $K^2,K^4$. Interpolation on the fixed interval gives $\|f'\|_\infty\le C K^2$, $\|f''\|_\infty^2\le C K^6$, and $\|f'''\|_2\le C K^4$. Integration of $f''$ on a mesh cell gives the coefficient $1/(9n^3)$ in $\sum s_j^2$. Second differences of $f'$ use a triangle kernel of squared norm $2/(3n^3)$ and at most two overlapping interiors, giving $\sum|\Delta s|^2\le C K^8/n^5$. Accumulated trapezoid error in $B_i$ costs at most $C\|f''\|_1/n$.

For each cell, subtracting the two midpoint primitives of its prescribed rigid data gives $-\beta$; the unit-load solution adds $2p_*s_j$. This is exactly the chosen recurrence for $P_i$. It is important that the additive primitive can grow but does not enter the field norm. The common $d$ on either end of the same optimal solution leaves only differences of successive $s_j$ to repair. Averaging $d$ changes only the two vertical tip velocities on each side. It preserves the $W$ difference and hence pairs to zero with the optimal-load solution and with the rigid kernel. Each terminal cell can match all four main coordinates at its one cut by rigid data, paying at most $C(s_1^2+s_n^2)$ to adjust $d$. The positive limiting intervals have independently prescribed endpoints and integrals, so the new fields glue at each midpoint and satisfy every area equation. No endpoint conditions on the comparison function or extra cut identity were introduced. The two error contributions after multiplying by $n^3$ are bounded by $C K^4(\delta+\delta^2)$. The physical field differs from the translation comparison by $O(\delta)$ in each local norm. This gives the stated linear trial map and uniform upper bound.

For the converse one must distinguish two gauges. First use the norm-orthogonal representative with $N=n$ to bound $\sum B_i^2$ by the trace theorem on disjoint fixed-length bridges. Then **change** representative: a global translation in the horizontal direction subtracts the mean of $A$, and a vertical translation and rotation remove the two sampled affine components of $B$. This sampled projection cannot increase $\sum B_i^2$ but is not asserted to minimize $N$. All local distances to rigid data and $N_\perp$ are invariant. A simultaneous change of additive primitive has no effect on $A,W$.

The square-sum of local errors gives $\sum e_j\le C K^2/n$. The three rigid cut identities in (15) control $A$, the oscillation of $W$, and the increments of $B$ modulo the average of adjacent $W$'s. Writing $B_i=B_0+3i\overline W+O(n\delta)$, the sampled affine orthogonality bounds both $B_0$ and $n\overline W$ by $C n\delta$. Indeed the Gram matrix of $1,i/n$ has uniformly positive least eigenvalue by the sample variance. Hence $\max |W_i|\le C\delta$, including its mean. Integrating the linear interpolant of $3nW_i$ gives a linear map to $H^2$ with nodal errors at most $C\sum e_j$. The representative is within $O(\delta)$ in each local norm of the translation comparison, including both terminal modules by their one-cut injectivity. The correct projection estimate is therefore $M\operatorname{dist}(f,\mathcal L)^2=1+O(\delta)$; disappearance of any normalized direction in the quotient is impossible.

Finally $\|f''\|_2^2=9n^3\sum|\Delta W|^2$ exactly. The local load inequality, terminal nonnegativity and variational principle give the matching lower bound. No minimizer for the discrete min–max need be assumed. Since $n=r-2$ and the prescribed smallness excludes bounded small $n$, changing from $n$ to $r$ costs relative $O(1/n)$. The constants apply simultaneously to the finite list of terminal types. The actual-equilibrium conclusion uses 1843 only at **fixed** $r,t$ and finitely many allowed $k$, so no uniform geometric neighborhood in $r$ has been inferred.

## 4. Comparison sources and scope

Checked [Fortes et al., §3.2](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) for a periodic buckling study, [Ye, Audoly and Lestringant](https://arxiv.org/abs/2404.11316) for elastic-network homogenization, and [Khasawneh and Segalman, p. 11](https://arxiv.org/pdf/1811.03222#page=11) for the free–free beam characteristic equation. These are contextual comparisons rather than premises for the chain reduction. The theorem is about variational levels in the stated norm and topology, not dynamical frequencies, global stability against topology changes, or proof of historical originality. This is an internal mathematical audit.
