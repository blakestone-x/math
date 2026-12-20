# One temperature neighborhood for every band count

## 1. Results

The [finite hierarchy](hierarchy.md) gives exact voltage optimizers for each fixed number of bands close enough to the [temperature threshold](../2026-12-20-optimal-bias/voltage.md). Here we use the explicit infinite supporting inequality of [the power frontier](uniform.md), Section 5, to prove a uniform result and then take the number of bands to infinity at fixed temperatures.

As before $W$ is the largest normalized voltage at global maximum power in the enlarged class of transmission measures, or the corresponding supremum over bounded spectra. Write $W_N$ for the same supremum with up to $N$ weighted lines or up to $N$ bounded disjoint full-transmission intervals. Let $Q$ be the exponential of minus the optimal array's first spacing in hot temperature units. Use the constants $R,\theta_*,\mathcal C,D_*,\Xi$ of the finite hierarchy.

**Theorem.** There exists $\epsilon_0>0$ such that at **every** fixed $r_c<r<r_c+\epsilon_0$ the following hold.

* For **all** $N\ge2$ the two finite suprema coincide, and the exact optimizer, symmetry and power ties are as in Section 1 of the finite hierarchy. We have $W_N<W_{N+1}<W$.
* There are positive functions $C(r)$ and $0<\rho(r)<1$, independent of $N$, with
$$
                  W-W_N\sim C(r)\rho(r)^{N-1}
                          \qquad(N\to\infty).                    \tag{1}
$$
  They are given below by convergent expressions in the primal and dual arrays.
* The same expressions satisfy
$$
 \begin{aligned}
   &\sup_{N\ge2}\left|
      \frac{W-W_N}{C(r)\rho(r)^{N-1}}-1\right|\to0,\\
   &\rho(r)\sim R Q^{1/r_c},\qquad
     C(r)\sim \frac{(1-\theta_*)D_*\Xi (1-d_c)B}{\mathcal C R}\,Q
                   \qquad(r\downarrow r_c).
 \end{aligned}\tag{2}
$$

In particular the number of full bands required to approach within $\epsilon$ of the unrestricted voltage supremum, at each such fixed ratio, is $\log(1/\epsilon)/\log(1/\rho(r))+O_r(1)$. For unbounded $N$ it matters that the exact $\rho(r)$ is used inside the power in (2), even near the threshold.

The constants in the proof are uniform in the integer $n=N-1\ge1$ unless dependence is indicated. Limits without further qualification are as $r\downarrow r_c$.

## 2. Uniform dual data

Use the line limit $p=0$ of the [power frontier](uniform.md) and the supporting functions of [the band construction](array.md), Sections 4–5. Let $X_i$ be the optimized line positions in selected positive peak coordinates, $q_i=e^{-(X_i-X_{i-1})}=Q u_i$, and $\alpha_i$ the masses scaled to $P_{\rm line}$. Write $K_0=1$ and
$$
              K_i=K_{i-1}\beta_{i-1}q_i^{1/r}\qquad(i\ge1).
$$
The positive weights of the two power tests at later sites are $K_i l_i^\pm$ with $l_i^\pm=\lambda_i^\pm/V_c$ in the notation of the band construction. Let $\gamma_i^\pm$ be their controls. The nonnegative supporting function is $M$ and its normalized translate about site $i$ is $N_i(z)=M(X_i+z)/K_i$. Recall its double zeros and strict signs elsewhere. In particular for each fixed $L>0$, for all sufficiently close ratios,
$$
       c_L z^2\le N_i(z)\le C_L z^2
                      \qquad(|z|\le L,\ i\ge0) .                  \tag{3}
$$
This follows from uniform $C^2$ convergence to the two reference profiles, both with a strict quadratic zero. The other uniform limits are
$$
 \begin{aligned}
  &\beta_0\to(1-d_c)B,\qquad
     \beta_i\to R,\qquad
     (l_i^+,l_i^-)\to\Xi(1-\theta_*,\theta_*) \quad(i\ge1),\\
  &\alpha_i\to1,\qquad u_i\to1,\qquad
        c_1 Q^{1/r}\le K_i/K_{i-1}\le C_1 Q^{1/r}.
 \end{aligned}                                                     \tag{4}
$$
Here and below $u_i$ and the ratios start at $i=1$. The controls at each site relative to its center converge uniformly to the corresponding isolated optima.

### Convergence of coefficients in the index

We will need exponential convergence to limiting values as $i\to\infty$ for the dual sequences $\beta_i,l_i^\pm,h_i$ on $i\ge1$, as already obtained for $u_i,\alpha_i$. This follows by using the weighted variation norm
$$
                       |a_1|+\sum_{i\ge1}2^{i-1}|a_{i+1}-a_i|
$$
in the dual equations too. The relative controls of each polarity have this regularity and depend analytically in the norm by the same shift estimate as the powers in Section 5 of the [line-array proof](chain.md). Indeed the uniformly invertible local gradient equations give changes in relative controls bounded by the same geometric sums of changes in the entries. The negative controls at site zero can be included as isolated local maxima without imposing a power tie.

For the dual equations, terms spanning $k$ sites in (7) of the band construction have bounds $C a^k$ on small complex neighborhoods with $a$ arbitrarily small by taking the independent parameters small. This uses precisely the removable products there. These estimates also hold with a slightly larger $a$ for derivatives in each input entry by the Cauchy bound, keeping the $\beta_i$ away from zero. Comparing successive sites thus gives a bound by $C a^k$ times the sum of consecutive input differences within distance $k+1$ of the site. The primary site has its own formula, and a term appearing or changing type at that boundary costs at most $C a^k$ directly. Summing in the weighted norm costs at most $C'(k+2)2^{k+2}a^k$ on a bounded neighborhood, summable for $a<1/2$. This works for the normalized functions of $z$ with two derivatives on compact sets, and hence for their value and derivative equations at zero. The remaining equations are pointwise analytic with at most a shift by one. Local boundedness and coordinate analyticity give analyticity in norm by the same Cauchy argument as for the primal equations. The repeated diagonal block of the derivative has a bounded inverse also in this norm. The implicit function theorem gives the same solution by uniqueness in supremum norm.

Use a subscript $\infty$ for limits in the site index. Define
$$
          \rho=\beta_\infty q_\infty^{1/r},\qquad
          D_\infty=-\log q_\infty,\qquad
          B_0^*=\prod_{i=1}^\infty
                \frac{\beta_{i-1}q_i^{1/r}}{\rho}.
$$
Then $\rho\sim R Q^{1/r_c}$. The product converges to a positive number and $K_n\sim B_0^*\rho^n$ as $n\to\infty$ at fixed $r$. Moreover
$$
     B_0^*\to(1-d_c)B/R,\qquad
     \sup_{n\ge1}|K_n/(B_0^*\rho^n)-1|\to0                      \tag{5}
$$
as $r\downarrow r_c$. Indeed all logarithmic factors past the first have total absolute sum tending to zero, by the small weighted variations of $u_i$ and $\beta_i$ for $i\ge1$.

### Exact loss decomposition

In the notation of the global certificate in the band construction let $B_w(x)$ denote the **primary** supporting density with voltage $V_w$ and coefficients $C,D$ kept fixed, and write $A_w=(V_w-C+rD)/V_w^2$. Then $\sum_{i\ge1} K_i(l_i^++l_i^-)=A_W$ by the zero-width endpoint identity of the power frontier. For a competing transmission measure $\nu$ with selected voltage $w\ge w_0$ and power $P_\nu$, oriented and translated as before, we have
$$
 \begin{aligned}
   \mathcal D_\nu(W-w)
    &=\int M\,d\nu+\sum_{i\ge1,\pm}K_i l_i^\pm
                           [P_\nu-P_\nu(\gamma_i^\pm)],\\
   \mathcal D_\nu
    &=\frac{A_W-A_w}{W-w}\,P_\nu+
                           \int\frac{B_W-B_w}{W-w}\,d\nu .
 \end{aligned}\tag{6}
$$
Here $P_\nu(\gamma)$ is power at the specified controls, and derivatives give the continuous values of divided differences. This follows by expansion using $\int B_w\,d\nu=-A_w P_\nu$. The right side of the first equation is a sum of nonnegative terms. When $\int g\,d\nu\to g(x_c)$, the coefficient $\mathcal D_\nu\to\mathcal C$ by the same concentration argument as in (3) of the finite hierarchy. Indeed the power term tends to $(1-r_c)g(x_c)$ since $C-rD\to V_c$. The integral term tends to $(1-r_c)g(x_c)(1-d_c b_c)$.

## 3. Finite candidates with uniform estimates

Use (4) of the finite hierarchy with first exponential gap denoted by $q$, starting with $q=Q$. Its implicit solution exists with common small parameter neighborhoods and uniform analytic bounds for all $n\ge1$. Indeed use the **unweighted** variation norms (initial modulus plus total variation) on masses, normalized gaps and the first $n+1$ equations, and the sum of absolute values on the $n-1$ difference rows. Extend the masses constantly and the gap variables by zero beyond the array. The weighted shift and reflection estimates of Section 5 of the line-array proof with weight one apply directly. The jump at each outer boundary contributes only a bounded amount. The last row of the power conditions uses the negative peak instead of the positive one, which changes the variation bound by at most a fixed multiple of the uniform bound on one power. The derivative inverse at the reference solution is uniformly bounded since the gap differences are inverted by successive summation, and the mass term of those rows costs at most a constant times the mass variation. Uniform analytic bounds on a common complex ball give uniform bounds on the second derivatives on a smaller ball by Cauchy estimates. Iteration using the inverse reference derivative therefore gives a common contraction neighborhood and a common uniqueness ball for these equations.

The equal-power interpretation on the physical curve holds uniformly because the arrays have bounded masses per unit interval and uniformly diverging gaps. Thus the same localization and strict concavity near isolated optima as in the infinite problem apply. The reflection symmetry argument of Section 5 of the finite hierarchy also holds uniformly by the common analytic bounds.

At $q=Q$ compare this finite candidate to the infinite array in the selected coordinates, writing its masses and positions as $a_i,Y_i$ and its exponential gaps as $p_i$. There is a constant $D_1$ independent of $n$ such that
$$
 |a_i-\alpha_i|+|Y_i-X_i|+|p_i/Q-u_i|
                       \le C(D_1 Q)^{n+1-i}\qquad(0\le i\le n),    \tag{7}
$$
omitting the gap at zero. The same estimate holds for the difference of corresponding absolute peak controls. Indeed the coefficient coincidences of (5) in the finite hierarchy hold for each degree before $n+1-i$, including for the relative controls, by their local analytic equations. Uniform Cauchy estimates on a common disk give the geometric bounds with a constant raised to the degree. Summing logarithmic gap changes to locate each site costs a geometric sum. This also proves $w\ge w_0$ for the candidate, since its primary voltage differs from $W$ by $O((D_1Q)^{n+1})=O(Q^2)$.

Now apply (6). At occupied sites the $M$ term and the power gaps for shared tied settings cost in total
$$
 C\sum_{i=0}^n K_i(D_1Q)^{2(n+1-i)}\le C' K_n Q^2.
$$
This uses (3), nondegeneracy and bounded second derivatives of powers, and the geometric ratio at most $(D_1 Q)^2/(c_1 Q^{1/r})$ upon summing backwards. Power gaps at all sites past the last cost $O(K_n Q^{1/r})$ by (4) and bounded local masses. At the last site the positive rival loses $D_*Q+o(Q)$ just as in Section 3 of the finite hierarchy. All earlier sites except its nearest neighbor contribute at most $O(Q^2)$ by a geometric sum, and the control error costs $O(Q^2)$. Hence this candidate has loss
$$
       W-w=(C_0+o(1))K_n Q,\qquad
              C_0=\frac{\Xi(1-\theta_*)D_*}{\mathcal C}.          \tag{8}
$$
This estimate is uniform in $n$. As in the finite hierarchy the candidate is approachable with $n+1$ full intervals.

## 4. Uniform localization of competitors

Consider any device made of at most $n+1$ lines or bounded full intervals with $W-w\le 2C_0 K_n Q$. This implies $w>w_0$ by (4) and the onset law for sufficiently close ratios. Translate, orient and scale so $\int g\,d\nu=g(x_c)$. Then $P_\nu\to P_c$. We make no assumption on its total mass. For $1\le i\le n$, both tests at $X_i$ have powers within $O(Q K_n/K_i)$ of $P_\nu$ by (4) and (6).

Each site $0\le i\le n$ must have a fixed positive minimum mass in a fixed bounded neighborhood. For $i=0$ use concentration. For $i\ge1$ use **both** rivals together. The sum of their power densities is strictly negative for $|x-X_i|$ above a fixed $L$. In the isolated limit the leading hot coefficient on both sides of the sum is $V_c(A-A^{-1})<0$, and the two relative controls approach the isolated ones uniformly. The cold exponent stays strictly larger than one. Thus a positive lower bound on the two powers forces a lower bound on the mass within $L$ since the densities are uniformly bounded. Increase $L$ if needed and fix it. We take ratios sufficiently close to threshold to have disjoint neighborhoods.

By (3) and (6),
$$
        \int_{|x-X_i|\le L}(x-X_i)^2\,d\nu
                     \le C Q\,K_n/K_i.                            \tag{9}
$$
For atoms this already forces at least one atom near each site. In the interval case the common normalized density on the occupied intervals is bounded below by a positive constant by the mass lower bound. Any interval meeting the central half of a neighborhood and extending outside the entire neighborhood would violate (9) by crossing an annulus of fixed size. A positive mass must lie in the central half by (9), so each site has at least one full component entirely within its neighborhood. Since there are at most $n+1$ components, each neighborhood has exactly one, and there are no others.

Denote the positions or centers by $Y_i$ and the normalized masses by $a_i$. Then $a_i$ are bounded below and
$$
      |Y_i-X_i|+\text{width}_i\le C\sqrt{Q K_n/K_i}                \tag{10}
$$
by the exact second moment of a centered interval, using zero width for an atom. The masses are bounded above too. Evaluate a positive test at each site, using the selected controls at zero. It earns $(P_c+o(1))a_i$ from its own component, and all other contributions together cost $O(Q)\max_j a_j$ by exponential separation and (10). Applying this at the largest mass first shows boundedness, then $a_i\to1$ uniformly since the powers tend to $P_c$. Finally the sum over $i$ of the bounds in (10) is $O(\sqrt Q)$ by (4). In particular the sequence of exponential gaps divided by $Q$ converges to one in the unweighted variation norm, by (5) of the semi-infinite proof and the summable errors in positions.

Reflecting the last positive test about $Y_n$ strictly improves its power by at least $(D_*+o(1))Q$ due to the penultimate component, with the last contribution unchanged and all earlier contributions improving. This is the same two-tail calculation as in Section 4 of the finite hierarchy, now uniform by (10). Keeping only this power gap in (6) gives the matching lower bound to (8). Thus in both classes
$$
                     W-W_N=(C_0+o(1))K_n Q                        \tag{11}
$$
uniformly. In particular $W_N<W_{N+1}<W$ simultaneously for all $N$ near threshold by (4).

## 5. Uniformity of the finite optimizer

At fixed such $r,n$, Section 4 gives compactness of near optimizers in the selected coordinates. Indeed all the positions and masses stay in bounded ranges, and a sequence of normalized full intervals has a subsequential limit with a common density or with all widths shrinking to atoms. Passing to the limit at each fixed control preserves the selected global maximum. The localization bounds hold also in this closure.

We give the details ensuring uniformity in applying Section 5 of the finite hierarchy. At any optimizer in this closure the local maxima are uniformly nondegenerate by the isolated-line limit and the geometric bounds on remote terms. The derivative comparison excluding positive widths applies with uniform constants. Indeed in the squared common width parameter, the remote terms and all required local control derivatives cost $O(Q)$ in sum by the exponential tail bounds at every site and (10). Primary mass derivatives at the remote sites vanish uniformly. The same perturbation therefore excludes finite widths. The primary mass addition followed by shrinking intervals proves the exact equality of the two suprema.

For the atomic optimizer take the new finite-dimensional multiplier from the finite hierarchy. It gives
$$
                      \widetilde M(Y_i)=\widetilde M'(Y_i)=0
                                \qquad(0\le i\le n).
$$
All rivals are in the isolated neighborhoods near the remote sites. The integrated stationary coefficients and the test at $Y_0$ have the same limits as for fixed $n$ since contributions from remote atoms are geometrically small there, so $\widetilde e,\|\widetilde\Lambda\|\to0$. We must check that the induction forcing the power ties has uniform constants.

Use the notation of the subsection on interior ties in Section 5 of the finite hierarchy. At step $j$ suppose the incoming expansion has remainder bounded with a derivative by $D_2 c e^{-2u}$ for $u$ above a fixed cutoff. The initial expansion has this bound with a fixed $D_2$ sufficiently large. Then at $Y_j$ the error is $O(D_2 Q^{2-1/r}K)=o(K)$. The sum of the absolute residuals at all later sites is $O(Q(|b|+K))$, by geometric separation. In the summed value equations each remaining rival contributes $P_c+o(1)$ at its own site, and the total contribution from its other remaining sites is $O(Q)$ per unit multiplier by the same geometric bound. Therefore $\sum_{i\ge j}\mu_i=O(|b|+K)$ with a uniform constant. The derivative equation and then the value equation at $Y_j$ give
$$
                 b/K=-1/r_c+o(1),\qquad
                 \mu_j/K=\Xi+o(1)
$$
uniformly at any such step. This uses the own-site derivative $o(1)$ at a rival approaching an isolated optimum.

The outgoing cold coefficient divided by $K$ is bounded below by half of $1-(B/A)/(r_c m)>0$ for sufficiently close ratios, independently of the split of these multipliers. The added right tail remainder has bound $C K e^{-2z}$ with one derivative in the new coordinate $z=x-Y_j$ for a fixed cutoff, since $\mu_j/K$ is bounded. The inherited bound costs $O(D_2 Q^{2-1/r} K)e^{-2z}$. Thus a single sufficiently large $D_2$ works at all steps by taking $r$ close enough after fixing it. At interior sites the next step then forces the negative multiplier fraction to be $\theta_*+o(1)$ uniformly, as in the finite hierarchy. This proves the required ties for every $n$.

To apply the common implicit uniqueness neighborhood we also need small mass variation, after scaling the common power to $P_{\rm line}$. The gap variables already converge to one in variation by (10). Subtract successive positive power equations through site $n-1$. After removal of the central mass times $P_{\rm line}$, the variation of the remaining terms costs at most
$$
              C Q\left(1+\operatorname{Var}(a)+
                              \operatorname{Var}(p_i/Q)\right).
$$
This follows from the same shift estimate used in Section 3 for powers after central subtraction and division by $Q$. It only requires that the pointwise inputs be close to one, with any actual variation appearing on the right. The terminal mass difference is $o(1)$ by Section 4. Absorbing the small term proves $\operatorname{Var}(a)=o(1)$. The first exponential gap is $Q(1+o(1))$, so normalization by it in place of $Q$ leaves the normalized gaps close to one in variation. The optimizer therefore lies on the finite analytic branch. The strict scalar concavity argument is uniform by the common analytic bounds. This gives the uniqueness and symmetry statements and excludes any interior peak with the same maximizing voltage by the localization in Section 4.

## 6. The geometric law at fixed temperature ratio

Fix $r$ in the resulting neighborhood. We first justify using the candidate at the infinite array's first gap $Q$ instead of the optimized finite first gap. Let $w_n(q)$ and $w_\infty(q)$ be the corresponding primary voltage functions on the analytic branches with physical $H=q^{1/r-1}$. By the same coefficient argument as (7), the voltage difference is $O((D_3 Q)^{n+1})$ on the complex disk $|q-Q|\le Q/2$ for a fixed $D_3$, choosing the positive real branch of the fractional power. The coefficient estimates apply with independent uniformly small $H$ throughout that disk. Thus
$$
 |w_n'(Q)|=|w_n'(Q)-w_\infty'(Q)|\le C (D_3 Q)^n
$$
by Cauchy's estimate. The finite optimum has first gap comparable to $Q$ by Section 4. For $t=1/r-1$, the second derivative of $w_n$ is at most $-c Q^{t-1}$ between the two gaps by the uniform expansion used for strict concavity. Hence
$$
       0\le W_N-w_n(Q)\le C Q^{1-t}(D_3 Q)^{2n}=o_r(K_n)
                            \qquad(n\to\infty).
$$
The last estimate uses (4) and $(D_3 Q)^2/(c_1 Q^{1/r})<1$ for sufficiently close $r$.

Return to the candidate of Section 3 with first gap $Q$. Its positions, gaps and masses are $Y_i,p_i,a_i$ as in (7). In coordinates centered on $X_n$, the terminal portion of this candidate has a simple limit. For every fixed integer $k\ge0$,
$$
 \begin{aligned}
    a_{n-k}&\to\alpha_k,\\
    Y_{n-k}-X_{n-k}&\to e_k:=
                     \sum_{l>k}\log(q_\infty/q_l),\\
    Y_{n-k}-X_n&\to e_k-kD_\infty
                         =e_0-(X_k-X_0).
 \end{aligned}                                                     \tag{12}
$$
For the first use reflection symmetry and (7) at fixed $k$. For the second, sum the changes $\log(q_i/p_i)$ from the left endpoint, whose own position error tends to zero. Write $i=n+1-l$. Then $p_i=p_l\to q_l$ by symmetry, while $q_i\to q_\infty$. The summands are bounded by $C(D_1 Q)^l$ by (7), sufficient for dominated convergence, and the sum ends at $i=n-k$. The third follows from convergence of the spacings.

Denote by $\bar\sigma$ the measure with masses $\alpha_k$ at $e_0-(X_k-X_0)$ for $k\ge0$, a translated reflection of the infinite optimizer. Let $\xi_\infty^\pm$ be the limiting rival controls relative to their own centers, with both entries representing potentials. Use $\mathbf1=(1,1)$ and $P_{\bar\sigma}(\gamma)$ for power on the reflected measure. Define
$$
 \begin{aligned}
  G(r)={}&\sum_{k\ge0} \rho^{-k}\alpha_k N_\infty(e_k)\\
      &+\sum_{j\in\mathbb Z,\pm}
            \rho^j l_\infty^\pm\,
        [P_{\rm line}-P_{\bar\sigma}(\xi_\infty^\pm+
                                               jD_\infty\mathbf1)] .
 \end{aligned}                                                     \tag{13}
$$
All terms are nonnegative. Here $N_\infty$ is the limiting normalized supporting density of Section 2 on a fixed small neighborhood of zero, containing all $e_k$ by (7) and (12).

For the candidate in (6), the right side there divided by $K_n$ converges to $G(r)$. For the first sum take $i=n-k$ and use (12), convergence of $N_i$ and $K_{n-k}/K_n\to\rho^{-k}$. For the second take $i=n+j$. The relative controls measured from $X_n$ converge to the displayed potentials, and powers converge to those on $\bar\sigma$ by (12), the bounded local masses and exponential tails. The geometric estimates in Section 3 justify passage through both sums. Specifically for $i=n-k$ the normalized $M$ terms and the tied-setting power gap terms are bounded by a constant times
$$
           Q^2\left(\frac{(D_1Q)^2}{c_1Q^{1/r}}\right)^k .
$$
The positive setting at $i=n$ is a single extra term, and for $i=n+j$, $j>0$, the bound is $C(C_1Q^{1/r})^j$. Thus (13) converges. In particular by the positive terminal gap and (4), $G(r)>0$ with
$$
               G(r)\sim \Xi(1-\theta_*)D_* Q\qquad(r\downarrow r_c).
$$

For the denominator of (6), the same candidate converges at its left end to the original optimizer $\sigma_*=\sum\alpha_i\delta_{X_i}$ by (7). Uniform local mass bounds and exponential tails give
$$
       \mathcal D_\nu\longrightarrow
       \mathcal D_*(r):= A'_W P_{\rm line}
             +\int\left.\partial_w B_w\right|_{w=W}d\sigma_*
                         \qquad(n\to\infty).
$$
This positive function tends to $\mathcal C$ at threshold. Combining (5), (6), (13) and the negligible change from optimizing the first gap proves (1) with
$$
                         C(r)=B_0^*G(r)/\mathcal D_*(r).
$$
Finally the stated limits and (11) prove (2), completing the proof.
