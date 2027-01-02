# Exact Floquet-Weyl subtraction dichotomy for exponentially asymptotically periodic finite sections

January 2, 2027.

## Abstract

Marletta's 2015 proposed local zero–pole counting principle for meromorphic Nevanlinna functions is false: He (December 2026) already exhibited finite sections of the free Jacobi operator and a fixed holomorphic Weyl branch whose subtraction produces no zeros despite dense poles. We establish a complete structured replacement. For finite sections of any real Jacobi operator or half-line Schrödinger operator exponentially asymptotic to a periodic background, in each compact strict Floquet-band interior exactly two holomorphic subtractors are exceptional: the continued upper and lower half-line Weyl functions. Subtracting either gives no zeros on a fixed complex neighborhood for all sufficiently long sections. Every other holomorphic subtractor has the same normalized local complex zero density as the finite-section pole density. Away from isolated intersections with the two exceptional branches we obtain explicit logarithmic root quantization, simple roots, and a uniform O(length-inverse) confinement to the real axis; on phase rectangles whose endpoints avoid such intersections the zero–pole discrepancy is O(1), even when intersections occur in the interior. At an isolated real contact of order m with either branch the furthest local root has phase height m(log n−log log n)/(2n)+O(1/n), on the corresponding half-plane. The mechanism is a convergent holomorphic interaction-picture transfer product on a narrow complex Floquet strip, followed by a two-exponential argument principle. We do not assert the original conjecture for arbitrary Herglotz sequences, band endpoints, or merely summable tails.

## 1. Source and exact theorem

Marco Marletta, *Zeros and poles of Nevanlinna functions*, AIM 2015-22, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-22/2015-22_AIM_Marletta.pdf [M], asks whether local pole counts tending to infinity for meromorphic Nevanlinna functions imply the same for zeros after subtracting a fixed function holomorphic in a neighborhood of the interval, and whether the discrepancy remains uniformly bounded. The question as literally written permits non-real subtractors. It was answered negatively, even for finite free Jacobi sections, by Zixuan He, *Dense Nevanlinna poles without nearby zeros after subtraction*, December 3, 2026, WRS-P001932-v1 [H], actual primary https://worldresearchstate.com/research/papers/WRS-P001932/v/1/paper.pdf and text https://worldresearchstate.com/research/papers/WRS-P001932/v/1/text.txt . Theorem 1 of [H] uses the fixed branch \(g(E)=(-E+i\sqrt{4-E^2})/2\) in a free-band disk, with no zeros and a linearly growing pole count. We expressly do not claim novelty for this negative answer. Our point is that the two exact Weyl branches are the only such exceptions in the exponentially asymptotically periodic class, and every other analytic subtraction restores the local counting law in the stated precise sense.

The relevant older positive result is Marletta and Naboko, *The finite section method for dissipative operators*, Mathematika (2014) [MN], actual preprint https://orca.cardiff.ac.uk/id/eprint/59700/1/sergnew-dec2013.pdf . They treat spectral approximation for a particular dissipative finite-section problem; their boundary functions and contour hypotheses are not arbitrary holomorphic g on an open Floquet band. We credit their method and spectral inclusion results. A particularly close quantitative antecedent is Frédéric Klopp [K], who treats scattering resonances of long finite periodic discrete samples embedded in a free exterior. His Proposition 1.1, Eq. (1.11), gives regular O(length-inverse) resonance quantization, and Proposition 1.2, Eq. (1.12), gives the logarithmic plunge near a vanishing reflection factor of order q. We credit these exact prior phenomena. The present theorem concerns arbitrary holomorphic Weyl subtraction (not a fixed outgoing free-exterior boundary), identifies both identity-branch exceptions, and includes exponential asymptotic periodicity and continuous Schrödinger sections. Section 7 gives a direct local two-term extremal displacement with an additive O(1/n) error in this wider setting. We make no first claim for regular quantization or logarithmic plunge in periodic scattering. The periodic transfer and Weyl ingredients themselves are standard, see Teschl [T], *Jacobi operators and completely integrable nonlinear lattices*, https://www.mat.univie.ac.at/~gerald/ftp/book-jac/jacop.pdf .

We prove the following abstract version first. A column vector has projective coordinate \(x_1/x_2\), with the line \(x_2=0\) representing infinity. For an invertible 2-by-2 matrix A and a projective coordinate w, write \(A\cdot w\) for its Möbius action, including the usual point at infinity. All realness assertions refer to real energies.

Let C(E) be holomorphic with determinant one on a complex neighborhood of a compact real interval I, real on I, and suppose
\[
        |\operatorname{tr} C(E)|<2,\qquad E\in I.
\]
Fix an analytic phase \(\theta(E)\) there such that the eigenvalues are \(e^{i\theta(E)},e^{-i\theta(E)}\) and \(\theta\) is real on I. We assume \(\theta'\ne0\) on I (for the physical periodic applications this holds on strict band interiors; working on such a local interval also suffices). Choose the sign of \(\theta\) so that \(\theta'>0\) and, after shrinking the complex neighborhood, use \(\xi=\theta(E)\) as the complex analytic coordinate. We freely restrict to compact subintervals of the original interval with a small open extension at both ends. This is always possible by the real monotonicity and local analytic inverse theorem; a sufficiently narrow complex neighborhood of a compact real segment gives a single inverse branch. Explicitly, away from the diagonal, injectivity along the real segment gives a positive separation on each compact set of distinct real points, and near the diagonal the derivative is nonzero; compactness then gives injectivity in a thin neighborhood.

Suppose \(C_j(E)\) are holomorphic determinant-one matrices, real for real E, with
\[
                       \|C_j(E)-C(E)\|\le K e^{-\kappa j}                  (1)
\]
uniformly on that neighborhood, for some \(\kappa>0\). The finite-section projective function is
\[
  m_n(E)= C_0(E) C_1(E)\cdots C_{n-1}(E)\cdot b_n(E) .                  (2)
\]
Here \(b_n\) is represented by \(R_n(E)v_n\), with \(v_n\in\mathbb R^2\) a real unit vector and \(R_n\in \mathrm{SL}_2(\mathbb C)\) holomorphic, real on I, uniformly bounded with inverses on the common neighborhood. This includes a fixed terminal projective boundary \(v_n\), any real varying separated terminal boundary, and a remaining fractional cell transfer. No convergence in n of \(R_n\) or \(v_n\) is needed.

**Theorem 1 (abstract local dichotomy).** There exist two distinct holomorphic functions \(m_+(E),m_-(E)\) on a fixed narrow neighborhood of I, whose values are nonreal and conjugate to each other for real E. They depend only on the matrix sequence, not on the terminal data above. For any g holomorphic on a neighborhood of I the following hold on a possibly thinner common neighborhood.

(a) If \(g\equiv m_+\) or \(g\equiv m_-\), then \(m_n-g\) has no zeros on that fixed neighborhood for all sufficiently large n. Its poles remain those of m_n, and their normalized counting measure on I is \(\theta'(E)dE/\pi\).

(b) Otherwise, the normalized zero measure and the normalized pole measure have the same local limit \(\theta'(E)dE/\pi\) on I in each sufficiently thin complex neighborhood, with mass concentrating on the real interval. More precisely, for any compact phase interval \([a,b]\) with endpoints at which \(g\) differs from both branches, and for a sufficiently small fixed \(\eta>0\), the phase rectangle
\[
                 \mathcal R_{a,b,\eta}=
                       \{\xi:\ a<\Re\xi<b,\ |\Im\xi|<\eta\}
\]
has both zero and pole counts \(n(b-a)/\pi+O(1)\), counting multiplicities. The constants may depend on the band interval, g, the coefficients, and the height \(\eta\), but not on n or the allowed uniformly controlled terminal data. Interior branch intersections are allowed. The same leading measure holds for every compact subinterval, including endpoints that are branch intersections, by approximation at its endpoints.

(c) On an interval where g differs everywhere from both branches, a continuous analytic determination of a nonvanishing coefficient ratio \(r_n(\xi)\) gives, for the roots in the interior of that interval,
\[
            \xi_{j,n}=\frac{\pi j}{n}
                 +\frac{\log r_n(\pi j/n)}{2in}+O(n^{-2}).                (3)
\]
The logarithm can be chosen with bounded value at a base point and then has uniformly bounded derivative and absolute value on a slightly enlarged rectangle. There is exactly one simple root for each integer j in the interior, up to an O(1) ambiguity at interval endpoints; all these roots are at distance O(1/n) from the real axis. The ratio is specified exactly below. There are no other roots in the rectangle over such a branch-free interval apart from the indicated possible endpoint convention. If terminal data converge exponentially to a fixed analytic vector, the ratio and logarithm in (3) can also be replaced by their limiting ones, adding only an exponentially small error divided by n.

In (b) the complex local measure statement is understood on compactly supported test functions in a sufficiently thin band neighborhood, or on rectangles as stated. There can be finitely many additional off-axis roots near isolated complex zeros of coefficient functions on either side. They have no normalized mass. No claim of an O(1) count for arbitrary ragged neighborhood boundaries is made.

**Theorem 2 (physical application).** Theorem 1 applies to every real half-line Jacobi operator with positive off-diagonal entries exponentially asymptotic to a real positive periodic Jacobi operator, and every real half-line Schrödinger operator with locally integrable potential exponentially asymptotic in the cellwise \(L^1\) norm to a real periodic locally integrable potential, on strict open Floquet-band interiors. In the Schrödinger case the potential may have an arbitrary fixed initial segment; its finite sections use Dirichlet at the far endpoint and arbitrary fractional cell lengths. For Jacobi the finite sections are the ordinary principal sections. In both cases the two functions in Theorem 1 are precisely the two local holomorphic continuations of the infinite half-line Weyl function from the two half-planes, up to interchanging labels. This gives the stated repair of [M] in this broad class.

## 2. Convergent holomorphic transfer product

Work in phase coordinate \(\xi=\theta(E)\) on a small simply connected rectangle about the real compact interval. Shrink the height initially so that the eigenvalues of C remain distinct, and diagonalize analytically. On the real interval the two projective eigenlines of the real matrix C are a nonreal conjugate pair: a real eigenline would have real eigenvalue, impossible in the strict band. Thus neither has second coordinate zero. Shrink the height so that the eigenvectors can be written
\[
                e_\pm(\xi)=(w_\pm(\xi),1)^T,\qquad
                C e_\pm=e^{\pm i\xi}e_\pm ,
\]
with analytic finite \(w_\pm\) and \(w_-(x)=\overline{w_+(x)}\) on the real axis. One can obtain the eigenlines by the analytic spectral projections \((C-e^{\mp i\xi}I)/(e^{\pm i\xi}-e^{\mp i\xi})\) and divide by the nonvanishing second coordinate, so the normalization is legitimate globally on the thin rectangle. The matrix \(V=(e_+,e_-)\) is uniformly invertible there. In particular
\[
                  \|C^{\pm j}\|\le K_1 e^{\eta j}                         (4)
\]
when \(|\Im\xi|\le\eta\), after compact restriction.

Define
\[
               P_n=(C_0\cdots C_{n-1})C^{-n},\qquad P_0=I .
\]
The exact right-multiplication recursion is
\[
 \begin{split}
 P_{n+1}&=P_n\left[C^n C_n C^{-n-1}\right]\\
        &=P_n(I+E_n),\qquad E_n=C^n(C_n-C)C^{-n-1}.
 \end{split}                                                                  (5)
\]
By (1) and (4), \(\|E_n\|\le K_2 e^{-(\kappa-2\eta)n}\). Choose \(\eta<\kappa/4\). The infinite right product converges uniformly on this rectangle to a holomorphic \(P_\infty\), with
\[
                   \|P_n-P_\infty\|\le K_3 e^{-\tau n},
                  \qquad \tau=\kappa-2\eta>\kappa/2 .                       (6)
\]
Indeed summability bounds each product norm by \(\prod(1+\|E_j\|)\) and telescoping gives the stated tail. Each factor has determinant one, since all the transfer matrices do, hence \(P_\infty\) has determinant one and is invertible. It is real on the real phase interval.

Set \(q_\pm=P_\infty e_\pm\). For real \(\xi\) the real Möbius action of \(P_\infty\) maps a nonreal conjugate pair to a nonreal conjugate pair (the imaginary part of a Möbius transform from real SL2 is the original imaginary part divided by the squared modulus of the denominator). The second components of \(q_\pm\) are therefore nonzero on the real interval, uniformly bounded away from zero on each compact subinterval. Shrinking once more we have holomorphic finite projective functions
\[
                      m_\pm=(q_\pm)_1/(q_\pm)_2                          (7)
\]
throughout the neighborhood. They are distinct, since the vectors \(q_+,q_-\) are independent. This is the claimed pair.

For terminal columns \(b_n=R_n v_n\), resolve them exactly as \(b_n=\beta_{+,n}e_++\beta_{-,n}e_-\), i.e.
\[
                       (\beta_{+,n},\beta_{-,n})^T=V^{-1}R_n v_n .
\]
For real \(\xi\), both coefficients are nonzero: a nonzero real vector cannot belong to either of the two nonreal eigenlines. In fact they are conjugates because the terminal column is real and the normalized vectors conjugate. Their absolute values are uniformly bounded below on the real interval, independently of n: the real unit vectors are compact, \(V,V^{-1},R_n,R_n^{-1}\) are uniformly bounded, and nonreal lines \(e_\pm\) are uniformly away in projective distance from the compact real projective line. Alternatively their equal moduli and \(\|b_n\|\ge\|R_n^{-1}\|^{-1}\) directly give the bound. By analytic derivative bounds on a smaller rectangle, the same uniform lower bound up to a fixed factor holds in a thin complex neighborhood, and their derivatives are uniformly bounded there.

The exact column representing (2) is consequently
\[
              U_n=P_n C^n b_n
                  =e^{in\xi}\beta_{+,n}P_n e_+
                    +e^{-in\xi}\beta_{-,n}P_n e_- .                       (8)
\]
It is nonzero at every energy because all matrices are invertible and the terminal vector is nonzero. In particular its two scalar components cannot vanish together. The meromorphic poles of m_n are exactly the zeros of \((U_n)_2\), with equal orders, and the zeros of \(m_n-g\) are exactly the zeros of \(\ell_g(U_n)\), where \(\ell_g(x_1,x_2)=x_1-g x_2\). There is no cancellation: if \((U_n)_2=0\), then \((U_n)_1\ne0\). Thus all analytic root counting below is exact, including multiplicities.

Write
\[
 \begin{split}
 A_{\pm,n}(\xi)&=\beta_{\pm,n}(\xi)\,\ell_g(P_n(\xi)e_\pm(\xi)),\\
 a_\pm(\xi)&=\ell_g(q_\pm(\xi))
               =(q_\pm)_2(\xi)\,[m_\pm(\xi)-g(\xi)] .
 \end{split}
\]
By (6) and uniform bounds on the terminal coefficients,
\[
             A_{\pm,n}=\beta_{\pm,n}(a_\pm+O(e^{-\tau n})),              (9)
\]
uniformly on the rectangle, with corresponding derivative bounds on compact subrectangles by Cauchy. For poles use the same expressions with the functional \(\ell_\infty(x)=x_2\), so \(a_\pm=(q_\pm)_2\) are everywhere nonzero. In either case the relevant analytic numerator is
\[
                       F_n(\xi)=e^{in\xi}A_{+,n}(\xi)
                                         +e^{-in\xi}A_{-,n}(\xi).        (10)
\]

## 3. The exceptional branches and local regular intervals

If \(g=m_+\) identically, \(a_+\equiv0\) and \(a_-=(q_-)_2(m_--m_+)\) is bounded away from zero on the whole compact strip, after shrinking. From (9), \(A_{+,n}=O(e^{-\tau n})\) and \(|A_{-,n}|\ge c>0\) eventually. Thus
\[
   \frac{|e^{in\xi}A_{+,n}|}{|e^{-in\xi}A_{-,n}|}
                    \le C e^{-(\tau-2\eta)n}\longrightarrow0.
\]
The same argument with signs exchanged treats \(g=m_-\). As \(\tau>2\eta\) by our choice of initial height, these estimates prove no zeros on a fixed neighborhood for large n. They are uniform in the class of terminal conditions. Unlike the exact free Jacobi example [H], finite initial values of n are not asserted to have no zeros. Pole counts are unaffected by the subtractor.

Now let g differ identically from both branches, so \(a_+,a_-\) have only isolated zeros. On any closed real phase interval where they have no zeros, take an enlarged small complex rectangle without zeros. By (9) both \(A_{\pm,n}\) are bounded above and bounded away from zero there uniformly for all sufficiently large n. Their derivatives are uniformly bounded. Define
\[
                             r_n(\xi)=-\frac{A_{-,n}(\xi)}{A_{+,n}(\xi)} .  (11)
\]
This is nonvanishing holomorphic, uniformly bounded together with its inverse and logarithmic derivative. There is an analytic logarithm \(L_n=\log r_n\) on the simply connected rectangle. Choose its imaginary part at one fixed real basepoint in \([-\pi,\pi]\); the real part there is uniformly bounded by the modulus bounds. Integrating \(r_n'/r_n\) along polygonal paths of uniformly bounded length gives a uniform bound on \(L_n\) and \(L_n'\) on the rectangle.

Equation (10) is equivalent to \(e^{2in\xi}=r_n(\xi)\), or
\[
                         \xi=\frac{\pi j}{n}+\frac{L_n(\xi)}{2in},
                         \qquad j\in\mathbb Z .                          (12)
\]
Every solution is within O(1/n) of its real grid point \(\pi j/n\), and in particular \(|\Im\xi|\le C/n\). For each grid point strictly in the enlarged rectangle a fixed distance from its ends, choose a complex disk of radius \(C_1/n\) around it with \(C_1>\sup|L_n|/2\), inside the rectangle for large n. The right hand side of (12) maps that closed disk into itself and is a contraction with modulus \(O(1/n)<1\), by the derivative estimate along segments. It has a unique fixed point. Any other solution with the same integer label would be in the same disk by the bound on \(L_n\), so is the same root. Different labels cannot give the same root in (12). The derivative of \(2in\xi-L_n(\xi)\) is nonzero, so all these roots are simple, and substituting the O(1/n) initial estimate into \(L_n\) proves (3) with O(1/n²) remainder. Boundary grid points within O(1/n) of the endpoints contribute at most O(1) roots, by using the enlarged interval. This also proves the asserted regular-interval pole law, since for poles the limiting coefficients have no zeros anywhere in the chosen strip.

If \(R_n v_n\) converges exponentially to a holomorphic terminal vector, the same is true of \(A_{\pm,n}\) and \(r_n\) on such rectangles. The analytic logarithms can be aligned at the basepoint and differ exponentially, then uniformly by derivative or by the logarithm of the ratio. This proves the optional limiting replacement in (3).

## 4. Exact O(1) discrepancy across isolated branch intersections

We now prove part (b) even if a branch intersection lies in the interior of the phase interval. Choose a compact interval [a,b] whose endpoints are not real zeros of either \(a_\pm\), within an enlarged interval of holomorphy. Shrink the positive rectangle height \(\eta\) so that \(a_\pm\) have no zeros on its top or bottom. This is possible since their zeros in the closure of an initially slightly larger compact rectangle are finite, being holomorphic and not identically zero. Also take the height so that each vertical side lies in a branch-free neighborhood of its real endpoint; the earlier estimates give uniform bounds on \(A_{\pm,n}\) and inverse there. The top or bottom can contain an isolated interior zero at some larger heights; our height is chosen to avoid them. We keep the strict comparison and transfer bounds of §2.

On the top edge \(\Im\xi=\eta\), the term \(e^{-in\xi}A_{-,n}\) dominates by \(1+O(e^{-2n\eta})\) relative error, since \(A_{-,n}\) is bounded away from zero there by (9), as is the terminal coefficient. On the bottom \(\Im\xi=-\eta\), the term \(e^{in\xi}A_{+,n}\) dominates similarly. The variation of the argument of their analytic coefficient factors along these horizontal edges is O(1): on the edges the logarithmic derivatives are uniformly bounded, by analyticity and uniform lower bounds. Along the positively oriented rectangle (bottom from a to b, top from b to a), each dominant exponential gives argument increment \(n(b-a)\). Any small relative error has an argument branch with uniformly bounded variation between endpoints, because it stays in a disk around 1 of radius less than 1/2.

We ensure the vertical edges have O(1) argument increments, including the region where the two terms can compete. At the left choose a moved endpoint \(a_n\) with \(|a_n-a|\le \pi/n\) and
\[
        e^{2in a_n}\frac{A_{+,n}(a_n)}{A_{-,n}(a_n)}
\]
of argument within, say, \(\pi/4\) of zero. Existence follows by first prescribing \(e^{2in a_n}\) to cancel the argument of the ratio at a, over an interval of length \(\pi/n\); the actual ratio at \(a_n\) differs in argument by O(1/n) using the uniform logarithmic derivative bound on the branch-free neighborhood. The same procedure at b gives \(b_n\). In particular \(a_n<b_n\) for large n. Factor (10) on the vertical line \(x=a_n\) as
\[
         e^{-in(x+iy)}A_{-,n}(x+iy)
            \left[1+e^{-2ny}\,e^{2inx}\frac{A_{+,n}(x+iy)}{A_{-,n}(x+iy)}\right].  (13)
\]
For \(|y|\le C_2/n\), with any fixed \(C_2\), the ratio has argument differing from its value at y=0 by O(1/n), and the bracket stays in the open right half-plane for all large n. The argument variation between endpoints of this small segment is bounded by \(\pi\), while the prefactor's exponential has constant argument on the vertical line, and its coefficient's argument variation is uniformly bounded. Choose \(C_2\) sufficiently large so that for \(y\ge C_2/n\) the second term of (10) dominates and for \(y\le-C_2/n\) the first dominates, by the modulus ratio bound on the vertical side. On those two outer segments the same argument increment bound follows from the dominant exponential (constant argument), its uniformly controlled coefficient, and the small relative error. Therefore the total variation in a continuous branch of argument from one end of this vertical side to the other is O(1), and there are no zeros on the side. The same applies at \(b_n\).

The horizontal edges for the moved rectangle retain their dominance and argument controls uniformly, since the endpoints change only by O(1/n). All four edges are zero-free for large n. The argument principle applied to the holomorphic function \(F_n\) thus gives
\[
                   N_n(a_n,b_n,\eta)
                     =\frac{2n(b_n-a_n)+O(1)}{2\pi}
                     =\frac{n(b-a)}{\pi}+O(1).                           (14)
\]
The bounds refer to a continuous argument increment along an edge, not to a bound on the integral of the absolute derivative of the argument; this is exactly what the principle requires.

Move back to the original vertical sides. The symmetric difference lies in two phase strips of width O(1/n) around endpoints at which both branch coefficients are nonzero on an enlarged rectangle. Section 3's exact logarithmic description and spacing show that there are at most O(1) zeros in each of those strips: every root lies within O(1/n) of a grid point and there is at most one per grid point. This also covers roots on the original vertical edges regardless of endpoint convention. Consequently (14) holds with a,b instead of a_n,b_n. For poles the identical argument applies with \(\ell_\infty\); alternatively use §3 directly. Subtracting gives the O(1) discrepancy.

Away from a small real neighborhood of the isolated real branch intersections, all roots near the real band are in |\Im\xi|=O(1/n) by §3. On a compact subset of the upper half of the fixed rectangle at distance \(\epsilon>0\) from the real axis, divide (10) by \(e^{-in\xi}\beta_{-,n}\). By (9) the quotient tends uniformly to \(a_-\), because the remaining exponential \(e^{2in\xi}\) decays uniformly and \(\beta_{-,n}\) is bounded away from zero. Similarly in the lower half the corresponding quotient tends to \(a_+\). For any compact off-axis region, the zero count remains bounded uniformly in n: locate the finitely many zeros of the nonzero limiting analytic function in a slightly larger compact set, choose disjoint small disks on which the limiting boundary values do not vanish, and use the argument principle/Rouché; outside these disks uniform convergence excludes zeros. This proves that all normalized root mass is on the real interval.

Finally (14) for phase intervals with endpoints avoiding intersections gives weak local convergence to \(d\xi/\pi\) after division by n. One may prove it directly by approximating a compactly supported continuous test function by step functions on rectangles whose endpoints avoid the finite exceptional set and whose imaginary heights avoid the discrete off-axis zeros, using the O(n) count from (14) as a domination and the preceding bound off the real axis. An endpoint at an intersection follows by bracketing with arbitrarily close regular endpoints; the limiting measure has no atoms. Transforming from \(\xi=\theta(E)\) gives \(\theta'(E)dE/\pi\), proving Theorem 1.

## 5. Jacobi and Schrödinger realizations

### 5.1 Real exponentially asymptotically periodic Jacobi operators

Let \((Ju)_j=a_{j-1}u_{j-1}+b_j u_j+a_j u_{j+1}\) on the half line j≥1, with Dirichlet at j=0, real b_j and positive a_j. Suppose \(a_j,b_j\) are exponentially close to positive real periodic coefficients of period p, whose off-diagonal entries have strictly positive minimum. An arbitrary finite prefix is allowed. Thus J is bounded selfadjoint, and the finite principal truncation \(J^{[N]}\) is the real symmetric N-by-N Jacobi matrix on 1,…,N. Its usual Weyl entry is
\[
                         m_N(E)=\langle e_1,(J^{[N]}-E)^{-1}e_1\rangle .
\]
The finite recursion obtained by taking a Schur complement is
\[
            m_{j,N}(E)=\frac{1}{b_j-E-a_j^2 m_{j+1,N}(E)},\qquad
            m_{N+1,N}=0.                                                  (15)
\]
Hence \(m_N\) is the projective coordinate of \(A_1\cdots A_N(0,1)^T\), where
\[
                       A_j(E)=\frac1{a_j}
                          \begin{pmatrix}0&1\\-a_j^2&b_j-E\end{pmatrix}.
\]
Each A_j is real on the real axis, holomorphic, and determinant one. Group p consecutive factors in order into cell matrices \(C_0,C_1,\ldots\). Their common limiting matrix C is the backward Weyl Möbius transfer for one period; the usual periodic Floquet spectral bands are characterized by \(|\operatorname{tr}C(E)|\le2\). The strict band case \(|\operatorname{tr}C|<2\) gives the nonreal eigenlines used here. For clarity about the sign, for a solution of the Jacobi recurrence set \(Y_j=(-u_j,a_{j-1}u_{j-1})^T\). The equation gives \(A_jY_{j+1}=-Y_j\). Consequently our product across one full period is the usual backward solution transfer in these coordinates up to scalar sign \((-1)^p\), which leaves the strict-band criterion and projective eigenlines unchanged. In a strict band all periodic Floquet multipliers are simple. The standard rotation parameter \(\theta\) is real strictly monotone with nonzero derivative on each open band: equivalently the Jacobi discriminant has no critical point where its value lies in (−2,2). We use the standard scalar periodic fact as in [T], Chapter 7. A direct verification of the nonvanishing derivative for both physical cases is given at the end of this section.

On any fixed compact complex energy neighborhood, the exponential coefficient convergence gives (1), by a finite product difference estimate in each cell and the lower bound on a_j. For \(N=np+r,\ 0\le r<p\), the last r factors comprise \(R_{n,r}\) as in (2); their matrices and inverses are uniformly bounded on this neighborhood. Hence the abstract theorem applies uniformly in r. The pole count normalized by N rather than n is \(\theta'(E)/(\pi p)\), the cell density divided by the period. This is the periodic integrated-density-of-states derivative on an open band in the conventional normalization. Off-axis the two branch limits of the actual finite m_N can be identified directly: in the upper or lower half of a small band strip, (8) has one exponentially dominant term and \(P_n\to P_\infty\), so m_N converges to the corresponding \(m_\pm\). On the other hand the principal sections converge strongly-resolvent at the first coordinate to the infinite Jacobi operator, by boundedness and convergence on finitely supported vectors (extend each section by zero on the remainder). For a nonreal E the inverse norm is at most \(|\Im E|^{-1}\), and the resolvent identity gives the convergence. Thus each of the limits is the usual half-line infinite Weyl function on its respective side, and (7) gives its local continuation through the band.

At real energies all finite poles are simple and real because a finite irreducible Jacobi eigenvector has nonzero first coordinate by the recursion from the Dirichlet endpoint. Our projective argument in any event already counted them with their exact orders and did not use simplicity for the abstract theorem.

### 5.2 Real exponentially asymptotically periodic half-line Schrödinger operators

Let \(H=-d^2/dx^2+q(x)\) on \(\mathbb R_+\) with Dirichlet at zero, where q is real locally integrable and exponentially approaches a real period-a locally integrable potential \(q_{\rm per}\) in the sense
\[
                \int_{ja}^{(j+1)a}|q(x)-q_{\rm per}(x)|\,dx
                                  \le K e^{-\kappa j}.
\]
An arbitrary fixed initial segment is harmless. Cellwise L¹ norms are uniformly bounded, so the quadratic form is uniformly lower semibounded and closed in the usual way: on each interval, \(\|u\|_\infty^2\) is bounded by a small constant times the local derivative L² norm plus a constant times the local L² norm on an interval of fixed length; summing the potential contribution yields infinitesimal form boundedness relative to the Dirichlet kinetic form. This standard one-dimensional estimate follows from the fundamental theorem of calculus and \(2ab\le\epsilon a^2+\epsilon^{-1}b^2\). Thus H and each finite interval realization with Dirichlet endpoints have the usual selfadjoint Friedrichs domains and resolvents. For E off the real axis use the solution satisfying the right Dirichlet condition at L and define \(m_L(E)=u'(0,E)/u(0,E)\). This is meromorphic by analytic ODE dependence and is the finite-interval Weyl function, with its standard Herglotz sign from the integration-by-parts identity.

Use solution coordinate vector \((u',u)^T\). The backward cell transfer \(C_j(E)\) maps this vector from \((j+1)a\) to ja. ODE uniqueness and the constant Wronskian imply determinant one; the matrices are real at real E and holomorphic in E by the Volterra integral equation. On compact complex E sets their norms and inverse norms are bounded uniformly over cells by Gronwall, using the uniform cell L¹ norm. The usual variation-of-constants estimate gives
\[
              \|C_j(E)-C(E)\|\le K_1
                    \int_{ja}^{(j+1)a}|q-q_{\rm per}|\,dx .
\]
Indeed write the first-order equation for the difference of two transfer matrices, integrate the differing coefficient against the two bounded fundamental matrices, and use the same uniform bounds; inverses give the identical conclusion for backward transfers. Thus (1) holds, with C the periodic backward transfer. The standard Floquet description is again \(|\operatorname{tr}C(E)|<2\) for strict band interiors; the scalar periodic phase derivative is nonzero there. The latter is the familiar simple-band monotonicity of the periodic Hill discriminant; we also give the direct differentiated Wronskian identity below. We do not attempt to include a gap-closing endpoint with multiplier ±1.

Write \(L=na+r\) with \(0\le r<a\). The backward terminal transfer over the last subcell is \(R_{n,r}\) with the same uniform holomorphy bounds, and terminal column \((1,0)^T\) imposes \(u(L)=0\) and nonzero derivative. Thus \(m_L\) is exactly (2) in the abstract theorem, uniformly over the fractional length r. Its pole count normalized by L is \(\theta'(E)/(\pi a)\). The far-right Robin variants with fixed or varying real unit terminal state are also included whenever interpreted as the same transfer boundary problem; their abstract formulas are unchanged. The main physical assertion about infinite Weyl identification uses the Dirichlet sections.

For the infinite Weyl identification in this continuous setting one can avoid any limit-point assumption by deriving it directly from the already constructed transfer. The solution at the left endpoint with state column \(q_-=P_\infty e_-\) evolves forward to \(x=na\) with state
\[
             U(na)=C^{-n}P_n^{-1}q_- .
\]
For \(\Im\xi>0\), equations (4) and (6) yield
\[
               U(na)=e^{in\xi}e_-+O(e^{-(\tau-\eta)n}),
\]
which is exponentially decaying. Transfer within cells has uniformly bounded norm by the preceding Gronwall estimate, so this solution lies in \(L^2\) at the right end. In contrast, any initial column not on this line has \(P_\infty^{-1}U(0)=\alpha e_++\beta e_-\) with \(\alpha\ne0\), and its forward states equal
\[
        \alpha e^{-in\xi}e_++\beta e^{in\xi}e_-+O(e^{-(\tau-\eta)n}) .
\]
They grow exponentially in norm. These states imply non-square-integrability, not merely a large pointwise derivative. Here is the needed uniform local observation. If \(U(ja)=(B,A)^T\), write \(u(ja+t)=A+tB+\int_0^t(t-s)(q(ja+s)-E)u(ja+s)\,ds\). Choose a fixed \(h\in(0,a]\) small enough that \(hM\le1/2\), where \(M=\sup_j\int_{ja}^{(j+1)a}|q-E|\) is finite. With \(S=|A|+h|B|\), the supremum of |u| over the first h units is at most 2S, and the integral remainder has supremum at most \(2hMS\). On the other hand \(\|A+tB\|_{L^2(0,h)}\ge\sqrt{h/32}\,S\): the Gram matrix of 1 and t/h on the unit interval has determinant 1/12 and trace 4/3, so its smaller eigenvalue is at least 1/16; also \(|A|^2+h^2|B|^2\ge S^2/2\). By choosing h smaller so that \(2hM\le(2\sqrt{32})^{-1}\), the integral remainder has \(L^2\) norm at most half that lower bound. Consequently
\[
            \|u\|_{L^2(ja,ja+h)}\ge c_h(|A|+h|B|)\ge c'_h\|U(ja)\|
\]
uniformly. The growing solution is therefore not square integrable. (The constants can be taken uniformly for E in the fixed compact set.) This proves uniqueness of the square-integrable right-end line and identifies its projective coordinate \(u'(0)/u(0)=m_-\). The other branch is the same argument with signs reversed in \(\Im\xi<0\). Since \(\theta'>0\) on the real compact interval, \(\Im \xi\) has the same sign as \(\Im E\) in our sufficiently thin energy neighborhood, by integrating the real part of \(\theta'\) along a vertical segment. Thus these are precisely the upper and lower half-plane Weyl functions on their respective sides. This gives their local analytic continuations (7) without requiring independent finite-section convergence results.

### 5.3 Nonvanishing of the scalar Floquet phase derivative

For both background operators the strict band interior has two distinct nonreal Floquet multipliers, so a Bloch solution u and its conjugate are linearly independent. The periodic-cell boundary problem with twist \(e^{it}\) is selfadjoint for real t, and the eigenvalue is simple for t not a multiple of \(\pi\): the kernel corresponds to the one-dimensional multiplier eigenspace of the 2-by-2 monodromy. The finite-cell matrix (Jacobi) or differential boundary problem (Schrödinger) depends smoothly on t after the usual scalar phase reparametrization, so a simple eigenpair \(E(t),u(t)\) has a differentiable local branch. In the Schrödinger case this follows from the holomorphic ODE fundamental matrix and the simple eigenvalue of the selfadjoint boundary problem; equivalently use the fixed domain obtained by multiplying by \(e^{itx/a}\) before perturbing t.

For the Schrödinger case let dot denote derivative in t. Green's identity for \((-\partial_x^2+q_{\rm per})\dot u=E\dot u+\dot E u\) gives
\[
           \dot E\int_0^a|u|^2\,dx
                       =[\bar u'\dot u-\bar u\,\dot u']_0^a
                       =i(\bar u'(0)u(0)-\bar u(0)u'(0)).
\]
The last equality uses \(u(a)=e^{it}u(0)\), \(u'(a)=e^{it}u'(0)\), and their differentiated versions. The Wronskian on the right is nonzero because u and its conjugate are independent. In the Jacobi case the identical discrete Green identity on a complete period gives
\[
           \dot E\sum_{j=1}^p|u_j|^2
                     =i a_p\bigl(\bar u_p u_{p+1}-\bar u_{p+1}u_p\bigr),
\]
up to the inessential overall sign from the convention for the twist. This can be checked by summing the edge terms and differentiating \(u_{p+1}=e^{it}u_1,\ u_{p}=e^{it}u_0\); equivalently differentiating the Hermitian boundary hopping in the finite-cell matrix. It is again a nonzero scalar Wronskian, because the Bloch multipliers are nonreal and the recurrence is of order two. The same identity holds for p=1 or p=2, with the usual two oriented wraps retained. Therefore \(\dot E\ne0\) in either case, and the Floquet exponent has nonzero derivative in the strict band. Our phase variable may differ by sign or an additive multiple of \(\pi\) from the forward Bloch angle, but these changes leave nonvanishing of the derivative invariant. This justifies the local coordinate assumption throughout the strict interiors.

This completes the physical proof of Theorem 2.


## 6. Discussion of what is and is not repaired

For real-valued analytic g on a real interval, simple sign changes between successive real poles already give a generic real-zero existence statement, independent of exponential periodicity. Our result concerns the substantially different case of complex holomorphic g, including the special two branch values omitted in [H]. In the present class the obstruction is exact and exhaustive locally: both Weyl branches, and only these identically, destroy the normalized bulk zero density. An isolated equality g=m_+ or g=m_- at an energy does not destroy the count, which is restored across it by §4. On regular intervals the two-term interference fixes not merely the density but the actual simple roots and their complex displacement. The theorem is about the full meromorphic equation \(m_n-g=0\), not just real eigenvalues or the determinant of a linear boundary pencil. The limiting branch identification for exponentially decaying perturbations is essential: the exceptional subtractors are the perturbed infinite Weyl branches rather than the unperturbed periodic branches.

No claim is made for critical band edges, arbitrary meromorphic subtractors with singularities throughout the band, arbitrary nonperiodic Jacobi sequences, or only polynomial/summable decay of the coefficient error. The exponential convergence of the cell product, with a fixed nonzero complex strip, is what gives the exact large-section zero exclusion even for the exceptional branches. The source [H] supplies the already-known negative answer to the original question; our contribution is the repaired structured dichotomy and quantization.

## References and scope

[M] Marco Marletta, *Zeros and poles of Nevanlinna functions*, AIM 2015-22, direct author problem sheet as linked in §1.

[H] Zixuan He, *Dense Nevanlinna poles without nearby zeros after subtraction*, December 3, 2026, WRS-P001932-v1 (University of Glasgow); actual Theorem 1, pp. 1–2, direct primary as linked in §1. Same negative question, exact free Jacobi finite-section model and explicit normalized pole counts; no novelty claim for that case or for the unrestricted negative answer.

[MN] Marco Marletta and Sergey Naboko, *The finite section method for dissipative operators*, Mathematika 60 (2014), 415–443, DOI 10.1112/S0025579314000126 (actual Cambridge journal record checked); actual preprint Sections 2–3 linked in §1, finite-section spectral inclusion for specifically structured dissipative boundaries.

[K] Frédéric Klopp, *Resonances for large one-dimensional “ergodic” systems*, Analysis & PDE 9 (2016), no. 2, arXiv:1210.1000, https://arxiv.org/abs/1210.1000 ; actual author PDF https://webusers.imj-prg.fr/~frederic.klopp/papiers/res-erg.pdf , Proposition 1.1 Eq. (1.11), Proposition 1.2 Eq. (1.12), and Theorem 1.4 directly read. Classical discrete periodic scattering-resonance regular quantization and logarithmic contact effects are credited; no first claim for these special cases.

[T] Gerald Teschl, *Jacobi Operators and Completely Integrable Nonlinear Lattices*, Mathematical Surveys and Monographs 72, AMS (2000), Chapters 2 and 7, standard finite Weyl recursion and Floquet theory, direct author PDF linked in §1.

The complex projective product, branch-exception estimate, and rectangle counting arguments are proved above. Only ordinary scalar periodic Floquet and Weyl theory is imported for the physical interpretations.


## 7. Sharp logarithmic displacement at an isolated real branch contact

There is a sharper local scale at the exceptional points inside an otherwise generic subtraction. Assume g is not identically either branch. Let \(\xi_0\) be a real interior point where \(g=m_+\) with finite vanishing order \(m\ge1\) of \(g-m_+\) in the phase variable. The two branches are distinct, so \(g-m_-\ne0\) there. Choose a sufficiently small fixed disk D centered at \(\xi_0\) in the complex phase plane; the only branch intersection in its closure is this one, and \(a_-\) and all terminal factors stay nonzero there. In the opposite case \(g=m_-\), interchange all signs below.

**Theorem 3 (sharp real-contact root height).** In the case \(g=m_+\) at \(\xi_0\), all zeros of \(m_n-g\) in D lie strictly in the lower half-plane for sufficiently large n. With multiplicity not relevant to the largest height,
\[
       \max_{\xi\in D:\,m_n-g=0}(-\Im\xi)
                 =\frac{m}{2n}\bigl(\log n-\log\log n\bigr)+O(n^{-1}).       (16)
\]
There is a simple zero attaining the stated asymptotic height within \(O(1/n)\) of \(\xi_0\) in real part. If \(g=m_-\) at \(\xi_0\), all zeros there instead lie in the upper half-plane, and (16) holds for \(+\Im\xi\). Constants are uniform in n and the same bounded class of real terminal data. Away from the contact, the ordinary O(1/n) confinement of Theorem 1(c) applies. In energy rather than phase coordinate, the leading height is divided by \(\theta'(E_0)>0\), with the same O(1/n) remainder.

Proof. In the plus-branch case, \(a_+(\xi)=(\xi-\xi_0)^m h(\xi)\) with h holomorphic and bounded both above and away from zero on a sufficiently small D. The coefficient \(a_-\) is nonvanishing. From (9) including the uniform bounds on terminal coefficients, there are positive constants c,C such that for sufficiently large n on D,
\[
 \begin{split}
 c\le |A_{-,n}(\xi)|&\le C,\\
 |A_{+,n}(\xi)|&\le C(|\xi-\xi_0|^m+e^{-\tau n}),\\
 |A_{+,n}(\xi)|&\ge c|\xi-\xi_0|^m
       \quad\text{whenever }|\xi-\xi_0|\ge e^{-\tau n/(2m)} .
 \end{split}                                                             (17)
\]
The last bound follows because the error divided by \(|\xi-\xi_0|^m\) is at most \(O(e^{-\tau n/2})\). Shrink D so that for large n \(|A_{+,n}|\le |A_{-,n}|/2\) throughout it. A zero of (10) cannot have \(A_{+,n}=0\), since \(A_{-,n}\ne0\). The exact modulus condition
\[
                      e^{-2n\Im\xi}=\left|\frac{A_{-,n}}{A_{+,n}}\right|
\]
then shows \(\Im\xi<0\).

Set \(y=-\Im\xi>0\). If \(y<e^{-\tau n/(2m)}\), the claimed upper bound is automatic. Otherwise \(|\xi-\xi_0|\ge y\) and (17) gives
\[
                  e^{2ny}\le C_1 y^{-m},
                 \qquad 2ny+m\log y\le\log C_1.                           (18)
\]
For n sufficiently large put
\[
                      Y_n=\frac{m}{2n}(\log n-\log\log n)>0 .
\]
The value \(2nY_n+m\log Y_n=m\log(m/2)+o(1)\) stays bounded. The left-hand function in (18) is strictly increasing with derivative at least \(2n\). Consequently every root in D satisfies \(y\le Y_n+O(n^{-1})\).

For the matching lower bound, let \(z_n=\xi_0-iY_n\), and consider a closed disk of radius \(D_0/n\) about z_n, where \(D_0>0\) is a large fixed constant to be chosen. For sufficiently large n that disk lies in D and stays at distance comparable to \(Y_n\) from \(\xi_0\). The ratio \(r_n=-A_{-,n}/A_{+,n}\) is analytic and nonzero there by (17). Its logarithm \(L_n\) can be chosen with imaginary part at z_n in \([-\pi,\pi]\). Using (9) and Cauchy derivative bounds for the exponentially small error, the factorization above gives
\[
            \Re L_n(z_n)=-m\log Y_n+O(1)=2nY_n+O(1),\qquad
            \sup_{\text{disk}}|L'_n|\le C_2/Y_n=O(n/\log n).               (19)
\]
For the derivative, the bounded analytic factors \(h,\beta_{\pm,n}\) have uniform logarithmic derivative; the single zero factor contributes \(m/(\xi-\xi_0)\), and the exponentially small error and its derivative, divided by the polynomial-scale lower bound in (17), are negligible. The real part formula uses the two-sided estimate \(|A_{+,n}(z_n)|\asymp Y_n^m\), which follows from (17), and \(|A_{-,n}|\asymp1\).

Choose an integer j_n such that
\[
          \left|\frac{\pi j_n}{n}
               +\frac{\Im L_n(z_n)}{2n}-\xi_0\right|
                                          \le\frac{\pi}{2n}.
\]
This is simply nearest-grid rounding. For the map \(T_n(\xi)=\pi j_n/n+L_n(\xi)/(2in)\), equation (19) shows \(T_n(z_n)-z_n=O(1/n)\) (the real part is controlled by this rounding and the imaginary part by the first equation of (19)). Take \(D_0\) larger than twice a uniform constant in that estimate. On the convex closed disk, the second estimate in (19) gives Lipschitz constant \(O(1/\log n)<1/2\) for \(T_n\). The estimates in (19) are valid for each fixed \(D_0\), with the leading comparability uniform eventually since \(D_0/n=o(Y_n)\); the estimate at the center does not depend on the disk radius. Hence \(T_n\) maps the disk into itself for all sufficiently large n. The contraction theorem gives a fixed point and therefore a genuine zero of (10), satisfying
\[
                           \xi=z_n+O(n^{-1}).
\]
The root is simple since \(2in-L'_n(\xi)\ne0\). This proves the lower bound in (16) and the asserted real location. There are finitely many roots in a slightly smaller closed contact disk for each n, and the exhibited root lies in every such disk for all large n; the upper bound applies throughout D. Thus the maximal height in the open contact disk is well-defined for large n (the zeros are finite in its compact closure). The sign-reversed proof for \(g=m_-\) follows by setting \(r_n^{-1}=-A_{+,n}/A_{-,n}\) and replacing \(\xi\) by \(-\xi\), which interchanges \(e^{\pm in\xi}\), the two coefficient roles, and the signs of imaginary part. Finally a real analytic inverse \(E(\xi)\) has local imaginary derivative \(1/\theta'(E_0)\) at the real center. Since the exhibited root has real displacement O(1/n) and imaginary displacement O(log n/n), Taylor's quadratic remainder is \(O((\log n)^2/n^2)=o(1/n)\). For the upper estimate throughout D, roots that achieve the logarithmic height necessarily satisfy \(|\xi-\xi_0|=O(\log n/n)\) by the first bound in (18) with \(|\xi-\xi_0|\) in place of y; roots outside smaller neighborhoods have the regular O(1/n) bound. More explicitly, for any root with \(y\ge Y_n/2\) the exact modulus inequality gives \(|\xi-\xi_0|\le C e^{-2ny/m}\le C(\log n/n)^{1/2}\), which makes the variation of the analytic inverse derivative times y equal to \(o(1/n)\). Roots with \(y<Y_n/2\) cannot attain the largest energy height if D is small enough that its inverse derivative changes by less than, e.g., one quarter of its real-center value. These observations yield the same sharp height divided by \(\theta'(E_0)\) with O(1/n) remainder in energy coordinates. QED.

The logarithmic displacement is a local effect of finite contact order with one Weyl branch; it is distinct from the exact zero exclusion when the contact is an identity. It neither alters the normalized pole-density law nor asserts the same scale at a spectral band edge.

## Verification and precise antecedent

Three independent cold reconstructions (director, prior-art and discovery) confirmed the 47,204B mathematical text, including multiplicities, contour counts, physical L² identification and sharp contact height. Direct He, Marletta–Naboko and Klopp sources were checked as cited. Fresh 10:35 UTC raw WRS 14,045/AIRR 5,372 title–abstract scan found He only as exact adjacent; no matching wider Floquet theorem. The director directly compared our prior universal-all-sequences subtractor theorem, https://github.com/blakestone-x/math/blob/c5baca71bd50397dfb301b999f6ee835171df4ce/Mathematical-Physics/Marletta-He-NevanlinnaDensePoles-ExactUniversalAnalyticSubtractorClassification-HerglotzExtension-20270101/proof.md . Its universal quantifier differs from the fixed-Floquet-sequence pair of exceptions here; it does not provide this discrepancy or height theorem. Scoped current and own gates distinct; no universal sequence claim or external peer review.
