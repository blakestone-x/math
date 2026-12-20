# High-density instability with several thermal clocks

In the [thermal-clock preparation and local flux law](thermal_clock.md), fix any finite number of one-channel probes at a given finite positive-temperature equilibrium, with the remaining leads held fixed. Let their densities be $N_i=\kappa_i N$ with fixed $\kappa_i>0$. The equilibrium is independent of the density scale. Use either profile of that paper and any rational inner scatterer in its setting. Write $d_{ij}$ and $h_{ij}$ for feedthrough and regular impulses, and put
$$
                W_{ij}=|d_{ij}|^2 \quad(i,j\text{ both probes}).
$$
Assume at least one probe transmits to another terminal on a set of positive measure. Then for all sufficiently large $N$ the linearized equations have a mode $e^{st}$ with $\Re s>0$. The rate has two different scales.

* If $W\ne I$ there is a growing characteristic root of order $N$.
* If $W=I$, for each probe transmitting to another terminal there is a root, counted with multiplicity, satisfying
$$
        \log s=\frac{\kappa_i c T_i}{\sigma_i}N+b_i+o(1),
        \qquad c=\pi^2/3,\qquad
        \sigma_i=-\frac{\bar d_{ii} h_{ii}(0)}{8\pi^2 T_i}>0
$$
for a real constant $b_i$. Here $\log$ is the branch real on the positive axis. In particular the arguments of these roots tend to zero.

This does not assume reciprocity or equality of the equilibrium parameters. Complex roots count as linearized modes, since their real and imaginary parts give real solutions. No well-posedness of general nonlinear initial data is inferred.

## 1. Complex growth rates

Use the incident variations of Sections 5–6 of the [one-probe proof](thermal_clock.md), now complexified with $\Re s>0$. In the formulas for the opposite order of time arguments, conjugate coefficients for real $s$ and continue analytically, so a conjugate term means $\overline{p(\bar s)}$. For each source separately one can shift energy by its potential and rescale energy by its temperature, using each output impulse at the corresponding shifted and scaled energy. Equivalently, for a temperature variation $\delta T_j=e^{st}$ the incident kernel at $(t-r,t)$ divided by $e^{st}$ is
$$
 -i e^{2\pi i\mu_j r}
       \left[k(T_jr)\frac{1+e^{-sr}}2+
             T_j k'(T_jr)\frac{1-e^{-sr}}s\right],
                       \qquad r>0 .
$$
For a potential variation it is
$2\pi e^{2\pi i\mu_j r}T_j k(T_jr)(1-e^{-sr})/s$.
Thus the incident particle and energy variations for the two columns are
$$
                  (1,\mu_j),\qquad
                  (0,v T_j-s^2/(48\pi^2 T_j)),
             \quad v=\int \xi^2(-G'(\xi))\,d\xi .
$$
These are the diagonal derivatives in (1) there. They also follow by the rescaling in Section 6.

Regular convolution terms are analytic on the right half-plane by local domination, since the cancellation of the singularity in the brackets is uniform on compact sets of $s$. The integral estimates of Section 6 hold on closed subsectors $|\arg s|\le\theta<\pi/2$ with $\log s$ in size estimates replaced by $\log|s|$. Indeed $|1-e^{-sr}|\le \min(2,|s|r)$ and the singular bracket after factoring out $1/(2\pi T_jr)$ is
$$
                    f(sr),\qquad
             f(z)=\frac{1+e^{-z}}2-\frac{1-e^{-z}}z .
$$
Here $f(z)=O(z^2)$ near zero and $f(z)=1/2+O(1/|z|)$ at infinity in such a sector.

We need the constant term as well for a single convolution of the temperature kernel against $h_{ij}(r)$. At $t=0$ the result has expansion
$$
          -\frac{i h_{ij}(0)}{4\pi T_j}\log s + C_{ij}+o(1)
$$
uniformly in each such sector. To see this, subtract on $0<r<1$ the singular term $-i h_{ij}(0) f(sr)/(2\pi T_jr)$. Everything left converges by domination, using the small-$r$ expansions of $k,k'$ and exponential tails of the impulse. The integral $\int_0^1 f(sr)\,dr/r$ has derivative $f(s)/s$. After subtracting $\tfrac12\log s$ its derivative is $O(|s|^{-2})$ at infinity. Thus the difference tends to a constant, first on the real ray and then uniformly by integrating around circular arcs. This proves the expansion.

## 2. Direct mixing

Order unknowns as all potential variations followed by all temperature variations. Subtract $\mu_i$ times the particle equation from the energy equation at each probe. The inventory part of the characteristic matrix is then
$$
        Ns\,\mathrm{diag}(K_1,K_2),\qquad
 K_1=\mathrm{diag}(\kappa_i),\qquad
 K_2=\mathrm{diag}(\kappa_i c T_i).
$$
The direct terms in the current part apply $I-W$ to each incident flux vector before the row subtractions. All terms using regular impulses are at most $O(|s|\log |s|)$ as $|s|\to\infty$ in closed subsectors. This follows from the single and double convolution estimates in Section 6, including the factor $s$ in the antisymmetric derivative of a single convolution.

Put $s=Nz$ and divide the matrix by $Ns$. Locally uniformly for $\Re z>0$ it converges to
$$
     \mathrm{diag}\big(K_1,K_2-z(I-W)D_0\big),\qquad
                    D_0=\mathrm{diag}(1/(48\pi^2 T_i)).
$$

The matrix $W$ has nonnegative entries and row sums at most one. If $W\ne I$ at least one diagonal entry is less than one. Thus $K_2^{-1}(I-W)D_0$ has strictly positive trace, so some eigenvalue has positive real part. Its reciprocal is a zero of the limiting determinant in the right half-plane. Rouché's theorem on a small circle about this zero gives a growing characteristic root with $s/N$ converging to that reciprocal.

## 3. Pure reflection at infinite frequency

If $W=I$, every probe has $|d_{ii}|=1$ and the rest of its row and column have zero feedthrough. Completely isolated probe channels can be omitted because their variations have no effect on any other channel. For each remaining probe, column unitarity at zero lag, as proved in Section 6, gives
$$
              -\bar d_{ii} h_{ii}(0)=
                         \sum_j\int_0^\infty |h_{ji}(u)|^2\,du>0 ,
$$
where the sum includes leads. Therefore all stated $\sigma_i$ are positive.

Now all direct terms cancel. Only the diagonal probe responses have single convolution terms. The double convolution terms and both first derivatives cost at most $O(\log |s|)$ for either input by Section 6. A single convolution $p$ has the same bound on its value and first-coordinate derivative, while the derivative difference on the diagonal is $2\partial_1p-sp$. Thus using the constant-term expansion in Section 1, and dividing the whole matrix by $s$, we obtain
$$
 \begin{pmatrix}
    N K_1+O(\log |s|/|s|) & O(\log |s|/|s|)\\
    O(1) &
    \mathrm{diag}(N\kappa_i c T_i-\sigma_i\log s+B_i)+o(1)
 \end{pmatrix}
$$
with real constants $B_i$. Indeed the leading energy term is $\Re(\bar d_{ii} h_{ii}(0))\log s/(8\pi^2 T_i)$ from the same calculation as in Section 6. The expansion is continued using conjugated coefficients, so $\log s$ itself remains analytic. All errors are independent of $N$.

Eliminate the invertible top left block. The correction to the bottom right is $o(1)$ uniformly as $N,|s|\to\infty$. Write $s=e^t$ with $|\Im t|\le\pi/4$, and put
$$
                  t_i=(N\kappa_i c T_i+B_i)/\sigma_i .
$$
Group together identical affine functions $t_i$ of $N$. Distinct groups remain a fixed positive distance apart for large $N$. Place disjoint circles of arbitrarily small fixed radius about the distinct $t_i$, within the strip. On these circles the inverse of the diagonal matrix with entries $\sigma_i(t_i-t)$ is uniformly bounded. The reduced determinant divided by this diagonal determinant therefore tends to one uniformly on the circles. Rouché's theorem counts as many zeros in each circle as members of its group. Sending the radius to zero proves the second assertion with $b_i=B_i/\sigma_i$.

This is an analytic result for the prescribed linearized feedback. Its growing modes may have extremely short time scales. It makes no assertion about a microscopic cutoff or about other preparation and detector laws.
