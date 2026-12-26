# Three finite steps of the Derrida–Retaux argument

All three source files use Lean 4.37.1 and import only Std. From this directory,
run **bash replay.sh** with the appropriate Lean executable on PATH.
The script compiles all three modules to temporary object files, promotes warnings
to errors and checks all nine axiom reports. The saved output is in
[receipt.txt](receipt.txt), including the Lean commit and source hashes.

## A seed block forces survival

[DualBlock.lean](DualBlock.lean) models the recursion on natural-valued
leaves, with a parent equal to the sum of its m children minus one,
saturating at zero. In **DualBlock.survives**, the leaf array starts at
generation j in the paper. Choose any block numbered s among the
$m^e$ blocks of size $m^d$, where $d=\ell$ and $e=n-j-\ell$. Assume
$m\ge2$, $r\le m^d$ and that its first r leaves each have value at least k.
Then the deterministic condition
$$
(m-1)(d+e+1)+r\le (m-1)rk
$$
forces the root to be positive. This includes incomplete final groups
at every level. The proof uses direct induction on prefix sums.
The independence of blocks, probability bounds and limits defining the
dual rate are handled in the manuscript.

## A clipped array quadruples its floor

[Escape.lean](Escape.lean) uses rational arithmetic. In
**Escape.clipped_halving**, take any $L\ge8192$, $a=m-1\ge1$ and set
$R=2L$, $h=2048/R^2$, $p=1-8h/a$.
The initial array equals 1 on the positive sites up to R and zero elsewhere.
At time i+1, its value on $1\le k\le R-i-1$ is
$$
 z_{i+1}(k)=\min\left(8,\ p^a z_i(k+1)+
  \frac{a}{2}p^{a-1}h\sum_{b=1}^{k} z_i(b)z_i(k+1-b)\right)
$$
and zero elsewhere. The theorem gives $z_L(k)\ge4$ for every
$1\le k\le L$. This is the clipped comparison in the escape lemma,
normalized by $z_i=f_i/h$. Its extra factor h in the convolution results
from this normalization. The formal proof obtains a lower bound using
the sum of consecutive indices along the path and a linear discount.
The passage to probability laws, stochastic domination, iteration of the
comparison across scales and the free-energy criterion remain in prose.

All reported dependencies are Lean's standard propositional extensionality,
classical choice and quotient soundness. The scaling limits, inverse string
theorem and full probabilistic conclusions are outside these formalizations.

## The lattice sum over possible merger times

[Shear.lean](Shear.lean) proves **Shear.block_bound** for every integer arity $r=n+1\ge2$, every terminal label $K$, natural weights, a finite list of labels $L$ and a finite list of distinct times $T$. If $H_t(b)\le W(b)$ at all these times, then

$$
 K^3\sum_{t\in T}\sum_{b\in L^r:\,\sum b_i=K+(r-1)t}
   \prod_i H_t(b_i)
 \le r^4\left(\sum_{x\in L}W(x)\right)^{r-1}
             \sum_{x\in L} x^3 W(x).
$$

The theorem constructs the Cartesian powers, counts a tuple at most once, and sums the cubic charge over the full product. Select the list of labels from the relevant interval and set inadmissible input weights to zero. The inequality is homogeneous, so clearing a common denominator treats nonnegative rational weights. Passing to general weights, deriving the characteristic recursion, applying the envelope estimates and taking limits remain in prose.
