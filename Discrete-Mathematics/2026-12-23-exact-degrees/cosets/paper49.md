# A packing of 49 left cosets

**LEAN-VERIFIED** · [Lean theorem](lean/Counterexample.lean) · There are 49 pairwise disjoint left cosets in a group of order 288 for which every pair of indices has greatest common divisor 48.

Let $V=C_2^2$ be the group of two-bit words under XOR and put
$$
G=\{(p,r,c)\in S_4\times S_3\times V:\operatorname{sgn}(p)=\operatorname{sgn}(r)\}.
$$
Equality of signs is preserved under products and inverses. Each permutation $p$ admits three choices of $r$ and four choices of $c$, so $|G|=288$.

Label the group elements from 0 through 287 in lexicographic order. For $p$ use its image list on $(0,1,2,3)$, for $r$ its image list on $(0,1,2)$, and for $c$ use the integer encoded by the two bits. Equivalently the label is $12i+4z+c$, where $i$ is the zero-based lexicographic rank of $p$ in $S_4$ and $z=r(0)$. Indeed $r(j)=z+\operatorname{sgn}(p)j\pmod 3$. Multiply permutations by composing from right to left.

Here are 47 six-element sets, one set per row. The space in each row separates two triples.

```
 18  30  66     19  31  67
 78 114 126     79 115 127
166 170 210    167 171 211
 82 158 222     88 152 228
 83 159 223     92 144 232
  0 184 248      3 187 251
  7 191 243     14 174 262
 11 183 247     15 175 263
 38 102 286     39 103 287
 42 106 278     43 107 279
 46  98 282     47  99 283
 34 118 274     35 119 275
104 196 240    122 178 270
 96 200 244    123 179 271
 26 206 218     27 207 219
  8 140 236     10 142 238
  6 138 234     62  74 254
  2 134 230     63  75 255
110 214 258    132 188 280
111 215 259    136 180 284
 70 162 266     71 163 267
 22 130 226     23 131 227
252 256 260      1   5   9
253 257 261     24  28  32
277 281 285     25  29  33
 85  89  93     12  16  20
 87  91  95     13  17  21
 86  90  94     72  76  80
 73  77  81     97 101 105
264 268 272     36  40  44
265 269 273     37  41  45
109 113 117     60  64  68
108 112 116     61  65  69
193 197 201    120 124 128
195 199 203    121 125 129
194 198 202    156 160 164
157 161 165    145 149 153
133 137 141    135 139 143
242 246 250    146 150 154
241 245 249    147 151 155
169 173 177    168 172 176
216 220 224     48  52  56
217 221 225     49  53  57
205 209 213     50  54  58
204 208 212     51  55  59
229 233 237    181 185 189
231 235 239    182 186 190
```

Add the triple $\{4,100,148\}$ and the pair $\{84,192\}$. Sorting all the entries now gives $0,\ldots,287$ with 276 omitted, so the sets are disjoint.

There is a [separate check by hand](hand49.md) using the structure of the layers. For a direct finite check, proceed as follows. For each set $A$ take its first label $a$, interpreted as a group element. The following pseudocode checks closure, with multiplication as above.

```
for A in the 49 sets:
    H = {inverse(a) * x for x in A}, where a is the first entry of A
    for h in H:
        for k in H:
            check h * k belongs to H
```

All $47\cdot36+9+4=1705$ membership tests succeed. The [permutation checker](verify49.py) implements the calculation, using [the same sets](win) with the six-element rows in their original internal order. Each $H$ is nonempty, finite and closed under multiplication, hence a subgroup, and $A=aH$.

The subgroup indices are 48 repeated 47 times, 96 once and 144 once. Every pair has gcd $48<49$. $\square$
