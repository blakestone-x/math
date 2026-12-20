# A finite alphabet for the Lorentz order and its clock

**Question.** The preceding mixer reconstruction used every linear transformation preserving a given record and the invariant probability on that full group. How much of the conclusion survives when only finitely many settings exist?

Here is a second route. It starts from a commutative group of labels with a positive scalar budget. Two lossless gates and reordering the ports generate all the operations used below. The construction supplies its own conserved record by identifying preparations that can be interconverted to arbitrary accuracy. A finite random word per event suffices to match the **whole joint law of the order** with an error tending to zero in total variation, even though the finite and continuous site distributions are mutually singular. With a fixed finite alphabet and a fixed seed the word length required to match the macroscopic chain growth is of order $\log N$, where $N$ is the number of events.

This is a conditional reconstruction. The exact symmetry, preparation and interference hypotheses below are substantive. No prior measurement of ambient dimension, matrix-valued record, spacetime coordinates or continuous random gate setting is used.

## 1. An identification obstruction

In the earlier proof, the fluctuation statistics and the finite calibration bounds rely on the full-group promise. Here is why a weakened claim about an externally prescribed record fails. On the real labels underlying $\mathbb C^2$, use all port unitaries acting on the port index. Both records
$$
       Q(z)=zz^\dagger,\qquad Q'(z)=(|z_1|^2,|z_2|^2)
$$
are conserved in sum. The scalar budget is the same, namely $\|z\|^2$. Every gate sequence and every budget measurement, including adaptive choices on the basis of previous readings, has identical behavior. The two generated cones nevertheless have dimensions four and two, respectively. Recording just the real symmetric part of $Q$ gives a third example of dimension three.

Thus even complete observations of the chosen gates cannot identify an arbitrary hidden bookkeeping rule. This does not contradict the full-group theorem. The passive group for $Q'$ would allow many more transformations. The observable object addressed here is the quotient by conversion using the specified gates. We do not assume that nature stores any particular collection of hidden coordinates.

## 2. Two gates and an interference experiment

A preparation is a member of an abelian group $V$ written additively, with blank $0$. There is a budget $b:V\to[0,\infty)$ vanishing exactly at zero. No scalar multiplication is initially required. The device permits the following operations on arbitrary designated ports.

1. A lossless involution $H(v,w)=(h(v+w),h(v-w))$. Losslessness means that the sum of the two budgets is preserved. The attenuated signal has the same sign in the sense $b(v+h(v))\ge b(v-h(v))$ for all $v$.
2. A one-port operation $J$ preserving the budget. It preserves interference in pairs and gives zero interference against the original signal. More explicitly, with
$$
  D(v,w)=\tfrac14\{b(v+w)-b(v-w)\},
$$
require $D(Jv,Jw)=D(v,w)$ and $D(v,Jv)=0$.
3. Port permutations and blank padding. Conversion of one list to another allows leaving arbitrary unused outputs. The reversible equivalence test keeps every output, permitting zero padding on either side.

The two input readings after $H$ give $D$ as half their difference. For nonzero inputs define
$$
    C(v,w)=\frac{D(v,w)^2+D(v,Jw)^2}{b(v)b(w)}.
$$
Assume there is a nonzero pair with $C=0$, and a strictly positive lower bound on
$$
               \max_{i<j} C(v_i,v_j)                              \tag{1}
$$
over triples of nonzero inputs. This is a binary capacity assumption in interference experiments. It already severely limits the number of independent signal directions. If all budget limits are admitted as labels, it suffices to require that no triple has all three readings zero. The quantitative version handles even a countable group of labels.

**Theorem 1.** In the completion for budget distance $\sqrt{b(v-w)}$, the labels are exactly two complex components, $b(v)=v^\dagger v$, $h(v)=v/\sqrt2$, and $Jv=iv$ in suitable coordinates. The infimum in (1) equals $1/4$. For completed finite lists $A$ of labels, regarded as columns, the exact invariant of reversible conversion to arbitrary accuracy is
$$
                         X(A)=AA^\dagger.
$$
One can convert $A$ to $B$ up to arbitrary accuracy with unused outputs precisely when $X(A)-X(B)$ is positive semidefinite. The cone of completed resource classes is four-dimensional Lorentzian. These assertions on conversion between given lists also hold for the original labels when only gate words and blanks are used.

### From addition and budget to a Hilbert space

Losslessness implies $h(0)=0$, $b(h(v))=b(v)/2$, $b(-v)=b(v)$, and the parallelogram law
$$
              b(v+w)+b(v-w)=2b(v)+2b(w).
$$
The involution at $(v,0)$ gives $h(2h(v))=v$, so $h$ is a bijection and doubling is its inverse squared. Consequently every label has a unique half. The first coordinate of $H^2$ gives $h(v+w)+h(v-w)=2h(v)$. Setting $w=v$ and then using arbitrary halves gives additivity of $h$.

For clarity, polarization and two applications of the parallelogram identity give
$$
       D(v+u,w)+D(v-u,w)=2D(v,w).
$$
Using halves again yields additivity, and $D$ is symmetric with $D(v,v)=b(v)$. Positivity of $b(v+qw)$ for dyadic rational $q$ gives Cauchy–Schwarz by density in the real line. This proves the triangle inequality, and the group is an inner product space over the dyadic scalars in the sense of an additive module. For any real scalar, the limits of dyadic multiples in the completion exist by the norm identity. They define real scalar multiplication, with all space and inner product identities following by continuity. This is a direct version of the polarization argument familiar from the Jordan–von Neumann theorem.

The extension of $h$ is a scaled orthogonal operator. Since $h^2=I/2$, the operator $\sqrt2 h$ is an orthogonal involution. Its minus eigenspace is zero by the sign calibration. Thus $h=I/\sqrt2$. Interference preservation gives the budget isometry of $J$. Even without assuming its additivity, expanding the squared norm of $J(v+w)-Jv-Jw$ gives zero by the pair identities. Its extension is real linear. Polarizing $D(v,Jv)=0$ shows $J^*=-J$, and $J^*J=I$ then gives $J^2=-I$.

Regard $J$ as multiplication by $i$ and use the complex inner product $D(v,w)-iD(v,Jw)$, linear in its second argument. Thus $C$ is squared normalized complex overlap. The zero pair gives two orthogonal directions. A third would make the infimum in (1) zero by approximation with original labels. This proves complex dimension two. For three complex unit vectors the Gram matrix has trace three and rank at most two, hence squared Frobenius norm $\operatorname{tr}(G^2)$ at least $9/2$. Some squared pair overlap is at least $1/4$. Three planar unit vectors spaced by $120$ degrees attain equality, and dense approximation gives the same infimum for the original labels.

### What finite words can do

On $s\ge3$ ports the gates act on the port index. The rotations $R_{ij}$ by $\pi/4$ in real coordinate planes are obtained by composing $H$ with a swap in the appropriate order. Include also the rotations conjugated by $J$ on one of the two ports. These words and their inverses have determinant one over $\mathbb C$. Their closure contains $SU(s)$. The following gives details for the gates used here. Universal generation by beamsplitters has substantial precedent [1].

First consider three ports. The rotation $R_{12}R_{23}$ in $SO(3)$ has trace $\sqrt2+1/2$. Its rotation angle $\theta$ has $2\cos\theta=\sqrt2-1/2$. This is not an algebraic integer since its field norm is $-7/4$. For a rational multiple of $\pi$ the sum of the corresponding root of unity and its inverse would be an algebraic integer. Thus the powers are dense on a rotation circle. Conjugating by one of $R_{12},R_{23}$ moves its axis to a nonparallel line, since they have no common invariant real line. The two generators of infinitesimal rotations and their bracket span $\mathfrak{so}(3)$, as seen by identifying skew matrices with cross products. Therefore the closed subgroup contains $SO(3)$. Here we use the closed subgroup theorem and the fact that a subgroup with the full Lie algebra is open in a connected group.

Using all triples gives $SO(s)$. Conjugating its plane rotations by a one-port $J$ supplies the imaginary symmetric generators $i(E_{ij}+E_{ji})$ in addition to the real skew generators $E_{ij}-E_{ji}$. Their brackets give the traceless imaginary diagonals. These span $\mathfrak{su}(s)$, proving the assertion by connectedness. For the conjugation step on the specified determinant-one generating set, the $J$ at a fixed port leaves every rotation away from that port unchanged and sends each other basic rotation to an included conjugate or its inverse. Hence the entire conjugated real rotation group is available in its closure.

### Classifying conversions

For a fixed list, right multiplication by a port unitary preserves its row Gram matrix $AA^\dagger$. Conversely equal row Grams define an isometry on the span of the two rows carrying one row pair to the other. Extend to a unitary on all coordinates. With at least three ports an unused row direction permits adjustment of the determinant to one. Hence reversible reachability in the closure is exactly equality of row Grams. Stability under extra blank padding follows both ways. If output list distance is measured by the square root of the sum of squared label errors, the Gram error is bounded by the distance times the sum of the two Frobenius norms, independently of the number of blanks.

For conversion with unused outputs, necessity follows by taking limits of positive residual Grams. For sufficiency factor the positive difference by two columns, append these to the desired outputs, and apply the preceding argument with blanks. The residual factors need only exist in the completion since approximating gate words starting from the original preparation already give valid outputs. The quotient adds by concatenation, and every positive Hermitian matrix has a two-column realization in the completion. In coordinates
$$
              X=\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix},
       \qquad  X\ge0\quad\Longleftrightarrow\quad
             t\ge\sqrt{x^2+y^2+z^2}.
$$
In particular every continuous additive invariant of lists with real values factors through a linear functional of $X$. Indeed it is constant on the completed orbits and continuous as a function on positive matrices by choosing the positive square root as preparation. Additivity extends it by differences to the ambient space, where continuity gives linearity. This identifies all such conserved quantities together, without appointing one of them as an external record.

## 3. A discrete event source and a quantitative theorem

Take two nonzero signals with zero overlap, followed by two blanks. For the proof identify the two signals with an orthonormal basis by an invertible change of the row coordinates. If their budgets differ, this applies an invertible congruence to all records. Both the order and normalized determinant ratios are unchanged. Write the normalized initial matrix as $A_0=[I_2\ 0]$.

One random letter uses six independent fair bits. Of the 64 equally likely outcomes, 40 do nothing. The other 24 specify the six plane rotations, their six one-port conjugates and all twelve inverses once each. At a site perform a fresh word of $L$ such letters, retaining the first two output columns. For its unitary $U$ let
$$
      X(U)=A_0 U P U^\dagger A_0^\dagger,\qquad
      P=\operatorname{diag}(1,1,0,0).
$$
Order sites by strict convertibility, meaning $X_j-X_i$ is positive definite. This condition can be read as conversion with an excess requiring two independent signals. Equality and null differences are not counted as strict edges.

**Theorem 2.** For any fixed exponent $q>0$ there is a finite $c_q$ such that $N$ independently generated sites at word length $L\ge c_q\log N$ can be coupled to $N$ independent uniform points of $0<X<I_2$ with probability of **any discrepancy in any of the labelled order relations** at most $O_q(N^{-q})$. The coupling can also ensure that every matrix differs from its uniform counterpart by at most $N^{-q-2}$ in operator norm outside that exceptional event. Consequently the total variation distance of the two finite order laws is $O_q(N^{-q})$. The site laws themselves have total variation distance one for every finite $L$.

**Proof.** The generators have algebraic entries and by Section 2 generate a dense subgroup of $SU(4)$. The Bourgain–Gamburd spectral gap theorem [2] gives an $L^2$ contraction factor $\rho<1$ on the subspace of functions with zero Haar mean for our averaging operator. Indeed the generator walk is symmetric and every generator has positive weight. The holding probability greater than one half removes the possibility of negative unit spectrum.

Here is an explicit conversion from this spectral estimate to a coupling. Start a second copy at a Haar point conditioned to lie in a Frobenius ball of radius $\eta$ about the identity. This ball has Haar probability at least $c\eta^{15}$ for small $\eta$ by smooth exponential coordinates in $SU(4)$. Its initial normalized density has $L^2$ norm at most $C\eta^{-15/2}$. After $L$ steps the density is within $C\rho^L\eta^{-15/2}$ of the constant one in $L^2$, hence also in total variation up to constants. Starting both walks with identical letters keeps their distance at most $\eta$. Couple the second endpoint maximally to Haar, using its conditional law given the endpoint. Thus the word endpoint is within $\eta$ of a Haar unitary except with probability $C\rho^L\eta^{-15/2}$. The product expansion gives $\|X(U)-X(U')\|\le2\|U-U'\|$.

The Haar site is uniform in the matrix interval. To verify this, take two independent standard complex Gaussian two-by-two matrices $G_1,G_2$. Their squares $Y_i=G_iG_i^\dagger$ have densities proportional to $\exp(-\operatorname{tr}Y_i)$ on the positive cone by the elementary Wishart integral [3]. Specifically the Laplace transform on each side is $\det(I+H)^{-2}$ by Gaussian integration or congruence by $(I+H)^{-1/2}$ on Hermitian matrices. Conditional on $S=Y_1+Y_2$ the first square is uniform on its interval. Consequently $S^{-1/2}Y_1S^{-1/2}$ is uniform on $0<X<I$. The normalized two-row matrix $S^{-1/2}[G_1\ G_2]$ has the unique invariant law on orthonormal row pairs by right unitary invariance. Transitivity proved above makes this precisely the first two rows of a Haar $SU(4)$ element.

Independently couple $N$ copies. A strict order discrepancy on a pair of well-coupled sites requires an eigenvalue of their uniform difference to lie within $4\eta$ of zero. Its eigenvalues are $t_j-t_i\pm\|\mathbf x_j-\mathbf x_i\|$, writing $\mathbf x=(x,y,z)$. Fix the first point and integrate over the second spatial coordinate in its bounded projection. Each eigenvalue restricts the time coordinate to an interval of length $8\eta$. Dividing by the full interval volume gives probability at most $C'\eta$ uniformly in the fixed point. The same argument applies to comparisons with the two fixed endpoints. A union bound gives
$$
       \Pr(\text{failure})\le
         C_1 N\rho^L\eta^{-15/2}+C_2 N^2\eta.                 \tag{2}
$$
Take $\eta=N^{-q-2}/2$ and $L$ as in the theorem with a sufficiently large constant. No numerical value for the spectral gap is asserted. A deterministic length $\lceil(\log N)^2\rceil$ eventually exceeds every fixed constant multiple of $\log N$.

**Sharp order of growth for this task.** With one fixed seed and at most $K$ letters at each position, words of length at most $L$ give at most $1+K+\cdots+K^L$ distinct sites. A strict chain cannot repeat a site. The uniform order has height asymptotic to a positive constant times $N^{1/4}$ [4]. Thus $L=o(\log N)$ fails even to reproduce its height scale. This lower bound concerns the stipulated fixed-seed description of each site. It would not apply to sites with additional shared or continuous inputs.

**Finite precision.** In normalized coordinates the entries of every word and its site belong to $\mathbb Z[\sqrt2,i,1/2]$. A common denominator $2^L$ suffices for the word and $2^{2L}$ for its Gram entries. At each step the absolute integer coefficients in the basis $1,\sqrt2,i,i\sqrt2$ grow by at most a fixed factor. All bit lengths are $O(L+1)$, including the fixed-size determinants and traces. Strict positivity of a two-by-two Hermitian difference requires positive trace and determinant. Signs of $a+b\sqrt2$ are decidable by integer signs and comparing $a^2$ with $2b^2$ in the opposite-sign case. These tests use no oracle for real arithmetic. At the logarithmic length, each site's description and each comparison use $O(\log N)$ bits of working storage. This does not bound the total work of forming all pairs.

## 4. Recovering the clock with the same alphabet

Use $q>1$ in (2). One can take all continuum samples to be prefixes of one infinite sequence, then use the conditional finite-word couplings given those prefixes separately for each $N$. Each size retains its required independent word law. Almost surely the entire discrete order agrees with its continuum counterpart for all sufficiently large $N$ by the first Borel–Cantelli lemma. This is a coupling across sizes. Words for a given site need not remain fixed as $N$ changes.

For the continuum sample the uniform longest-chain limit of the earlier shape proof [4] gives the relative height in a strict interval $(A,B)$ as $\sqrt{\det(B-A)}$ in the normalized window. For clarity, at unit volume intensity the limiting height is homogeneous of degree one in the separation matrix. The determinant-one congruence by $(\det X)^{1/4}X^{-1/2}$ preserves order and volume and sends $X$ to $\sqrt{\det X}I$. Thus the unknown constant cancels upon dividing by the full height. For fixed continuum query endpoints the coupling also works by including their comparisons in the same union bound. For sample endpoints, all order intervals already agree, and the determinant square root is uniformly continuous on the bounded positive differences. Hence in the original window $(0,E)$ the ratio is
$$
                     \sqrt{\det(B-A)/\det E}
$$
up to an error tending to zero, uniformly over the sampled endpoint pairs. The absolute difference of normalized heights and this expression tends to zero. No relative accuracy on a shrinking interval is intended.

To make this a clock for interventions, assume a channel on every immediate comparison and allow optional channels along any other strict comparisons. Add the one-call laboratory and joint final-record rules of the preceding mixer paper. No arbitrary real mixer setting is required for the balanced router there. Pad to $P_N=2^{\lceil\log_2 N\rceil}$ ports. In a binary tree apply $H$ to each current label and a blank. This gives $P_N$ identical signals reduced by $1/\sqrt{P_N}$. Each receiver reverses the tree with its incoming signals and blanks in the unused ports. A sender returning the integer $j$ emits a fixed reference label scaled by $j/(M-1)$, for $0\le j<M$ with $M-1$ a power of two. These source labels exist by dyadic addition and are supplied by the laboratories. With a unit reference, or measuring budget in its units, the received budget is
$$
                   \left(\frac{\sum j}{P_N(M-1)}\right)^2 .
$$
Bin width $1/[2P_N^2(M-1)^2]$ distinguishes the $M$ possibilities of any single sender when the others are fixed. In a schedule shorter than height there is a first prematurely queried receiver. If the labs retain their readings and return and store fresh independent uniform symbols, a missing sender symbol is still uniform conditional on the prefix and the other symbols. At most one choice gives the committed reading. A joint verification of the records detects error with probability at least $1-1/M$. Graph layers give exact simulation at height. Thus at each fixed error tolerance below one, choosing a sufficiently large fixed $M$ recovers the same normalized clock with $O(\log N)$-bit measurements.

The operational resource is sequential **laboratory calls in batches**. Preparing the graph, implementing lossless transformations, reading the budgets and retaining records have their own costs. Nothing requires those costs to be free in a physical implementation. Nor does the existence of a conversion force nature to supply a communication channel. Reversing every order uniformly leaves the undirected comparisons unchanged. The construction does not identify an absolute arrow of time.

## 5. Examples and limits

A countable realization takes pairs of amplitudes in $\mathbb Z[\sqrt2,i,1/2]$, the ordinary squared norm, multiplication by $i$ and the given balanced gates. Its completion supplies the continuum. If only a proper set of ports can be mixed, the dense generation argument can fail. Even with unrestricted choice of ports, two ports alone need not approximate the full group. The extra ports in Section 2 are essential to the argument.

The binary capacity is a genuine assumption. In $\mathbb C^r$, replacing the condition on triples by the existence of $r$ mutually dark signals and a strictly positive overlap bound on $(r+1)$-tuples gives the same proof in complex dimension $r$. The bound follows from $\operatorname{tr}G^2\ge(r+1)^2/r$ for the Gram of $r+1$ unit vectors. Its sharp value for the largest squared overlap is $1/r^2$, achieved by projecting the $r+1$ standard basis vectors onto the sum-zero hyperplane and normalizing. The record then has dimension $r^2$. For $r\ge2$ the same random-word argument works with $2r$ ports split into two groups of $r$. The two square complex Gaussian blocks have densities proportional to $\exp(-\operatorname{tr}Y)$ on the Hermitian cone, and the eigenvalue displacement estimate follows by slicing along the identity direction. In this extension the real dimension is fixed while $N$ increases. The factor for the relative chain clock is $\det(B-A)^{1/r}/\det(E)^{1/r}$ by the same congruence argument. Only at $r=2$ is the cone a nontrivial Lorentz cone in this family. For $r\ge3$ the sum of two independent rank-one signals is singular, whereas in a Lorentz cone a sum of two nonparallel nonzero boundary rays is interior.

The sampled finite network is an approximation to the order of the completed conversion theory. A finite word alphabet generally cannot attain every exact conversion in that completion. Total variation control is claimed for the sampled order only. The spectral-gap theorem supplies an existence constant, so a short numerical run cannot certify that the asymptotic error bound has become small.

## Sources and status

[1] A. Bouland and S. Aaronson, [Generation of universal linear optics by any beam splitter](https://arxiv.org/abs/1310.6718), Physical Review A 89 (2014). The specialized dense-generation argument above is included for clarity.

[2] J. Bourgain and A. Gamburd, [A spectral gap theorem in SU(d)](https://arxiv.org/abs/1108.6264), Journal of the European Mathematical Society 14 (2012). This is the non-elementary input to the logarithmic upper bound.

[3] P. Graczyk and H. Ishi, [Riesz measures and Wishart laws associated to quadratic maps](https://arxiv.org/abs/1107.0147). The Gaussian calculation above is a special case.

[4] B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9), Transactions of the American Mathematical Society (1991). The stronger uniform formulation used here follows from the preceding research note depthshape.md, Theorem A, on de-Poissonizing by arrival times in the sampling window.

**Finite checks.** The companion script review_check.py generated 16,000 sites at 256 letters with 769 comparable pairs in 8,000 disjoint tests. The folded time statistic had empirical distribution-function distance 0.00630 from the uniform target. The first 50 sites also underwent integer-ring comparisons, with no differences from floating-point tests away from the boundary. These check the generator implementation and selected marginals. They cannot establish a bound on the total variation distance of the full order law for these settings.

The reconstruction and the quantitative transfer to the finite order are candidate results for independent checking. No experimental confirmation or priority claim is made.
