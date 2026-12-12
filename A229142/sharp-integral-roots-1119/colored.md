# A multicolored diagonal-step refinement

The main theorem permits marking the number of unit steps of each coordinate. One can also use any finite number of independently marked diagonal colors, with the same sharp universal normalization.

Let (rge 2), (gge 1), and (H=(r-1)!). Write (mathbf m=(m_1,ldots,m_g)) for the numbers of diagonal steps of each color, (kge 1) for the number of unit steps of each coordinate, (n=k+sum_i m_i) for the displacement per coordinate, and (L=rk+sum_i m_i) for the number of steps in the word. Set
[
B(k,mathbf m)=rac{L!}{k!^rprod_i m_i!},qquad
P(k,mathbf m)=sum_{dmidgcd(k,m_1,ldots,m_g)}mu(d)B(k/d,mathbf m/d).
]
Here (P) counts literal primitive words: every word is a power of a unique primitive word, and its repetition factor divides all displayed multiplicities.

**Proposition.** (P(k,mathbf m)) is divisible by (Hoperatorname{lcm}(n,L)). In particular the positive primitive-word counts divided by (Hn) are integer Euler exponents:
[
exp!left(sum_{kge 1,mathbf mge 0}
 rac{B(k,mathbf m)}{Hn}x^n u^kprod_i z_i^{m_i}
ight)
=prod_{kge 1,mathbf mge 0}
 left(1-x^nu^kprod_i z_i^{m_i}
ight)^{-P(k,mathbf m)/(Hn)} .
]
If the all-diagonal terms are included, the unnormalized series has the additional factor ((1-xsum_i z_i)^{-1}). The integer (H) is the largest universal integral-root order with the color variables retained, by specializing one color to 1, all others to 0 and setting (u=1) in the uncolored sharpness theorem. The integer (H) is also the exact common divisor of the literal primitive necklace counts (P/L), as (k=1,mathbf m=0) has (P=r!) and (L=r).

**Proof.** For each prime (p), choose (N) to be (n) or (L), let (a=v_p(N)), and choose a positive component (t) of ((k,mathbf m)) of smallest valuation. Use (v_p(0)=+infty), and put (b=min(a,v_p(t))=v_p(t)) because (N) is an integral linear combination of these components. Factor (B=C M) as follows.

- For (N=n), use (C=n!/(k!prod m_i!)) and (M=L!/(n!k!^{r-1})).
- For (N=L), use (C=inom{L}{t}). The other factor (M) is the multinomial in the remaining blocks after removing the selected occurrence of (t). Remove one of the (r) unit blocks if the chosen component is (k); if it is a color, preserve every unit block.

In both cases (Hmid M) since permuting (r-1) named nonempty blocks of size (k) acts freely. If (b=0), designating one element of the distinguished size-(t) block shows (tC) is divisible by (N) (or use the multinomial recurrence); hence (Bequiv 0pmod{p^{a+v_p(H)}}).

If (bge 1), let (C') and (M') denote the factors formed after division of every component by (p). The multinomial freshman's congruence modulo (p^a) gives (C-C'equiv 0pmod{p^a}), including for the two-part binomial. Removing the multiples of (p) in each factorial of (M) gives (M/M'equiv 1pmod{p^b}) in (mathbb Z_p): each factorial argument is divisible by (p^b), so it contributes full blocks of that size, with the number of blocks balanced between numerator and denominator. Now (Hmid M'), and selecting an element of the distinguished scaled block gives (v_p(C')ge a-b). Therefore ((C-C')M+C'(M-M')) is divisible by (p^{a+v_p(H)}). In the Möbius expression defining (P), pair divisors (d) prime to (p) with (pd) when they are present, using this congruence after dividing by (d); use the unpaired case when they are not. Thus (p^{a+v_p(H)}mid P) for every (p) and for both choices of (N). Taking the least common multiple gives the proposition, and formal logarithms give the product. No specialized optimality is asserted after identifying all the colors.

For a shifted companion, replace (B(k,mathbf m)) in the exponential by ((sum_i m_i)B(k,mathbf m)/L), which counts the literal words with a diagonal step first. The corresponding Möbius numerator is ((sum_i m_i)P(k,mathbf m)/L), since this ratio is invariant under simultaneous division of the components. Now
(gcd(n,L)mid L-rn=-(r-1)sum_i m_i).
It follows that the shifted Euler exponents are nonnegative integers with denominator ((r-2)!n), as in the uncolored theorem. For one color set to 1 and the others to 0, this is the printed shifted series with the all-diagonal term removed. Thus ((r-2)!) is likewise best possible with color variables retained.
