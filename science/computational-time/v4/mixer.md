# Two tests on one mixer recover a four-dimensional clock

**Candidate theorem for review.** Take a continuous additive record of operations on real control labels. Two inequalities on the fluctuations of a single scalar under random, lossless mixing suffice to fix the record space, its dimension, its order and a way to sample it. The minimum parallel depth of the intervention processes below then gives the proper-time ratio. The fluctuation tests use only two ports. They require access to the entire class of linear mixers preserving the record, including its statistically invariant randomization.

## 1. Assumptions with no given order

A port holds a label in an unspecified finite-dimensional real vector space $V$. Its continuous record $Q(v)$ takes values in a real space $U$ spanned by the records, of finite dimension $D\ge2$. The blank is $Q(0)=0$. The record of several ports is the sum of the individual records. A linear scalar budget $\ell$ satisfies $b(v)=\ell(Q(v))>0$ for $v\ne0$. Assume balanced mixing is lossless for every pair:
$$
 Q((v+w)/\sqrt2)+Q((v-w)/\sqrt2)=Q(v)+Q(w).                 \tag{1}
$$
Every real linear transformation of two ports preserving the total record on all inputs is called passive. Use the **full** passive group, with its invariant probability (Haar measure). The group is compact by the argument below. For a fixed nonblank pair $v,w$ let
$$
 P(v,w)=\frac{b(\text{first output})}{b(v)+b(w)},\qquad
 F(v,w)=\operatorname{Var} P(v,w).
$$
Here nonblank means at least one label is nonzero. A unit input has budget one. Form two population quantities, minimizing over all unit inputs, allowing repetitions:
$$
 A=\min_v F(v,0),\qquad
 B=\min_{v_1,v_2,v_3}\ \max_{i<j} F(v_i,v_j).
$$
The assumptions on measured fluctuations are
$$
                  1/16<A<1/8,\qquad B>0.                    \tag{2}
$$
The second says that among any three unit labels some pair has a fluctuating share. Compactness and continuity turn the qualitative statement into a strictly positive minimum. No exact variance, dimension, pure-state cone, indecomposability, uniform spacetime density, time parameter or rate of computation is assumed. The interval in (2) was selected to discriminate algebraic possibilities. It is a hypothesis on an ideal device, not an empirical determination. Testing finitely many preparations alone cannot generally certify either minimum.

**Theorem 1.** Subject to the record and full-group assumptions above, (2) is equivalent to the existence of real linear coordinates in which
$$
 V=\mathbb C^2,\qquad U=\operatorname{Herm}_2(\mathbb C),\qquad
 Q(z)=zz^\dagger,\qquad b(z)=z^\dagger z .
$$
In particular the actual minima are $A=1/12$ and $B=1/48$. Every single nonblank contribution lies on an extreme ray of the generated cone. Every total can be made using at most two ports, allowing a blank. The real dimensions of both spaces are four.

## 2. What a general passive group can mix

Taking $w=0$ in (1) and substituting back gives the parallelogram identity. For completeness $Q(-v)=Q(v)$, and $C(v,w)=(Q(v+w)-Q(v-w))/4$ satisfies the midpoint identity in each variable by subtracting two parallelogram identities. This continuous symmetric function vanishes if either input vanishes, so is bilinear, with $Q(v)=C(v,v)$. The budget defines a Euclidean inner product on $V$. Express the record coordinates as $\langle v,M_jv\rangle$ with real symmetric $M_j$, whose span contains the identity. The $M_j$ are linearly independent in output basis coordinates because the image spans $U$.

An $s$-port passive map is orthogonal in the budget norm and commutes with every diagonal repetition of $M_j$ on $s$ copies. Conversely these conditions suffice. This follows by polarizing the preservation of each quadratic form and using orthogonality. The resulting closed subgroup of the orthogonal group has Haar probability.

Decompose $V$ orthogonally into irreducible common invariant subspaces for the $M_j$. Such a decomposition follows by successively splitting invariant spaces, since orthogonal complements are invariant too. Intertwining maps between irreducible pieces are zero or isomorphisms by kernel and range. A symmetric operator commuting with the restricted family on a single irreducible piece $W$ is scalar, by its spectral subspaces. So a nonzero intertwiner $L$ between pieces is a multiple of an isometry, by considering $L^* L$. Identify equivalent pieces with one fixed isometric model for each type, occurring $r$ times.

Here is the needed real division algebra argument. The commutant on $W$ consists of scalar plus skew-symmetric parts since it is closed under transpose. A skew part $X$ satisfies $X^2=-|X|^2 I$, taking the normalized Frobenius norm on operators. By polarization two orthogonal unit skew parts $i,j$ anticommute. Their product $ij$ is another skew unit perpendicular to both. A fourth orthogonal unit would both commute and anticommute with $ij$, which is impossible. Hence the skew space has dimension zero, one or three. With these products and transpose as conjugation the commutant is $\mathbb F=\mathbb R,\mathbb C$ or $\mathbb H$, of real dimension $d=1,2,4$ respectively. Every scalar from it acts by a scaled isometry on $W$.

On $s$ ports, the $sr$ copies of one type can therefore mix by the full group of $\mathbb F$-unitary matrices of size $sr$, independently for different types. Indeed the blocks of an intertwiner are exactly these scalars within a type and zero between inequivalent types. Orthogonality imposes the conjugate-transpose unitary condition. The Haar randomizations of the types are independent by the product structure.

## 3. The blank experiment forces complex scalars

Use a single unit vector in one copy of $W$ with the other copies and the entire second port blank. The first output share is the sum of squared norms in the first $r$ entries of a uniform unit column over $\mathbb F^{2r}$. The law on the real sphere is uniform since the group is transitive by orthonormal completion and preserves the ordinary uniform law. Normalize a standard real Gaussian column to see that the share has beta law with parameters $rd/2,rd/2$. In particular
$$
                       F(v,0)=\frac1{4(rd+1)}.              \tag{3}
$$
The lower bound in (2) forces $rd\le2$ for every type. Two different types are impossible. An equal-budget superposition in the first port across two types gives an average of independent shares of variances at most $1/8$, hence variance at most $1/16$. For a single type with $rd=1$ all first-port inputs have variance $1/8$, excluded by the upper bound.

If $r=2,d=1$, take orthogonal unit vectors in the model space $W$ and put one in each copy of the first port, scaling both by $1/\sqrt2$. The case $\dim W=1$ would make every $M_j$ scalar, violating $D\ge2$. The output share is now the average of two diagonal entries of a random real rank-two orthogonal projection in dimension four. Each of the four entries has variance $1/12$ by (3). They are exchangeable with fixed sum two, so distinct entries have covariance $-1/36$. The average has variance $1/36$, again too small.

Thus $r=1,d=2$. The skew unit defines an orthogonal complex structure on $V$. In compatible complex coordinates the $M_j$ are Hermitian and all passive operations on $s$ ports are ordinary $s$-by-$s$ unitaries on the port index. For every single occupied input the two-port share is now uniform on $[0,1]$. In particular $A=1/12$.

**Alternative without numerical variance cutoffs.** In place of the condition on $A$ one may require for each unit input
$$
           \Pr(P(v,0)\le t)=t^{1+o(1)}\quad(t\downarrow0).
$$
Equation (3) and its beta law force $rd=2$ in each type. Two types give exponent two for an equal superposition by independence. The exceptional two-copy real preparation above has share equal to half the squared Frobenius norm of the top left $2$-by-$2$ block of a Haar orthogonal four-by-four matrix. At every zero of that block the lower left block is orthogonal. Left infinitesimal rotations between the two coordinate planes vary the upper left block in all four directions. It is therefore a submersion near the compact zero set. Smooth positive Haar density in finitely many such charts gives small-share probability comparable to $t^2$, excluding this case. The condition on $B$ is unchanged.

## 4. The paired experiment fixes the dimension

For unit $v,w$, put $c=|\langle v,w\rangle_{\mathbb C}|$. The two-by-two Gram matrix has eigenvalues $1\pm c$. A Haar unit row in this eigenbasis has first squared modulus $U_0$ uniform on $[0,1]$. Consequently
$$
             P(v,w)\ \stackrel{\rm law}=\ (1-c)/2+c U_0,\qquad
             F(v,w)=c^2/12.                                \tag{4}
$$
In complex dimension at least three an orthonormal triple gives $B=0$. In complex dimension one all $M_j$ are scalar, also impossible. In dimension two the Gram matrix $G$ of any three unit inputs has rank at most two, trace three, and hence
$$
 3+2\sum_{i<j}|\langle v_i,v_j\rangle_{\mathbb C}|^2
 =\operatorname{tr}G^2\ge9/2.
$$
Some squared overlap is at least $1/4$, achieved simultaneously for all three pairs by planar real unit vectors separated by $120$ degrees. This proves $B=1/48$. Equivalently, once the blank experiment passes, every nonzero triple of signals can be mixed losslessly so one port is empty. A complex triple in two dimensions is linearly dependent and any unit dependence row extends to a unitary. An orthonormal triple prevents such compression in higher dimension.

It remains possible in principle that the record loses some of the four real Hermitian coordinates. If its forms span a proper subspace containing $I$, there are at most two traceless basis matrices. Diagonalize the first by a unitary, then change the phase of one basis vector to make the off-diagonal entry of the second real. This also covers fewer matrices. All the forms then preserve the real plane of vectors with real coordinates. This contradicts the irreducibility proved in Section 3. Hence the full Hermitian space is seen. The linear map from $zz^\dagger$ to the coordinate values $\operatorname{tr}(M_j zz^\dagger)$ is invertible. This identifies $Q$ as claimed.

Conversely for the full Hermitian record the real commutant of the forms consists of complex scalars. Commuting with diagonal projections gives two real plane blocks, commuting with the real interchange makes them equal, and commuting with the imaginary interchange forces complex linearity. Thus (3) and (4) apply. Spectral decomposition shows that totals are exactly the positive semidefinite matrices, each a sum of at most two records. On a rank-one ray every positive summand vanishes on its orthogonal complement, proving extremality. This completes Theorem 1.

**Why both tests matter.** Full Hermitian records on three complex components pass the blank experiment and fail the paired one. Full real symmetric records on two real components have the independent-pair geometry of a real plane, so any triple has a nonorthogonal pair giving fluctuating output, but the blank variance is $1/8$. Allowing only a subgroup of the true passive group could change these tests. The bounds tolerate imperfect estimation of the two minima if one can certify a margin. They give no automatic guarantee for approximate preservation of the underlying records.

## 5. Finite calibration with a promised model

Here is an explicit route around the continuum of preparations when its size and coverage can be certified. Retain the exact structural assumptions, including (1), and suppose a calibrated $\eta$-net of $M$ points on the entire budget unit sphere is available. Use distance in the budget norm. For each blank input and ordered unit pair on the net, estimate $F$ by the mean of $(P-1/2)^2$ over $R$ independent random settings per preparation. Under the invariant law the mean of $P$ is $1/2$ by output exchange. The actual setting law may have total variation distance at most $\delta$ from Haar, with total variation defined as the supremum over events. Allow the measured share, clipped to $[0,1]$, to differ from its true value by at most $\nu$ on each trial. Form $\widehat A,\widehat B$ by taking the same minima and maxima on the net.

With probability at least $1-\alpha$ both estimates are within
$$
 e=2\eta+\delta/4+\nu+
 \sqrt{\frac{\log(2(M^2+M)/\alpha)}{32R}}                    \tag{5}
$$
of their population values. For fixed mixer settings the share is a squared projection of a unit vector in the two-port space, namely the normalized input after mixing. Replacing the unit inputs by net representatives moves this vector by at most $\eta$ for either type of preparation and changes the squared projection by at most $2\eta$. The function $(P-1/2)^2$ is 1-Lipschitz with range $[0,1/4]$. The bias due to the setting law is at most $\delta/4$. For a mean of the true squared deviations, Hoeffding's inequality gives the two-sided tail $2\exp(-32R h^2)$ at tolerance $h$. Take a union bound. Bounded readout errors add at most $\nu$. Minima and maxima preserve a uniform error bound, and every optimizing tuple can be approximated on the net. This proves (5). Reuse of settings across different preparations is allowed.

A certificate for (2) is
$$
        1/16+e<\widehat A<1/8-e,\qquad \widehat B>e.
$$
For a true complex two-component system this certificate holds on the stated confidence event whenever $e<1/96$. The net may be very large, and certifying that no hidden preparations or transformations exist remains a substantial external premise. No finite set of uncontrolled observations verifies this premise. Small perturbations that destroy an exact symmetry can change the passive group discontinuously.

### Random preparations avoid the net

Assume additionally that one can independently draw real unit labels isotropically in the budget norm. This may be done with isotropic Gaussian labels and normalization. The following more economical protocol assumes exact preparation, exact readout and independent Haar settings. Write $m=\dim_{\mathbb R}V$ and let $a=\mathbb E_v F(v,0),\ b_*=\mathbb E_{v,w}F(v,w)$ for independent unit labels. There is an exact identity **before imposing either test**:
$$
                       a+m b_*=\tfrac14.                    \tag{5a}
$$
For a short proof, give the first input fraction $p$ of the total budget and the second $1-p$. Average squared deviation from half over the random labels and the mixer. Conditional on the mixer the deviation itself has the form
$$
 p L(v)+(1-p)R(w)+2\sqrt{p(1-p)}\,C(v,w),
$$
where $L,R$ are centered by subtracting half from the respective blank-experiment shares, and $C$ is bilinear. Mixed odd terms vanish by sign symmetry. Thus the averaged square is a quadratic in $p$, with endpoint values $a$ by input interchange and midpoint $b_*$. It is $b_*+(a-b_*)(2p-1)^2$. For $p$ independent beta $(m/2,m/2)$ the joint input is uniform on the sphere in $2m$ real dimensions, so orthogonality gives output share variance $1/[4(m+1)]$ while $\mathbb E(2p-1)^2=1/(m+1)$. Substitution proves (5a).

If $|a-1/12|,|b_*-1/24|<1/192$, the integer $m=(1/4-a)/b_*$ is strictly between three and five, so it is four. This determines the input dimension. The remaining question is whether the permitted mixers see it as two complex components. 

There is only one competing law for the mixing of budgets left by these two mean tests. Here are the details. In real dimension four, a complex irreducible piece must occupy all four dimensions. In one complex dimension Hermitian forms would all be scalar, violating real irreducibility. A quaternionic irreducible is impossible here, since in one quaternionic dimension all selfadjoint linear operators commuting with the scalar action are real scalars. For the latter assertion identify a unit vector and its quaternionic multiples with $\mathbb H$. The commuting operators are opposite-side multiplications, whose adjoint is conjugation. Higher-dimensional modules would require more real dimensions, by splitting off the quaternionic line of a unit vector and its invariant orthogonal complement.

It remains to check real types. A type of total real dimension $p$ receives mean squared budget fraction $p(p+2)/24$ from a uniform unit label by the sphere fourth moments. Contributions to $a$ therefore add with these weights, since conditional on the label the different types mix independently with mean share one half. Count in units of $1/192$.

- An irreducible real type occurring once contributes $p(p+2)$ units. A repeated scalar type with $p$ copies contributes $2p(p+2)/(p+1)$ units by (3).
- The only other repetition is a real plane occurring twice. Write the unit label as a real two-by-two array $Z$ with sum of squared entries one, and $T=Z^\mathsf{T}Z$. The share is the trace of a uniformly random rank-two projection against $T$ padded with zeros. Diagonalizing $T$ and using the covariance in Section 3 gives $F=(4\operatorname{tr} T^2-1)/36$. Now $\mathbb E(\det Z)^2=2/24$ by sign symmetry and the sphere moments, so $\mathbb E\operatorname{tr}T^2=5/6$ and $a=7/108$. These sphere moments follow by normalizing independent Gaussians, or by the beta law for the squared mass on a subspace.
- A single four-dimensional real irreducible gives 24 units. A real three-dimensional piece plus a line gives 18. Two inequivalent real planes give 16. All remaining combinations of planes and scalar types give at most 14 since each scalar coordinate contributes at most three and a single plane contributes eight. Thus only the two inequivalent planes satisfy $15<192a<17$ among real types.

More precisely this last possibility specifies a unique **mixing law on budgets**, even if the recorded forms do not span the entire direct sum. For the two inequivalent planes let $u$ be the budget fraction in the first. It is uniform on $[0,1]$ for a uniform unit input. The two real mixers act independently, so
$$
 F(v,0)=\frac{u^2+(1-u)^2}{8},\qquad
 F(v,0)-\frac1{12}=\frac{(u-1/2)^2}4-\frac1{48}.
$$
At $|u-1/2|\le1/\sqrt{24}$, the deviation from $1/12$ has magnitude at least $1/96$. This set has probability $1/\sqrt6$. By contrast the complex system has zero deviation at every input.

**A specified finite decision procedure.** For each of $a,b_*$ use 120,000 independent trials with fresh inputs and settings and the statistic $(P-1/2)^2$. Require the sample means to be within strictly $1/384$ of $1/12,1/24$ respectively. Also take 48 independent unit inputs and for each estimate its blank variance by the same statistic with 24,576 fresh settings, requiring each estimate to be within strictly $1/192$ of $1/12$. Accept only if all requirements hold. Under the structural and sampling promises, for every allowed device the probability of a wrong classification is bounded by
$$
 4e^{-32\cdot120000/384^2}
 +96e^{-32\cdot24576/192^2}
 +e^{-48/\sqrt6}<5.6\times 10^{-8} .
$$
The first two terms control the stated sampling tolerances by Hoeffding's inequality. If the means pass within their tolerances then $m=4$. For an incorrect model of that dimension, the last term bounds missing every direction in the preceding bad set. A correct model has $F(v,0)=1/12$ and the two exact target means by (5a), so only the sampling terms are needed. This is a uniform frequentist error bound conditional on the promises. It cannot be read as a posterior probability about nature.

**Numerical control.** Implement the two real planes by concatenating their full symmetric records. The output dimension is six. The script calibration_check.py runs both models. For concentration see W. Hoeffding, [Probability inequalities for sums of bounded random variables](https://doi.org/10.1080/01621459.1963.10500830).

## 6. The mixer also generates the sites and the order

A two-record total $X$ has the form $AA^\dagger$ for a two-column amplitude matrix $A$. To test if $X$ is obtainable from $Y$, append two blanks to the preparation of $Y$ and ask whether lossless mixing can produce the specified two labels of $X$ in the first two outputs, leaving two residual labels. This is a reachability question about the allowed transformations.

**Theorem 2.** The test succeeds exactly when $Y-X$ is positive semidefinite. If in addition the remainder cannot be compressed to one signal, the difference is positive definite. From a fixed total $E$ not compressible to one signal, make a random site by appending two blanks, applying Haar four-port mixing and taking the first two output records together. The law is exactly affine-uniform in $0<X<E$. No independently chosen spacetime sampling measure is needed.

**Proof.** Conservation proves necessity. For sufficiency, factor the desired remainder by two columns and concatenate. Any two row matrices with equal row Gram matrix differ by right multiplication by a unitary. The map carrying corresponding rows to each other preserves all inner products on their span and extends by orthonormal completion. Reachability follows even when the total is singular. Rank two is precisely incompressibility to one output. Four-port unitaries here can be built from two-port ones. Eliminate entries of a column by successive two-coordinate unitary rotations and iterate on the orthogonal complement. Randomization must have the joint Haar law, which a single arbitrary short sequence of independent random gates need not realize.

For the sampling statement let $G=[G_1\ G_2]$ have independent standard complex Gaussian entries, with two square blocks of size two. Write $X=G_1G_1^\dagger$, $Y=G_2G_2^\dagger$ and $S=X+Y$. Each block square has density proportional to $e^{-\operatorname{tr}X}$ on the positive cone. Indeed the Gaussian Laplace transform at positive $H$ is $\det(I+H)^{-2}$. For the claimed density use the congruence by $(I+H)^{-1/2}$, whose real Jacobian on Hermitian matrices is the same determinant power by diagonalizing $H+I$. Uniqueness of Laplace transforms gives the assertion.

Change variables from $X,Y$ to $S,X$. The joint density is proportional to $e^{-\operatorname{tr} S}$ on $0<X<S$. Thus $S^{-1/2}XS^{-1/2}$ is affine-uniform in the unit interval. Independently, by right unitary invariance, $S^{-1/2}G$ has the unique invariant probability on matrices with two orthonormal rows. That is exactly the law obtained by multiplying any such matrix by a Haar four-port unitary. The first two columns give the stated unit-interval sample. Multiplying the rows by $E^{1/2}$ transports it by an invertible linear congruence to the required law for **every** $E>0$. A rank-one total instead gives a beta $(2,2)$ share along its ray by the squared moduli of a single complex unit row. This boundary case is excluded.

## 7. From active interventions to proper time

Use the strict reachability test to call $X$ a predecessor of $Y$. Draw sites independently by the mixer of Theorem 2. Add one law for interventions. Each laboratory receives the parity of all its predecessors' returned bits, then may return any bit. Each is called once and may retain private records for a joint final check. A parallel batch must commit all lab inputs before learning any output from that batch. Other processing is free. Schedules are classical and adaptive, and private quantum memory is allowed.

Write $R_N(a,b)$ for the minimum number of batches on sites strictly between $a$ and $b$, with worst-case global error below one half. This is exactly the largest chain cardinality there. Layering by longest chains realizes that many batches. For the converse let each lab privately store its received bit and return a fresh fair bit which it also stores. On a schedule shorter than the height, some site must be called with a predecessor's bit still unseen. At the first such batch the bit is independent and fair given all information used to commit the inputs. The final records violate at least one parity equation with probability at least one half. Ideal records never do. This also handles adaptive schedules.

In real output coordinates write
$$
 X=\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix}.
$$
The allowed totals satisfy $t\ge\sqrt{x^2+y^2+z^2}$ and $\det X=t^2-x^2-y^2-z^2$. For every strict subinterval of the full sample, almost surely,
$$
       \frac{R_N(a,b)}{R_N(0,E)}
       \longrightarrow
       \sqrt{\frac{\det(b-a)}{\det E}}.                     \tag{6}
$$
For a direct reduction, use the longest-chain shape result in prior/depthshape.md, Theorem A, and de-Poissonize by taking the arrival intensities of the independent samples in the window. Its positive deterministic homogeneous limit is invariant under all volume-preserving order transformations of the cone by the Poisson law. The congruence by $(\det X)^{1/4} X^{-1/2}$ has determinant one on the amplitude space over the complex field and preserves real record volume. It sends $X>0$ to $\sqrt{\det X} I$. Thus the limit is proportional to $\sqrt{\det X}$ and the constant cancels. The shape result gives uniform absolute convergence of the ratios. For the stronger extension to any fixed error strictly below one, see prior/processes.md, Theorem 3. The fixed-error result is unnecessary for (6) at the stated threshold.

**Scope.** The generator of events, comparison test and clock require no input metric on an event space. Independent random settings, the full group of allowed linear transformations, the choice of record conservation, and a rule connecting reachability to mandatory information transfer supply substantial structure. Static reachability has no intrinsic sense of which end is the future. Passing from an order to dynamics, explaining the experience of passage, and demonstrating that physical clocks realize this scheme remain open. Counting interventions does not measure the complexity of predicting a final state.

## 8. Lossless routing gives the same clock without parity

A stronger construction makes the mixer perform the communication itself. It yields a finite precision statement. One can drop the prescribed parity rule entirely. Retain the independent interventions, the classical batch protocol, the one call per site and the final verification of private records from Section 7.

On $N\ge2$ sites, connect any directed graph whose edges are strict reachability pairs and which contains every cover. A cover $j\to i$ means no other sampled site is strictly between $j$ and $i$. This choice is precisely what keeps the transitive closure equal to the observed order. Indeed in a finite order each strict pair is linked by a sequence of covers, and an omitted cover has no replacement path. No assumption on which additional transitive edges carry signals is necessary.

**Device.** A lab receives one scalar reading in a finite alphabet. It returns a classical symbol $k_j\in\{0,\ldots,M-1\}$, $M\ge2$, encoded as a label $x_j u_j$ where $x_j=k_j/(M-1)$ and $u_j$ is a fixed public unit amplitude. Split the signal into $N$ ports by unitary mixing with blanks. Route a distinct output to each successor joined by an edge. The receiving mixer combines the incoming signals, padded by blanks to $N$, into one monitored output. Unused outputs remain unobserved. Measure the budget of the monitored port and send its bin index to the lab. This classical measurement and the laboratory preparations are extra operations. The two mixing stages themselves preserve their respective total records. Splitting an amplitude shares a fixed budget among ports.

Let $a_{ij}$ denote the sender's amplitude coefficient on the wire $j\to i$, and $b_{ij}$ the receiver's corresponding row coefficient. The monitored budget is
$$
 y_i=\left\|\sum_{j\to i}b_{ij}a_{ij}x_j u_j\right\|^2,
 \qquad 0\le y_i\le N.                                     \tag{7}
$$
The bound follows from conservation, or Cauchy–Schwarz and the unit receiver row. Settings are fixed and public before laboratory returns are chosen. Quantization sends $\lfloor y_i/\delta\rfloor$. Unitary mixing of the port index is available by Sections 3 and 6.

**Theorem 3.** Let $H$ be the height of this graph. Define error as the supremum of the trace distance of final private states over laboratory strategies, allowing prearranged entanglement but no communication except through the specified ports. There are two realizations.

1. Use a common unit $u$ and identical real coefficients $1/\sqrt N$ for every used splitter and combiner entry. With $\delta=1/[2N^2(M-1)^2]$, the least number of batches at any error $\epsilon<1-1/M$ equals $H$.
2. Instead choose independently at each sender and receiver a Haar unitary of size $N$ and allow arbitrary unit directions $u_j$. Use $\delta=1/[16N^6(M-1)^2]$. With probability at least $1-(1+6\log N)/N^2$ over the public settings, the least number of batches at any error $\epsilon<1-2/M$ equals $H$. The conclusion holds for every strict order subinterval simultaneously, keeping the same mixers and returning zero outside the subinterval.

Thus for each fixed $\epsilon<1$ one can choose a constant $M$ and use $O(\log N)$ bits for a scalar detector. Once the communication graph is specified, only the per-site preparation and binned input need be exposed to the lab. The balanced realization at $\epsilon<1/2$ takes only a single bit back from each lab.

**Proof.** Use fresh uniform private symbols as returns and retain both the received bin and the returned symbol at every site. Given all retained symbols a joint verifier can recompute the prescribed readings. In the ideal device these records always agree. On any shorter schedule there must be a first batch that commits a receiver input without having obtained a required sender return. Choose one such edge by a fixed tie rule at that prefix. Conditional on the information at this time, the missing symbol remains uniform and independent even given every other fresh symbol. One may imagine all symbols drawn privately in advance. Never condition on the simulator's subsequent adaptive choices. If changing the missing symbol with all others fixed allows at most $l$ values to give a specified bin, transcript acceptance is at most $l/M$. A single final classical test therefore witnesses trace distance at least $1-l/M$. The exact simulation in $H$ batches uses graph layers and computes the known expression from previously returned symbols. This proves both bounds once the multiplicities are established.

For equal splitting take the first column and first row to be normalized constant vectors, which can be completed to orthogonal matrices. Equation (7) becomes
$$
                     y_i=\left(\frac{\sum_{j\to i} k_j}{N(M-1)}\right)^2.
$$
Distinct nonnegative integer sums produce values separated by at least $1/[N^2(M-1)^2]$. Each varying symbol therefore reaches a distinct bin, giving $l=1$.

For arbitrary mixers each individual variable $x_j$ appears in a quadratic with leading coefficient $\alpha_{ij}=|b_{ij}a_{ij}|^2$ irrespective of the other contributions. For a quadratic with positive leading coefficient $\alpha$, the inverse image of an interval of width $\delta$ consists of at most two intervals of total length at most $2\sqrt{\delta/\alpha}$. Complete the square to see this, including the case when the interval contains the minimum. If $\alpha\ge N^{-6}$ each component has length at most $1/[2(M-1)]$, so can contain at most one grid point. This proves $l\le2$.

The two squared moduli on a fixed wire are independent beta $(1,N-1)$ variables $X,Y$ by unitary invariance. Their densities are at most $N-1$. Integrating separately over $X\le t$ and $X>t$ gives
$$
 \Pr(XY\le t)\le (N-1)t+(N-1)^2t\log(1/t),\qquad 0<t<1.
$$
Use $t=N^{-6}$ and a union bound over at most $N^2$ wires. Independence of distinct wires is unnecessary. In an interval each retained cover is an original cover since any intermediate site would be retained. All multiplicity bounds are uniform in the other symbols, so setting exterior returns to zero proves the simultaneous assertion.

**Consequence.** The failure bounds are summable in $N$. By the first Borel–Cantelli lemma, almost surely the random routing realization eventually agrees exactly with height for every interval, for $M$ chosen with $\epsilon<1-2/M$. Combining with Section 7 proves (6) for either routing construction. For a fixed public mixer realization, the precise real numbers are only needed to specify finite input-output tables. A continuous setting idealization and the cost of constructing those tables lie outside the batch count.

**A precision limit.** For a complete layer of $p$ senders and $q$ receivers,
$$
 \sum_{ij}\sqrt{\alpha_{ij}}\le
 \left(\sum_{ij}|a_{ij}|^2\right)^{1/2}
 \left(\sum_{ij}|b_{ij}|^2\right)^{1/2}\le\sqrt{pq}.
$$
Thus some edge has $\alpha_{ij}\le1/(pq)$. If its sender alone is active and all others are blank, the greatest observed budget at that receiver is at most $1/(pq)$. A bin starting at zero and wider than this cannot register that edge in isolation. Two equally sized layers are realizable in a Lorentz interval by placing points in two small spacelike clusters around strictly separated centers. This bounds the resolution needed for universal individual-edge detection in this architecture. It is not a lower bound for every possible clock or for height detection alone.

**Remaining physical assumption.** A passive network can implement a clock using only reachability wiring, scalar measurements and unconstrained fresh choices. The proof does not cause a physical wire to appear whenever a resource conversion is possible. The premise that every cover carries a channel needs separate justification. If an arbitrary edge may be omitted, even a chain can be cut in two. Geometry alone cannot guarantee the required interventions or measurement precision.

## 9. Literature and checks

The inverse criterion combines standard ingredients. No claim of priority or experimental confirmation is made. The file mixer_check.py checks share laws, angular and radial statistics and pair comparability.

- P. Graczyk and H. Ishi, [Riesz measures and Wishart laws associated to quadratic maps](https://arxiv.org/abs/1107.0147).
- B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9).
- K. Życzkowski and H.-J. Sommers, [Truncations of random unitary matrices](https://arxiv.org/abs/chao-dyn/9910032).
