# One clearing denominator for most affine grid pieces

**28 December 2026 · Proposed proof for independent review**

[Project](README.md) · [Step heights](step-heights.md) · [Shift heights](shift-heights.md) · [Checks](check_common_shifts.py) · [Output](common-shifts-results.txt)

## 1. Statement

Take $n$ distinct points partitioned into $m$ pieces
$$
      P_i\subset a_i+A_i[M]^2,\qquad [M]=\{0,\ldots,M-1\},
      \qquad n\ge\delta_0 m M^2,\qquad m\le M^{1-\epsilon}
$$
for fixed $\delta_0,\epsilon>0$. The grids can undergo arbitrary translations and invertible real linear maps. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$, $S(P)=\sum_{x\in P}D_x(P)$, and put
$$
                 T=2m\log(2M).
$$

**Proposed consequence for a failing sequence.** Suppose $S(P)=o(n^2/\sqrt{\log(2n)})$. Then after one similarity and translation there are a positive squarefree integer $d\le(2m)^{O(1)}$ and a **single positive integer** $Q$ such that
$$
 \begin{aligned}
 Q&\le T^{O(m)},\\
 x&=(a+b\sqrt{-d})/Q,\qquad a,b\in\mathbb Z,\qquad
                   \max(|a|,|b|)\le M^{O(1)}T^{O(m)}                       \tag{1}
 \end{aligned}
$$
on whole pieces carrying $(1-o(1))n$ points. The implied exponents are fixed. In particular if $m\ll\log M/\log\log M$, that union lies, after scaling, in a box of polynomial side in the lattice $\mathbb Z[\sqrt{-d}]$.

We also obtain an individual bound. For $K=\mathbb Q(\sqrt{-d})$, let $\operatorname{den}(x)$ be the least positive integer clearing the two coordinates of $x$ in this basis, with value infinity outside $K$. Use $h(x)$ for the maximum of the denominator and absolute values of the two corresponding integral numerators, also infinite outside $K$. In a normalization giving (1) we can have
$$
 \log\operatorname{den}(x)\ll
      \log T\left(1+\frac{\log(2m)}{\log\log(3n)}\right)^2                   \tag{2}
$$
for every site with $D_x(P)<n/4$, even in pieces omitted from (1). For these sites $h(x)$ is at most $M^{O(1)}$ times the exponential of the right hand side with a fixed constant. The exceptional sites number $o(n/\sqrt{\log(2n)})$. Section 6 proves this individual estimate.

We use [Step heights](step-heights.md) for the initial normalization. By its (3) and the change of basis in [Shift heights §6](shift-heights.md) (SH), we can restrict to whole pieces of total size $(1-o(1))n$ and arrange that their step matrices $C_i$ in $1,\sqrt{-d}$ coordinates are rational with
$$
                       d,\ \max_i h(C_i)\le (2m)^A                         \tag{3}
$$
for an absolute $A$. Matrix height means maximum entry height. The shifts are still arbitrary. Indeed normalize the first step of the reference piece to one. Its other step has rational real part and squared imaginary part of bounded height by the normalized Gram matrix. Extracting the squarefree part of the latter gives the stated basis and bounds. For the rest of the proof use $P,n,m$ for the retained set, size and piece count. Both counts change by at most constant factors because of the density assumption. We may decrease $\delta_0$ by a fixed factor. The pin sum on this union is bounded by the original one.

Under (3) the proof of (1) needs only $S(P)=o(n^2)$. Small step heights and the [conic lemma in Field cosets §2](field-cosets.md) give short equations between sites when a displacement has very large height. Our new threshold for the **denominator** of a displacement is just $T^L$ with fixed $L$. A short rational linear form cuts the integer solutions into parallel slices. Averaging the quadratic divisor bound over two slice parameters keeps the losses logarithmic. We can then use variables for all piece origins together and clear denominators by one determinant. We use the rich-line count of [Field cosets §3](field-cosets.md) on the resulting quotient.

## 2. A divisor average in two parameters

The following elementary estimate separates the size of the homogeneous coefficients from that of the other coefficients. Let $R$ be an integral quadratic in two variables whose homogeneous part has nonzero discriminant and coefficients of magnitude at most $Z$, $Z\ge2$. Take an integer rectangle of side cardinalities $L_1,L_2\ge M^{1/2}$ on which $|R|\le M^C$ for a fixed $C$. Write $\tau$ for the positive divisor function. For any fixed $\nu>0$,
$$
       \sum_{\substack{(r,u)\ {\rm in\ rectangle}\\ R(r,u)\ne0}}
              \tau(|R(r,u)|)^4
               \ll_{C,\nu} L_1 L_2 Z^\nu(\log(2M))^{O_C(1)} .               \tag{4}
$$

Remove the positive content first. It is at most $Z$ since some homogeneous coefficient is nonzero. By submultiplicativity and the elementary divisor bound this costs $O_\nu(Z^{\nu/2})$. Use $R$ for the resulting primitive polynomial. For $1\le b\le M^C$ there is a constant $J$ depending only on $C$ with
$$
                   \tau(b)^4\ll_C
                      \sum_{l\mid b,\ l\le M^{1/4}}\tau(l)^J .
$$
Indeed primes above $M^{1/8}$ have bounded total multiplicity. Group the remaining prime factors with multiplicities by multiplying until a block first exceeds $M^{1/8}$, then start again. Each block is at most $M^{1/4}$, there are at most $8C+1$ blocks, and the largest divisor count among them raised to a fixed power suffices. Include the empty product 1.

Let $\rho(l)$ be the proportion of zeros of $R$ on $(\mathbb Z/l)^2$. This is multiplicative, and for the indicated $l$ the count in the rectangle is at most $4L_1L_2\rho(l)$ by covering each side by complete intervals. If $\Delta$ is the discriminant of the leading binary quadratic, then for $a\ge1$,
$$
 \begin{array}{ll}
     \rho(p^a)\ll (a+1)p^{-a} & (p\nmid 2\Delta),\\
     \rho(p^a)\le 2p^{-a/2} & (p\mid 2\Delta).
 \end{array}                                                              \tag{5}
$$

For the first estimate there are $O(p)$ roots modulo $p$, at most one singular by the invertible Hessian. Each nonsingular root has $p^{a-1}$ lifts. For $a\ge2$ expand at the singular root in increments of $p$. Either there are no lifts, or after division by $p^2$ the new polynomial has the same leading part. Thus the density bound follows by induction, with the singular contribution at most $p^{-2}$ times the corresponding bound at $a-2$.

For the second estimate, if some quadratic coefficient is a unit choose a direction among $(1,0),(0,1),(1,1)$ on which the leading form is a unit, and complete it to a unimodular basis. On each fiber take one root $t_0$ if any. Every other root of $At^2+Bt+C'$ satisfies
$$
                      p^a\mid(t-t_0)(A(t+t_0)+B).
$$
At least one factor is zero through $\lceil a/2\rceil$ digits, giving at most two such classes. This includes $p=2$. If all quadratic coefficients vanish modulo $p$, primitivity gives either a unit linear coefficient with unique lifts in that variable or no roots.

Sum the divisor majorant by the Euler product for $\tau(l)^J\rho(l)$ over primes through $M^{1/4}$. At good primes the local factor is $1+O_C(1/p)$ by (5), yielding a power of $\log(2M)$ by the reciprocal prime bound. At bad primes it is $1+O_C(p^{-1/2})$. Their product is $O_{C,\nu}(Z^{\nu/2})$ since $0<|\Delta|\ll Z^2$ and all sufficiently large factors are at most $p^{\nu/5}$. Together with the content this proves (4).

## 3. Large-denominator comparisons at a fixed pin

Fix **any** pin $x$ and target pieces $i,j$ satisfying (3). Use $v,w\in[M]^2$ for their grid indices and $y,z$ for the sites. Let $B_0$ be a sufficiently large fixed exponent, depending only on $A$. In this section both displacements have height at most $M^{B_0}$. After multiplying the equation $|y-x|^2=|z-x|^2$ by a common denominator for the quadratic terms, write it as
$$
          v^t H_1 v-w^t H_2 w+\lambda^t v+\mu^t w+c=0.                    \tag{6}
$$
Here $H_1,H_2$ are positive definite integral symmetric matrices of height $(2m)^{O_A(1)}$, and the scale factor is also at most $(2m)^{O_A(1)}$. The other coefficients are rational of height $M^{O_{A,B_0}(1)}$ if there is any comparison. Indeed one pair of displacements of the stated heights and the step matrices determine both offsets from the pin. Without a comparison there is nothing to prove.

Let $q$ clear $(\lambda,\mu)$ minimally. If some first arm in these comparisons has $\operatorname{den}(y-x)>T^L$, then
$$
                         q>T^L/(2m)^{O_A(1)} .                             \tag{7}
$$
In fact $\lambda$ is twice the scale factor times $C_i^t\operatorname{diag}(1,d)$ applied to the first offset. Invert this matrix and add $C_i v$. Clearing the fixed rational entries costs a factor $(2m)^{O_A(1)}$. Also $qc$ is integral by (6) at one solution.

For $q\ge2$ we show that except for
$$
                  O_{A,B_0}\left(
                       M^{2-1/80}+
                       M^2 q^{-1/5} T^{C_1}\right)                         \tag{8}
$$
comparisons, the matches are on at most two rational affine graphs $w=Pv+b$ that are identities of the original equation. Here $C_1$ depends only on $A,B_0$. Estimate (10) below will be more convenient at larger $m$.

### Parallel slices

Take $q\ge2$. The multiples of $(\lambda,\mu)$ modulo $\mathbb Z^4$ give $q$ distinct residue points. Subdividing the unit cube into fewer than $q$ equal boxes of side $O(q^{-1/4})$ gives a nonzero difference $\ell=(\alpha,-\beta)$ of representatives with
$$
              q\ell\in\mathbb Z^4,\qquad \|\ell\|_\infty\ll q^{-1/4}.
$$
Subtract (6) at one integral solution $V_0=(v_0,w_0)$ from its value at any other. Then
$$
                       \alpha^tv-\beta^tw=\ell V_0+r,\qquad r\in\mathbb Z,
                       \qquad |r|\ll M q^{-1/4}.                          \tag{9}
$$
Here $\ell$ acts as a row. Interchange blocks if needed so $\beta\ne0$.

For each $r$ apply [Field cosets §2](field-cosets.md), starting at its affine constraint. The argument works even for $\alpha=0$, since the leading form left after completing the square in the free coordinate of $w$ is proportional to
$$
                    H_1-\frac{\alpha\alpha^t}{\beta^t H_2^{-1}\beta},
$$
which is nonzero by rank. There are $O_\sigma(M^{1+\sigma})$ exceptions per slice and at most two affine identities. In fact **only one slice** can contain an identity. Its graph relates the two displacements by a linear isometry as in SH (4), so it contains the unique point in parameter space where both displacements vanish. That point fixes $r$ in (9). If the blocks were interchanged, invert the affine isometry graph to return to the original order.

Consequently the exception count is at most
$$
                   O_\sigma\left(M^{1+\sigma}
                                   +M^{2+\sigma}q^{-1/4}\right).            \tag{10}
$$
For $q>M^{1/10}$ this gives the first term of (8) with $\sigma$ sufficiently small. In applications to $m$ that grow as a power of $M$, (7) will give a stronger saving.

### Averaging over the slices

Suppose $2\le q\le M^{1/10}$. Choose $e$ among $(1,0),(0,1),(1,1)$ where the displayed leading form is nonzero and complete to a bounded unimodular basis $e,f$. Write $v=te+uf$. Use $W$ for one actual coordinate of $w$ so the other is determined by (9). The affine change from $(v,w)$ to $(W,t,r,u)$ is invertible. In these variables the leading binary part in $Z_0=(W,t)^t$ is nondegenerate. Indeed completing the square in $W$ has the same effect as minimizing $w^t H_2 w$ at a given $\beta^t w$, and leaves exactly the displayed leading form on $e$. The coefficient of $W^2$ is negative.

Clear denominators and write the resulting equation as
$$
        Z_0^t B Z_0+2L(r,u)^t Z_0+G(r,u)=0
$$
with $B$ integral symmetric and invertible, $L$ integral affine and $G$ integral quadratic. Write $\Delta_B=\det B$ and
$$
     Z=\Delta_B Z_0+\operatorname{adj}(B)L,\qquad
     R(r,u)=\Delta_B L^t\operatorname{adj}(B)L-\Delta_B^2G .
$$
Then $Z^t B Z=R(r,u)$. The leading binary part of $R$ is nondegenerate by the Schur complement, since the original four-variable form is nondegenerate. Its homogeneous coefficients have magnitudes at most $(2mq)^{O_A(1)}$. To see this, the entries of the linear part of the coordinate substitution have numerators and denominators $O(q^{O(1)})$ by (9). Its constant terms may have numerators involving $M$, but their denominators are still $q^{O(1)}$. All terms in (6) have denominators dividing $q$. Thus the clearing factor can be taken to be $q^{O(1)}$ and the full homogeneous quadratic part uses only the original leading matrices and the linear part of the substitution. The lower-degree coefficients of $R$ and all transformed variables in the box have size at most $M^{O_{A,B_0}(1)}$.

If $R(r,u)\ne0$, the number of integral $Z_0$ on this slice is
$$
                  O_{A,B_0}\left(\log(2M)\,
                           \tau(|B_{11}R(r,u)|)^4\right).
$$
Indeed the substitution $(X,Y)=(B_{11}Z_1+B_{12}Z_2,Z_2)$ is injective and gives $X^2+\Delta_B Y^2=B_{11}R(r,u)$. Use the divisor, ideal and unit proof of [Shift incidences §2](shift-incidences.md), with all quantities of polynomial size. Apply (4) on a full enclosing rectangle in $r,u$ of side cardinalities comparable to $Mq^{-1/4},M$. Both exceed $M^{1/2}$ and $|R|$ has the indicated polynomial bound throughout. By submultiplicativity the extra factor $\tau(|B_{11}|)^4$ is $(2mq)^{o(1)}$ as $2mq$ tends to infinity, since $|B_{11}|\le(2mq)^{O_A(1)}$. Taking $\nu$ sufficiently small in (4), the total for these slices is at most
$$
                   O_{A,B_0}\left(M^2 q^{-1/5} T^{C_1}\right).
$$

For each fixed $r$ where $R(r,u)$ is not identically zero in $u$, the at most two zero levels cost $O(M)$ each, using at most two $W$ per $t$. At most one $r$ has an identically zero polynomial, since if the $u^2$ coefficient is zero the mixed coefficient is nonzero. On that one slice use the ordinary estimate with at most two identities and $O_\sigma(M^{1+\sigma})$ exceptions. This completes (8).

## 4. Comparisons after deleting few arms

Call a displacement **large** if
$$
               h(y-x)>M^{B_0}\qquad\text{or}\qquad
               \operatorname{den}(y-x)>T^L .                              \tag{11}
$$
The exponents $B_0,L$ are fixed in that order. For any one pin $x$ consider any subset of the large arms into the pieces. We can delete $o(n)$ arms uniformly in the pin so that at each positive length the remaining targets split into at most two groups. For every distinct $y,z$ in the same group,
$$
                  z=(1-u)x+uy,\qquad |u|=1,\quad u\ne1,\quad
                        u\in K,\quad h(u)\le T^{O_A(1)} .                 \tag{12}
$$

First consider comparisons where at least one displacement has height above $M^{B_0}$. Use the interpolation and conic argument of SH §2 at fixed pieces. If the solution vectors $(v,w)$ in this class affinely span four dimensions, five independent ones determine all affine coefficients of the norm equation by minors. The quadratic coefficients already have height $M^{O_A(1)}$, so this would recover both offsets and all these displacements with height $M^{O_A(1)}$. Choose $B_0$ larger. Consequently there is a rational affine constraint on these solutions. As in SH one can retain the original quadratic part and solve for rational affine coefficients on this set before slicing, returning to the true equation to check any identities. This gives $O_\sigma(M^{1+\sigma})$ exceptions per ordered pair of pieces and at most two affine identities.

The remaining comparisons have both heights at most $M^{B_0}$. Use §3. By (7) choose $L$ so that whenever these comparisons occur,
$$
                  q\ge T^{\max(12,\,5(C_1+3))}.
$$
For $m\le M^{1/160}$ sum (8) over the $m^2$ pairs. Relative to $mM^2$ the first term costs $O(M^{-1/160})$ and the second costs $O(mT^{-3})$. For $m>M^{1/160}$ use (10) directly. Relative to $mM^2$ it costs
$$
                 O_\sigma(m M^{-1+\sigma}+m M^\sigma q_{\min}^{-1/4})
                    \ll_\sigma M^{-\epsilon+\sigma}+M^{\sigma-1/80},
$$
where $q_{\min}\ge T^{12}$ is the lower bound just obtained. Take $\sigma<\min(\epsilon/2,1/160)$. The first class of comparisons also costs $o(n)$ in exceptions.

For each of the boundedly many remaining identities per pair let $q_P$ be the least positive denominator of its rational linear part $P$ in $w=Pv+b$. When $q_P>T$ discard this map. Its integral inputs lie in a coset of a lattice of index at least $q_P$, since $P\mathbb Z^2\bmod\mathbb Z^2$ has exponent $q_P$. There are $O(M+M^2/q_P)$ such inputs by projecting to one coordinate and counting along fibers as in SH §2. Thus the additional loss is $O(m^2(M+M^2/T))=o(n)$. On a surviving identity, $C_j P C_i^{-1}$ is an isometry for $\operatorname{diag}(1,d)$ and sends $y-x$ to $z-x$. By (3) this bounds the real entries of $P$ by $(2m)^{O_A(1)}$, and the denominator cutoff bounds the entry heights by $T^{O_A(1)}$ for both matrices.

Remove the first arm of every failed ordered comparison. At each radius take a remaining reference target and choose one surviving isometry from it to each other target, using the identity for itself. Partition by determinant sign. Ratios within each part are direct isometries, and their values at 1 give the multipliers in (12) by fixed-size rational arithmetic. This proves the deletion statement. It applies also to targets in any subcollection of the sites, with the same $o(n)$ allowance.

## 5. A common determinant

Use the large arms (11) of all pins in $P$ and the groups of §4. There are at most $2S(P)$ groups, and $o(n^2)$ large arms were deleted. Use the vector space over $K$ with basis $e,e_1,\ldots,e_m$. For a site $x$ of piece $i$ put
$$
                         v_x=e_i+s_x e,\qquad s_x=x-a_i\in K .
$$
Evaluation sends $e$ to 1 and $e_i$ to the actual origin $a_i$ in the plane. Form the quotient by the span of the following rows.

* For every pair in the same group use $v_z-(1-u)v_x-u v_y$ as in (12).
* For each arm outside (11) use $v_y-v_x-(y-x)e$.

All rows evaluate to zero. Thus sites remain distinct and $e$ is nonzero in the quotient. Use the same letters for the images. Call an arm constant when $v_y-v_x\in Ke$. It is enough to test the two piece vectors since site offsets lie in $Ke$. All arms outside (11) are constant.

For a nonconstant surviving large arm the affine $K$-line through $v_x,v_y$ contains the entire group at $x$ by (12), and every arm of that group is nonconstant. This line meets each piece at most once since its direction is outside $Ke$. The sum of squared group sizes over these groups is $O(n^2)$ by SH §5. Indeed the complex incidence theorem on a generic projection bounds the number of lines with at least $t\ge2$ sites by $O(n^2/t^3+n/t)$. On a line with $t$ sites the count of equal-radius triples in the **original** plane is $O(t^{7/3})$ by the weighted perpendicular-bisector bound of [Field cosets §3](field-cosets.md). Summation in dyadic ranges through $m\le\sqrt n$ gives the claim. A singleton group uses the line through its pin and sole target. Hence the total number of nonconstant arms is at most
$$
                           o(n^2)+O(n\sqrt{S(P)})=o(n^2).
$$
Equality of piece vectors modulo $Ke$ defines equivalence classes. If their site counts are $b_j$, then $n^2-\sum_j b_j^2=o(n^2)$, so one class has $(1-o(1))n$ sites.

### Clearing all differences in this class

Return to the original rows. Choose a basis of them, of size $r\le m$. Projection away from the constant column is injective on their span, since $e$ evaluates to 1. Clear each basis row separately by one positive integer. The entries in the piece columns now have integral coordinates of size $T^{O(1)}$ and the constant entries have integral coordinates of size $M^{O(1)}T^{O(1)}$. Indeed a row uses at most three step offsets with denominators $(2m)^{O_A(1)}$, one multiplier as in (12) or one displacement outside (11). The latter can have numerator as large as $M^{B_0}$, but its denominator is at most $T^L$.

Choose **one** nonsingular $r\times r$ minor on the piece columns of the cleared basis and let $\Delta$ denote its determinant, using 1 at rank zero. Then
$$
                   1\le N_{K/\mathbb Q}(\Delta)\le T^{O(m)}.
$$
This follows by the determinant expansion in $\mathbb Z[\sqrt{-d}]$, since $r!\le m^m$, each multiplication costs at most a factor $2d$ on coordinate bounds, and (3) holds. The same coordinate bound $T^{O(m)}$ holds on minors of all smaller orders.

For any two pieces in the class there is a unique combination of basis rows with piece part $e_j-e_i$. Its coefficients are obtained using that same minor, so multiplying by $N_{K/\mathbb Q}(\Delta)$ makes their coordinates integral of size $T^{O(m)}$ by the adjugate formula and conjugation. Evaluation identifies the negative constant entry of the combination with $a_j-a_i$. All these differences therefore share the stated clearing factor, with cleared coordinates bounded by $M^{O(1)}T^{O(m)}$. Multiply further by the product of the denominators of all step matrix entries, at most $(2m)^{O_A(m)}$. This proves (1) after translating by any site of the class.

## 6. Individual denominators

For $k\ge2$ put $J_k=1+\log(2m)/\log k$. Suppose $S(P)=o(n^2/k)$. For each fixed $\delta>0$ we show that fewer than $\delta n^2$ arms satisfy
$$
                \operatorname{den}(y-x)>T^{C_\delta J_k^2}
                     \quad\text{or}\quad h(y-x)>M^{C_\delta}T^{C_\delta J_k^2}
                                                                            \tag{13}
$$
for a sufficiently large fixed $C_\delta$ independent of $k$. The proof adapts SH §§3–5. The point of keeping the constant column separate is that **no power of $M$** is needed in the denominator estimate.

Suppose there are at least $\delta n^2$ such arms. They are symmetric and large in (11) by taking $C_\delta$ above the earlier cutoffs. Apply §4 and delete the reverse of each deleted arm as well. This loses $o(n^2)$. Regard the remaining arms as an undirected graph with a separate grouping at each vertex. Iteratively delete vertices of degree below $\gamma n$, with $\gamma=\delta/16$, and clear groups of size below $k$ by deleting their remaining edges in both directions. This costs at most $2\gamma n^2+4kS(P)$ directed arms since a group triggers at most once. The resulting graph is nonempty with minimum degree at least $\gamma n$ and every nonempty group has size at least $k$.

Start by expressing all graph vertices in a largest surviving piece, at least $\gamma n/m$ vertices, by a single site variable and within-piece constants. Write $Y$ for the set of expressed vertices. Until $|Y|\ge\gamma n/2$ proceed as follows.

* If at least $\gamma n/2$ pins have a group containing two vertices $y,z$ of $Y$, add these pins using $x=(z-uy)/(1-u)$ and finish.
* Otherwise the remaining pins receive at least $\gamma n|Y|/2$ incidences from $Y$. Choose one with at least $\gamma|Y|/2$ such neighbors in distinct groups. Introduce a fresh variable for its position even if it was already expressed. By (12), each of these neighbors gives at least $k-1$ new targets via this variable and its own expression. All are distinct. Retain the old expression for any previously expressed site.

Each expansion grows the population by a factor at least $1+(k-1)\gamma/2$. Thus there are $O_\delta(J_k)$ variables and rounds. The final $Y$ receives at least $\gamma^2 n^2/2$ arms. Keep the arms into $Y$ at groups containing two or more of its sites, losing at most $2S(P)$. Recover each as yet unexpressed pin in use by (12) from two of its retained targets.

As in SH, use coefficient vectors with one constant column, now in these variables. Take the quotient by the rows from (12) on the retained groups and by $v_y-v_x-(y-x)e$ for sites in a common piece. Evaluation at the actual variables is well defined, including any repeated choices. For each vector and row a single denominator of size $T^{O_\delta(J_k)}$ gives integral coordinates of magnitude at most $T^{O_\delta(J_k)}$ on variable columns and $M T^{O_\delta(J_k)}$ on the constant column. Indeed expansion combines one old expression with one fresh variable via a multiplier of height $T^{O(1)}$. A recovery can multiply two earlier denominators and invert $1-u$, but at most two successive recovery rounds occur. A row uses boundedly many expressions. Only the within-piece constants have initial numerators involving $M$.

If a retained difference belongs to $Ke$ in this quotient, clear the expression of that difference first. Solve for the combination matching its variable part by a nonsingular minor solely on variable columns as in §5. Its determinant and all numerator minors have coordinate bounds $T^{O_\delta(J_k^2)}$, since their order is $O_\delta(J_k)$. Consequently its evaluated difference has denominator at most $T^{O_\delta(J_k^2)}$, including the initial clearing factor, and height at most $M T^{O_\delta(J_k^2)}$ after restoring the constant entry. This contradicts (13) for sufficiently large $C_\delta$. Every retained arm is therefore nonconstant. As the quotient respects within-piece differences, the same line count as in §5 bounds the squared group sum by $O(n^2)$. This contradicts $\gg_\delta n^2$ retained arms in at most $2S(P)=o(n^2)$ groups. The proof of (13) is complete.

Take $\delta=1/20$. Within the large class of §5 choose a site with at most $n/10$ outgoing arms in (13), which exists by averaging. Use that site as the origin in (1). At least $4n/5$ sites now satisfy the two bounds complementary to (13). They will serve as targets. For any pin in the original set with fewer than a quarter of the original population in distinct positive lengths, either it has an arm into these targets outside (11), or we can apply §4 to all its positive arms into them. In the first case add one displacement of height at most $M^{B_0}$ and denominator at most $T^L$. In the second case, after $o(n)$ deletions, there are still more targets than twice the number of lengths since $n$ is asymptotic to the original population. Thus (12) recovers the pin from two targets and one multiplier of height $T^{O(1)}$. The formula is linear in the targets and divides only by $1-u$, so both cases give denominator at most $T^{O(J_k^2)}$ and height at most $M^{O(1)} T^{O(J_k^2)}$. Using $k=\lceil\sqrt{\log(2n)}\rceil$ gives (2) and its accompanying height estimate. This argument does not require the external pins to lie on any of the normalized grids.

## 7. Scope and checks

For the combined common denominator and containing square bound see [Overlapping grids §1](owned-grids.md#1-statement). The result allows $m$ to grow, but the containing square need not have positive density.

The factor $T^{O(m)}$ in (1) arises from the rank of the piece relations and clearing all step matrices. Although (2) can be much smaller, its denominators can vary with the site. The argument does not yield a polynomial common denominator for arbitrary $m\le M^{1-\epsilon}$. Nor does membership in a lattice box of polynomial side give positive density in that box. Can one exploit the remaining dense translated pieces after simultaneous clearing? The general planar [Erdős 604](https://www.erdosproblems.com/604) remains open here.

The [standard-library diagnostic](check_common_shifts.py) checks finite instances of the local root counts, divisor truncation, parallel slicing, the integral conic transformation and the shared minor. Compare with the [saved output](common-shifts-results.txt). The tests do not verify asymptotic estimates or the proposed proof.
