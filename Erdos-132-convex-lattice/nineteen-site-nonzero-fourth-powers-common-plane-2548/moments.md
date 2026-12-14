# The common plane by moment cancellation

Use [the main file](theorem.md). We prove that one two-dimensional space $R\subset Y$ satisfies $S_i=U_i\oplus R$ for all six indices.

## 1. Common corrected quadratics and cubics

Use physical orthonormal coordinates $z=x+i y$ and write
$$
                m_{jk}(w)=\sum_a w_a z_a^j\bar z_a^{\,k}.
$$
We complexify the weights, not the physical coordinate values in this formula. The five $m_{jk}$ at $j+k=4$ on $W_4$ are independent since changing from $x,y$ to $z,\bar z$ is invertible over $\mathbb C$.

The three-space $\mathcal B=T_2(W)$ is represented by quadratics: in (5) of the main file the linear moments of the input vanish. Its intersection with $Y$ is zero since the compression on $W$ has rank three. Thus
$$
                       \overline{\mathcal P}_{2,i}
                                      =\mathcal B\oplus U_i       \tag{1}
$$
by dimensions at the physical embedding and transfer by rationality of $\mathcal B$. In particular all three homogeneous quadratic parts are available uniquely in $\mathcal B$.

For $w\in W_4$ the leading quadratic part of $T_3(w)$ is
$$
              3m_{13}(w)z^2+9m_{22}(w)z\bar z+
                                      3m_{31}(w)\bar z^2 .       \tag{2}
$$
Indeed expand $(z-z_a)^3(\bar z-\bar z_a)^3$ and pair against $w_a$; all higher terms in the free coordinate vanish by the lower moments. The three coefficients are independent. As $T_3(W_4)$ is rational by the moment inputs, this image lies in all the spaces (1). Their intersection is exactly $\mathcal B$: modulo $\mathcal B$, the planes $U_i\subset Y$ remain embedded since $\mathcal B\cap Y=0$. A nonzero common line among them would give $\dim Y\le1+6=7$ since they span $Y$. Thus
$$
                               T_3(W_4)=\mathcal B .
$$

Let $\mathcal C=T_3(W_3)$, rational for the same reason. It has dimension five: it contains $\mathcal B$, and restriction to $W_3$ has rank two by the cubic jump, while $\dim(W_3/W_4)=2$ and $\mathcal B$ kills $W_3$. Its restriction to $W$ is injective on this five-space: the part vanishing on $W_3$ is exactly $\mathcal B$ and $\mathcal B\cap Y=0$. Consequently $\mathcal C\cap Y=0$.

In the physical plane $\mathcal C$ has degree at most three and only harmonic cubic leading terms, in the span of $z^3,\bar z^3$. In fact $T_2(W_3)=0$ says the mixed cubic moments $m_{12},m_{21}$ vanish there, by the linear terms of the fourth-power expansion. In the sixth-power expansion these are precisely the moments supplying the two circular cubic terms $z^2\bar z,z\bar z^2$. By conjugation and the dimensions,
$$
                        \overline{\mathcal P}_{3,i}
                                       =\mathcal C\oplus S_i .   \tag{3}
$$
Here $S_i\subset\overline{\mathcal P}_{3,i}$ and $\dim S_i=4$ by the main file.

Finally, $b_2,b_3$ and the class of the negative all-ones label row are a basis of the label quotient. The last acts by identity on $W$ after centering, whereas on $W_3$ the first two compress to zero and a rank-two form, respectively. Therefore on $W_4$
$$
                       T_4(w)=c w+c' T_3(w)                     \tag{4}
$$
with constants $c,c'$ independent of $w$, identifying a vector with its centered covector. We have $c\ne0$: on $W_4$ the last summand compresses to zero and the degree-four jump gives rank five for the first nonvanishing compression, by [2520, §1][mom]. Since $T_4(w)$ is represented by a degree-at-most-four polynomial (expand the eighth power using the vanishing lower moments), (4) gives $W_4\subset\mathcal P_{4,1}$, including the arbitrary constants. Transfer by rationality gives this inclusion in every block. Also $W_4$ annihilates every $\mathcal P_{3,i}$ by the same transfer. The dot product on $W_4$ is nondegenerate because $W_4$ is a complexification of a real space. Thus the dimensions $15=10+5$ prove
$$
                    \mathcal P_{4,i}=\mathcal P_{3,i}\oplus W_4
                                                               \tag{5}
$$
with orthogonal summands, as asserted in the main file.

## 2. Removing the leading fourth moments

Choose in $\mathcal B$ the unique lifts of $z\bar z,z^2,\bar z^2$ from their leading parts. Translate the physical origin so that the first has no linear correction: its lower terms are real, and completing the square does this. Ignoring constants, the representatives are now
$$
         T=t=z\bar z,\qquad A=z^2+a z+b\bar z,\qquad
                      \bar A=\bar z^2+\bar a\bar z+\bar b z    \tag{6}
$$
for complex numbers $a,b$, unrelated to the rational label row in the main file. Translation here changes neither the polynomial evaluation spaces nor the centered linear terms as spaces, nor $W_l$ and the distance forms. The conjugate in (6) uses the real structure of $\mathcal B$.

Suppress $w\in W_4$ in the moments. Compare the coefficient of $z$ in $T_3(w)$ with that of its lift in $\mathcal B$ from (2). This gives
$$
                      -m_{23}=a m_{13}+\bar b m_{31}.          \tag{7}
$$
The $\bar z$ equation is $-m_{32}=b m_{13}+\bar a m_{31}$. These are linear identities on the weights; no conjugation of a complex weight is required.

Represent $T_4(w)$ by the full eighth-power evaluation and subtract the following pointwise product expression:
$$
       m_{04}A^2+16m_{13}AT+36m_{22}T^2+
                          16m_{31}\bar A T+m_{40}\bar A^2 .    \tag{8}
$$
The degree-four terms cancel exactly, by the coefficients in $(z-z_a)^4(\bar z-\bar z_a)^4$. The remaining evaluation belongs to every $\mathcal P_{3,i}$. Indeed the original $T_4(w)$ lies modulo constants in $W_4+\mathcal B$ by (4); the expression (8) lies in every $\mathcal P_{4,i}$ by (1), including all changes of representatives by constants. Their difference is in the physical $\mathcal P_{3,1}$, hence orthogonal to $W_4$. Use (5) for all $i$.

The coefficient of $z^2\bar z$ left in the cubic is
$$
      -24m_{23}-16(a m_{13}+\bar b m_{31})-2b m_{04}
                          =8(a m_{13}+\bar b m_{31})-2b m_{04}
$$
by (7). The coefficient of $z\bar z^2$ is $8(b m_{13}+\bar a m_{31})-2\bar b m_{40}$. If $b\ne0$ these two functions of $w$ are independent by the $m_{04},m_{40}$ terms. If $b=0$ but $a\ne0$, use $m_{13},m_{31}$. Thus unless both corrections vanish, both circular cubic directions occur among the common evaluations.

In (3) the $\mathcal C$ and $Y$ components of any common centered evaluation are unique since $\mathcal C\cap Y=0$. Its $Y$ component lies in $I=\bigcap_i S_i$ and has the same physical circular cubic terms since $\mathcal C$ contributes none. Hence $I\to S_1/U_1$ has rank two. Indeed linear terms contribute no circular cubic and the image has the two independent coefficients just computed. By Galois transitivity $I\to S_i/U_i$ has rank two for every $i$. Choose two vectors in $I$ whose images are independent in all six quotients at once: each required determinant is a nonzero polynomial on $I\times I$, and so is their product. Over the infinite field $\mathbb C$ it cannot vanish everywhere. Their span $R$ has the required property.

## 3. If both linear corrections vanish

We exclude $a=b=0$. With the physical origin just chosen let
$$
                 t=x^2+y^2,\qquad u=x^2-y^2,\qquad v=2xy .
$$
The uncentered evaluation space $\operatorname{span}(1,t,u,v)$ is rational because it is the full lift of $\mathcal B$ modulo constants. The only affine-quadratic relation up to scale on its last three coordinates at the nineteen sites is
$$
                                t^2-u^2-v^2=0 .                 \tag{9}
$$
Indeed $1,t,u,v$ have degrees zero and two, and the six pairwise quadratic products span the five homogeneous quartics. There is no further dependence by physical degree-four injectivity.

Take a rational basis of that space beginning with the constant vector, so the other three basis elements are an invertible real affine change of $(t,u,v)$. In the new coordinates the unique quadratic relation has rational coefficients up to scale, by solving the rational evaluation equations. Its quadratic part is nonsingular, so the unique stationary point is rational by solving its linear gradient equations. This point corresponds to $(t,u,v)=(0,0,0)$ before the change. The linear span $D=\operatorname{span}(t,u,v)$ is therefore rational even **without** quotienting by constants: it consists of the affine functions vanishing at that point. The tensor
$$
                 Q=t\otimes t-u\otimes u-v\otimes v
$$
in $\operatorname{Sym}^2 D$ is rational up to scale, by (9) with this stationary point as origin. The tensor need not vanish; (9) concerns its diagonal evaluations at the sites.

So too is
$$
                M=4t\otimes t+2u\otimes u+2v\otimes v .
$$
To see this, first work modulo constants. The rows of $H_1$ on $W$ are in $\mathcal B$. In (5) of the main file, the rows of the circular-cubic cross terms there can contribute only linear functions, since $W$ kills the linear inputs. They must contribute zero as $\mathcal B\cap U_1=0$ and $M$ has rows in $\mathcal B$. Thus $M$ and $H_1$ have the same full rows on $W$. Since $M$ has rank three and is nonsingular on the chosen three-dimensional complement of $W_3$, it is exactly $\eta_1 S_*$: Schur elimination of those rows leaves rank zero. The correction $S_*$ is rational. The quotient map $D\to\mathcal B$ is a rational isomorphism, so this projective rationality lifts to the uncentered tensor $M$.

Regard both tensors as invertible maps $D^*\to D$. The operator $QM^{-1}$ has eigenvalue $1/4$ on $t$ and $-1/2$ on $u,v$. Since its trace is $-3/4$, its projective rationality makes it rational (normalize by trace). Thus the spectral projection onto $\mathbb R t$ in the real form is rational. Choose $\omega>0$ with $t/\omega$ rational. Applying the projection to both factors of $M$ gives $4t\otimes t$, so $M/\omega^2$ itself is rational: its rational direction is fixed to a rational normalization by this nonzero projected tensor. In particular $(u\otimes u+v\otimes v)/\omega^2$ is rational.

For all centered physical position vectors $p_a,p_b$ relative to the just chosen origin,
$$
         2(p_a\cdot p_b)^2=t_a t_b+u_a u_b+v_a v_b .
$$
Scale positions by $1/\sqrt\omega$. All squared norms and the squares of all dot products are then rational. Rotate a nonzero scaled position onto the first axis. Every first coordinate has rational square, by pairing against this vector and dividing the squared pairing by its nonzero squared norm. Every second coordinate has rational square by subtraction. Thus all coordinates, hence all ratios of squared distances, belong to a single field obtained by adjoining finitely many square roots of rational numbers. Its degree over $\mathbb Q$ is a power of two by the tower law. It cannot contain the ratio field $K$ of degree six. This contradiction completes the common-plane proof.

[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
