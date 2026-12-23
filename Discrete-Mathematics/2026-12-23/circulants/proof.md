# From a seven-element list to an infinite family

**LEAN-VERIFIED** · Guide to [Lift.lean](Lift.lean), [Pad.lean](Pad.lean), [Exact.lean](Exact.lean) and [Comparison.lean](Comparison.lean). The new input is the list modulo 171. [Truth Mines #236](https://github.com/tomato414941/truth-mines/pull/236) already uses polynomial directions and short carries. The proof below uses explicit interpolation and a single simultaneous correction.

For $D\ge27\,000\,000\,000\,000$ put $C=13\,063\,680\,005\,040$. Our formal finite statement is

```lean
theorem diameter_three (D : ℕ) (hD : 27000000000000 ≤ D) :
    ∃ n : ℕ, (if D % 2 = 0 then 171 else 168)*(D-13063680005040)^3 ≤ 2744*n ∧ Exact n D
```

**1. Signed labels.** Set $w=171$ for even $D$ and $w=168$ for odd $D$. Label seven directions in order by

| $w$ | Labels | Source |
| --- | --- | --- |
| 171 | 1, 28, 29, 6, 17, 83, 85 | [Reproducible search](seeds.py) |
| 168 | 79, 56, 52, 62, 49, 27, 45 | [CSLib Frontier #15698](https://github.com/cslib-community/cslib-frontier/pull/15698) |

Every residue modulo $w$ is a signed sum on three distinct indices. The kernel checks both tables. In the first, the 280 signed triples give 96 residues once, 53 twice, 10 three times and 12 four times. Zero is covered by $1+28-29$ and its negative.

**2. Simultaneous directions.** Take $L=360$, $q=Lt+1$, $t\ge0$, and $n=wq^3$. For $i=-3,\ldots,3$ put $g_i=L^2+Liq+i^2q^2$. For each selected triple $(i,j,k)$ let

$$r_i(X,Y,Z)=\frac{L}{(i-j)(i-k)}(jkX-(j+k)Y+Z),$$

with cyclically permuted formulas for $j,k$. Each multiplier is integral. The sums of $r_i$, $ir_i$ and $i^2r_i$ over this triple are respectively $LX,LY,LZ$. The kernel checks these three identities on basis vectors for all 35 triples and extends by linearity. Consequently

$$\sum_i r_i(X,Y,Z)g_i=L(L^2X+LqY+q^2Z).$$

For any integer $m$, write $m\equiv L^3(x+qy+q^2z)\pmod{q^3}$ using digits in $[0,q)$. This works since $L[-t(q^2+q+1)]=1-q^3$. With $u_i=r_i(x,Ly,L^2z)$ we have $\sum_i u_i g_i\equiv m\bmod q^3$.

**3. Short coefficients.** Put $a_i=\lfloor u_i/q\rfloor$, $A=\sum a_i$, $B=\sum ia_i$. The identity above gives

$$q\sum a_i g_i\equiv L(LqA+q^2B)=\sum r_i(0,A,B)g_i\pmod{q^3}.$$

Thus replace $u_i$ by $(u_i\bmod q)+r_i(0,A,B)$. The triangle inequality gives $|r_i(X,Y,Z)|\le3240|X|+2160|Y|+360|Z|$, so $|a_i|\le48\,000\,000$, $|A|\le144\,000\,000$, $|B|\le432\,000\,000$. The correction has magnitude at most $H=466\,560\,000\,000$. Starting from $m+180t\sum g_i$ and subtracting $180t$ from each final coefficient centers the interval at zero, of radius $180t+H$.

**4. Graph and padding.** Use the nonzero residues among $\pm(b_i+w a g_i)$ for $|a|\le180t+H$. For a target choose its signed label triple, subtract that sum and divide the difference by $w$. Realize this integer modulo $q^3$ by step 3. With a negative sign choose the negative parameter, so the direction still contributes the desired coefficient. No coprimality of $w$ and $q$ is needed.

The degree is at most $14(q+2H)$. Set $t=\lfloor(D-13\,063\,680\,000\,015)/5040\rfloor$. This leaves at least one free step, and $D-C\le14q$. Since $n$ has parity opposite to $D$, one may add an unused involution if available and then inverse pairs. If no involution remains, the unused steps are paired, forcing the remaining deficit to be even. The group has room since $(D+1)^2<n$. That inequality also rules out diameter two after padding, because two padded steps reach at most $(D+1)^2$ destinations.

Finally $2744n=w(14q)^3\ge w(D-C)^3$. This first family supplies the even-degree branch of the uniform estimate below.

## 5. A second construction for odd degrees

**LEAN-VERIFIED** · [Mixed.lean](Mixed.lean) and [Comparison.lean](Comparison.lean). The preceding degree formula uses an odd radix. At odd degree we need even order, so it cannot use $171q^3$. The new construction changes the order to $171q^2(q+1)$. It uses the idea of allowing one coordinate with different divisibility constraints from [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892). The formulas below work in a single cyclic group.

Use labels modulo 171 from step 1. Assign them the seven integer indices
$$0,\ 210,\ 216,\ 220,\ 224,\ 225,\ 240.$$
These are chosen so that each nonzero pairwise difference divides both entries of the pair. In particular every triple of distinct indices gives an integer $jk/((i-j)(i-k))$. Let $L=8\,382\,528\,000$ be the least common multiple of the absolute denominators $(i-j)(i-k)$. Put $q=Lt+1$ and $M=q^2(q+1)$. Define

$$g_i=Li^2+qi+q^2,\qquad r_i(x,y,z)=\frac{Lx-L(j+k)y+jkz}{(i-j)(i-k)}.$$

The three moments of $r$ against $i^2,i,1$ are $Lx,Ly,z$, respectively. In particular the last digit needs no factor $L$. This matters because $q+1$ and $L$ are both even. The kernel verifies the moment identities on all 35 supports.

To represent $m$, take $x=t^2m\bmod q$ and $a=(m-L^2x)/q$. Take $y=-ta\bmod q$ and $b=(a-Ly)/q$. The quotients are integral since $-Lt\equiv1\bmod q$. Take $z=b\bmod(q+1)$. Then

$$\sum r_i(x,y,z)g_i=L^2x+qLy+q^2z\equiv m\pmod M.$$

Write $c_i=r_i(x,y,z)$ and $f_i=\lfloor c_i/q\rfloor$. Use $A=\sum i^2 f_i$ and $B=\sum(i-1)f_i$. Since $q^3\equiv-q^2\bmod M$, one has

$$q\sum f_i g_i\equiv LqA+q^2B=\sum r_i(0,A,B)g_i\pmod M.$$

Replace $c_i$ by $(c_i\bmod q)+r_i(0,A,B)$. Both $A$ and $B$ have absolute value at most $8\,400\,000\,000$. Indeed $qA=Lx-\sum i^2(c_i\bmod q)$ and $qB=Ly-z-\sum(i-1)(c_i\bmod q)$. Each weight has absolute value at most 57,600. Thus the correction has absolute value at most $H'=4\cdot10^{22}$ by the coefficient bounds in `Mixed.bounds`. As before, shift the target by $\frac{q-1}{2}\sum g_i$ and subtract $(q-1)/2$ from each answer. Step 4 now gives degree at most $14(q+2H')$ on $171M$ vertices.

## 6. The uniform result

For odd $D$ take $t=\lfloor(D-28H'-15)/(14L)\rfloor$. For $D\ge 3\cdot10^{24}$ the order exceeds $(D+1)^2$, we have room to pad to degree exactly $D$, and $D-1.2\cdot10^{24}\le14q$. Step 4 supplies a stronger estimate for even $D$. The combined theorem is

```lean
theorem all_degrees (D : ℕ) (hD : 3000000000000000000000000 ≤ D) :
    ∃ n : ℕ, 171*(D-1200000000000000000000000)^3 ≤ 2744*n ∧ Exact n D
```

The additive loss is large. For $D\ge 4.8\cdot10^{27}$ the factor $D-1.2\cdot10^{24}$ is at least $3999D/4000$. Cubing this inequality suffices to give $255D^3<4096n$. The theorem `Cubic.asymptotic` also proves the lower estimate with any positive error in the coefficient. Neither conclusion uses the external convergence theorem.
