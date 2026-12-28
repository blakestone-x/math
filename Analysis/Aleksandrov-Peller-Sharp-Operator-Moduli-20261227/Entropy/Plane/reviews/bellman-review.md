# Independent audit and extensions of the planar trace lower bound

**Scope.** Reviewed the 28 December 2026 notes lower-cycle.md and lower-cycle-bellman.md. The latter removes the earlier distinction between a variation lower bound and a single output **for the stated worst-case lower bound**. I find no substantive mathematical gap. Below are the proof checks and two further results, a sharp minimax scalar theorem and a characterization up to absolute constants for each scalar direction list. The scalar upper bound does not automatically give an upper bound for noncommuting matrix tests.

## Audit of the original notes

1. **Normalization.** Use physical bits in \(\{0,1\}\), Walsh signs in \(\{-1,1\}\), and the ordinary unnormalized trace norm. In the physical basis the Walsh transform is the tensor product of normalized two-by-two Hadamard matrices. A Walsh multiplier independent of signs before depth \(i\) acts as the identity on the earlier physical bits. Oddness in the \(i\)-th sign gives an off-diagonal flip at that depth. Thus the matrix is supported *inside* the first-difference rectangles. Individual entries inside those rectangles can vanish. The notation “exactly the allowed difference rectangles” should refer only to the support restriction. The factor \(2^{-h}\) on eigenvalues gives \(\|B_i\|_1=\mathbb E|a_i|\). It is \(2^{-H}\) if unused physical bits have been frozen and one works on the smaller cube.

2. **Commutator and spacing.** With \(D_i=2J_i-I\), one has \(D_i B_i=-B_i D_i\), and \([J_i,D_i B_i]=B_i\). Terms earlier than \(i\) commute, while each tail has operator norm at most \(r_i\rho/(1-\rho)\). Trace-ideal multiplication now gives the displayed bound \(2\sqrt{10}\,\rho\sum\mathbb E|a_i|/(1-\rho)\) in all three commutators, with the improved constant \(2\sqrt2\) in the majority-axis version. The first-difference distance is at least \(r_i(1-2\rho)/(1-\rho)\). The output difference is at most \(r_i/(2(1-\rho))\), so the factor one half is sufficient. One can keep all words, set unused wagers and output coefficients to zero, and skip the unused Walsh signs. This avoids any extension issue for the scalar function. If one freezes the words instead, extend from the chosen subset by the elementary real Lipschitz extension and embed the generator by zero.

3. **Recurring directions.** The selected level of each group is predictable given the list and the past. Under the terminal capital density, tilting the next used sign by \(1\pm1/2\) gives the stated probabilities. The slope has mean its old value and conditional variance \((Z-s_i)^2/3\). At a stopped state it remains fixed. Optional stopping is unnecessary, since time is finite and one may use the terminal second moment directly. The maximum-gain argument works in this version because the stake is always one half of current capital on a betting step. It would require a change for arbitrary small stakes. The elementary BDG step in the new proof makes that change correctly. A periodic list of \(m\) net directions yields the stated bound via full groups, with the trivial two-point test taking care of endpoints such as \(b=0\). An exact repeated direction gives order its multiplicity by always betting in that direction, starting at its slope. These special models need not figure in the proof for general lists.

4. **Linear-reward proof.** Concavity of the old variation objective follows by mixing *absolute* stakes at each leaf of the sign history tree. This works for a linear reward, not directly for fractions with a convex quadratic reward. The final statement in lower-cycle.md about the obstacle is accurate for that method alone. The Bellman correction overcomes it without inferring a general two-sided equivalence of the two objectives for every individual strategy.

5. **Entropy-reward proof.** For a fixed strategy of fractional stakes, the future capital process starting from one is independent of \(z\), and the final \(Y\) is \(z\) plus a fixed random increment. This proves the \(M\)-Lipschitz estimate by optimizing over all such strategies. The controls range over a finite product of compact intervals. Thus an optimizer exists even for state-dependent strategies encoded by their entire tables of fractions. Skipping an initial segment preserves the desired tail estimate for every \(|z|\le3\). Skipping all steps and using martingale Jensen give the two cone bounds on the whole line. At zero capital the future reward vanishes and the payoff is \(-M|Y|\), even if \(Y\ne0\). This observation is essential for the endpoint \(t=1\).

6. **Concave majorant.** The upper cone \(j-M|z|\) is concave, so the least concave majorant exists and remains between the cones. For example it is the pointwise infimum of all concave majorants. A lower cone of slope magnitudes \(M\) at both infinities forbids any steeper secant by concavity. Local affinity on the open noncontact set follows by replacing a sufficiently short interval by its chord, retaining domination by strict separation and continuity. The pasted function is still concave, since the chord slope is between the extreme one-sided slopes. The perspective of this majorant has a continuous extension at zero weight, where the two cone bounds give precisely the displayed recession term. Partial maximization over the compact convex control interval preserves concavity because the quantity optimized is jointly concave.

7. **Uniform gap.** Let \(t\) be the largest maximizing fraction for the concave linear-reward auxiliary recursion. At \(t\ge1/4\) the immediate rewards agree, and the inductive error is at most \(1/6\) after averaging, including a zero-weight child. For \(0<t<1/4\), if both old branch arguments are noncontacts, both perspectives are affine in a neighborhood of \(t\), since each affine formula is multiplied by the corresponding weight. An interior maximum inside that neighborhood is inconsistent with largest maximizing \(t\). At \(t=0\) noncontact would give one-sided slope one, again impossible. Therefore a branch of weight at least \(3/8\) is a contact, and \( (5/8)(1/6)+1/16=1/6\). This uniform estimate has no accumulation in the number of steps. It relies on local affinity on **intervals**, which is a one-dimensional fact and cannot be invoked without proof for multidimensional slope variables.

8. **Increment and energy.** At slope \(s\) full betting sends the unfavorable child to \((0,0)\), so \(D_j(s)\ge5/6\) after including the old gap. Elsewhere skipping gives nonnegative increments of the majorants. Since \(s\in[-1,1]\), the entire test segment lies inside \([-2,2]\). If there is a drop to \(1/3\), it has magnitude at least \(1/2\) over length at most \(3A_j\). Otherwise \(A_j\ge1/3\). The integration by parts applies to Lipschitz functions times compactly supported piecewise-linear cutoffs against the BV derivative of a concave function. The boundary term vanishes, and the measure term has the favorable sign. On \([-3,3]\), \(V_H\le M+1/6\) by the gap, which suffices for \(\sum A_j=O(M)\). The final integral is at most \(6M^2\), so \(\sum B_j=O(M^2)\). Cauchy–Schwarz gives \(H\lesssim M+M^{3/2}\). When \(H\) is large the floor \(M\ge1\) is inactive. For bounded \(H\) use a two-point test.

9. **Single deterministic output.** With \(0\log0=0\), the entropy increments are \(W\psi(t)\), where \(\psi(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2\). One has \(\psi''(t)=1/(1-t^2)\) and \(\psi(0)=\psi'(0)=0\), so \(r(t)\le4t^2\le8\psi(t)\). At first crossing of \(x>1\) the capital is at most \(2x\). Conditioning at this bounded stopping time and integrating \(dx/x\) gives the claimed upper bound by \(2\mathbb E(W^*-1)\). The elementary good-lambda argument is valid because the post-step square sum of a fair-sign martingale with predictable amplitudes is predictable. On the small-square-function event overshoot is at most \(\delta\lambda\). The integrated inequality is \(\frac12\mathbb E U^*\le\delta^{-1}\mathbb E S+\delta^2(1-\delta)^{-2}\mathbb E U^*\), absorbable for \(\delta=1/4\). Conditioning on the original signs, the second and fourth moments of the independently signed sum are \(S^2\) and at most \(3S^4\). Hölder gives the lower constant \(1/\sqrt3\). Averaging produces one deterministic output sign list. The two input bounds follow from \(W_H-1,Y_H-y\), and \(\sum\mathbb E a_i\le H\). Transfer errors are bounded absolutely, so they are negligible for the large-\(H\) lower bound.

The proof thus gives order at least \(h^{2/3}\) on all complete planar binary models with directions fixed by depth and the stated lacunarity. The maximizing scalar function and generator may depend on the direction list and the height. This audit does not assert a common choice across spectra.


## New scalar upper bound, with sharp minimax exponent

For a deterministic sequence \(u_i\in S^1\), \(1\le i\le h\), consider arbitrary real predictable amplitudes \(a_i\), independent fair signs \(\varepsilon_i\), and
\[
 X_0=0,\qquad X_i=X_{i-1}+u_i a_i\varepsilon_i.
\]
Define
\[
 T(u)=\sup_{a,\sigma}\frac{\mathbb E|\sum \sigma_i a_i\varepsilon_i|}
                                     {\mathbb E\|X_h\|},\qquad
 V(u)=\sup_a\frac{\sum_i\mathbb E|a_i|}{\mathbb E\|X_h\|}.
\]
The first supremum uses deterministic signs, and in both cases we omit the identically zero strategy. The denominator is equivalent up to absolute factors to the larger of the two coordinate \(L^1\) norms. The Bellman lower bound gives \(T(u)\gtrsim h^{2/3}\) by putting \(a_i\) equal to the capital wager divided by the selected coordinate, flipping predictable signs if necessary. The random-sign square-function lower bound is unchanged or improved, since the selected coordinate has modulus at most one.

**Proposition.** If the list is split into \(b\) consecutive windows, and within each window the projective directions have separation at least \(c/m\) in angular distance modulo \(\pi\), \(m\ge1\), then
\[
                    T(u)\le V(u)\le C_c(b+m^2).
\]
An analogous bound holds for predictable node-dependent directions whenever on every path there is this separation within each fixed window, with no restriction on how the next direction depends on the past. The deterministic assertion alone yields
\[
      \inf_{u_1,\ldots,u_h} T(u)\ \asymp\
      \inf_{u_1,\ldots,u_h} V(u)\ \asymp\ h^{2/3}.
\]
Indeed use a periodic grid of \(m=\lceil h^{1/3}\rceil\) projective directions, with \(b=\lceil h/m\rceil\). For every smaller grid period \(m\le h^{1/3}\) satisfying the same separation, both quantities have sharp order \(h/m\), by the repeated-direction test.

**Proof.** Let \(\theta_i\) be the angle of \(u_i\) and put
\[
 w_i(\theta)=\frac1{1+m^2\sin^2(\theta-\theta_i)},\qquad
 g_i(x)=|x| w_i(\arg x),\quad g_i(0)=0.
\]
For any subset \(J\) of a window the sum \(G_J=\sum_{i\in J}g_i\) satisfies
\[
 0\le G_J(x)\le C_c |x|,\qquad C_c m^2 |x|-G_J(x)\ \text{is convex}.
\]
In fact the angular packing bound gives \(\sum_i w_i(\theta)\le C_c\) by summing the inverse squares of the distance ranks. Differentiating twice yields \(|w_i''|\le C m^2 w_i\). A homogeneous degree-one function \(r q(\theta)\) has only one nonzero possible Hessian entry in the radial-tangential frame, \((q+q'')/r\). Thus the complement above is convex away from zero for a large enough constant. On lines through zero use evenness and nonnegativity.

For a single step write \(x=X_{i-1}\), \(a=|a_i|\), and define the conditional norm increase
\[
 D_i=\tfrac12(|x+a u_i|+|x-a u_i|)-|x|.
\]
Then
\[
                         a\le C g_i(x)+C m^2 D_i .
\]
For \(a\ge2|x|\) use \(D_i\ge a-|x|\). Otherwise, \(x\ne0\) unless the assertion is trivial. Write \(\alpha=\arg x-\theta_i\), and subtract the radial projections of each endpoint from its norm. Each difference is bounded below by \(a^2\sin^2\alpha/(6|x|)\) since the endpoint norm is at most \(3|x|\), and the perpendicular component has modulus \(a|\sin\alpha|\). For \(m|\sin\alpha|\le1\) use \(g_i\ge|x|/2\). Otherwise use \(a\le \frac12(|x|/(m^2\sin^2\alpha)+m^2 a^2\sin^2\alpha/|x|)\). This proves the step bound.

In a window \([l,r]\) write \(G_i=G_{\{l,\ldots,i\}}\), \(G_{l-1}=0\). This uses only directions known before step \(i\). The same curvature bound gives convexity of \(C_c m^2|x|+G_i(x)\). Jensen for this convex function gives
\[
 g_i(X_{i-1})\le \mathbb E_{i-1}G_i(X_i)-
          G_{i-1}(X_{i-1})+C_c m^2 D_i .
\]
This telescopes in expectation, with terminal budget bounded by \(C_c\mathbb E|X_r|\le C_c\mathbb E|X_h|\). Sum the step bound over all windows and use \(\sum_i\mathbb E D_i=\mathbb E|X_h|\). This proves the proposition.

A continuous congestion variant requires no separation. For a fixed \(m\), let a window have congestion \(A=\sup_\theta\sum_{i\ {\rm in\ window}} w_i(\theta)\). The same proof gives \(V(u)\lesssim\sum A + m^2\max A\) for any window partition. With differing \(m_j\) per window this becomes \(V(u)\lesssim\sum_j A_j +\max_j m_j^2 A_j\). The convex complements use the indicated cost for their own window.

**Restriction.** This establishes sharp order for the diagonal Walsh martingale model, even for its larger variation objective. It does not replace the recovery argument for arbitrary selfadjoint first-difference matrices. A positive or commuting diagonal reduction of those general matrices has not been used.


## Scalar characterization for each individual direction list

There is also a two-sided answer for \(T(u)\) up to absolute constants via two one-dimensional, nonnegative-capital recursions. There is no assertion here that the variation \(V(u)\) is comparable for every list.

Choose orthonormal axes \(e_1,e_2\) generic so every \(u_i\) projects nontrivially on both. For \(e=e_1,e_2\) write \(e^\perp\) for its positive quarter-turn and \(s_i(e)=\langle u_i,e^\perp\rangle/\langle u_i,e\rangle\), with **no** uniform bound on these numbers required. Define \(\mathcal M_e\) by the scalar nonnegative-capital strategy in lower-cycle-bellman.md for these slopes and \(|y|\le3\), with numerator \(\mathbb E\sum W_{i-1}t_i^2\) and denominator \(1+\mathbb E|Y_h|\). Signed fractions \(-1\le t_i\le1\) are permitted. For a deterministic list the sign is immaterial, since the two children have the same future list and the signs are fair. One may use entropy instead since \(t^2/2\le\psi(t)\le t^2\) (for the upper bound use \(\log(1\pm t)\le\pm t\)). Then
\[
                    T(u)\asymp 1+\max\{\mathcal M_{e_1},\mathcal M_{e_2}\}.
\]
In particular the procedure computes the unrestricted predictable-amplitude ratio with just a scalar state variable \(Y/W\) and no output-sign enumeration. To test a proposed number \(M\ge1\) one runs the scalar recursion with reward \(t^2\), terminal \(-M|z|\), and checks whether the resulting function is at most \(M\) on \([-3,3]\) for both lists. This exactly tests \(\max_e\mathcal M_e\le M\).

**Lower direction.** Put \(a_i=W_{i-1}t_i/\langle u_i,e\rangle\). The terminal vector of the corresponding unrestricted martingale is \((W_h-1,Y_h-y)\) in this frame, so its expected norm is at most \(5+\mathbb E|Y_h|\). Independent deterministic-sign averaging controls from below the expected square function of the original capital wagers, since division by the projection increases absolute values. Use the entropy, BDG and Khintchine argument in the audit. The test using a single step gives \(T\ge1\).

**Upper direction, local Bellman bounds.** Put \(M=1+\max_e\mathcal M_e\). At a given time let \(F_i^e(w,y)\) be optimal future reward after that time minus \(M\mathbb E|Y_h|\), starting at \(w\ge0,y\). Thus \(F_h^e=-M|y|\). Skipping the first \(i\) steps gives
\[
 -M|y|\le F_i^e(w,y)\le M w\quad\text{if } |y|\le3w
\]
and the lower bound is true everywhere. These hold also for \(-e\) by reversing both frame axes. The functions are homogeneous and \(M\)-Lipschitz in \(y\). In particular, if \(|y|\le3w\), \(w>0\), and \(w'\ge0\), then
\[
 |F_i^e(w,y)-F_i^e(w',y')|
 \le 6M|w-w'|+M|y-y'|.
\]
Indeed compare first with \((w',w'y/w)\) and use the bound on the whole ray. This avoids any derivative estimate at the edge of the positive half-plane.

**Cone runs.** Start a run at every nonzero state following a zero state, and after each nonzero cone exit. At its start \(x_0\ne0\) choose among the four signed axes an \(e\) with \(\langle x_0,e\rangle\ge |x_0|/\sqrt2\). Retain this axis until the first zero state or the first state outside the cone \(\langle x,e\rangle\ge |x|/2\), or the horizon. A nonzero exiting state starts the next run unless time is exhausted. Zero-to-nonzero steps are handled separately. Write \(X_{\rm in},X_{\rm out}\) for the entry and exit values of a run.

The expected sum of all entry and exit norms is \(O(\mathbb E|X_h|)\). Here are details. On a run the conditional expectation of the exit state given the entry is the entry, by optional sampling on the finite tree. Let \(v=X_{\rm in}/|X_{\rm in}|\). At an exit from the cone the angle from \(v\) is at least \(\pi/12\). Therefore
\[
 |X_{\rm out}|-\langle v,X_{\rm out}\rangle
 \ge (1-\cos(\pi/12))|X_{\rm out}|\mathbf1_{\rm cone\ exit}.
\]
The sum in expectation of the left sides is the sum in expectation of exit norms minus entry norms, at most \(\mathbb E|X_h|\) by telescoping, since initial entries following zero have nonnegative norm. The last run may end inside its cone, costing at most \(\mathbb E|X_h|\) extra. Also the sum in expectation of all costs of steps started at zero is at most \(\sum\mathbb E D_i=\mathbb E|X_h|\). These estimates imply the entry bound too.

**Projection and clipping.** Put \(R_i=a_i^2/(|X_{i-1}|+|a_i|)\), defining \(0/0=0\). For a step started in an active cone let \(X_{i-1}=x=(w,y)\), \(w\ge |x|/2>0\), and \(\xi=a_i u_i\). Clip the candidate increment to \(k\xi\), where \(k=\min(1,w/|\langle \xi,e\rangle|)\) with value one on zero projection. The clipped capital stake \(t=\langle k\xi,e\rangle/w\) is admissible. If \(|a_i|\ge2|x|\), then \(R_i\le2D_i\) and \((1-k)|a_i|\le2D_i\). Otherwise if \(|\langle u_i,e\rangle|<1/8\), the angle between \(u_i\) and the line spanned by \(x\) is bounded away from zero. The perpendicular projection estimate in the preceding proposition yields \(R_i\lesssim D_i\). In the remaining case \(w t^2\gtrsim R_i\) since \(w\in[|x|/2,|x|]\), \(|a_i|<2|x|\), and the projection is uniformly nonzero. In all cases
\[
 R_i\lesssim D_i+w t^2.
\]
For \(|a_i|<2|x|\), if clipping occurs then \(|\langle u_i,e\rangle|>1/4\). On the adverse branch the actual projected capital becomes negative with magnitude \(|\langle \xi,e\rangle|-w\), and the run ends. Hence
\[
 (1-k)|a_i|\ \le\ 2D_i+8\mathbb E_{i-1}(|X_i|\,\mathbf1_{\rm run\ ends}).
\]
These estimates do not assume a lower bound on the smallest projection of the fixed full list.

Now the Bellman inequality at \(x\) in this frame bounds \(w t^2\) by \(F_{i-1}^e(x)-\mathbb E_{i-1} F_i^e(x+k\varepsilon_i\xi)\). On continuations, replace the latter value by \(F_i^e(X_i)\), with cost at most \(7M(1-k)|a_i|\) by the local Lipschitz bound based at the **actual** state. At a run end replace it by zero with one-sided cost at most \(M(|X_i|+(1-k)|a_i|)\), using the global lower bound. The Bellman values now telescope within each run. Each entry costs at most \(M|X_{\rm in}|\). Summing proves
\[
                     \mathbb E\sum_i R_i\lesssim M\mathbb E |X_h|.
\]

Finally put \(S^2=\sum a_i^2\), \(X^*=\max|X_i|\). Pathwise \(S^2\le 3X^*\sum R_i\) since \(|a_i|\le 2X^*\). The same elementary good-lambda proof as above applied to the two coordinate martingales gives \(\mathbb E X^*\lesssim\mathbb E S\). Hence Cauchy–Schwarz and cancellation give \(\mathbb E S\lesssim\mathbb E\sum R_i\). Applying scalar BDG again to the signed output yields \(T(u)\lesssim M\).

The characterization is uniform over the choice of generic axes. The proof is pointwise on a finite probability space and has no asymptotic measurability requirements.
