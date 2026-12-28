# Proving a peak increase under independently varying contact resistance

**27 December 2026 · Proposed continuum proof and integer certificates.** The previous [bond calculation](../README.md) left open whether the **maximum** rose at resistance caps where a surface square was known to get hotter. Here the answer is yes across that entire range. The method combines a local bound for unobserved points with estimates of averages under uncertain thermal contacts.

## 1. Result

Use the [32 by 16 bridge design](../../README.md) with unit generation, fixed bulk conductivities and insulated broad faces. In dimensionless coordinates the rectangle has $k=200$ in $x<3,y<14$ and in $x>4,y>1$. It has $k=6$ in $x>4,y<1$ and $k=1$ elsewhere. Change only $3<x<4,10<y<13$ to $k=200$. The bottom is either isothermal at zero or has exchange $h=10$ with a reservoir at zero. Insulate all other boundaries. The design, generation and contacts are independent of depth.

At every join between unlike materials in either specimen use the linear contact law of the [bond note](../README.md). Allow the dimensionless resistance to be anywhere from zero to a cap $R$, independently across the two samples, from join to join and along a join. In particular it may be constant on the pieces of any finite subdivision of the joins. There is no minimum segment length or small relative-error hypothesis. At zero impose continuity. Regions of the same material are perfectly bonded. Each new layout uses its own set of joins.

Denote the old and new maximum temperature rises by $M_0,M_1$. Denote the **modified** average on the square $[0,1/8]\times[16-1/8,16]$ by $T_1$. This is the same average on either broad face or in the extruded column. Each table entry is a strict lower bound. The gain column bounds both $100(T_1/M_0-1)$ and $100(M_1/M_0-1)$. Temperature differences are for the illustrative units of the main plate note with 5 K per temperature unit and a 125 micrometer square. The physical cap is $10^{-3}R$ m² K/W.

| $R$ | Fixed bottom gain | $T_1-M_0$ | Exchange 10 gain | $T_1-M_0$ |
|---:|---:|---:|---:|---:|
| 0.005 | 11.05% | 1.91 K | 8.22% | 2.25 K |
| 0.007 | 8.45% | 1.48 K | 6.66% | 1.84 K |
| 0.010 | 4.03% | 0.73 K | 4.38% | 1.22 K |
| 0.012 | 0.87% | 0.16 K | 2.89% | 0.82 K |
| 0.015 | — | — | 0.71% | 0.20 K |

The dash marks an unproved comparison. No optimal cap is claimed. The [earlier calculation](../README.md) also proves the mean falls throughout $0\le R\le0.007$ in this test. For larger caps the [all-resistance mean theorem](../optimized/extreme.md) is restricted to a common uniform resistance. The table does not combine independent contact errors with material variation, geometry errors or broad-face losses.

## 2. Controlling every possible hot spot

Partition the original plate into 64 columns and 32 rows of squares of side $1/2$. Every material change follows their edges. Let $L$ be the largest of the 2,048 average temperatures on their central squares of side $1/4$. The [central-square lemma](grid.md) gives

$$
 M_0\le L+0.384(1/2)^2=L+0.096.
$$

Finiteness of the essential supremum assumed in that lemma follows from the small-area iteration in [the piecewise proof](../peak.md), starting at any high level with area below $1/2$ by square integrability. For the modified sample use only $M_1\ge T_1$. These are estimates on areas of positive measure without any assertion that the exact maximum is located at a selected point.

## 3. Polarization with one-sided energy bounds

Let $K$ be the linear source-to-temperature operator for one actual contact profile. It is symmetric because its form is the bulk diffusion energy plus the contact jump energy and any bottom exchange energy. Set $f=1$ and take $g$ to be an indicator of a square divided by its area. For nonzero real $t$, put $w_\pm=f\pm t g$. The square reading is $T=\langle g,Kf\rangle$. Polarization gives

$$
 4tT=\langle w_+,Kw_+\rangle-\langle w_-,Kw_-\rangle .
$$

For **any** continuous trial $U$ satisfying the essential boundary condition and equilibrated flux $q$ of divergence $w_+$, the [variational estimates](../README.md) imply

$$
 4tT\le D_R(q)-P(U,w_-),
$$
$$
 D_R(q)=\int |q|^2/k+\frac1h\int_{\rm bottom}(q\cdot n)^2
      +R\sum_e\int_e(q\cdot n)^2,\qquad
 P(U,w)=2\int wU-\int k|\nabla U|^2-h\int_{\rm bottom}U^2 .
$$

Omit the two bottom terms for isothermal cooling and impose zero bottom trace on $U$. Sum each unlike-material edge once in $D_R$. The contact contribution to the trial temperature energy is zero by continuity, even for imperfect bonds. The flux cost uses the largest possible resistance on every segment. Thus the inequality holds simultaneously for all admissible profiles, including those with perfect segments. Both auxiliary right sides may change sign.

Use positive $t$ to bound each original square from above and negative $t$ to bound the single modified square from below. The sign flip in division is essential. Dividing an upper bound by a negative number gives a lower bound. The linear dependence of $D_R$ on $R$ allows one set of trials to cover all smaller caps. A high computed value at one cell of a conventional heat solver would supply neither the upper bound nor the whole-profile conclusion.

## 4. Integer verification

[generate.py](generate.py) proposes a temperature and stream function in continuous piecewise tensor Bernstein elements of degree one or two. Solves for $f$ and $g$ are combined with opposite signs in the primal and dual trials. Only the rounded fields enter [integrate.cpp](integrate.cpp). The choice of degree or $t$ can depend on a preceding computation because the final inequality is valid separately for every candidate.

On each cell let $v(x,y)=-\int_y^{16}w_+(x,s)\,ds$ and use $q=(W_y,v-W_x)$. The stream function $W$ vanishes on the left, right and top. The mesh includes the boundaries of the source square, all joins and the outer edges. Thus $v$ is affine in height on each cell with no normal jump. Its vertical jumps across changes of column are tangential to those cell boundaries. The flux is equilibrated exactly.

Coordinates are in eighths, and both fields have integer coefficients divided by $2^{19}$. The checker integrates the two gradient energies by the degree-one or degree-two Gram matrices for values and derivatives. For the cross term of $|q|^2$, the integrals of $B_i^p(z)$ and $zB_i^p(z)$ over $[0,1]$ are $1/(p+1)$ and $(i+1)/((p+1)(p+2))$. On a horizontal edge use $\int (v-W')^2=v^2 l-2v\Delta W+\int(W')^2$ for length $l$. Only the last term is needed on a vertical edge. Shared coefficients enforce continuity on all mesh cuts.

The implementation uses signed integer arithmetic with a common denominator $4096\cdot81\cdot125\cdot1000\cdot2^{38}$ and explicit exact division checks. The build enables overflow traps. Coefficient magnitude is checked before integration. The constant and slope of the cost difference are each rounded upward in steps of $10^{-6}$, including when the constant is negative. [runner.py](runner.py) uses rational numbers for all final comparisons. The displayed summaries are rounded after checking. The gain assertions use the underlying fractions.

### Reproduction and scope

From this directory run **python3 -B grid_check.py** and **python3 -B runner.py**. Use NumPy, SciPy and a C++17 compiler available as g++ with signed 128-bit arithmetic and overflow trapping. The runner compiles the checker in a temporary directory. Keep assertions enabled. [Recorded bounds](checks.txt).

These are computer-assisted proofs for the given continuum model. The variational step builds on classical complementary energy as described in the [main note](../../README.md). The [grid proof](grid.md) supplies the analytic passage from finitely many averages to the peak. Neither the solver nor this implementation is formally verified. An important open question is the smallest cap admitting a pair of spatially varying contact profiles that actually reverses the inequality. A [discrete search](../optimized/extreme.md) is evidence on that question only.

## 5. Where a universal guarantee must stop

Let $R_*$ be the supremum of caps for which the peak strictly increases for **every** admissible choice of contacts in both samples. We obtain

$$
 0.012\le R_*\le0.070\quad\text{(fixed)},\qquad
 0.015\le R_*\le0.090\quad\text{(exchange 10)}.
$$

The upper bounds use an allowed asymmetric case. Use the cap uniformly before the change and perfectly bonded joins after. With fixed cooling at cap 0.070 we get $M_0>3.956>M_1$. With exchange 10 at cap 0.090 we get $M_0>6.055>M_1$. Any larger cap permits the same counterexample. This is distinct from holding a common resistance on the two specimens.

Run **OPENBLAS_NUM_THREADS=1 python3 -B opposite.py** in the [optimized trial folder](../optimized/README.md). The [script](../optimized/opposite.py) applies that note's inequalities with five grading levels, bounds the error norm by 0.0016 before and 0.003 after, and searches for a subrectangle of area greater than $1/512$ with a sufficient trial minimum before modification. Each search step bisects Bernstein coefficients exactly by midpoint subdivision, transposing to split the longer axis. A passing subrectangle alone certifies the lower bound. [Recorded results](../optimized/opposite.txt).
