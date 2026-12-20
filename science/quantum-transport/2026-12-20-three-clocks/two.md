# Why two longer holding times do not suffice

Consider an irreducible continuous-time Markov chain with row generator $-K$. A slowdown at state $i$ multiplies its mean holding time by $H_i\ge1$, keeping the outgoing jump probabilities unchanged. Equivalently its new row generator is $-H^{-1}K$ for positive diagonal $H$.

**Proposed lower example.** There is a nonreversible four-state chain, with all off-diagonal rates strictly positive, such that **every slowdown of at most two states** leaves the smallest real part among nonzero eigenvalues of $H^{-1}K$ attained only by real eigenvalues. In particular such a slowdown can never make every transition probability cross its stationary value infinitely often at late times. The obstruction concerns the leading nonstationary term. The original chain already has nonreal eigenvalues.

## 1. Two pairs with internal rate three

Group the first two states and the last two states. Put
$$
 K=\begin{pmatrix}
 5&-3&-5/4&-3/4\\
 -3&5&-3/4&-5/4\\
 -3/4&-5/4&5&-3\\
 -5/4&-3/4&-3&5
 \end{pmatrix}.
$$
Both row and column sums are zero. The uniform stationary distribution and unequal opposite rates give failure of detailed balance. In normalized sum and difference coordinates on each pair, $K$ acts separately on sums and differences, respectively by
$$
       \begin{pmatrix}2&-2\\-2&2\end{pmatrix},\qquad
       \begin{pmatrix}8&-1/2\\1/2&8\end{pmatrix}.
$$
Its eigenvalues are therefore $0,4,8\pm i/2$.

For every admissible slowdown zero remains simple and every other eigenvalue has strictly positive real part, by irreducibility. If there is a nonreal pair, there is just one remaining nonzero eigenvalue and it is real. We show it has strictly smaller real part than that pair.

## 2. Both slowdowns in one group

Use the sum and difference coordinates and list the slowed group first. Let $H_s$ be its holding-time multiplier matrix in those orthonormal coordinates, so $H_s\ge I$. At a nonreal eigenvalue $z$, eliminate the unaltered group in the pencil $K-zH$. The remaining nonzero vector $p=(p_+,p_-)^T$ satisfies
$$
 zH_s p=
      \begin{pmatrix}
        2-4/(2-z)&0\\
        0&8+(1/4)/(8-z)
      \end{pmatrix}p .
$$
The plus sign in the lower entry uses the two opposite signs in the difference block. This applies with either group first. Multiply by $p^*$, take imaginary parts and divide by $\Im z$ to obtain
$$
    \|p\|^2\le p^*H_s p=
     -\frac{4|p_+|^2}{|2-z|^2}+\frac{|p_-|^2}{4|8-z|^2}.
$$
Thus $|8-z|\le1/2$. Since the total trace is at most twenty, the remaining nonzero eigenvalue is at most five. This proves the separation and covers zero or one changed clock too.

## 3. One slowdown in each group

Write the two changed diagonal entries as $1+\alpha,1+\beta$, with $\alpha,\beta\ge0$ and at least one positive. The polynomial
$$
     f(t)=\det(K-tH)
$$
is negative for all sufficiently small positive $t$. Indeed $f(t)=\det H\det(H^{-1}K-tI)$ and the nonzero eigenvalues have positive product. At two test points,
$$
 \begin{aligned}
   f(4)&=65(\alpha+\beta)+\alpha\beta,\\
   f(2)&=-145+24(\alpha+\beta)+\tfrac{129}4\alpha\beta .
 \end{aligned}
$$
To check these formulas use
$$
      f_0(t)=\det(K-tI)=-t(4-t)((8-t)^2+1/4).
$$
All size-three diagonal cofactors equal $-f_0'(t)/4$ by the cyclic permutation $1,3,2,4$ of the states and differentiation. Deleting one index from each group leaves determinant $(5-t)^2-15/16$. Thus
$$
      f(t)=f_0(t)+\tfrac t4(\alpha+\beta)f_0'(t)
                   +t^2\alpha\beta[(5-t)^2-15/16].
$$

Let $x=(1+\alpha)^{-1}$ and $y=(1+\beta)^{-1}$. The trace is $T=5(2+x+y)$. For $x+y\ge2/5$, positivity of $f(4)$ gives a real root in $(0,4)$ and $4\le T/3$. For $x+y<2/5$,
$$
      \alpha\beta=1+\frac{1-x-y}{xy}
              \ge 1+\frac{4(1-x-y)}{(x+y)^2}>16.
$$
Hence $f(2)>0$, giving a real root in $(0,2)$ with $2<T/3$. Whenever a conjugate pair occurs, in both cases the unique nonzero real eigenvalue $r$ therefore satisfies $r<T/3$, strictly below the pair's real part $(T-r)/2$.

## 4. Consequence for the probabilities

In the all-real case each transition probability minus its stationary value is a finite real exponential polynomial, allowing Jordan factors. It is nonzero at time zero and hence has an eventual strict sign by its first nonzero polynomial coefficient in order of increasing decay rate. In the case of a complex pair the strictly leading nonzero real eigenvalue is simple. Its real spectral projection has trace one, so some diagonal entry is nonzero. For that return probability the leading deviation is this entry times the corresponding real exponential. The faster conjugate terms cannot produce arbitrarily late sign changes. This proves the lower example.

This is an AI-assisted mathematical derivation for independent review.
