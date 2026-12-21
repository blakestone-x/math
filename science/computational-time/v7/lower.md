# Reaching a prescribed generation at the logarithmic correction

This is a candidate lower bound on the height of the rooted graph via its dominating tree. The result here controls the existence of paths in that tree. [The direct graph argument](overlaps.md) gives a separate way to handle the difference between tree and graph.

## 1. Statement and exact tilt

Each individual gives birth at rate one forever, independently. The root is born at zero. On a path let $X_i$ be the birth time at generation $i$ and $V_i=\mathrm e X_i-i$. Write $\kappa=\pi^2/2$. For $w\to\infty$ set
$$
 \gamma=\kappa/w^2,\qquad \nu=\exp(\gamma)-1,\qquad
 S_i=\frac{V_i-\nu i}{1+\nu},\qquad a=3\log w .
$$
Fix any $0<c<C<\infty$. Uniformly for $cw^2\le j\le Cw^3$, there is probability at least $b>0$ of a generation-$j$ path with
$$
 \begin{aligned}
  0&\le S_i\le w &&(0\le i\le \lfloor j/2\rfloor),\\
  a&\le S_i\le a+w &&(\lfloor j/2\rfloor<i\le j),\\
  a+1/2&\le S_j\le a+1 .
 \end{aligned}                                                     \tag{1}
$$
The constants may depend on $c,C$. By seeking such a path of length $j-1$ in the independent subtrees of root children born by time $H\ge0$, we get, except with probability at most $\exp(-b'H)$,
$$
   V_i\le \nu i+(1+\nu)(a+w)+\mathrm e H\quad (i\le j),\qquad
   V_j\le \nu j+(1+\nu)(a+1)+\mathrm e H .                           \tag{2}
$$
Indeed the number of these children is Poisson of mean $H$, and (1) applies with a slightly smaller $c$. The resulting path has exactly $j$ edges.

The key is to raise the floor only once in the middle. It keeps the price of a long shared initial path under control, while preserving a first moment of order one.

Let $K(s,dt)=e^{-(1+t-s)}\mathbf1_{\{t\ge s-1\}}dt$, the transition law of a walk with increments equal to a rate-one exponential minus one. Each new path step has mean measure
$$
       \mathbf1_{\{X_i>X_{i-1}\}}dX_i
          = e^{\gamma+S_i-S_{i-1}}K(S_{i-1},dS_i).                 \tag{3}
$$
All statements about densities ignore null boundary points. The identity follows from $\mathrm e X_i=(1+\nu)(i+S_i)$. Products telescope exactly on any segment. We use Poisson first and second factorial moments only on bounded times.

## 2. Killed transitions and the endpoint estimate

Use the [exponential walk estimates](kernel.md), equations (4) and (7) and their single-change variants. Explicitly, for a fixed strip of width $w$, put $D(s)=1+$ the distance to the nearer wall, $f_m=(1+\min(m,w^2))^{-3/2}$. The constrained density over $m\ge1$ steps is bounded by $C_1 e^{-\gamma m}D(s)D(t)f_m$. Over $m\ge \eta w^2$ steps with one change of floor, use $C_\eta e^{-\gamma m}(1+s)(1+t)w^{-3}$, where $1+t$ can be replaced by $1+t-a$ when a fixed positive multiple of $w^2$ final steps lies wholly above the raised floor. Under $K$ the probability of (1) is at least $c_1w^{-3}e^{-\gamma j}$.

## 3. The tree second moment

Let $N$ count the paths satisfying (1), with $j$ fixed. Equations (3), (4) in the changing corridor, and (7) give $c_2\le\mathbb EN\le C_6$ since $e^a=w^3$. For $1\le i\le j$ let $q_i(z)$ be the density at $z$ of the constrained walk from zero through step $i$, omitting the final endpoint condition, and let $r_i(z)$ be the probability of completing (1) from there. For $i=j$ this is just the terminal indicator.

Two paths in the tree share a prefix and then separate permanently. Distinct first children contribute $(\mathbb EN)^2$. By the Poisson second factorial moment at the splitting parent, paths with a common prefix of length $i\ge1$ contribute at most
$$
  C_7 e^{2a} e^{\gamma(2j-i)}
        \int e^{-z}q_i(z)r_i(z)^2\,dz .                            \tag{4a}
$$
This includes the diagonal at $i=j$. Indeed multiply the raw prefix measure $e^{\gamma i+z}q_i(z)dz$ by the square of the expected suffix count, bounded by $e^{\gamma(j-i)+a+1-z}r_i(z)$ before squaring. Equation (4a) follows.

All the exponential duration factors cancel by (4). In detail the following bounds hold with fixed constants.

- If $i\le j/2$, the density after removing $e^{-\gamma i}$ is at most $C(1+z)f_i$. The completion probability after removing $e^{-\gamma(j-i)}$ is at most $C(1+z)w^{-3}$ by reversing the final reserve from the raised floor. Thus (4a) is $O(f_i)$.
- If $j/2<i<3j/4$, both estimates after removal of the exponentials are bounded by $C(1+z)w^{-3}$. This gives $O(w^{-3})$ per term.
- If $i\ge3j/4$, the prefix ends with a whole reserve in the raised strip. Its density after removing the exponential is at most $C(1+z-a)w^{-3}$. The suffix bound is $C(1+z-a)f_{j-i}$ after removing the exponential, also for the terminal indicator. Here the integral of $e^{-z}(1+z-a)^3$ over $z\ge a$ is $O(e^{-a})$. Since $e^{-a}=w^{-3}$, the term is $O(f_{j-i}^2)$.

The sums are bounded uniformly because $\sum_{i=0}^j f_i=O(1+j/w^3)=O(1)$. Therefore $\mathbb EN^2$ is bounded and Cauchy–Schwarz gives the claimed positive probability. This proof makes no use of the limiting law of the unrestricted minimum or of the trajectory transform.

For $w=L-B\log L$ with fixed $B>0$ the terminal term in (2) is
$$
       \kappa j/L^2+3\log L+\mathrm e H
                       +O_B(1+j\log L/L^3).
$$
The error is bounded throughout $j=O(L^3/\log L)$. The probabilistic price of transferring the path to the graph must be controlled separately. Counting the unrestricted tree alone at every intermediate generation would lose the moving term $\nu i$.
