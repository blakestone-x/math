# Independent review of the bounded fluctuation window, 26 December 2026

I audited the 458-line [fluctuations-sharp.tex](fluctuations-sharp.tex) draft, including the rescaling and exclusion of an orbit defined for all past times. The earlier inputs I used were the escape and small-moment estimates of [randomdef.tex](randomdef.tex), the mean comparison and pre-escape extinction result of [fluctuations.tex](fluctuations.tex), and the one-positive-input identity from the recursion. I found no substantive gap. The exponential upgrade described below follows from the source estimate in the draft. This review is internal.

## Uniform truncated bound, lines 23–69

For $0\le s\le l_i$ integer, $\mathbb E X_{i+s}\le 1/(m-1)+1$ and $m^s\mathbb E(X_i-s)_+\le\mathbb E X_{i+s}$. Taking $s=\lfloor x\rfloor-1$ when $x\ge1$ proves the stated tail bound. In particular the argument makes no assertion about an untruncated tilt at any positive generation above criticality.

For the cutoff at $2c_0l_i$, let $M$ be the first tilted moment after replacement by zero. The tilt excess after thinning with probability $2/(A M)$ is at most
$$
 \frac{2}{A}\left(\frac{m^R}{M}+\frac1R\right).
$$
Choosing $R$ large, then $M$ large, gives the smallness required by the escape test with defect $1/2$. Monotonicity and $C_{1/2}\lceil 2c_0l_i\rceil<l_i$ contradict the upper bound $m^{i-K}\le m^{-l_i}$ on the free energy at that generation. Bounded $l_i$ are harmless. On bounded spatial intervals the positive tilted mass tends to zero for $d_i\to\infty$ by $q_i\to0$. Beyond $R$ through the cutoff this mass is at most $C/R$, proving uniform smallness. The escape comparison without thinning at the smaller cutoff $c_\epsilon l_i$ then bounds its first tilted moment by $(1+\epsilon)/A$. There is no assertion that one fixed cutoff fraction works simultaneously for all $\epsilon$.

## Rescaling and the limiting equation, lines 71–137

1. The record choice and uniform bound on positive tilted mass up to $2c_0l_i$ imply $d_i\to\infty$, $N\to\infty$ and $N/d_i\to0$. On any compact time interval around the record $d_j/d_i\to1$ uniformly. The discrepancy in tilted mass between the two cutoffs is at most $2C/(c_0l_j)$ since both are at least $c_0l_j/2$. This is $o(1/N)$. Hence $h_j^*\le(1+o(1))/N$, with exact equality to $1/N$ at the record.
2. For a positive output $x\le R_{j+1}$ each child is at most $x+1\le R_j$. The coefficient of the $a$-fold positive tilted convolution is $\phi^{(a)}(1-q_j)/(m a!)$. It is bounded by $C B^a$ uniformly, its linear value is $1+O(q_j)$ and at most one, and its quadratic value tends to $A/2$. The linear term loses at least the unit-cell mass in the upper bound $h_j^*-f_j((0,1])$. The nonlinear terms together cost $O((h_j^*)^2)$. The marginal tail beyond $R_j$ gives $q_j=O(1/N)$. These estimates are uniform also on any fixed enlargement of the given compact time interval.
3. Summing the loss inequality on the enlarged interval gives $\sum f_j((0,1])=O(1/N)$. The single-positive-input product for at most $N$ generations is bounded below by a positive constant, since each loss of a factor from one is at most $C/N$. This gives
$$
 f_j((k,k+1])\le C f_{j+k}((0,1])
$$
for integer $0\le k\le N$ in the original block. The half-open endpoint convention works for all real inputs, including atoms at integers. For the summed ordinary probabilities, sum the displayed bound first over $j$ and then against $m^{-k}$, adding $O(N m^{-\lfloor N\rfloor})$ from the marginal tail. For the small spatial interval, sum without geometric weights over at most $\gamma N+1$ cells. This proves both estimates used in the passage to the limit.
4. On compactly supported Lipschitz tests away from zero the translated linear term has one-step change $O(1/N)$ in the scaled integral. The quadratic and higher terms are also $O(1/N)$ per step by the positive mass bound. A countable dense test family and a diagonal subsequence therefore give local uniform vague convergence in time, for instance by linear interpolation followed by removal of the interpolation. The mass is uniformly bounded and the first scaled moment equals $A\int_{(0,R_j]}x f_j(dx)\le C$.
5. Iterating the recursion over a fixed scaled time interval loses no retained outputs through the artificial upper boundary. A test value at the end after all prescribed translations involves only positions below the corresponding earlier cutoffs. On bounded scaled supports these cutoffs tend uniformly to infinity. The summed $q_j$ estimate makes every linear product tend uniformly to one. Degrees at least three cost $O(N\cdot N\cdot N^{-3})=O(1/N)$ in total. The coefficient of the quadratic term after scaling by $A N$ is $(1+o(1))/(2N)$. For one input below $\gamma$ in scaled units the integrated error is bounded by a constant times $\sum_j f_j((0,\gamma N])$, which tends to zero as $\gamma\downarrow0$ after passing to the limit. Away from zero the translated compact tests of the two inputs converge by uniform vague convergence and uniform mass bounds. Translations can be taken after extending the original test continuously by zero on the negative half-line. These checks justify the mild equation on the open positive half-line even with moving atoms.
6. The limiting mass is at most $A$. On any fixed scaled spatial interval the cutoff $c_\epsilon l_j$ eventually contains that interval in original units. Exhaustion gives $M(t)\le1+\epsilon$ for every $\epsilon>0$. Thus $M(t)\le1$ even if some discrete first moment escaped to infinity. To check nontriviality, the upper increment bound gives $N h_j^*\ge1/2$ for the last $\delta N$ indices through the record, with a fixed small $\delta>0$. The preceding time-integrated lower-boundary estimate controls the loss at zero, while the first moment controls the upper tail by $C/R$ on $x/N>R$. This gives a strictly positive integral of limiting mass over the interval. No pointwise convergence of the untruncated masses at the record itself is needed.

## Excluding the limiting orbit, lines 139–199

The total mass function $H$ is measurable by exhaustion with continuous compact tests. It need not be continuous because atoms can leave the open half-line. The mild equation gives $H(t)\le H(u)+\frac12\int_u^t H(v)^2\,dv$. The integral Gronwall inequality with coefficient $H/2$ yields $H(t)\le H(u)P(u,t)^{1/2}$. After translating to a point with $H(0)>0$, this forces a positive lower bound on each compact part of the past. A bounded $P(u,0)$ over the entire past would give a uniform positive lower bound there, contradicting the definition of $P$.

For the tests $x$ and $e^{-sx}-1+sx$, both Lipschitz and zero at zero, the transport identity for $f((x-h)_+)$ in the manuscript gives exact integral evolution by Fubini. It applies to atoms and does not differentiate their total mass. In particular $M'=H(M-1)$. Writing $J=D-sM=\int(e^{-sx}-1)\,d\mu_t$, the derivative of $D$ is
$$
 D_t=sJ+H D+\tfrac12 J^2
    =H D+\tfrac12(D+s(1-M))^2-\tfrac12s^2.
$$
The transport term is $sJ$, with the negative sign already contained in $J$. Thus $\Delta(t)=\Delta(0)/P(t,0)$ for $t\le0$ and $0\le D(t,s)\le s$.

Approximate minima of $H$ suffice, so the absence of pointwise continuity causes no difficulty. If the infimum over the past is zero these times escape every compact interval. If it is positive the uniform mass upper bound gives $H(v)\ge c H(u)$ for all $u\le v\le0$. Along the chosen times both cases yield
$$
 \int_v^0 P(v,w)^{-1}\,dw\le \frac1{cH(u)},\qquad
 H(u)|u|\le c^{-1}\log P(u,0).
$$
Integration backwards, dropping the nonnegative square from the forward equation, proves the stated bound on $D(v,s)/s$ at $s=\alpha H(u)$ and $s/2$. After division by the squared frequencies, subtraction cancels the constant term. The remaining squares are bounded by $C(\alpha^2+P(v,0)^{-2})$. In the second contribution use $P(u,v)^{-1}P(v,0)^{-2}\le P(u,0)^{-1}$. This leaves the upper bound $C\alpha^2$ in the limit for each fixed $\alpha$.

The lower bound uses only $M(u)\to1$, since the moment below $1/(4H(u))$ is at most $1/4$. On the remaining mass $sx\ge\alpha/4$. The exact difference of normalized tests is $s^{-1}\int x(2w(sx/2)-w(sx))\,d\mu_u$, and the concavity estimate of the orbit proof gives at least $c\alpha$ after multiplication by $H(u)$. The constants are independent of sufficiently small fixed $\alpha$, giving the contradiction in the stated order of limits.

## Summation and shift estimates, lines 201–234

On the block starting at $i$ the distances $d_j$ are at least $d_i-h$, and $R_j\le c_0l_j$ with $R_j\ge 2h$. This gives both $h_j^*\le C/d_i$ and $q_j\le C/d_i$. Summation of the loss bound, followed by at most $\lfloor h/2\rfloor$ single-positive shifts on the first half, costs $O(1/d_i)$ after geometric weighting. The ordinary tail beyond these shifts contributes $O(h m^{-\lfloor h/2\rfloor})$. Every dyadic range of $d_j$ is covered by a constant number of such half-blocks, since its total length is $O(D)$ and each chosen half-block has length bounded below by a fixed multiple of $D$. The smallest distance in the requested summation range is at least $\min(a+1,v)$. The dyadic series gives precisely the bound in the draft. For the subsequent uniform lower bound on the linear product the early finite set has positive factors by $p_c<1$, and on the rest $1-\phi'(1-q_j)/m\le C q_j$ is small termwise and summable uniformly. This verifies the unit-cell shift for all allowed $j,k$.

## Source estimate including finite-radius contacts, lines 236–399

The decomposition is exact. Whenever any child has positive excess the capped sum is at least the cutoff. Otherwise the entire new excess is the overshoot. The added cap mass $m^{R_j}\mathbb P(X_j>R_j)$ is $O(1/M)$ by geometric weighting through $\lfloor M/2\rfloor$ subsequent cells and the marginal bound beyond them. This uses $b$ large after $M$ is fixed. For fixed $k$ the extra atom in $t_j(k)$ occurs at only one $j$, and summing the ordinary $q_{j+k}$ gives a uniform bound. This also controls the sum of capped exponential excesses for any sufficiently small fixed exponent.

For the late shell estimate, after fixing the other labels the largest label has an admissible interval of length at most one, meeting at most two unit cells with relevant mass. If the second label lies in $(k,k+1]$ with $k>2u+3$, the restrictions on the largest force both distances of its shifted cell index from the two ends to be at least $k/2$. The extra cap cannot occur. The same cutoff restriction excludes the cap in the second label and forces $j+k\le b-k/2$. Each of the two estimates thus costs $O(1/(k+1))$, the second after summation over $j$. The total over $k>2u+3$ is finite. The small $k$ range costs $O(1+u)$. The factor $d^2$ for choices of two positions is harmless against $\eta^{d-2}$ times the exponential coefficient bound. This yields the displayed shell estimate without an arithmetic assumption.

For the finite early segment the truncated mass above $B$ is $O(1/B+1/M)$ by the shifted ordinary bound. At a continuity cutoff fixed-depth convergence therefore gives $g_j^*\le\rho+\xi$ after choosing $M$ large, with no evaluation of $\phi$ beyond its radius. Positivity of both the zero atom and the selected interval follows from the finite mixture and equivalence at all interior parameters. The conditional tilted odds on the selected interval increase by a factor at least $m^{\inf I}>1$. Eligibility under the tilt has a uniform positive lower bound by $g_j^*\le\rho+1$. Consequently the exponential binomial deviation constant can be fixed before the final choice of $\xi$. The atypical contribution sums over the arity by choosing $z<\rho$ as in the draft, and for $d\le u$ the geometric comparison uses $(\rho+\xi)/z<m$.

On the remaining event the ordinary active count is binomial conditionally on the eligible positions and the ineligible values. Since $s\ge\epsilon d>\epsilon u$, deletion of $t=\lfloor\alpha u\rfloor$ preserves $k-t\ge(r_0+\epsilon/2)s$. Each successive mass ratio is at most
$$
 \frac{1-r_0-\epsilon/2}{r_0+\epsilon/2}\frac{r_0}{1-r_0}<1
$$
uniformly on the relevant range. Removing a uniformly chosen subset of the active positions produces exactly the conditional law at count $k-t$. The map $k\mapsto k-t$ is injective, so summation does not overcount. At most $u$ total mass is removed. The bound at cutoff $R_j$ follows by comparing with the original output at generation $j+1$. Together these estimates justify the summed exponential overshoot tail, even when contacts occur and the full supercritical tilt is infinite.

## Propagation and limits, lines 401–458

In the polynomial proof every mixed term with two distinct positive excess powers uses only lower powers on those two coordinates. The bound by $D R_j$ for the overshoot leaves a summable $R_j^a m^{-R_j}$ after normalization. With just one excess coordinate present, the overshoot is exactly the sum of the other capped inputs on the supporting event. Independence gives the required lower-order moment times a summable capped moment. The fixed terminal number of generations preserves the bounds. The variance lower bound can also use $q_{b-M'}\le C/M'$ directly. The power in the last fourth-moment ratio is $3(l-b)-(n-b)$, which tends to negative infinity for the chosen block size. The normalized block approximation and the two pre-existing limiting arguments apply as stated.

## Independent exponential propagation check

Write $\beta=\log m$ and abbreviate $U_j=U_j^*$, $C_j=C_j^*$ in this paragraph. For $0<a\le\min(\beta,c_1)/2$ set
$$
 B_j=m^{R_j}\mathbb E(e^{aU_j}-1),\qquad
 S_j=m^{R_j-1}\mathbb E(e^{aO_j}-1),\qquad
 \delta_j=\mathbb E(e^{aC_j}-1).
$$
Then $B_0+\sum_{j<b-M}(S_j+\delta_j)\le C a$. The initial bound follows from $e^{ax}-1\le C a\,m^x$ and the initial tilt. Integrating the summed overshoot tail gives the $S_j$ estimate. For the $\delta_j$ estimate sum the cell bounds first over $j$, then against $C a(k+1)m^{-k/2}$.

On the event $U_{j,i}>0$ one has $O_j=\sum_{v\ne i}C_{j,v}$. Use the product inequality $\prod z_i-1\le\sum_i(z_i-1)\prod_{v\ne i}z_v$ for $z_i\ge1$ in the excess identity. It gives
$$
 B_{j+1}\le S_j+B_j\phi'\!\left(1+\delta_j+e^{-(\beta-a)R_j}B_j\right)/m .
$$
The argument of $\phi'$ is exactly $\mathbb E e^{a X_j}$. Stop while $B_j\le\xi$ for a sufficiently small fixed $\xi>0$ and choose $a$ small. On these steps the derivative ratio is bounded by $1+C(\delta_j+\xi e^{-\beta R_j/2})$, using analyticity only near one. The product is bounded uniformly through the stopped interval, so all $B_j$ up to and including the possible first crossing are at most $C' a$. Choosing $a$ smaller excludes that crossing. At $b-M$ the cutoff is zero. For the last fixed $M$ generations one may decrease the exponent again, since the moment generating function of $Z_M$ is finite near zero and the block moment tends uniformly to one as its exponent decreases. This gives a fixed positive exponential moment at $b$.
