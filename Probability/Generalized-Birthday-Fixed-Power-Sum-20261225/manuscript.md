# Sharp stochastic extrema of the generalized birthday waiting time at a fixed power sum

**Private proof candidate for independent audit, 25 December 2026.**

## Scope and prior

Fix an integer r≥2. Draw iid values from a probability law μ on a standard Borel space. The first occurrence of a value for the r-th time is denoted by T_r, with T_r=∞ if no such occurrence. If the atom masses are p_i and the nonatomic mass is d=1−Σp_i, write q=Σp_i^r, the probability that r independent draws all agree. We determine the sharp lower and upper stochastic laws of T_r at fixed q, both on a fixed finite alphabet and without an alphabet-size constraint. In particular the same distributions extremize survival at every integer sample size simultaneously. This is a finite-sample theorem, not an asymptotic estimate.

The r=2 finite-alphabet extremizers are prior: M. C. Tichy, P. A. Bouvrie and K. Mølmer, "Bosonic behavior of entangled fermions", Phys. Rev. A 86 (2012), 042317, DOI 10.1103/PhysRevA.86.042317, Appendix A (the quantity there is χ_N=N!e_N, and fixed purity means Σp_i²). See https://pure.au.dk/ws/files/52002523/2012_Bosonic_Behavior_PhysRevA.86.042317_2_.pdf . In particular their triple-mass transformation and infinite-alphabet bound are credited. The fixed second-power-sum birthday scaling inequality is also the subject of MathOverflow question 257027, which already has an accepted weaker order-of-magnitude answer with an earlier reference: https://mathoverflow.net/questions/257027/birthday-inequality-for-non-uniform-distributions-for-fixed-collision-probabilit . We make no first-solution claim for that ordinary birthday question.

M. Camarri and J. Pitman, "Limit distributions and random trees derived from the birthday problem with unequal probabilities", Electronic Journal of Probability 5 (2000), paper 2, and M. Camarri, "Asymptotics for k-fold repeats in the birthday problem with unequal probabilities", Random Structures & Algorithms 15 (1999), 176–195, study the asymptotic distributions of these times (see https://statistics.berkeley.edu/tech-reports/523 and https://statistics.berkeley.edu/tech-reports/524). E. Schulte-Geers, "On (Multi)-Collision Times", arXiv:1402.5547, distinguishes repetitions of sampled values from collisions among distinct underlying domain points. The present T_r is the former (R_r in his notation). The finite r-fold repetition generating functions are classical and in his Theorem 5.2, and appear as the same multinomial product in Theorem 5.7, Eq. (5.10). His preceding comparison of equal vs unequal masses fixes total mass without fixing its r-power sum; §5.1 remarks (3) explicitly leaves probability bounds aside. Neither the stronger fixed-power-sum stochastic extremizers for r≥3 nor any generalization to collisions among distinct underlying points is attributed to that source as a named conjecture. The present candidate generalizes the exact r=2 fixed-purity theorem to all r. 

Priority gate, 25 December: direct World Research State catalogue exact 1402.5547 and full text Schulte Geers collision times found zero; broad birthday collision returned four unrelated works (including a Shannon entropy/birthday moment paper, not fixed-r survival extrema). Actual Hexagon live catalogue searches "birthday collision" and "Schulte-Geers" each returned zero. Evidence Press live releases index contained neither birthday, Schulte-Geers nor multicollision. Internal repository exact ID and Tichy Bouvrie found zero; numeric MO ID alone returned unrelated numerical certificates. Conventional primary-literature searches found the above exact r=2 theorem, occupancy generating functions and asymptotic k-fold repeats, but did not identify exact fixed-power-sum finite-sample stochastic extrema for r≥3. These are provisional priority checks, not a guarantee of novelty.

## Theorem 1 (all finite alphabets)

Write
    F_r(u)=Σ_{j=0}^{r−1} u^j/j!,
    S_n(p)=P_p(T_r>n).
Let M≥2 be an alphabet size bound and q∈[M^{1−r},1]. Define the two vectors as follows, with zeros appended to reach length M.

For q=1 both are the singleton mass 1. For q<1 put s=ceil(q^(−1/(r−1)))≤M. The smallest-survival vector L consists of s−1 copies of a and one b, where
    (s−1)a+b=1,  1/s≤a≤1/(s−1),
    (s−1)a^r+b^r=q.
The vector has all s entries positive. At q=s^{1−r} it is uniform on s. To see why b>0, q<(s−1)^{1−r} by definition of the ceiling. The equation has a unique solution on this interval.

The largest-survival vector U_M has one entry A and M−1 entries B, where
    A+(M−1)B=1,  1/M≤A≤1,
    A^r+(M−1)B^r=q.
Again the solution is unique; B>0 if q<1. Uniformity occurs at q=M^{1−r}. Then for every p of length at most M with Σp_i=1 and Σp_i^r=q, and every n≥0,
    S_n(L)≤S_n(p)≤S_n(U_M).
The exact values are
    S_n(L)=n![w^n]F_r(aw)^{s−1} F_r(bw),
    S_n(U_M)=n![w^n]F_r(Aw) F_r(Bw)^{M−1},
with the singleton convention at q=1.

For q∈(0,1), n≥r+1 and n≤s(r−1), equality in the lower bound implies p=L up to permutation and zeros. For n≥r+1 and n≤M(r−1), equality in the upper bound implies p=U_M up to permutation. For n≤r both comparisons are automatically equalities: S_n=1 for n<r and S_r=1−q. For n>s(r−1) the lower bound is zero, and for n>M(r−1) all finite alphabet survivals are zero. We assert no uniqueness in those zero ranges.

## Theorem 2 (unconstrained alphabet)

For every q∈(0,1), take L as in Theorem 1 without the constraint s≤M. For arbitrary μ with q as above, for all n≥0,
    S_n(L)≤S_n(μ)≤P(Bin(n,q^{1/r})≤r−1).
The lower bound is attained by L, and the upper bound by one atom of mass q^{1/r} and nonatomic remainder. Hence the waiting times are bounded below and above in usual stochastic order by these explicit laws. In particular T_r is dominated by a negative binomial waiting time with parameters r and q^{1/r}; its sharp largest mean is r/q^{1/r}. All nonnegative increasing functions of the waiting time inherit the stochastic comparison whenever expectations are well-defined.

In the class of purely atomic probability laws the upper bound is a supremum approached by finite alphabets with exactly q, and is unattained when n≥r+1. Among arbitrary laws with n≥r+1, equality in the upper bound requires exactly one atom of positive mass (apart from the trivial q=0,1). Equality in the lower bound for r+1≤n≤s(r−1) forces L. The remaining endpoint or zero cases are as in Theorem 1. If q=0 the law is nonatomic, T_r=∞ almost surely; if q=1 the law is supported by a singleton, T_r=r almost surely.

## 1. Occupancy coefficients

For M atoms the multinomial formula gives
    S_n(p)=n![w^n] Π_i F_r(p_i w).
Including nonatomic mass d gives
    S_n(μ)=n![w^n] e^{dw} Π_i F_r(p_i w).                 (1)
Indeed the nonatomic draws have mutually distinct values and differ from the atoms almost surely. The coefficient records precisely the admissible occupancies (at most r−1 for each atom). Formula (1) for countably many masses follows by finite truncation and treating the omitted atoms as dust; the resulting survival probability differs by at most n times omitted mass. Equivalently the nonnegative coefficient product converges, bounded at w≥0 by exp(w), by F_r(u)≤e^u. Every coefficient of a product of m positive-mass factors is strictly positive through degree m(r−1). An exponential with positive d or a product of infinitely many positive-mass factors has strictly positive coefficients at every nonnegative degree.

The key identity is
    (∂/∂x) F_r(xw)=w F_r(xw)−x^{r−1} w^r/(r−1)!.         (2)

## 2. A three-coordinate coefficientwise transformation

Let x>y>z>0 and put t=r−1, X=x^t, Y=y^t, Z=z^t. Consider the smooth autonomous vector field
    x' = Y−Z,    y' = Z−X,    z' = X−Y.                   (3)
Both x+y+z and x^r+y^r+z^r are preserved, because the three derivatives sum to zero and the scalar product of (X,Y,Z) with (Y−Z,Z−X,X−Y) is zero. In an open strictly ordered positive region the first and last coordinates increase and the central one decreases.

Write F_x=F_r(xw) and similarly F_y,F_z. Along this field the derivative of F_xF_yF_z, by (2), is w^r/t! times
    A F_z(F_x−F_y)−C F_x(F_y−F_z),                       (4)
where A=X(Y−Z)>0 and C=Z(X−Y)>0. To verify directly, use A+C=Y(X−Z) and the cancellation of the common w term from (2).

We prove that the coefficient at degree h in (4) is positive for 1≤h≤2t−1, and zero at h=0 or h=2t. There are no other degrees. Divide by C. By scaling x,y,z and w we may set z=1, with x>y>1. Now
    A/C = x^t(y^t−1)/(x^t−y^t)=f_t,
    f_j = (y^j−1)/(1−(y/x)^j), j>0.
The function f_j increases strictly in positive real j: (y^j−1)/j increases strictly (integrate y^u over an interval of length j), and (1−(y/x)^j)/j decreases strictly (integrate (y/x)^u over such an interval).

For the coefficient at h, group summands of indices i,j with i+j=h, 0≤i≤j≤t, using the symmetrical factorial denominator i!j!. If i=0<j, the numerator of this grouped contribution is
    f_t(x^j−y^j)−(y^j−1),
which is strictly positive by f_t≥f_j and x^j>1. If 1≤i=j≤t, it is
    f_t(x^i−y^i)−x^i(y^i−1),
nonnegative and strictly positive for i<t. For 1≤i<j≤t, the grouped numerator is
    f_t[(x^i−y^i)+(x^j−y^j)]
        −[(y^i−1)x^j+(y^j−1)x^i].
Since f_t≥f_j this is at least
    x^j(y^j−1) [
        (x^i−y^i)/(x^j−y^j)
          −(y^i−1)/(y^j−1)
          +1−x^{i−j} ].
For positive intervals the ratio of differences of powers is the average of (i/j)u^{i−j} with weight j u^{j−1}. Thus the first ratio in brackets is ≥(i/j)x^{i−j} and the second ≤i/j (because its averaging interval [1,y] is above 1). Accordingly the bracket is ≥(1−i/j)(1−x^{i−j})>0. The i=j=0 term vanishes. The top h=2t has only i=j=t, which vanishes by f_t=f_i. Every other h≥1 has a strictly positive group. This proves:

**Transformation lemma.** At each point x>y>z>0 the derivative under (3) of F_r(xw)F_r(yw)F_r(zw) has strictly positive coefficients at degrees r+1 through 3(r−1), inclusive, and zero coefficients at every other degree.

This is a coefficientwise inequality for all r, not only an inequality after evaluating the polynomials at a positive w. It is the needed higher-multiplicity extension of the r=2 triple comparison.

Local movement remains possible starting at repeated coordinates. If x>y=z>0, a sufficiently short negative-time solution of (3) has x>y>z>0: at time zero, x'=0, y'=Z−X<0 and z'=X−Y>0, so y−z is strictly positive for negative times. If x=y>z≥0, a short positive-time solution separates x and y in the correct order, since x'−y'=2(Y−Z)>0; z remains below y. If z=0 and x>y>0, z'>0 initially. If z=0 and x=y>0, then z'=0 initially but differentiation gives z''=t x^{t−1}(x'−y')>0 at zero. In both zero-start cases the three coordinates are strictly positive and strictly ordered for every sufficiently small positive time. Existence and continuity in each case follow from the ordinary polynomial ODE on real coordinates. Nonnegativity is preserved on the short chosen interval just described; no global ODE needed. In all these cases integrate the strictly positive coefficient derivative over the short ordered interval.

Whenever the rest of the factors comprise m−3 positive masses, each coefficient of their product through (m−3)(r−1) is positive. Consequently at positive ordered states with m positive masses the change in S_n is strictly increasing under positive-time motion for
    r+1≤n≤m(r−1),
because the interval of positive triple degrees plus the interval of positive residual degrees covers this entire interval. The same argument works with positive dust or infinitely many other masses, for every n≥r+1, by (1).

## 3. Minimum on finite alphabets

The feasible constrained simplex is compact and nonempty. The coefficient is continuous, and all-support vectors at the minimum q=M^{1−r} must be uniform by strict Jensen. At q=1 all mass lies in one atom. Now take q∈(0,1), and s=ceil(q^(−1/(r−1))). Jensen applied to any m positive entries gives q≥m^{1−r}, so m≥s.

The vector L exists and is unique in the indicated parametrization: as a increases from 1/s to 1/(s−1), its power sum rises from s^{1−r} to (s−1)^{1−r}, strictly except for the derivative vanishing at the initial endpoint. Thus if n>s(r−1), L has zero survival and certainly minimizes. For n≤r all laws give the claimed same survival. Remains r+1≤n≤s(r−1), in which case every feasible support has enough capacity for S_n>0.

Let p be a minimizer. If there is a triple x>y≥z>0, a short negative-time step as in §2 stays feasible and strictly decreases the coefficient, contradiction. It follows that there are not two positive entries strictly smaller than a largest entry. Indeed those two together with a largest give precisely the forbidden triple, including equal smaller entries. Thus either all m entries are equal or all but one are equal to their maximum a with a single smaller b>0. This reasoning also covers m=2, when the form is automatic, and m=1 was excluded by q<1. For the second form q is strictly between m^{1−r} and (m−1)^{1−r}, while the uniform form has q=m^{1−r}. Necessarily m=s. The element is exactly L up to permutation, proving its minimum and uniqueness.

## 4. Maximum on finite alphabets

The proposed U_M exists and is feasible: its power sum as A ranges from 1/M to 1 is continuous strictly increasing after the initial endpoint, attaining M^{1−r} and 1, respectively. For q<1 all entries are positive. If n>M(r−1), all survivals vanish; if n≤r they agree. Fix the remaining interval r+1≤n≤M(r−1) and q<1.

For any maximizer with support m<M, if n>m(r−1), its survival is zero, whereas U_M has positive survival. Otherwise there are at least two positive entries x≥y>0 (q<1) and an available zero coordinate z. The positive-time movement described in §2 creates a strictly ordered positive triple, increasing the support to m+1, and increases the coefficient strictly from its initial value by integration: at interior positive times the total degree range is r+1 through (m+1)(r−1). Contradiction. Therefore every maximum has full M support.

If it contains a triple x≥y>z>0, positive-time movement, including the x=y case, strictly increases the coefficient. Thus there cannot be two entries greater than a smallest entry. All but at most one entry equal the smallest B; any remaining one is A≥B. When M=2 the same form is automatic. Feasibility now gives precisely U_M by the uniqueness above. The excluded q=1 case was immediate. This completes Theorem 1.

## 5. Unrestricted minimum and passage to general laws

Retain the first J atoms of μ and replace all remaining mass, including dust, by m equal newly labelled atoms. The resulting probability q_{J,m} is
    Σ_{i≤J}p_i^r+(1−Σ_{i≤J}p_i)^r/m^{r−1},
so it tends to q along J,m→∞. For fixed n its survival tends to S_n(μ): couple retained atoms and the indicator of being in the remnant; a discrepancy is possible only when an original omitted atom is drawn (probability at most n Σ_{i>J}p_i) or when two new labels coincide (probability at most n(n−1)/(2m)). This also works for finite support or no atoms by taking all available retained atoms. Thus Theorem 1's lower inequality passes to the limit. More explicitly, S_n(L(q)) is continuous for q∈(0,1); within each fixed s interval this follows from the unique inverse of a continuous strictly increasing power sum, and at q=(s−1)^{1−r} approaching from the lower-q side yields b→0 and the identical uniform (s−1)-vector. Approaching from the other side also yields that vector. Hence no discontinuity is introduced by the ceiling. The endpoints q=0,1 are directly settled by the model.

For uniqueness in the strict range n≥r+1 and n≤s(r−1), if μ has infinitely many atoms, their masses tend to zero and there is a strictly descending positive triple. A short negative-time movement of that triple is feasible and decreases S_n strictly because the infinitely many other factors have all degrees positive. Hence no infinite atomic support can minimize. If d>0, any existing atom a>0 can be replaced by a slightly smaller atom a'=(a^r−b^r)^{1/r} and a fresh small atom b>0, reducing the dust by a'+b−a>0. This is feasible with positive dust left and fixed q when b is sufficiently small. The merger in §6 proves that this reverse split strictly decreases survival for n≥r+1. Therefore dust cannot be present in a minimizing law when q>0. The finite positive atom case was already settled in §3.

## 6. One-atom upper bound and strictness with dust

For any two atoms a_0≥b_0>0 in a law with dust d_0≥0, keep their r-power sum Q=a_0^r+b_0^r fixed. Increase a from a_0 toward Q^{1/r} and put
    b=(Q−a^r)^{1/r},   d=d_0+a_0+b_0−a−b.
Then a≥b≥0, d≥d_0, and, where b>0,
    b'=−(a/b)^{r−1},   d'=−1−b'≥0.
At points a>b and b>0 the derivative of e^{dw} F_r(aw)F_r(bw) is, by (2),
    e^{dw} a^{r−1} w^r/(r−1)! [F_r(aw)−F_r(bw)].
This has nonnegative coefficients, since a≥b. In the interior of the nontrivial merger, a>b and d>0. Therefore every coefficient of degree n≥r+1 is strictly positive in the derivative: the linear coefficient of the difference is positive, and e^{dw} supplies any further degree. Remaining factors cannot spoil the strict sign because they have nonnegative coefficients and constant term one. Integration and continuity at the endpoint b=0 show that merging into a single atom Q^{1/r} with the freed mass becoming diffuse weakly increases survival for all n, strictly for n≥r+1. Even when initially a_0=b_0 and d_0=0, the interval immediately enters a>b and d>0.

Consequently any finite law with fixed q, including dust, has survival at most that of a single atom q^{1/r} surrounded by dust, by finitely many such mergers. For infinite laws merge the first J atoms into one of weight (Σ_{i≤J}p_i^r)^{1/r}, and pass to the limit in the same sense as (1). One can replace all still-omitted atoms by dust with probability error at most nΣ_{i>J} p_i, and the retained merged atom weight tends to q^{1/r}. This gives the upper bound on all standard Borel probability laws. In the strict range n≥r+1, any law with at least two positive atoms admits a strict improvement by one merger, followed by the just-proven upper inequality: it cannot attain the bound. With only one atom, its mass is fixed by q and the bound is attained.

For the purely atomic supremum, take U_M of Theorem 1 for integers M tending to infinity with q≥M^{1−r}. Its largest atom A_M satisfies q−A_M^r=(M−1)B_M^r≤(M−1)^{1−r}; hence A_M→q^{1/r}. On a fixed n draws, the probability of any two of its M−1 small labels agreeing is at most n(n−1)/(2(M−1)), by a union bound. Thus S_n(U_M) converges to the one-atom/dust value for every n. Exactly q is preserved throughout. Alternatively this same argument proves the unrestricted upper inequality directly from Theorem 1 by approximation. A purely atomic law with q<1 must have at least two positive atoms, so the strict nonattainment follows.

The single-atom/dust survival is precisely P(Bin(n,q^{1/r})≤r−1), since only the number of draws selecting that atom matters. Its waiting time is the sum of r iid geometric waiting times with success parameter q^{1/r}, hence mean r/q^{1/r}. The inequalities of survival give the stated full stochastic order. No restriction on a particular sample size entered the characterization of the optimizers; the same pair of laws applies to all n.

**End of proof candidate.** This is elementary probability and polynomial calculus. It is not formally machine-checked, and originality outside the screened sources remains provisional.
