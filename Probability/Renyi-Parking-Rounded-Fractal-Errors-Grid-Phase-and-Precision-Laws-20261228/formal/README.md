# Finite pixel laws, rational phases, cyclic mixing, Laguerre rows and list recovery

**28 December 2026.** Lean 4.19.0 with `Std`. All results are in namespace `Pixel`.

## Replay and scope

```sh
./check.sh > /tmp/pixel-axioms.txt
diff -u axioms.txt /tmp/pixel-axioms.txt
python3 -B sweep.py | diff -u sweep.txt -
```

The first command independently compiles 16 source modules in a fresh directory with warnings treated as errors and then checks `Check.lean`. The saved compiler version in `axioms.txt` is platform-specific. The audit covers all 140 public theorem declarations. Five have no axioms and the rest use only subsets of `propext`, `Quot.sound` and `Classical.choice`. There are no extra axioms, admitted results or native decision procedures.

The statements use integers with denominators cleared. The conversion to probabilities and continuous observation models, and the interpretation in terms of Laguerre integrals, use mathematics outside Lean. The parking approximation, asymptotic decision laws, heat kernel representation, completeness and Parseval identity are not formalized here.

## 1. A common origin and two consecutive readings

In [SharedPhase.lean](SharedPhase.lean) one pixel has positive integer width $D$. The signed distances $x,y$ are in the same integer units, including the fractional car-length offsets and any shifts from the errors. With a common phase $u=0,\ldots,D-1$ define

$$
 m=\left\lfloor\frac{u+x}{D}\right\rfloor,\qquad
 h=\left\lfloor\frac{u+x+y}{D}\right\rfloor-m .
$$

* `count_eq_mass` counts the phases producing a fixed $(m,h)$. For $a=x-mD$, $b=x+y-(m+h)D$ the count is exactly
  $$
  (D-\operatorname{diam}\{0,a,b\})_+.
  $$
  `count_list` identifies the recursive count with a filtered range. `positive_iff` gives the three strict hexagon inequalities. The translation, reflection and sign identities are exact.
* [Triangle.lean](Triangle.lean) defines $r=x\bmod D$, $s=(x+y)\bmod D$. The four possible upward roundings of the two cumulative readings, in order $00,10,01,11$, have counts $D-\max(r,s),(r-s)_+,(s-r)_+,\min(r,s)$. `corner_support` excludes other outputs. `three_atoms` proves at most three are positive. `partition` and `marginal_counts` verify the total and the marginal counts. `subdivision_read` shows that replacing $(D,x,y,u)$ by $(HD,Hx,Hy,Hu+t)$ for $0\le t<H$ leaves each reading unchanged.
* [PhaseSums.lean](PhaseSums.lean) proves cyclic shift invariance and that the two sums of reported gaps over all $D$ phases are exactly $x$ and $y$. This gives unbiasedness in physical units after multiplying by pixel width. `floor_motion` sums the absolute motion of a single floor under displacement $a$, giving $|a|$.

### A sharp total variation bound

For $K_D(x,y)$ the law of the pair, [Coupling.lean](Coupling.lean) verifies, after clearing $D$, the event bound

$$
 d_{\rm TV}(K_D(x,y),K_D(x+a,y+b))
 \le \min\left(1,\frac{\operatorname{diam}\{0,a,a+b\}}D\right).
$$

The theorem `sharp_bound` permits any Boolean test on the two outputs. Shift the common phase by minus the median of $0,a,a+b$, evaluating differences of floors periodically. The event indicator can change only when at least one of the three absolute readings changes. The sum of the three distances to the median is the diameter. `alignment_exact` gives equality for $x,y$ both multiples of $D$ with the singleton test for their exact output.

### Why averaging two phase coordinates gives independent uniform position errors

[Dither.lean](Dither.lean) verifies `independent_residues` for every integer-valued test on three residues. With $u,a,b$ independent uniform integers from zero through $D-1$, the triple

$$
 \left(u,\ (u+x+a)\bmod D,\ (u+x+a+y+b)\bmod D\right)
$$

has independent uniform coordinates. The proof shifts one inner sum at a time. Thus for an observation $(m,h)$ made from the displaced inputs $(x+a,y+b)$ the residuals $(x+a-Dm,y+b-Dh)$ have the same finite law as $(v-u,w-v)$ for three independent uniform residues. `dither_identity` treats arbitrary tests. `residual_mass` proves the exact count of $(i,j)$ among the $D^3$ inputs is $(D-\operatorname{diam}\{0,i,i+j\})_+$.

## 2. Arithmetic phases before and near resonance

[PhaseOrbit.lean](PhaseOrbit.lean) considers integer base $B$, numerator $A$ and positive denominator $D$. The coefficient of digit $j$ is $A B^j\bmod D$. By `orbit_period` the preperiod $m$ and some period $t>0$ satisfy $m+t\le D$. `finite_lock_test` decides whether any coefficient ever vanishes by testing the one at index $D$. The proof uses an explicit finite pigeonhole argument.

[DigitPhase.lean](DigitPhase.lean) takes columns of three bits and their two difference coordinates. List order is fine to coarse. Write $U(z)=\sum_{i<|z|} B^i f(z_i)$ for either coordinate. The phase numerator is $\phi(z)=A U(z)\bmod D$.

* `lock_iff` states that appending any suffix to a prefix $u$ leaves both phases unchanged exactly when $D$ divides $A B^{|u|}$. The necessity uses a legal single column with first difference one.
* `swap_blocks` permits exchanging two blocks past the preperiod whenever each returns the coefficient to the starting residue. The rest of the word can be arbitrary.
* `detuning_mod` gives a finite formula if the coefficient after $u$ vanishes. For $z=uv$ and ratio $A/D+c/(DH)$ the new numerator modulo $DH$ is
  $$
  H\phi(u)+cU(z)\pmod{DH}.
  $$
  This includes $H=B^n$.

## 3. Uniform mixing for arbitrary invertible steps

The following bound is independent of the order of the invertible steps. Assume $P,Q>0$ are integer masses, $M=P+Q$, $p=P/M$. Write $\varepsilon_i$ for independent Bernoulli variables of parameter $p$, and let $h_i$ be any integers invertible modulo $D$. The modular random sum has a finite test discrepancy estimate

$$
 d_{\rm TV}^2\left(\mathcal L\left(x+\sum_{i=1}^{l+n}h_i\varepsilon_i
        \bmod D\right),\operatorname{Unif}(\mathbb Z/D\mathbb Z)\right)
 \le \frac{D^2}{p(1-p)\,l}
         \left(1-\frac{p(1-p)}{D^2}\right)^n,\qquad l\ge1.
$$

This probability form is obtained by dividing `smoothed_event` by the corresponding powers of $M$ and $D$. The Lean statement accepts every periodic test $0\le f\le1$ with integer values. The recurrence `advance` sums the test over a bit with weights $Q,P$ and `walk` iterates it. `unit_coefficient` covers the digit coefficients when both the base and the numerator are units.

The estimate uses two different ingredients. The energy of each mean-zero periodic function contracts, and a separate smoothing estimate controls its value at a single starting residue. Taking $l=D^2$ gives a prefactor independent of $D$. The bound applies to an ordinary unconditioned independent bit stream. Conditioning on random walk survival or selecting digits according to their values can change the law.

1. [Cycle.lean](Cycle.lean) proves cyclic summation along a step with a Bézout inverse and integer Cauchy–Schwarz.
2. For a mean-zero periodic $f$, write $E(f)=\sum_{x=0}^{D-1} f(x)^2$ and $\Delta_h f(x)=f(x+h)-f(x)$. [Poincare.lean](Poincare.lean) telescopes along the cycle to get $f(x)^2\le D E(\Delta_h f)$ and $E(f)\le D^2 E(\Delta_h f)$.
3. [Mixing.lean](Mixing.lean) proves the exact dissipation formula
   $$
   E(T_h f)=M^2 E(f)-PQ E(\Delta_h f),\qquad T_h f(x)=Qf(x)+P f(x+h).
   $$
   It iterates the resulting mean-zero energy bound.
4. [Discrepancy.lean](Discrepancy.lean) handles centering and a first test estimate whose squared prefactor is $D$.
5. [Smoothing.lean](Smoothing.lean) strengthens this via the finite inequality, for $g=T_{h_1}\cdots T_{h_l} f$,
   $$
   PQ\,l\,g(x)^2+M^2D E(g)\le M^{2(l+1)}D E(f).
   $$
   At each step use the larger of the two previous squared values and charge that term against the dissipation using the pointwise Poincaré bound.
6. [UniformCycle.lean](UniformCycle.lean) combines smoothing on the first $l$ steps with contraction on the last $n$ to give `smoothed_event`. The exponent and the prefactor are bounds, with no claim of optimal constants.

## 4. Finite Laguerre recovery algebra

[Laguerre.lean](Laguerre.lean) uses the Pascal recurrence to implement

$$
 R_z(d)_k=\sum_{j=0}^k {k\choose j} z^j d_j .
$$

`row_formula` proves this matches the recursive row operator. `inverse_increment` proves $R_{-1}(R_{-2}(d))_k=2^k d_k$. The sharp noise amplification of the inner row is verified by `perturbation` and `alternating_extremum`. A perturbation bounded by $M$ through index $k$ changes that row by at most $3^k M$, attained by the alternating perturbation $(-1)^j M$.

[Gram.lean](Gram.lean) proves the exact integer identity `orthogonal_sum`

$$
 \sum_{i=0}^m\sum_{j=0}^n (-1)^{i+j}
 {m\choose i}{n\choose j}{i+j\choose i}=\mathbf1_{\{m=n\}}.
$$

This is the Laguerre orthogonality calculation after substituting the exponential moments $\int_0^\infty e^{-x}x^{i+j}\,dx=(i+j)!$. Its Lean proof uses the Pascal recursion to reduce both indices by one simultaneously. The integral evaluation and the extension to arbitrary real sequences are outside the formalization.

## 5. Independent thinning and list budgets

[Thinning.lean](Thinning.lean) treats the two finite calculations underlying the observed-offset comparison. For a list of nonnegative integer scores, `topK_attained` and `sublist_le_topK` identify $L_K$ with the maximum sum of a sublist of length at most $K$. Repeated scores, $K=0$ and lists shorter than the budget are allowed.

For each offer $i$ let $0\le x_i\le r_i$ and $r_i>0$ be integers. Independently retain the offer with probability $x_i/r_i$ and give retained offers score $r_i$. The recursion `thin` gives the two branches integer weights $x_i$ and $r_i-x_i$, respectively. Its total weight is the positive product of the caps. The theorem `thinning_topK` proves

$$
\Big(\prod_i r_i\Big)L_K(x)
\le \sum_{J\subseteq\{1,\ldots,n\}}
\Big(\prod_{i\in J}x_i\Big)
\Big(\prod_{i\notin J}(r_i-x_i)\Big)
L_K\big((r_i)_{i\in J}\big).
$$

The proof compares the two possible choices of the first original offer, including it or skipping it. In the inclusion case the budget freed by a deletion may be reused. `thinning_enlarge` permits inserting additional offers after any outcome. Common rescaling covers rational inputs. The Poisson thinning and superposition steps in the continuous experiment are outside Lean.

The separate theorem `schedule_comparison` gives a uniform bound using the first two moments. For a finite equally weighted sample with $\mathbb E X=D>0$, $\mathrm{Var}(X)\le D^2/K$ and $K>0$, suppose $Y$ lies between $A\min(1,X/D)$ and $A\max(1,X/D)$, with $A\ge0$. After clearing denominators the verified inequality gives

$$
|\mathbb E Y-A|\le \frac{A}{2\sqrt K}.
$$

Indeed $|2DY-A(X+D)|\le A|X-D|$. Sum, use the mean and apply Cauchy–Schwarz. This finite argument also gives the ordinary expectation proof for $X=T_K/K$ with $T_K$ the $K$th unit Poisson epoch, $D=1$, $Y=B(X/h)$ and $A=B(1/h)$. In particular $P_K(Kh)\ge B(1/h)/2$ uniformly for positive integer $K$. These distributional substitutions and the concavity bounds on $B$ are mathematical interpretations of the finite theorem.

## Independent finite sweep

[The script](sweep.py) uses Python integers and standard-library routines for 187,016 grid law pairs, 204 three-residue experiments, 252 weighted cyclic tests and 4,225 entries of the Gram matrix. It forms the complete cyclic histogram and maximizes directly over events by summing the positive part of the difference from uniform. The [saved output](sweep.txt) records the checks separately from the formal results.
