# Two comparisons and a sharp test for Lorentz geometry

**Research draft.** A second route to rigidity uses only the first two moments of the fraction of predecessors near the lower end of a random order. The first moment determines dimension. The second has a sharp upper bound attained precisely by Lorentz cones, and the deficit controls a distance to an ellipsoid. The test uses increasingly many points to find the right region of the order and to estimate the moments. Two comparisons specify the pattern counted within that region.

## 1. Statement in terms of the observed order

Let $K$ be any closed pointed convex cone with nonempty interior in a finite-dimensional real vector space of dimension $D\ge2$. Write $y\prec z$ if $z-y$ is interior to $K$. Choose $e$ interior to $K$. Draw $N$ independent uniform points in $W=(0,e)$ using affine volume, then discard the coordinates. No smoothness, group transitivity or metric is assumed. The cone order is an assumption.

Choose $m=m_N$ tending to infinity with $m/N\to0$. Retain the $m$ points having the most strict successors in the full order, breaking ties by any rule. For each retained point $i$ let $a_i$ count its strict predecessors **within the retained set**. Form
$$
p_N=\frac{\sum_i a_i}{m(m-1)}, \qquad
b_N=\frac{\sum_i a_i(a_i-1)}{m(m-1)(m-2)}.
$$
Equivalently $p_N$ estimates a specified orientation $Y\prec X$. The second counts $Y\prec X$ and $Z\prec X$ with no condition on the relation between $Y$ and $Z$. All ordered tuples use distinct indices.

**Theorem.** In probability,
$$
p_N\longrightarrow p_D=\binom{2D}{D}^{-1},
\qquad
b_N\longrightarrow b(K,e)\le b_D^*,
$$
where, with $d=D-1$,
$$
b_D^*=\frac{2^{-2d}}{3}\,
\frac{\Gamma(d/2+1)\Gamma(D+1)}{\Gamma(d/2+D+1)}. \tag{1}
$$
Equality holds for one window exactly when $K$ is linearly equivalent to the Lorentz cone $\{(t,z):t\ge\|z\|_2\}$. In that case every window attains equality. In fact for a specific bounded section $B$ of $K$ identified below,
$$
b_D^*-b(K,e)\ge c_D\left(\inf_{E}
\frac{|B\triangle E|}{|B|}\right)^2
$$
with $c_D>0$, where $E$ ranges over ellipsoids in the section of volume $|B|$. In dimension two the section is always an interval.

At $D=4$ the limiting one-comparison probability is $1/70$ for every cone. The two-comparison ceiling is $2/3465$ for a Lorentz cone. The orthant gives $8/17325$, exactly four fifths as much. These fractions apply only to the selected region. In a full four-dimensional flat Lorentz interval, the probability of a comparison in either orientation is $1/10$.

If $r=(m/N)^{1/D}$, the errors about the two limits are
$$
O_{\mathbb P,K,e}\left(r+m^{-1/2}+
                    \sqrt{\frac{\log N}{Nr}}\right). \tag{2}
$$
For example after fixing $D$, take $m$ of order $N^{2/(D+2)}$ for an $O_{\mathbb P,K,e}(N^{-1/(D+2)})$ rate. The constants are unspecified. There is no finite exact classification of arbitrarily close alternatives from this argument.

## 2. How the selection produces a planar cut

Write $V(x)=|(0,x)|$. A point $y\in W$ has population fraction of nonsuccessors
$$
q(y)=1-V(e-y)/V(e).
$$
We prove $q(y)=\ell(y)+O(\|y\|^2)$ at the origin for a linear functional strictly positive on $K\setminus\{0\}$. Any auxiliary Euclidean norm can be used in the proof.

Choose a linear functional in the dual interior taking value one at $e$. In the splitting into its kernel and the direction $e$, write vectors as $(u,s)$ with $e=(0,1)$. Then $K=\{(u,s):s\ge f(u)\}$ for a finite convex positively homogeneous Lipschitz function $f$. Indeed translates in the $e$ direction eventually enter the cone, and the chosen dual functional gives a positive lower bound $f(u)\ge c\|u\|$. Subadditivity and boundedness on the unit sphere follow from a ball inside the cone around $e$. Use coordinate Lebesgue measure, which does not affect ratios. For $y=(v,t)$, integration on vertical fibers gives
$$
V(e-y)=\int [1-t-f(u)-f(-u-v)]_+\,du .
$$
At zero the domain of positive integrand is $S=\{u:f(u)+f(-u)<1\}$, a bounded centrally symmetric convex body up to its boundary. Replacing the positive part by integration of the displayed affine-in-$t$ expression over $S$ costs $O(\|y\|^2)$ in the integral. The integrand changes by $O(\|y\|)$ and changes sign only in a homothetic shell of thickness $O(\|y\|)$ by homogeneity.

The remaining translation term satisfies
$$
\int_S\!\left(f(u-v)-f(u)\right)du
=-\int_S \nabla f(u)\cdot v\,du+O(\|v\|^2).
$$
Indeed integrate the directional derivative along each segment, then translate the integration domain by $-\theta v$ for $0\le\theta\le1$. Lipschitz continuity gives the line integral identity for almost every starting point by Fubini, and the gradients are essentially bounded. The symmetric difference of $S$ and its translate has volume $O(\|v\|)$ by slicing parallel to $v$ and using bounded projection area. Symmetry of $S$ now gives the claimed expansion, with
$$
\ell(v,t)=\left(|S|t-\int_S\nabla f(u)\cdot v\,du\right)/V(e).
$$

Strict positivity has a short geometric proof. For $y\in W$, $W\cap(W-y)=(0,e-y)$, so the total variation distance between the two uniform laws is $q(y)$. The means differ by $y$. Projecting onto its unit direction and using the range of that projection on the union gives
$$
q(y)\ge\|y\|/(\operatorname{diam}W+\|y\|).
$$
Scaling toward zero gives strict positivity of $\ell$ on the interior and then on all nonzero cone directions by continuity and the same lower bound.

Define $C=\{z\in K:\ell(z)\le1\}$ and $B=\{z\in K:\ell(z)=1\}$. The cap $C$ is compact. The sublevel set $q(y)\le u$ inside $W$, for small positive $u$, lies between the cones cut at heights $u\pm C_0u^2$ up to null boundaries. This follows from the lower bound, the expansion and the fact that all sufficiently small cone points are below $e$. In particular its probability is $|C|u^D/V(e)$ times $1+O(u)$.

## 3. Empirical ranks and dependence

Choose $s=(mV(e)/(N|C|))^{1/D}$ so that the expected count in $sC$ is exactly $m$. Its actual count differs by $O_{\mathbb P}(\sqrt m)$. The estimate $\hat q_i=1-\#\{j:i\prec j\}/(N-1)$ conditional on point $i$ is a binomial proportion with mean $q_i=q(y_i)$. Bernstein's inequality and a union bound give simultaneously with probability tending to one
$$
|\hat q_i-q_i|\le C_1\left(\sqrt{q_i\log N/N}+\log N/N\right).
$$
For $q_i\ge 2s$ this excludes $\hat q_i\le s$ for large $N$, since $Ns/\log N\to\infty$. For $q_i\le2s$ the additive error is $O(\sqrt{s\log N/N})$. By the preceding expansion the points with $\hat q_i\le s$ differ from those in $sC$ only in a deterministic shell $|\ell(y)-s|\le C_2(s^2+\sqrt{s\log N/N})$. Its expected count is $O(m(s+\sqrt{\log N/(Ns)}))$ by homogeneity. Markov's inequality gives the corresponding bound in probability.

The lowest $m$ empirical deficits and the empirical threshold set are nested, even with ties. Their size difference is bounded by the error just estimated plus the cap count fluctuation. Thus the top-$m$ selection and the actual cap sample differ by a fraction of order (2). Changing this fraction of a sample changes either bounded tuple average by at most a constant times the fraction, by counting tuples containing changed points. Conditional on its size, the cap sample is independent and uniform in $sC$, with arbitrary labels immaterial. The variance of each average is $O(1/m)$ on sizes between $m/2$ and $2m$ since disjoint tuples are independent and overlapping tuples have proportion $O(1/m)$. Scaling leaves the order unchanged. This proves (2) and reduces both limits to three independent observations uniform in $C$.

## 4. The moment inequality

Use coordinates $(h,hz)$ with $h=\ell(y)$, identifying $B$ affinely with a convex body in $\mathbb R^d$. A uniform point in $C$ has independent $h$ of density $D h^{D-1}$ on $[0,1]$ and $z$ uniform on $B$. Set
$$
G_B(z)=\int_0^1(\mathbf 1_{uB}*\mathbf 1_{(1-u)B})(z)\,du.
$$
The integrand is supported on $B$ by convexity. Integration over the heights of predecessors shows that the fraction below $(h,hz)$ is
$$
H(h,z)=D h^D G_B(z)/|B|.
$$
Consequently the two limits are $\mathbb E H$ and $\mathbb E H^2$. Since $\int G_B=|B|^2\int_0^1 u^d(1-u)^d du$ and $\mathbb E h^D=1/2$, the former equals $1/\binom{2D}{D}$. The latter is
$$
b(K,e)=\frac{D^2}{3|B|^3}\int G_B(z)^2\,dz. \tag{3}
$$

An affine change on the section leaves the statistic unchanged. Normalize $|B|=|B_0|$ where $B_0$ is the unit ball. Write $g$ for the centered radially decreasing rearrangement of $G_B$ and $f=G_{B_0}$. For any centered ball $A$,
$$
\int_A g=\sup_{|E|=|A|}\int_E G_B\le\int_A f. \tag{4}
$$
The equality follows by taking the largest values, splitting a level set if necessary. Apply the Riesz–Sobolev inequality [1] to $uB,(1-u)B,-E$ for each $u$ and integrate to get the bound. The function $f$ is radial decreasing. In fact for the Lorentz cone the interval volume below $(1,z)$ is that below $(1,0)$ times $(1-\|z\|^2)^{D/2}$ by a determinant-one boost and scaling. The latter volume is $2^{-d}$ times cap volume by slicing at half height. Thus
$$
f(z)=\frac{|B_0|}{D\,2^d}(1-\|z\|^2)_+^{D/2}.
$$

By integrating (4) over superlevel balls, $\int(f-g)g\ge0$ and $\int(f-g)f\ge0$. Their sum gives $\int g^2\le\int f^2$. The ball value in (3) follows by integrating the squared displayed profile over the radial density $d r^{d-1}$, giving (1).

For the sharp equality case we use the quantitative Riesz–Sobolev inequality [1, Theorem 6]. For radii of $A$ in $[2/5,3/5]$ and $u\in[9/20,11/20]$, the three rearranged radii are uniformly strictly admissible, since each is smaller than the sum of the other two by a fixed margin. Volumes are bounded above and away from zero in fixed dimension. Thus the deficit for each triple is bounded below by a positive dimensional constant times the square of the normalized section distance in the theorem. Indeed the first set alone, $uB$, must be within the orbit distance of a translated volume-matched ellipsoid, so the orbit distance is at least $u^d$ times the best absolute section error. This lower bound is uniform in $E$. Integrating over the specified $u$ range proves the strengthened (4) there. The layer integral against $f$ gives a positive factor since its radial profile is strictly decreasing on the specified range. Equation (3) proves stability. A zero distance forces an ellipsoid. To see this, a sequence of fixed-volume ellipsoids converging in measure to bounded $B$ must have bounded largest semiaxes, since otherwise their relative mass in a fixed ball tends to zero by projection onto the longest axis. Their centers are then bounded and their shortest semiaxes bounded away from zero. Take a convergent subsequence. Equality almost everywhere of full-dimensional closed convex bodies implies equality. Homogenizing the affine map from $B$ to a ball gives the Lorentz cone. Conversely all bounded transverse sections of a Lorentz cone are ellipsoids.

For an orthant use coordinates making $\ell$ the coordinate sum by diagonal rescaling. The cap is the standard simplex, and $H=D!\prod_i y_i$. Integrating its square gives $(D!)^3 2^D/(3D)!$, yielding the stated example.

## 5. Robustness to a nonuniform density

**Corollary.** All conclusions, including the rate, continue to hold for independent observations from any Lipschitz probability density bounded below by a positive constant on the closed window. The section selected in the proof can change. The extremal conclusion cannot. The linear functional now depends on the sampling law, and constants in (2) may depend on that law.

**Proof.** Write $\rho$ in the coordinates of Section 2, including the constant Jacobian. In every fiber $u\in S$, the portion removed when restricting to successors of $y=(v,t)$ starts at $f(u)$ and has thickness
$$
\min\{1-f(-u)-f(u),\ t+f(u-v)-f(u)\}.
$$
The second entry is nonnegative by subadditivity and $t\ge f(v)$. It is $O(\|y\|)$ uniformly. Replacing the density on that segment by $\rho(u,f(u))$ costs $O(\|y\|^2)$ in total. Dropping the minimum and using its second entry incurs the same order of error by the shell argument in Section 2. For the remaining translation integral set $w(u)=\rho(u,f(u))$ on $S$ and zero off $S$. Then $\int|w(u+v)-w(u)|du=O(\|v\|)$ by the Lipschitz bounds on the common domain and the translated boundary estimate. Integrating the derivative of $f$ along segments gives
$$
q(y)=\int_S \rho(u,f(u))\big(t-\nabla f(u)\cdot v\big)\,du+O(\|y\|^2).
$$
The positive lower density bound controls the weighted deficit below by a constant times the unweighted one, ensuring strict positivity of the linear term. At scale $s$ the mass of $sC$ is $\rho(0)|C|s^D(1+O(s))$. Use $s=\left(\frac{m}{N\rho(0)|C|}\right)^{1/D}$. The error in the expected count is $O(ms)$, and the conditional distribution in the cap after dilation differs from uniform by $O(s)$ in total variation. Both are absorbed by (2). The remaining proof is unchanged. $\square$

This conclusion concerns the shape of the local cone at the lower endpoint. It does not imply a constant density in the interior or a flat duration law. In particular, recovering a Lorentz cone by this test is compatible with the curved clock of curvature.md.

## 6. What this tests

A strict comparison can be read from a two-site restriction of the all-predecessor parity experiment at error below one half, by checking whether two calls in series are necessary and, if so, which input depends on the other output. Thus no metric is required to compute the statistics once oriented comparisons are accessible. Identifying which points to count uses the rest of the order. Two comparisons on a single triple cannot identify geometry. The result tests an extremum under the stated regularity and cone assumptions. No physical optimization principle follows from it.

[1] M. Christ, [A sharpened Riesz–Sobolev inequality](https://arxiv.org/pdf/1706.02007), especially equations (8)–(10) and Theorem 6. The rearrangement inequality and its quantitative form are established results. The proposed contribution here is the order-based selection and the use of a predecessor moment to recognize the cone. Priority and independent peer review remain open.
