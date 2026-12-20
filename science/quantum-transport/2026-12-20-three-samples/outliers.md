# Arbitrary bad readings, erasures and polynomial drift

Use the [drift measurement model](drift.md) with degree $d\ge0$, $m=d+1$ and arbitrary nonzero real gain. Permit up to $s$ adversarially replaced readings at **unknown** indices and up to $e$ erasures at known indices. No magnitude bound on the replaced readings is needed. Require determination of the entire state in the absence of small errors on the other readings.

**Proposed sharp count.** There is a design with equally spaced readings for which the minimum number scheduled is
$$
                       n=d+5+2s+e .                              \tag{1}
$$
Every choice of the exceptional indices works for the same device. One extra sample covers each erasure, two cover each arbitrary replacement. Away from zero gain there is a deterministic bound with additional absolute error in all honest readings. The device and its constants may depend on $d,s,e$.

### Necessity

Suppose there are fewer than (1). Erase $e$ entries, or all if fewer remain. Remove up to $2s$ further indices. On the rest, any continuous observations with the given nuisance parameters admit an ambiguous pair by Section 2 of the drift theorem. The polynomial dimension there remains $\min(m,\text{number of remaining indices})$ since the surviving indices are distinct. Pick the two states and nuisance choices giving those coincident values. Split the $2s$ or fewer removed indices into two groups of size at most $s$. On one group use the first state's honest readings and on the other the second state's. The resulting record is admissible for either state.

### One spacing for every subset

Use the scalar $R_1$ of Section 3 of the drift theorem. Replace $2\pi/5$ by a phase step $\beta\in(0,2\pi)$ throughout the frozen signal, so $h=\beta/K$. We require that on **every** subset $S$ of $m+4$ indices, the following real matrix with those row indices $j$ be invertible,
$$
     \big(1,j,\ldots,j^{m-1},\cos(j\beta),-\sin(j\beta),
                        \cos(2j\beta),-\sin(2j\beta)\big).          \tag{2}
$$
For $m=1$ the polynomial part consists only of one constant column.

For an explicit choice use $\beta=2\pi/p_0$ with any prime $p_0>6(n-1)+1$. Indeed the last four columns can be replaced by $z^{rj}$ with $r=1,-1,2,-2$, where $z=e^{i\beta}$. This is an invertible complex change of basis. The determinant as a Laurent polynomial in $z$ has integer coefficients and exponents of magnitude at most $3(n-1)$. It is not identically zero. To see this, sort the rows in increasing order. The maximum exponent occurs by assigning $r=2$ to the largest $j$, $1$ to the next largest, $-2$ to the smallest and $-1$ to the next smallest. The remaining coefficient up to sign is the Vandermonde determinant of the polynomial columns on the remaining $m$ rows, which is nonzero. After clearing negative powers the degree is at most $6(n-1)$. A primitive $p_0$th root of unity has degree $p_0-1$ by the prime cyclotomic polynomial, proving the requirement. This spacing is a sufficiency choice. One can optimize the conditioning by making another choice avoiding the finite set of bad phases.

For each $S$, invert (2), discard the polynomial coefficients, and form two complex values from the final four real entries in order. Call this real-linear operation $L_S$. It annihilates all allowed drift and recovers $(u,(2+p)u^2)$ for the frozen samples in the notation of the drift theorem. Use $M$ equal to the maximum of the finitely many operator norms from the real maximum norm to the complex maximum norm, or any larger number. For example one can maximize the sum of absolute complex row entries over both output rows and all subsets.

Set $t=(n-1)h$ and take $K$ sufficiently large to meet $2M(1+C)t\le c/2$ as in Section 4 of the drift proof. The sample perturbation estimates are unchanged since $\omega^j=e^{i\beta j}$ still has modulus one. Thus (2) of the drift proof and all its normalized separation estimates hold simultaneously on all the subsets $S$ with the same choices of device and parameters.

### Decoding and stability

At zero error on the honest readings, any two possible explanations have at least $n-e-2s=m+4$ common honest indices. On a subset $S$ of that size, applying $L_S$ and normalizing determines the state uniquely. One conceptual decoder is to search for a state and nuisance parameters agreeing on all but $s$ received entries. An alternative at zero error is to apply the inverse iteration on all subsets of size $m+4$ having nonzero normalization denominators, test the candidates against the full record with the nuisance model and discard every candidate incompatible with the allowed number of replacements. A correct subset always exists. This search can be expensive.

Suppose now the absolute residual of each honest reading is bounded by $\eta$ and let $r=M\eta/|\gamma|\le1/64$ for the true gain in the calibrated units of the drift theorem. Any alternative explanation satisfying the same bound, even with different bad indices and gain $\gamma'$, yields a candidate within
$$
                       D(x,x')\le125r .
$$
To prove this, use a common subset of honest indices for the two explanations. Its first extracted complex value has magnitude at least $(1-c)|\gamma|-M\eta$ by (2) of the drift proof, and at most $(1+c)|\gamma'|+M\eta$. Thus $|\gamma'|/|\gamma|\ge(1-c-2r)/(1+c)>0.95$. Both normalized readouts are well defined, since even $c+r/0.95<1/32$. The same radial derivative bounds give errors at most $12r$ and $12r/0.95$ against the one normalized measured pair. Their sum is below $25r$ for $r>0$. Now use the $D/5$ separation from the drift theorem. The exact case has already been proved.

This is a structural guarantee. If the extraction matrices are poorly conditioned or the physical gain is very small, the required absolute precision may make it impractical. Errors varying the clock cadence or the dynamical field are outside the adversarial replacements model unless absorbed by the indicated uniform residual.

### An exact rational choice of phase

For rational arithmetic one may instead take
$$
             e^{i\beta}=\frac{a+ib}{a-ib}
$$
with positive integers $a,b$ such that an odd prime $q>n$ divides $a^2+b^2$ but not $ab$. Indeed after clearing the negative powers in the determinant polynomial, its highest coefficient is nonzero modulo $q$. All the row-index differences in the Vandermonde product are nonzero modulo $q$. If the determinant vanished, substitute the displayed quotient and multiply through by the denominator to the polynomial degree. The resulting equality of Gaussian integers reduces modulo $q$ with $i\mapsto a/b$, which is legitimate because $(a/b)^2=-1$ in the field. Every term except the highest vanishes, and the surviving term is nonzero since $2a\ne0$ modulo $q$. This contradiction proves the claim.

The [exact replay](outliers.py) uses $a=5,b=3,q=17$. It checks 729 submatrices by rational inversion across five test configurations, using the sum of absolute values of the two real inverse rows for each complex coordinate. In particular, with unknown gain, offset, one arbitrary replacement and no erasures, seven readings suffice with $M\le43$. With unknown gain, linear drift, two arbitrary replacements and one erasure, eleven readings suffice with $M\le325$. See the [integer upper bounds](outliers.txt). These constants account only for the extraction step. They do not account for state magnification or physical calibration.
