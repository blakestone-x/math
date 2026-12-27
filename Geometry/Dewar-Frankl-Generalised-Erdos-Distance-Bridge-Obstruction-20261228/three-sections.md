# Three section sizes suffice for bounded blocks of arbitrary prime powers

**Alternative direct proof candidate for independent review · 27 December 2026**

## 1. Statement and inputs

Fix $D\ge1$ and $0<\epsilon,\delta<1$. Let $Q\le m^{1-\epsilon}$ and partition the prime divisors of $Q$ into blocks of at most $D$ primes. For each block $B$ let $Q_B$ be its part of $Q$, keeping **all** the prime powers. Impose any nonempty mask $S_B$ of Gaussian residues modulo $Q_B$. In the Gaussian integer square $[0,m)^2$ keep any set $P$ of $n\ge2$ sites satisfying all the masks, of size at least $\delta$ times the number of all such sites. We obtain
$$
          \sum_{x\in P}D_x(P)\gg_{D,\epsilon,\delta}
                         \frac{n^2}{\sqrt{\log(2n)}} ,                       \tag{1}
$$
where $D_x(P)$ counts positive distances into $P$. The exponents, the number of blocks and the ratios of the primes are unrestricted.

Use [Arbitrary powers §§1–3](two-powers.md), abbreviated TP, with its references to [CP](pin-scales/crt-pins.md) and [RB](pin-scales/regular-crt.md) for the setup. We give a different proof of the comparison sum. In one block, attach a finite list of integers to each allowed point, determined by the sizes of successive sections of the mask. The lists for any two of $x,y,z$ recover the order changes of a successful rotation up to errors whose contributions decay exponentially. The same lists on $x,y$ also separate the two input orders. The proof uses three points throughout the local estimate.

Here are the details of the setup we use. Put $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta$, and take $H_0$ large at the end. In a block suppress its subscript, let $l=\min B$, and let $d=|S\triangle H|/|S|\le1$ for a closest additive coset $H$. Blocks with $l\le H_0$ are exceptional. Among the others call $d\le l^{-1/100}$ near and the rest far. Use the tests of TP §2. Their product $\Omega$ satisfies $\Omega\gg 1/\sqrt{\log(2n)}$, and $\gg\Omega n^2$ nonzero ordered arms pass. Group by pin, radius and split orders above $X$, with bounded multiplicity at each pin and radius.

In a nonidentity comparison $z=x+u(y-x)$ let $q$ be the norm of the reduced denominator of the Gaussian rational rotation $u$. For $q\le M^{1/2}$ the upper bound per rotation is a common $O(\Omega n^2)$ times a product of block costs and integrality factors at bounded split primes outside $Q$. Use the weight of TP (3) with $0<\lambda\le1/8$. In one block the raw probability uses independent uniform lifts $x,y$ of $S$ and requires $z$ integral and in the lift of $S$. A changed near block requires an outlier, meaning at least one of $x,y,z$ outside $H$. Indeed the tests fix the selected order if both arms lie in $H$ and a change above $X$ is already excluded. The cost at a changed block is bounded by the raw probability with this condition when applicable, multiplied by $t^\lambda$ from TP (2), and by $1+O_D(1/l)$ in near blocks only. We recall $t$ more explicitly below.

At each split prime record the **signed change**, the valuation of $u$ on one designated side. The other side has the opposite valuation. For every nonzero vector of signed changes in a block take just one rotation maximizing the weighted local cost under consideration. This selection is from the finite list of moderate rotations. No compatibility across blocks is required for an upper bound. For a zero vector take one maximum separately. Indeed given the signed changes in every block and at bounded split primes outside $Q$, the ideal of $u$ is determined, giving at most four choices by Gaussian units. Thus the global sum is bounded by four times the product of the local sums, allowing the global factor $4^\lambda$ in TP (3). The bounded primes outside $Q$ sum geometrically. We prove the needed local bounds for **any** list with at most one rotation per nonzero signed vector.

## 2. Labels from successive sections

There are $h\le 2D$ prime ideal coordinates of the block. In an arbitrary fixed order let their local integral rings be $G_1,\ldots,G_h$, each with Haar measure one. Write $\mu$ for product measure. We identify a mask with its full lift to these coordinates, and use $\mu(S)$ for its measure. All masks in this proof are finite unions of residue classes.

For any such set $F$ construct labels as follows. Start with $F_{\varnothing}=F$. Given a prefix $(m_1,\ldots,m_{j-1})$ the corresponding set lives on coordinates $j,\ldots,h$. For each remaining tail $(x_{j+1},\ldots,x_h)$ measure its section in $G_j$, obtaining $d_j$. The tails for which
$$
                         e^{-m_j-1}<d_j\le e^{-m_j}
$$
form the next set $F_{m_1,\ldots,m_j}$. Ignore tails of zero measure in the section. Thus every point of $F$ has a unique label $m=(m_1,\ldots,m_h)$ of nonnegative integers, obtained in order using the successive tails of that point. At the last step a nonempty set on zero coordinates is a single atom of mass one. Define
$$
               w_F(m)=e^{-\sum_j m_j}1_{\{F_m\ne\varnothing\}},
           \qquad \sum_m w_F(m)\le e^h\mu(F).                              \tag{2}
$$
Indeed the sum over children of $e^{-m_j}$ times child measure is at most $e$ times the parent measure. Iteration proves (2). All these partitions still depend only on the original digits in the coordinates they retain.

For a rotation $u$ write $a,b$ as in TP §3. In coordinate $j$ with ideal $\mathfrak p$ they have entries
$$
 a_j=\operatorname{ord}_{\mathfrak p}(u)\log N\mathfrak p,\qquad
 b_j=\min(\operatorname{ord}_{\mathfrak p}(1-u),
                    \operatorname{ord}_{\mathfrak p}(Q_B))\log N\mathfrak p.
$$
At a changed split prime the two entries are $(J,-J)$ for $a$, $(0,-J)$ for $b$, in the order contracted then expanded, where $J=i\log p$ for some integer $i\ge1$. At unchanged primes $a=0,b\ge0$. Thus $\sum_j a_j=0$ and $\sum_j b_j=-\log t$ with $t=q_B/T_B$, where $q_B$ is the part of $q$ in this block and $T_B$ is the kernel size of $1-u$ on the unchanged coordinates. The inequality $\prod_B T_B\le4q$ is the reason for the global weight above.

## 3. The weighted three-point bound

Let $F_A,F_B,F_C\subseteq S$ be fixed submasks for $x,y,z$, respectively. Here $A,B,C$ as subscripts denote points, with the block understood. Write $E_u(F_A,F_B,F_C)$ for the event that $x,y,z=x+u(y-x)$ belong to the specified lifts. Let $f_J=\mu(F_J)/\mu(S)$ for $J=A,B,C$. For any $0<\rho\le1/3$ and any list as in §1,
$$
 \boxed{\displaystyle
     \sum_u t^\rho \Pr(E_u(F_A,F_B,F_C))
          \ll_{D,\rho} f_A^{1-\rho} f_B^{1-\rho} f_C^{2\rho}.}              \tag{3}
$$

To prove it, first integrate on unrestricted integral inputs with the three membership indicators. We will divide by $\mu(S)^2$ at the end. Specify the three label vectors $m_A,m_B,m_C$ in their respective sets from §2. In one coordinate suppress the index $j$. Success in the three sections has integral at most the minimum of
$$
          e^{-m_A-m_B},\qquad e^{a-m_A-m_C},\qquad e^{b-m_B-m_C}.             \tag{4}
$$
The first bound drops the output. For the second, change from $y$ to $z$ at fixed $x$. The absolute value of the multiplier is $e^{-a}$. For the third, change from $x$ to $z$ at fixed $y$. When the truncation in $b$ is active, $u$ is a unit and the output is determined by $y$ through the full precision. At worst its section has one allowed residue of measure $(N\mathfrak p)^{-\operatorname{ord}_{\mathfrak p}(Q_B)}$ or more whenever it is nonempty, so the truncated upper bound still holds.

These estimates apply recursively. With the tails fixed, a nonempty integrand requires that the tails of the three points lie in the next three sets defined by the specified label prefixes. Integrate the first coordinate by (4) and retain those tail indicators and the remaining label requirements. The later output coordinates use only the later inputs. Continue to the last coordinate. Thus the upper bound is the product of the minima in (4), restricted to nonempty final labels.

In each coordinate use weights $1-2\rho,\rho,\rho$ on the three logarithms in (4). The weighted mean exceeds their minimum by at least $\rho$ times their range. In particular there is a saving
$$
 \exp\left(-\rho\max\big(
       |m_C-m_B-a|,\ |m_C-m_A-b|\big)\right).                                \tag{5}
$$
After multiplying over the coordinates, the determinant factor in the weighted mean is $t^{-\rho}$ and cancels the weight. The remaining bound before (5) is
$$
              (w_Aw_B)^{1-2\rho}(w_Aw_C)^\rho(w_Bw_C)^\rho ,                \tag{6}
$$
where $w_J=w_{F_J}(m_J)$.

Fix the two integer error vectors, using floors coordinatewise,
$$
      \xi=m_C-m_B-\lfloor a\rfloor,\qquad
      \eta=m_C-m_A-\lfloor b\rfloor .
$$
For these errors **any pair of labels determines the entire term** in the summation of (6).

* The $B,C$ labels give $\lfloor a\rfloor$, whose negative entries identify each expanded side and the magnitude of the change.
* The $A,C$ labels give $\lfloor b\rfloor$, whose negative entries give the same information.
* The $A,B$ labels give $\lfloor a\rfloor-\lfloor b\rfloor$. Its positive entries identify exactly the contracted sides and their magnitudes.

In each case $\log p\ge\log 5>1$ on a split prime, so the floor recovers the integer magnitude from that side uniquely. The signed vector determines the chosen representative, which determines $a,b$ and then the missing labels. The use of the **same submasks for every rotation** in (3) is important.

Apply Hölder to (6) with these weights. By the three injectivities its sum at fixed errors is at most
$$
       \left(\sum w_A\right)^{1-\rho}
       \left(\sum w_B\right)^{1-\rho}
       \left(\sum w_C\right)^{2\rho}.
$$
The product of (5) is bounded by $e^{\rho h}\exp(-\rho\sum_j\max(|\xi_j|,|\eta_j|))$. Summing the errors costs a constant depending only on $D,\rho$. Equation (2) and division by $\mu(S)^2$ prove (3).

We will also use the following tail bound for $\rho=1/3$. For $F_A=F_B=F_C=S$, the sum in (3) restricted to events with either absolute error in (5) at least $K$ in any coordinate is
$$
                                O_D(e^{-K/4}).                              \tag{7}
$$
Indeed extract this factor from (5) and sum as above with exponent $1/12$ left in the decay. The Hölder weights stay unchanged.

## 4. Distinct input orders and the unused mass

For this section suppose $l>H_0$ and work with raw success on $S$ without outlier requirements. Use only a sublist with
$$
                        l^{-1/100}\le t\le l^{1/100}.                       \tag{8}
$$
Write $Z$ for the sum of its unweighted success probabilities. By (7), deleting successes with an error at least $(\log l)/10$ in (5) costs in total
$$
                 O_D(l^{-1/40+1/300})=O_D(l^{-1/50})                        \tag{9}
$$
in unweighted units. For every remaining success,
$$
                  |(m_A-m_B)_j-(a_j-b_j)|<(\log l)/5                        \tag{10}
$$
on each ideal coordinate. All three labels here are from the same full set $S$. On each changed split prime $a-b$ has entries $(i\log p,0)$ in some order, and on unchanged split primes the two entries are equal and nonpositive. The equality follows from the reciprocal multipliers, and also holds after truncation.

It follows that the remaining events on the same ordered inputs are disjoint, since (10) recovers the signed vector. Moreover none can occur on reversed inputs to another remaining event, including itself. In fact at a prime changed by the first, the second would need a vector within $2(\log l)/5$ coordinatewise of $(-i\log p,0)$. A changed prime has no negative entry, while an unchanged prime has equal entries, whose errors could not both be below this threshold. These alternatives exhaust the possibilities. Thus the union of the surviving events and their reversals has probability at least $2Z-O_D(l^{-1/50})$.

We can include one generic unchanged rotation, meaning one for which $u,1-u$ are units throughout the block. Indeed the proof of (3) and (7) admits a single additional representative with zero signed vector. For this rotation $a=b=0$, $t=1$, and (10) after the same deletion implies that all the absolute label differences are less than $(\log l)/5$. Thus its surviving event is disjoint from each of the surviving changed events in **both** input orders. We use the generic event in only one order. Consequently
$$
   Z\le\tfrac12+O_D(l^{-1/50}),\qquad
   \Pr(\text{generic unchanged success})\le1-2Z+O_D(l^{-1/50}).               \tag{11}
$$
The second estimate holds uniformly over the generic unchanged rotations, since we may choose any one of them for this argument.

## 5. The cost of outliers

The following bounds concern the selected list of changed rotations. All input and output restrictions used with (3) are unions of classes in the block. For any $0<\rho\le 1/3$, changes with at least two outliers have total cost, weighted by $t^\rho$, at most
$$
                       O_{D,\rho}(d^{1+\rho}).                              \tag{12}
$$
Indeed in (3) fixing both inputs to be outliers gives $d^{2-2\rho}$, and fixing an input and the output gives $d^{1+\rho}$. A union bound suffices. The comparison $2-2\rho\ge 1+\rho$ holds in this range.

Changes with at most one outlier have total weighted cost
$$
                      O_D(b_* l^{-1+\rho}),\qquad
  b_*=\begin{cases}d&\text{near},\\1&\text{far}.\end{cases}                 \tag{13}
$$
In near blocks zero outliers are forbidden. To verify (13), first consider one outlier and fix it. When it is $x$, extend the two inside restrictions to $H$ and vary $y$ uniformly in $H$. When it is $y$, vary $x$ instead. At a changed prime the multiplier in that variation is $u$ or $1-u$. In both cases one projection expands by $p^i$. The projected subgroup of the coset in the full local lift is open in $\mathbb Z_p$, so the projection of the varied point is uniform on a coset of $p^a\mathbb Z_p$ for some $a\ge0$. Its image hits a prescribed coset of that same subgroup with probability at most $p^{-i}$. The coset splits across rational primes by the Chinese remainder theorem, so the combined bound is $1/q_B$. Extension costs at most a factor $(1+d)^2$, and the outlier has mass at most $d$. For a sole outlier $z$, interchange $y,z$ by the volume-preserving map $(x,y)\mapsto(x,z)$ and use $u^{-1}$. In a far block with no outliers fix $x$ and use the first estimate without an outlier factor. Since $t\le q_B$, summing over signed changes with exponent $-1+\rho$ gives (13), with uniform constant for $\rho\le1/3$.

## 6. Summing the block costs

An exceptional block costs $O_{D,\lambda}(1)$ by (3) on the full mask and the trivial unchanged bound. There are boundedly many exceptional blocks. In the others use the following unchanged estimates from TP §§2–3, CP §2 and RB §3.

* If $1-u$ is a unit throughout the block, the raw success is at most $1-cd$ for an absolute $c>0$ by the additive energy estimate for the whole finite group. This case also admits (11) in a far block.
* With a singularity the adjusted raw cost is at most $l^{-2\lambda}$, since at odd unchanged primes both split sides are singular together, or the residue degree is two.
* In a near block the two preceding bounds may be multiplied by $1+O_D(1/l)$ for test normalization. There is also the bound $1+O_D(d/l+l^{-2})$ in either case by retaining the tests alone.

We take a maximum for the unchanged cost. All choices of $d_0,\lambda,H_0$ below may depend on $D$ and the sieve parameters.

**Far blocks.** For $t<l^{-1/100}$ the total changed cost is $o(d)$ as $l$ tends to infinity at fixed $\lambda$. In (12) use $\rho=\lambda/2$ and the extra factor $t^{\lambda/2}\le l^{-\lambda/200}$. Use (13) at $\lambda$ and $d>l^{-1/100}$. For $d\ge d_0>0$ the cost for $t>l^{1/100}$ is also $o(d)$ by (3) with $\rho=1/3$ and $\lambda\le1/8$. For the remaining terms use $Z$ from (8). Hölder and (3) at $1/3$ give
$$
             \sum_{(8)} t^\lambda\Pr(E_u)
                   \le Z^{1-3\lambda} C_D^{3\lambda}
                   \le Z+O_D(\lambda).                                     \tag{14}
$$
Here $E_u=E_u(S,S,S)$ and the last inequality is uniform for bounded $Z\ge0$, since $z^\alpha|\log z|$ is bounded on $0<z\le1$ for $\alpha\ge5/8$.

For $l^{-1/100}<d<d_0$ instead charge **all** terms with $t>1$ using (12)–(13) at $1/3$. This costs $O_D(d^{4/3}+l^{-2/3})$, with constant independent of $\lambda$. Use the sublist $l^{-1/100}\le t\le1$ for $Z$ and (11). These terms cost at most $Z$ because their weights are at most one.

For either choice of sublist the generic unchanged cost is at most $1-\max(cd,2Z)+O_D(l^{-1/50})$. Adding $Z$ leaves a gap of at least $cd/2$ before errors. The singular alternative leaves a fixed gap for large $l$ by the first part of (11). First take $d_0$ small enough to absorb the $O_D(d^{4/3})$ term for $d<d_0$, then $\lambda$ small enough to absorb the error in (14) for $d\ge d_0$, and finally $H_0$ large. All remaining errors are $o(d)$, since $l^{-1/50}=o(d)$ on far blocks. Their total block costs are thus at most one.

**Near blocks.** By (12)–(13) at $\lambda$, the sum of changed costs including their normalization is
$$
                 O_{D,\lambda}(d^{1+\lambda}+d l^{-1+\lambda})
                     =O_{D,\lambda}(d l^{-\lambda/100}).
$$
If $d\ge l^{-1+\lambda/200}$ the $O_D(1/l)$ normalization error is $o(d)$, and the unchanged saving absorbs the changed terms. Otherwise use the test-only unchanged bound. The total is then $1+O_{D,\lambda}(l^{-1-\lambda/200})$ or less. These errors are summable over distinct block minima. Increasing $H_0$ if necessary completes the product bound.

## 7. Returning to pins

By §1 the cost of all moderate comparisons is $O_{D,\epsilon,\delta}(\Omega n^2)$, including the identity by the passing-arm upper bound. For $q>M^{1/2}$ use CP §6. The possible ratios have a list of size $m^{o(1)}$ by their support and $q\le2m^2$. In groups of at least four arms, a base admitting a large comparison admits a second distinct nonreal comparison, as at most two ratios are real. The two-rotation estimate there bounds the number of such bases by $o(\Omega n^2)$ after summing the list. This estimate needs only the Gaussian square and $n\gg_\delta m^{2\epsilon}$.

Remove those bases and leave groups of size below four unchanged. The number of remaining arms is $\gg\Omega n^2$. The sum of squares of group sizes is $O(\Omega n^2)$ by the moderate comparison bound and at most three comparisons per arm in small groups. Cauchy–Schwarz gives $\gg\Omega n^2$ occupied groups. The bounded number of groups per pin and radius and the lower bound for $\Omega$ prove (1).

The constants in (2), (3), (7) and (11) depend on $D$. In particular, this method does not give a uniform result when all primes can participate in a single mask of unbounded dimension. The proof also retains the original requirement $Q\le m^{1-\epsilon}$.
