# Exponentially many attracting equilibria at determinant degree two

For every positive integer $N$, a **reciprocal rational inner network of determinant degree two** with two single-channel leads and $2N$ single-channel floating probes admits at least $3^N$ distinct particle-and-energy-balanced Fermi equilibria. At least $2^N$ are locally exponentially attracting under unit-density inventory dynamics. One can choose the networks so that **all $3^N$ currents at the hot lead are pairwise distinct**. More precisely, among these equilibria exactly $\binom Nk 2^{N-k}$ have $k$ eigenvalues in the open right half-plane, counted with multiplicity. The design uses the same two resonance centers and widths, external temperatures 2 and 1, and bias 16 for every $N$.

The total current difference between the two homogeneous attracting choices stays bounded below independently of $N$. The linear relaxation times of the attracting equilibria are of order $N$. Neither conclusion supplies a uniform readout gap between all configurations. Indeed exponentially many levels lie in a bounded current range. Costs include $2N$ independently equilibrating probes, many static couplings, and externally supplied electrical power. The theorem concerns the number of locally stable states. It gives no addressing procedure for writing an arbitrary configuration.

## A certified pair of probes

Use $x=E-4$ and the conventions for logits, inventory, current and stability of the first [two-resonance network](binary.md). Thus $H$ and $C$ have logits $2+x/2$ and $x-12$, and $A,B$ have logits $a+sx$ and $b+t(x-10)$. Put
$$
 l_1=1/(1+x^2),\quad l_2=1/(1+(x-10)^2),\quad p=49/5000.
$$
Consider a limiting balance law on one pair with only three undirected edges, having weights
$$
 H\! -\! A:\ l_1,\qquad A\! -\! B:\ p,\qquad B\! -\! C:\ l_2 .
$$
Weights multiply the corresponding occupation differences in the outgoing spectral currents. These are scaled rate equations. In particular $l_1+p$ may exceed one and this auxiliary system is not itself claimed to be a single-channel scatterer. Denote its four probe residuals by $F$ and hot particle current by $J$. Use $G$ for the positive inventory matrix.

The [exact checker](multiplicity.py) and its [log](multiplicity.txt) certify three roots. Temperature and current bounds below are rounded outwards.

| Label | $T_A$ | $T_B$ | $J$ | Cuts for $\det(F'-\lambda G)$, in $10^{-6}$ |
|---|---:|---:|---:|---|
| 0 | (17,18) | (17,18) | ($-.361936$,$-.361935$) | $-70000$, $-50000$, $-30000$, $-1000$, $-30$ |
| 1 | (23,24) | (24,25) | ($-.421780$,$-.421779$) | $-60000$, $-40000$, $-25000$, 0, 30 |
| 2 | (115,116) | (117,118) | ($-.714251$,$-.714250$) | $-30000$, $-22000$, $-10000$, $-1000$, $-4$ |

Run from the same directory as [binary.py](binary.py).

~~~sh
python3 -B multiplicity.py
~~~

The checker imports the earlier exact arithmetic, uses only a constant probe exchange $p$ and two pure Lorentzian residues $i/2$ with the corresponding diagonal subtraction, then applies the same rational contraction and determinant tests. In particular the five signs in each row are $+,-,+,-,+$. The three Jacobians are nonsingular, and $G^{-1}F'$ is strictly stable for labels 0 and 2 and has one positive eigenvalue for label 1.

## A physical two-pole realization with shared leads

Choose $1\le w_j\le 2$ for $1\le j\le N$. For a small common parameter $\eta>0$ set
$$
 h_j=\eta w_j/N,\qquad H_0=\sum_j h_j,\qquad r_j=p h_j .
$$
Take $2\eta<1$. With $e_i$ denoting unit channel vectors, the two real orthonormal vectors
$$
 u=\sqrt{1-H_0}\,e_H+\sum_j\sqrt{h_j}\,e_{A_j},\qquad
 v=\sqrt{1-H_0}\,e_C+\sum_j\sqrt{h_j}\,e_{B_j}
$$
feed all pairs from just two exterior modes. Let $U$ fix both leads and act on each ordered pair $A_j,B_j$ by
$$
 U_j=\begin{pmatrix}\sqrt{1-r_j}&i\sqrt{r_j}\\i\sqrt{r_j}&\sqrt{1-r_j}\end{pmatrix}.
$$
The scattering matrix is
$$
 S(x)=U\left(I-\frac{2i uu^T}{x+i}-\frac{2i vv^T}{x-10+i}\right)U^T .
$$
The middle factor acts as independent scalar inner functions on two orthogonal lines and as identity elsewhere. Thus $S$ is rational inner, symmetric, and has precisely two determinant poles, $-i,10-i$ in $x$. It has no direct lead-to-lead path. Both lead-to-probe backgrounds vanish. All probes communicate, for example through the leads. For every $\eta>0$ as above this is a single device with shared lead channels.

Divide each pair's four residuals by $4h_j$ and denote the new vector by $\mathcal F_j$. Its zero equations are unchanged. Let $P$ be the matrix of physical transmission probabilities. Direct multiplication gives
$$
 \frac{P_{HA_j}}{4h_j}=(1-H_0)(1-r_j)l_1,\qquad
 \frac{P_{HB_j}}{4h_j}=(1-H_0)r_j l_1.
$$
For $C$ exchange $A$ with $B$ and replace $l_1$ by $l_2$. Within pair $j$,
$$
 \frac{P_{A_j B_j}}{4h_j}=
 p(1-r_j)\left|1-\frac{i h_j}{x+i}-\frac{i h_j}{x-10+i}\right|^2.
$$
Between different pairs $j,k$, each amplitude has magnitude at most $4\sqrt{h_j h_k}$, by adding the two rank-one terms. Hence every such divided probability is at most $4h_k$. These estimates are uniform on the real line.

## Uniform continuation and index

Use disjoint compact cubes about the three certified states inside the positive-slope domain. Write $y_j=(a_j,s_j,b_j,t_j)$ and use the maximum norm on the product of these cubes. There,
$$
 \mathcal F_j(y)=F(y_j)+O(\eta),\qquad
 \big\|\mathcal F'(y)-\operatorname{diag}_j F'(y_j)\big\|_\infty=O(\eta)
$$
with constants independent of $N$, all labels and all allowed weights. Indeed Fermi differences and first derivatives, including one energy multiplier, have uniformly integrable exponential tails on these cubes. The divided probability errors to the same pair and leads are $O(\eta)$ and the other errors sum to $O(\sum h_k)$. The same estimates cover the row sums in the derivative norm.

At $\eta=0$ this extended system has all products of the certified roots. At any such product let $A$ be block diagonal with inverse single-pair Jacobians at those roots. Its norm is bounded independently of $N$. Shrink the three cubes to a common positive radius so that the unperturbed iteration $y\mapsto y-A\mathcal F(y)$ has derivative norm below $1/4$ throughout each relevant product cube. For uniformly small $\eta$ the derivative norm is then below $1/2$ and the center displacement is $O(\eta)$, below half the radius. Contraction yields a root in each of $3^N$ disjoint product cubes, within $O(\eta)$ of its central product, uniformly in $N$.

The physical linearization at that root, multiplied by $N/(4\eta)$, is
$$
 \operatorname{diag}_j\left(w_j G(y_{\sigma_j})^{-1}F'(y_{\sigma_j})\right)+O(\eta)
$$
in maximum row-sum norm, where $y_{\sigma_j}$ is the selected limiting state with label $\sigma_j$. The block diagonal matrix is diagonalizable with a uniformly bounded condition number in this norm. There are only three diagonalizers since the positive weights merely scale the blocks, and every block has simple eigenvalues. Its eigenvalues are bounded in magnitude and separated from the imaginary axis uniformly for $1\le w_j\le 2$. The elementary perturbation bound for a diagonalizable matrix follows by conjugating into diagonal form and applying the row-sum disk bound. Thus for uniformly small $\eta$ no eigenvalue crosses the axis along the straight line to the perturbed matrix, even if different blocks share eigenvalues. Each label 1 contributes exactly one unstable direction and the other labels contribute none. This proves the counts and the stated time scaling.

## Distinguishing the currents

On a continued branch $\sigma$ the physical hot particle current satisfies
$$
 J_H(\sigma)=\frac{4\eta}{N}\sum_{j=1}^N w_j J_{\sigma_j}+O(\eta^2)
$$
uniformly, by the same probability estimates and root displacement. Since $|J_2-J_0|>0.352$, the all-0 and all-2 attracting currents differ by more than $\eta$ for sufficiently small $\eta$ independent of $N$.

For any fixed $N$ the normalized equations and the currents are real analytic in $\eta$ around zero and along the small positive interval. In fact the displayed diagonal-pair probabilities are analytic there. For distinct pairs the squared amplitudes have a factor $h_jh_k$ and the remaining products contain only $\sqrt{1-r_i}$ and $\sqrt{r_i}$ in even total degree in the latter square roots. This follows from the two terms for the amplitude, from $Uu$ and $Uv$, with a common parity for any fixed pair of ports. After division by $4h_j$ the expressions extend analytically. The probe integrals depend analytically on the states by the same partial fractions as in the checker, since the two poles are fixed. The local analytic implicit functions agree throughout the interval by uniqueness inside each cube.

For example, set $w_j=1+\lambda 8^{-j}$ for a single $0<\lambda<1$. For two distinct label strings, the difference in the first-order current coefficients is affine in $\lambda$ and its slope is nonzero. At the first differing digit the absolute difference of limiting currents exceeds $0.059$, whereas the remaining tail after factoring out that digit's $8^{-j}$ is bounded by $0.353/7<0.059$. Choose $\lambda$ outside the countable set of exceptional values for all pairs of strings and all finite $N$. Each difference of continued currents is now a nonzero analytic function of $\eta$, hence has at most countably many zeros in the allowed interval. Choose one small positive $\eta$ outside their union. This gives distinct hot currents for all the displayed equilibria, using the same two constants for every $N$. The argument is an existence result and provides no explicit uniform noise tolerance.
