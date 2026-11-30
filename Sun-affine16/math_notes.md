# Circular labels for every affine map on the binary four-dimensional space

## The precise result

Let $V=\mathbb F_2^4$. For every linear map $L:V\to V$ and every $c\in V$, there is a circular ordering $x_0,\ldots,x_{15}$ of all sixteen vectors such that

$$
L(x_0)+c+x_1,\ L(x_1)+c+x_2,\ldots,\ L(x_{15})+c+x_0
$$

also lists all sixteen vectors **if and only if $L\ne I$**.

Thus all 65,536 binary $4\times4$ matrices are classified. Allowing the sixteen constants gives 1,048,576 affine functions: 1,048,560 admit an ordering, and the sixteen functions $x\mapsto x+c$ do not.

This settles a finite subclass of Sun's recorded circular-label problem and extends the project's earlier classification through eight elements. It is not a classification of arbitrary polynomial functions on sixteen elements or of all binary extension fields. The algebraic word “affine” here always means affine over $\mathbb F_2$, not only the narrower family $x\mapsto ax+c$ over $\mathbb F_{16}$.

## Consequences over the field of sixteen elements

After choosing any $\mathbb F_2$-basis of $\mathbb F_{16}$, the theorem applies to every linearized polynomial plus a constant,

$$
P(X)=a_0X+a_1X^2+a_2X^4+a_3X^8+c.
$$

The sole exceptions are $P(X)=X+c$. Indeed, each map $x\mapsto x^{2^j}$ is additive and $\mathbb F_2$-linear, as is multiplication by each coefficient. Conversely, the 65,536 choices of $(a_0,a_1,a_2,a_3)$ give distinct linear maps: a nonzero polynomial of degree at most eight cannot vanish at all sixteen field elements. Since there are exactly 65,536 linear maps on a binary four-dimensional vector space, these are all of them.

In particular, **every genuine quadratic** $aX^2+bX+c$, with $a\ne0$, works over $\mathbb F_{16}$. This includes the previously untreated pure quadratics $aX^2+c$. It also shows why the obstruction over eight elements does not continue automatically to sixteen elements.

## Proof

### 1. Output translation

Adding $c$ to every label preserves bijectivity. It therefore suffices to consider $c=0$. The same circular ordering works for every constant once it works for one.

### 2. The necessary exception

If $L=I$, a zero label would require $x_i+x_{i+1}=0$. In characteristic two this means $x_i=x_{i+1}$, impossible in an ordering of sixteen distinct vectors. Thus the labels omit zero when $c=0$, or omit $c$ after output translation. This proves nonexistence for every exceptional map.

### 3. Change of basis

Suppose $B:V\to V$ is invertible and $MB=BR$. If $(u_i)$ is a valid circular ordering for $R$, set $x_i=B u_i$. Then the $x_i$ are all distinct and

$$
M x_i+x_{i+1}
 =M B u_i+B u_{i+1}
 =B(Ru_i+u_{i+1}).
$$

The labels therefore exhaust $V$. A valid ordering transfers to every similar matrix.

### 4. A finite certificate covers every matrix

Represent a vector by the integer $x=\sum_{j=0}^3 x_j2^j$ in $\{0,\ldots,15\}$. Addition is bitwise exclusive-or. Encode a matrix by its four column vectors:

$$
m=b_0+16b_1+256b_2+4096b_3,
\qquad 0\le b_j<16.
$$

This gives a bijection between the 65,536 matrix codes and all binary $4\times4$ matrices. The identity has code $\mathtt{8421}$ in hexadecimal, or 33,825 in decimal. The rightmost hexadecimal digit is the first column.

The table below gives 34 representative matrices. Every row other than the identity carries an explicit valid circular ordering. A hexadecimal string of sixteen digits means the sixteen corresponding vector codes in cyclic order, with the last followed by the first.

The accompanying `conjugacy_certificates.json` has **exactly 65,536 entries, one for every matrix code in increasing order**. Entry $m$ is a triple $(j,B,Q)$, where $j$ is a row of this table and $B,Q$ are matrix codes. It certifies

$$
BQ=QB=I,\qquad MB=BR_j.
$$

These are finite identities over $\mathbb F_2$. The independent checker verifies them on all sixteen vectors, without using the search that produced the table. It also evaluates every representative circle and independently checks every transported circle against its actual matrix $M$. The only entry pointing to the identity representative is the identity matrix itself.

Consequently every nonidentity matrix has a certified circle, by Step 3. Together with Step 2 and output translation, this proves the theorem.

No theorem about completeness of a list of rational canonical forms is needed for this certificate argument: direct coverage of all 65,536 encoded matrices is verified. The 34-class organization is a compression of the witnesses.

## Representative circles

| Class | Matrix (hex) | Conjugacy class size | Circular ordering (hexadecimal digits) |
|---:|---:|---:|---|
| 0 | `0000` | 1 | `0d5f2c63e18ab794` |
| 1 | `0001` | 120 | `0d5a63b9f81e74c2` |
| 2 | `0002` | 105 | `0d5a43be6218f79c` |
| 3 | `0012` | 1,680 | `0db6723f48ae519c` |
| 4 | `0013` | 1,120 | `0db672ea83c1459f` |
| 5 | `0014` | 1,260 | `0da768f4cb5e3291` |
| 6 | `0015` | 2,520 | `0da7624e19c8b35f` |
| 7 | `0021` | 560 | `0db634e2a98cf157` |
| 8 | `0048` | 210 | `0d6b7ae148359fc2` |
| 9 | `0124` | 2,520 | `0d71a5948fcb23e6` |
| 10 | `0125` | 6,720 | `0da9f172485ce3b6` |
| 11 | `0126` | 5,040 | `0d9a6287c43bf51e` |
| 12 | `0128` | 5,040 | `0d6942a7fc13b8e5` |
| 13 | `0129` | 1,680 | `0dba251f43e8c967` |
| 14 | `012b` | 5,040 | `0da173f2be6c9584` |
| 15 | `0136` | 2,880 | `0d94785fb2a3e61c` |
| 16 | `0137` | 2,880 | `0d972a54f6e8b13c` |
| 17 | `013a` | 3,360 | `0dab73e648c159f2` |
| 18 | `013b` | 2,520 | `0da943b6e5281fc7` |
| 19 | `0421` | 120 | `0d4b792a8c135e6f` |
| 20 | `1248` | 210 | `0d5893f6ae17bc42` |
| 21 | `1249` | 3,360 | `0d5b8fc21e4a9376` |
| 22 | `124a` | 2,520 | `0d687f1e23ca49b5` |
| 23 | `124e` | 1,260 | `09ba68d7ef2135c4` |
| 24 | `125a` | 1,680 | `0d6b925c1f48a73e` |
| 25 | `125b` | 1,344 | `0d6b42c987f5e31a` |
| 26 | `125c` | 1,344 | `0d6b25c8e73f419a` |
| 27 | `125d` | 1,344 | `0d69b548e7a1f23c` |
| 28 | `125e` | 2,880 | `09bc683af42d7e51` |
| 29 | `125f` | 2,880 | `0dac9b7f631e8254` |
| 30 | `1269` | 112 | `0d5b8f61243c7ae9` |
| 31 | `12be` | 1,120 | `09d1a478c2356ebf` |
| 32 | `1428` | 105 | `07ba94f62cde1835` |
| 33 | `8421` | 1 | `No circle: identity` |

The conjugacy class sizes sum to 65,536. Of these matrices, 20,160 are invertible and 45,376 are singular. The proof checks singular and invertible matrices in the same certificate, so it does not rely on the project's earlier general theorem for singular linear maps.

## How the certificate was produced and checked

`generate_certificate.py` builds similarity orbits under three adjacent coordinate swaps and the transvection $(x_0,x_1,x_2,x_3)\mapsto(x_0+x_1,x_1,x_2,x_3)$. Starting at each previously uncovered matrix, it records a change-of-basis matrix and its inverse along the orbit. It calls `find_circle.cpp` to find a circle for each nonidentity representative. The search algorithm is a convenience and is not trusted by either checker.

`verify_certificate.py` reads only the two data files. It constructs each matrix's value table independently, checks every supplied inverse and conjugacy identity on all sixteen vectors, and checks all 65,535 resulting circles directly. Its recorded output is in `finite_verification.txt`. Every assertion is exact integer arithmetic; there is no numerical tolerance, random acceptance test, or inference from a sample.

The data hashes are:

- `representatives.json`: `9c75b273a41bf228077edea409131783ed48b5092b0a21e4fbc4a74ca7f23726`.
- `conjugacy_certificates.json`: `a86de597f9c1e188bf85058beb833ff9c7597df25a538affb1bfa409aa590f07`.

## Formal scope

The completed Lean development models vectors as four-bit vectors and matrices by their four columns. It proves the encoding covers every matrix and that every xor-additive function is represented by its basis images. The final theorem `Affine16.affine_sun_circle_iff` therefore quantifies over every such function and every constant, with a literal sixteen-position circle and label bijectivity, and concludes existence exactly when the function is not the identity.

The generic transfer and inverse proofs establish certificate soundness. Ordinary kernel decisions check all 128 blocks of 512 certificates, and a complete interval proof assembles their coverage. Two fresh source-only builds of all 137 local modules have passed; their receipts and axiom audits are recorded in [the verification summary](verification-summary.md). The polynomial corollaries use the human identification of the field's additive group with the four-dimensional binary coordinate space.

The package also contains [explicit circles and field-transport proofs at orders 32 and 64](frobenius-extension.md). Their finite coordinate certificates are in `BinaryFrobeniusSmall.lean`; normal-basis transport and coefficient scaling are human proofs. Together with the earlier mixed-quadratic theorem these cover every genuine quadratic at orders 16, 32, and 64, without asserting an all-affine classification in dimensions five or six.
