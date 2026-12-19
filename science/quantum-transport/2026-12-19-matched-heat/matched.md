# More thermoelectric power at the elastic engine's heat budget

**Constructive lower bounds with rational interval certificates.** A reciprocal four-terminal design delivers **more than 17.0142% additional power** than the maximum-power elastic engine at exactly the same heat input. A separate design retains **more than 12.0088%** at that heat input when two passbands lose up to 2% transmission pointwise and three passive heat leaks vary independently within stated limits. This second guarantee requires measuring the losses and retuning five transmissions.

All comparisons fix one external mode per lead. The new designs add two floating reservoirs with one mode each. They assume prescribed measurable scattering laws. No circuit, fabrication, stability under time evolution or hardware efficiency is established.

## Operating points

Set $h=k_B=1$, $(T_H,T_C)=(2,1)$, $(\mu_H,\mu_C)=(0,v)$. Each row uses its own bias. Dimensional power and heat currents are multiplied by $k_B^2T_C^2/h$. All table entries are rounded.

| Choice | Bias | Output $P$ | Hot heat $Q$ | Efficiency | Improvement relative to elastic maximum |
|---|---:|---:|---:|---:|---|
| Elastic maximum | 1.144554 | 0.316347 | 1.520925 | 20.800% | Reference |
| Equal heat | 1.51472 | 0.370171 | 1.520925 | 24.339% | 17.0143% more power |
| Equal output | 1.97088 | 0.316347 | 1.067690 | 29.629% | 29.7999% less heat |
| Equal fractional gains | 1.71468 | 0.354453 | 1.337718 | 26.497% | 12.0457% more power and less heat |
| Probe potentials inside lead range | 1.32632 | 0.341444 | 1.520925 | 22.450% | 7.9334% more power |
| Independent losses, worst case | 1.44756 | 0.354336 | 1.520925 | 23.297% | 12.0089% more power |

Blake Stone’s 17 December working draft *Thermoelectric power at matched heat input* used the same contact topology. Its three matched improvements were 12.1572%, 16.6349%, and 7.2654%. Moving the switch between the two pairings above the lead crossing, reoptimizing the probe states and choosing separate biases for the objectives improves all three. The equal-heat gain rises by 4.86 percentage points. The first three new probe designs and the loss-tolerant design allow probe potentials outside the external range. All probe temperatures lie strictly between 1 and 2.

## 1. Elastic reference

Write $x=E-2v$, $F(y)=1/(1+e^y)$ and $f_i=F(a_i+b_i x)$ with $(a_H,b_H)=(v,1/2)$ and $(a_C,b_C)=(v,1)$. For $v>0$ a two-terminal elastic device maximizes power by transmitting exactly $x>0$ since that is where $f_H-f_C>0$. Negative bias is equivalent by particle-hole reflection. Integration gives $P(v)=v\log(1+e^{-v})$. Its maximizer $v_*$ satisfies $(1+e^{v_*})\log(1+e^{-v_*})=v_*$. The left side decreases strictly by $\log(1+u)<u$ for $u>0$. Thus the maximum and its required heat input are unique up to null sets and the reflection,

$$
P_*=P(v_*),\qquad Q_*=2P_*-3\operatorname{Li}_2(-e^{-v_*}).
$$

The heat formula follows by integrating the exponentially convergent Fermi series on $x>0$. Consequently $P_*$ is the best elastic output under the heat budget $Q_*$, and an elastic engine attaining $P_*$ must use $Q_*$. For context see R. S. Whitney, [Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425), Eqs. 43–44. The comparator here fixes the two external modes. It does not equate total internal resources.

## 2. A reciprocal construction

The exact inputs are rational decimal numbers in [designs.json](designs.json). For the probes use the displayed pairs $(a_i,b_i)$, hence $T_i=1/b_i$ and $\mu_i=2v-a_i/b_i$. Write

$$
M_{ij}(L,R)=\int_L^R(1,x)^\top(f_i-f_j)\,dx.
$$

Each interval can be given a constant transmission $t$ by multiplying this vector by $t$. Use the symmetric unitary two-mode block with diagonal $\sqrt{1-t}$ and off-diagonal $i\sqrt t$. Reflect unused modes. Treat every band and sub-band as half-open, including its left endpoint only. All simultaneously active pairs are disjoint.

* On $[-32,z]$ route $HB$ and $AC$ with separate transmissions on either side of each pair's specified split. This provides four independent coefficients.
* In each of the first four designs, route $HC$ fully on $[z,d]$, where $d$ is the single HC endpoint. For BA endpoints $(l,r,s)$ route $BA$ fully on $[l,r]$ and with coefficient $\theta$ on $[r,s]$.
* In the final design, route $HC$ on $[z,d]$ and $BA$ on $[l,r]$, each with any measurable transmission between 0.98 and 1. Route $HC$ with constant coefficient $\theta$ on $[d,e]$, using the two HC endpoints $(d,e)$. All other bands remain as specified.

For example the equal-heat design uses $(a_A,b_A)=(1.19496,0.870918)$, $(a_B,b_B)=(1.65747,0.527884)$, $z=0.18051$, $(l,r,s)=(1.349,5.12,5.14)$ and $d=22.42$. The $HB$ and $AC$ split points are $-5$ and $-2.5$. Its $\theta$ is about 0.44835836. All four contact coefficients are between 0.99500 and 0.99502. The exact coefficients are given by the linear formulas below.

Allow passive thermal currents $K_{ij}(T_i-T_j)$ along each of $HB,BA,AC$. Only the last design uses these, with each $K_{ij}$ independently in $[0,0.05]$ in units of $k_B^2T_C/h$. Put $L_{ij}=K_{ij}(T_i-T_j)$. Denote the electronic $BA$ vector by $(m,n)$ and the $HC$ vector by $(h,j)$, already including all transmissions. Require electronic link vectors

$$
HB=(m,n+L_{BA}-L_{HB}),\qquad
AC=(m,n+L_{BA}-L_{AC}).
$$

Solve separately on each contact using the two interval vectors as columns. This makes the total particle and energy currents along $HB,BA,AC$ exactly equal, ensuring both balances at each floating reservoir. Converting the shifted energy moment back to $E$ gives

$$
P=v(m+h),\qquad Q=2P+n+j+L_{BA}.
$$

Write $P=p+\theta\,\Delta p$ and $Q=q+\theta\,\Delta q$ with positive increments. Set

$$
\theta=\frac{Q_*-q}{\Delta q},\qquad
\frac{P_*-p}{\Delta p},\qquad
\text{or}\quad\frac{2-p/P_*-q/Q_*}{\Delta p/P_*+\Delta q/Q_*}
$$

for equal heat, equal power, or equal fractional gains, respectively. The computations below enclose $\theta$ and all four contact weights strictly inside $(0,1)$. This proves feasibility of exact equalities without treating rounded numbers as equal.

## 3. Arbitrary in-band attenuation and independent heat leaks

In the final design $z>0$ and $r<d$. The $BA$ occupation difference is positive throughout its band since the $A$ argument exceeds the $B$ argument already at $l$ and grows faster. The $HC$ difference is also positive on its bands. Thus both electronic moments on each main band increase with transmission. The trimming coefficient for equal heat decreases with either main transmission and with $L_{BA}$.

For each anchor pair the column matrix has signs $(-,+)$ in its first column and $(+,-)$ in the second, with strictly negative determinant. Its inverse therefore has positive entries. Each coefficient increases with both $BA$ moments, increases with $L_{BA}$, and decreases with its local contact leak. Therefore constant extreme transmissions and leak endpoints suffice for all coefficient bounds.

For power at fixed heat, additional current on either main band at position $x$ has net coefficient

$$
v\left(1-(2v+x)\frac{\Delta p}{v\,\Delta q}\right)\ge0
$$

after retuning, because the mean energy of the trimming band is at least $2v+d$. Power decreases with $L_{BA}$. These signs establish the extrema for arbitrary measurable deviations in the box. All 32 corner cases are checked. In particular the loss-tolerant design always has

$$
0.3543363<P<0.3620770,\qquad 0.2329742<P/Q_*<0.2380636.
$$

All five retuned controls remain strictly between 0.05 and 0.95. To retune at the specified states one needs the two electronic $BA$ moments, the main $HC$ energy current and the three thermal currents. These are integrated quantities. A separate $HC$ particle-current measurement tests the predicted power. The guarantee assumes accurate retuning and covers neither transmission outside the specified windows nor errors in the five retuned settings.

## 4. Local uniqueness at fixed controls

Use natural probe coordinates $y_i=(-a_i-b_i z,-b_i)$ and $u=(1,x-z)^\top$. Then $f_i=(1+\exp[-y_i\cdot u])^{-1}$. At each probe define $H_i$ on its external contact and $R_i$ on its internal link to the other probe by the matrix formula

$$
\int t_{ij}(x)f_i(1-f_i)uu^\top\,dx+
\operatorname{diag}(0,K_{ij}T_i^2).
$$

These are positive definite because both links contain intervals with positive transmission. The heat term uses $\partial T_i/\partial y_{i,2}=T_i^2$. At fixed transmissions a null perturbation $(w_A,w_B)$ of the two balance equations must satisfy $H_Aw_A=-H_Bw_B=w$ and

$$
(I_2+R_AH_A^{-1}+R_BH_B^{-1})w=0 .
$$

The reduced determinant is strictly positive in every row, exceeding 0.53 even throughout the final uncertainty box. The implicit function theorem gives local uniqueness at the designated states. This does not give global uniqueness or a relaxation time.

To certify this, evaluate the matrix integrals for constant transmissions by integrating $f_i(1-f_i)=-f_i'/b_i$ by parts. In the last row the anchor controls lie in $(0.74,0.95)$ and the internal transmission in $[0.98,1]$. Use these endpoint values and the extreme thermal additions to bound both Gram matrices in positive-semidefinite order, hence to bound $\det H_i$. The off-diagonal of the electronic anchor matrix is negative because $x<z$, while the internal off-diagonal is positive. Bounding their absolute values by integrating the same positive weights shows that $R_i$ and $\operatorname{adj} H_i$ are entrywise nonnegative with entrywise bounds from the same endpoints. This encloses each $R_iH_i^{-1}$ and then the reduced determinant.

## 5. Reproduction and test boundary

Run both checks under Python 3.11 or later, standard library only.

~~~sh
python3 verify_heat.py
python3 probe_jacobian.py
~~~

[heat_intervals.py](heat_intervals.py) uses exact rationals and directed fixed-point bounds. For $y\ge0$ put $q=F(y)\le1/2$. The positive series $\sum q^k/k$ and $\sum q^k/k^2$ give $L=\log(1+e^{-y})$ and $\operatorname{Li}_2(q)$, respectively. Their tails after 140 terms are at most $2^{-140}$. The identity $-\operatorname{Li}_2(-e^{-y})=\operatorname{Li}_2(q)+L^2/2$ follows by differentiation. Antiderivatives of $F(y)$ and $yF(y)$ are $A(y)=-L$ and $B(y)=-yL+\operatorname{Li}_2(-e^{-y})$. Extend by $A(-y)=A(y)-y$ and $B(-y)=y^2/2-\pi^2/6-B(y)$. For each affine argument this gives both moments by substitution. The code bounds $e^{y/64}$ by degree 39 Taylor with remainder at most $2/40!$ for $0\le y\le64$ and squares six times with directed rounding at scale $10^{42}$. Machin's alternating formula encloses $\pi$.

[search_heat.py](search_heat.py) records the optional floating-point search using SciPy SLSQP and NumPy. It optimizes separate biases, affine probe arguments and band edges. The rational designs round the resulting states and place the extra trimming interval around the numerical cutoff. The checkers evaluate the specified designs independently. No claim of global optimality follows.

A useful first falsification test is to measure the four-port electronic spectra, compute the three electronic integrals in Section 3 and independently measure the three thermal currents. A required transmission outside $[0,1]$, an unresolved parasitic route or residual probe imbalance would block the claim for that hardware. Demonstrating heat conversion would additionally require independent hot calorimetry, electrical power measurements and control-energy accounting at the same external mode count.
