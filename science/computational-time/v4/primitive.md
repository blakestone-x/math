# Two indivisible signals on a cone and its dual force four dimensions

**Research draft.** Suppose changes add and form a proper homogeneous cone. A positive signal measure gives weight only to changes that cannot be split into two nonparallel allowed changes. Its convolution square is uniform volume on the allowed cone. Suppose the cone of positive linear tests admits the same construction. Then the cone must be four-dimensional and Lorentzian. This requires no smoothness and no assumption that states can be identified with tests. The dual requirement is substantive. Already in seven dimensions the one-sided rule has a non-Lorentz homogeneous model.

## 1. Statement

Let $K$ be a closed, pointed, full-dimensional convex cone of dimension $D\ge2$. Assume its linear automorphism group acts transitively on the interior. Let $K^*$ be its dual cone of linear functionals nonnegative on $K$. A nonzero $x\in K$ is **indivisible** if every decomposition $x=y+z$ with $y,z\in K$ has both summands on the ray of $x$. This is precisely membership in an extreme ray. A signal is a positive locally finite measure carried by these points, meaning that their complement is null. This is stronger than being carried by the boundary.

Let $k\ge2$ be an integer. A signal of order $k$ must satisfy
$$
 \mu^{*k}=\mathbf 1_K\,dx . \tag{1}
$$
Here $dx$ is any translation-invariant volume. A positive proportionality constant is absorbed by rescaling $\mu$. The signal on $K^*$, when required, obeys its own analogous rule with volume on the dual space.

**Theorem.** Use the upper-triangular Vinberg description of rank $r$ in Section 2, with off-diagonal dimensions $n_{ij}$ and parameters $d_i=1+\frac12\sum_{j\ne i} n_{ij}$, using $n_{ij}=n_{ji}$. Then

1. A signal of order $k$ exists on $K$ if and only if
$$
 k n_{ir}=2d_i\qquad(1\le i<r). \tag{2}
$$
2. A signal of order $k$ exists on $K^*$ if and only if
$$
 k n_{1i}=2d_i\qquad(1<i\le r). \tag{3}
$$
3. For $k=2$, simultaneous existence holds exactly for cones linearly equivalent to $\{(t,z):t\ge\|z\|_2,\ z\in\mathbb R^3\}$. In particular if $K$ is linearly isomorphic to its dual, one signal suffices.

The positive root measure is unique when it exists, since its Laplace transform in the dual interior must be the positive $k$th root of the volume transform. Exponential tilting turns it into a finite measure with moment generating function on a neighborhood of zero.

## 2. How a last column encodes an indivisible change

We use Vinberg's triangular representation in the conventions of [1, Theorem 2.4 and equation (2)] and [2, §§2.1–2.2]. Every point of $K$ has the form $TT^*$ for an upper triangular element with nonnegative diagonal in a real T-algebra. The entries $T_{ij}$ for $i<j$ range in real spaces of dimensions $n_{ij}$ and $T_{ii}=t_i$ are scalars. In the interior all $t_i>0$ and the representation is unique. The cone is in the Hermitian space with trace pairing. The triangular group acts linearly by
$$
 \pi(S)(TT^*)=(ST)(ST)^*,\qquad
 \det\pi(S)=\prod_i s_i^{2d_i},\quad s_i=S_{ii}>0 .
$$
The action formula extends to nonnegative diagonals by continuity. The dual cone consists of $T^*T$ and has the reversed triangular description. Specifically, its triangular group acts via the adjoints on the trace pairing. Equivalently exchange upper and lower triangular coordinates and reverse index order. The diagonal dimensions $d_i$ remain the same in the original labelling.

Write $\|T_{ij}\|^2$ for the diagonal scalar $T_{ij}T_{ij}^*$, a positive definite quadratic form. In $y=TT^*$ one has
$$
 y_{ii}=t_i^2+\sum_{j>i}\|T_{ij}\|^2,\qquad
 y_{ir}=t_r T_{ir}\quad(i<r).
$$
Also $TT^*$ is the sum of the separate column squares, each belonging to $K$ by the closed-cone representation. If $y$ is indivisible and $y_{rr}>0$, the first $r-1$ column squares vanish. Indeed each has last diagonal coordinate zero and must be proportional to $y$. Thus
$$
 \|y_{ir}\|^2=y_{ii}y_{rr}\qquad (i<r). \tag{4}
$$
Conversely the square of a single last column with positive last entry is indivisible. It is the image of the final diagonal idempotent under $\pi(S)$ for a matrix $S$ with that column and arbitrary strictly positive earlier diagonal entries. The final diagonal idempotent generates an extreme ray since all its other diagonal entries vanish, forcing the corresponding rows of a triangular factor of either summand to vanish.

## 3. A second-moment obstruction

Tilt $\mu$ by $e^{-\operatorname{tr}x}$ and normalize. If $X_1,\ldots,X_k$ are independent with this law, (1) says their sum has the trace-tilted uniform volume law on $K$. Denote a variable of this latter law by $Y$. In the triangular coordinates of $Y$ the independent variables are
$$
 t_i^2\sim\operatorname{Gamma}(1+\tfrac12\sum_{j<i}n_{ji},1),
 \qquad T_{ij}\sim N(0,I_{n_{ij}}/2)
$$
using orthonormal off-diagonal coordinates. Indeed eliminating columns from right to left gives Jacobian proportional to $\prod_i2t_i^{1+\sum_{j<i}n_{ji}}$ and the trace is the sum of the coordinate squares. Thus $Y_{ii}$ are independent gamma variables of shapes $d_i$ and rate one, and
$$
 \mathbb E Y_{ir}=0,\qquad
 \mathbb E\|Y_{ir}\|^2=\tfrac12 n_{ir} d_r .
$$
The diagonal Laplace transform of $X=X_1$ is the positive $k$th root of that of $Y$. Its diagonals are therefore independent gamma variables of shapes $d_i/k$. In particular $X_{rr}>0$ almost surely. Every coordinate has a finite second moment by the exponential tilt. The off-diagonal means vanish by additivity of expectation. Independence across summands and (4) now give
$$
 \tfrac12 n_{ir}d_r
 =k\,\mathbb E\|X_{ir}\|^2
 =k\,\mathbb E(X_{ii}X_{rr})=d_i d_r/k .
$$
This proves (2) as a necessary condition. Applying the same argument in reversed coordinates on $K^*$ gives (3). The two conditions for $k=2$ imply $n_{ir}=n_{1i}=d_i$ at any middle index $1<i<r$. This contradicts $2d_i\ge2+n_{1i}+n_{ir}$. Therefore $r=2$, since rank one gives dimension one. Then $n_{12}=1+n_{12}/2$, hence $n_{12}=2$ and $D=4$. The two-index triangular cone is $u,v\ge0,\ uv\ge\|w\|^2$ with two real coordinates for $w$. Sum and difference of $u,v$ identify it with the four-dimensional Lorentz cone.

## 4. Sufficiency and realization

For (2), take a last column $b$ with $b_r>0$ and all other entries arbitrary. Push forward the measure
$$
 b_r^{2d_r/k-1}\,db_r\prod_{i<r}db_i
$$
by $b\mapsto bb^*$. This measure is locally finite because $\operatorname{tr}(bb^*)=\sum_i\|b_i\|^2$ and $2d_r/k>0$. It has finite positive Laplace transform on the dual interior. Its points are indivisible by Section 2. Under $b\mapsto Sb$ the measure of an image set scales by
$$
 s_r^{2d_r/k}\prod_{i<r}s_i^{n_{ir}}
 =(\det\pi(S))^{1/k}.
$$
This follows by block triangularity and (2). Therefore the $k$th convolution power and volume have the same relative transformation law under $\pi(S)$.

The ratio of their Laplace transforms is invariant under the adjoint group on the dual interior. For clarity, that action is transitive. The stabilizer of any strictly positive functional among cone automorphisms is compact, since it preserves a compact spanning section of the cone and the same bound holds for all inverses. If $\pi(S)$ is in such a stabilizer, all powers $\pi(S)^m$ for positive and negative integers $m$ are bounded. Applying them to the identity and taking trace gives bounded sums of squares of the entries of $S^m$. The positive diagonal thus consists only of ones. If any upper entry were nonzero, an entry on the first nonzero superdiagonal of $S^m$ would grow linearly in $m$. This forces $S=I$. The group has dimension $D$, so every adjoint orbit in the dual interior is open by the orbit dimension theorem. The dual interior is connected. This proves transitivity.

The transform ratio is therefore constant. Rescaling the measure and using uniqueness of Laplace transforms proves (1). Reversing coordinates gives sufficiency in (3). In particular the four-dimensional Lorentz cone passes both tests.

## 5. Why the dual condition matters

For a concrete seven-dimensional example use a scalar $s$, two scalars $a_1,a_2$ and two vectors $w_1,w_2\in\mathbb R^2$. Take the closure of
$$
 s>0,\qquad a_i>\|w_i\|^2/s \quad(i=1,2).
$$
This is the intersection of two Lorentz constraints sharing $s$. It is homogeneous. The linear changes $w_i\mapsto w_i+s v_i$, $a_i\mapsto a_i+2v_i\cdot w_i+s\|v_i\|^2$ eliminate both vectors at any chosen interior point, and positive rescalings of $s,a_i$ with the corresponding geometric-mean rescaling of $w_i$ normalize the diagonal. Its boundary has a nontrivial flat face at $s=0$, excluding a Lorentz cone.

This is a triangular star with $n_{13}=n_{23}=2,n_{12}=0$. A direct construction also verifies the signal. Use $b>0$, $z_1,z_2\in\mathbb R^2$, and push $b^2 db\,dz_1\,dz_2$ forward to $s=b^2$, $w_i=bz_i$, $a_i=\|z_i\|^2$. Both inequalities are saturated. The shears just given send this point to the pure $s$ axis, an extreme ray. For a functional $\alpha s+\sum_i(\beta_i a_i+2u_i\cdot w_i)$ in the dual interior put $A=\alpha-\sum_i\|u_i\|^2/\beta_i$. Here $\beta_i,A>0$. Completing squares gives the signal transform proportional to $(\beta_1\beta_2)^{-1}A^{-3/2}$. Integrating ordinary volume first over $a_i$, then $w_i$, then $s$ gives a transform proportional to $(\beta_1\beta_2)^{-2}A^{-3}$. The two-fold law follows after rescaling. By the theorem no indivisible two-stage root exists on its dual.

The rule on the dual is a genuine postulate about composing positive tests. The requirement of indivisible support, linear addition, transitive symmetries, positive weights and constant two-step volume are also inputs. This result classifies their joint implications. It does not explain why physical laws must obey those postulates.

## Sources and status

[1] L. Kong, L. Tunçel and N. Xiu, [Homogeneous Cone Complementarity Problems and P Properties](https://www.math.uwaterloo.ca/~ltuncel/publications/HCCP-P.pdf), Theorem 2.4 and equation (2) describing both closed cones.

[2] G. Garrigós and C. Nana, [Hilbert-type inequalities in homogeneous cones](https://webs.um.es/gustavo.garrigos/papers/GarrigosNana_HilbertIntegrals_revised_october2020.pdf), §§2.1–2.2, including the determinant following (2.4).

The signal construction is a relative-invariant measure on a triangular orbit, closely related to the classical theory of Riesz measures [3]. The simultaneous criterion and its physical interpretation are proposed for independent review. No priority is claimed.

[3] H. Ishi, [Positive Riesz distributions on homogeneous cones](https://www.jstage.jst.go.jp/article/jmath1948/52/1/52_1_161/_article/-char/en), Journal of the Mathematical Society of Japan 52 (2000).
