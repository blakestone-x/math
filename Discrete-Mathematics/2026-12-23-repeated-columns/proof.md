# Counting the extra jumps

**LEAN-VERIFIED** · [Theorem and scope](README.md) · [Compiler](verification.txt) · [Kernel](kernel.txt)

The starting pattern has $p$ odd labels, two even labels at zero and $2p-2$ even labels elsewhere. Assigning $\sqrt L$ jumps per label would suggest $2np/(3p)^2\to4/9$. The next four steps bound the actual cost even if the sizes vary.

## 1. Count every missing label

For $s\ne0$, look at the even targets $(s,2z)$ and divide the second coordinate by two. Use the two values $f(s)\pm a$ and the sums $f(i)+f(j)$ for distinct nonzero $i,j$ with $i+j=s$, taking each unordered pair once. Write $E_s$ for the number of missing $z$ and $E=\sum_{s\ne0}E_s$. There are exactly $p$ slots, including both signs even when they coincide.

At most $1+E_s$ slots give any particular value. If $E_s=0$ and $s=2t$, summing the slots gives

$$f(2t)-f(t)=K,\qquad K=\sum_{z\in\mathbb Z_p}z-\sum_{i\in\mathbb Z_n}f(i).$$

Indeed $t$ is the excluded midpoint, $s$ occurs twice and the two added signs cancel. [Rows.lean](lean/Rows.lean) proves these facts for each row. Consequently at most $2(n-1+E)$ ordered pairs of distinct nonzero indices with nonzero sum have output $K$.

## 2. Force many pairs with the same output

Exclude the $x$ with $63x=0$ or $15x=0$. This removes at most 78 indices in a cyclic group.

* For each remaining $x$ with no loss at $2x$, the pair $(2x,-x)$ gives $K$. There are at least $n-78-E$ choices.
* For $x$ with no loss at $2x,-4x,8x$, the pair $(8x,-x)$ gives $K$. Subtract the middle increment from the sum of the other two, using $f(-i)=-f(i)$. These three multiplications are bijective, so at least $n-78-3E$ choices remain.

Count both orientations. Within a family the second coordinate identifies $x$. Equality between the two families in the same orientation would imply $6x=0$, excluded since $n$ is odd. Equality after swapping implies $(rt-1)x=0$ for $r,t\in\{2,8\}$. The factors are $3,15,63$. The exclusions also ensure the entries are distinct and their sum is nonzero. [Chains.lean](lean/Chains.lean) therefore gives

$$2(2n-156-4E)\le2(n-1+E),\qquad n\le5E+155.$$

## 3. A repeated column has a real cost

Set $S=T\cup\{0\}$, $w_i$ equal to its size over column $i$, and $W=\lfloor\sqrt L\rfloor$. For $s=2t\ne0$, a missing value can only be $2f(t)$ or $f(s)$. The former needs two jumps in column $t$, the latter a single jump. The two values may coincide. [Model.lean](lean/Model.lean) checks these alternatives by projecting a walk.

Let $H=\{t\ne0:1000w_t\ge1413W\}$. If $1000w_s<L$, a single jump cannot fill a missing value by itself. Hence $E_s\le1$. If a value is missing, the unordered pairs in column $t$ and the singles in column $s$ must satisfy

$$L\le w_s+\frac{w_t(w_t+1)}2.$$

Since $W\ge10^7$, this forces $t\in H$. When $1000w_s\ge L$, charge both possible missing values to $w_s$. Thus $LE_s\le L\mathbf1_{s\in 2H}+2000w_s$. Summing and applying Step 2 gives

$$L(n-155)\le 5L|H|+10000|S|.$$

If $|S|\le4pW$, then $p\ge10^5$ and $W\ge10^7$ imply $1000|H|\ge398p$. A larger set already pays the required cost. See [Diagonal.lean](lean/Diagonal.lean).

## 4. No savings elsewhere can cancel this cost

For any $k$ nonzero columns $U$, let $D_U=\sum_{i\in U}w_i$. In the even target space of $np$ labels, remove the following.

* Labels of sums using at least one column outside $U$ under the single-valued map $f$, including $f(0)=0$. The ordered domain has size $n^2-k^2$. At most $(n^2-k^2+n)/2$ labels occur after swapping.
* At most $2n$ labels from the exceptional choices $\pm a$.
* The $p$ labels at column zero.

At least $(k^2-10p)/2$ labels remain. Every one needs its entire fiber covered from $U$ alone, so $(k^2-10p)L\le D_U(D_U+1)$. For $2k\ge p$ this gives $kW\le D_U+20W$. See [Pairs.lean](lean/Pairs.lean) and [Reserve.lean](lean/Reserve.lean).

Select $b=\lfloor398p/1000\rfloor$ columns from $H$. Set aside $p$ other nonzero columns $B$. For each $i\in B$, odd targets need a sum between columns $i$ and zero. Consequently $w_iw_0\ge pL$, so $D_B+w_0\ge2pW$. Apply the preceding estimate to the remaining $k=p-2-b$ columns.

[Price.lean](lean/Price.lean) adds these disjoint costs. With $D=|S|-1$, they give

$$D+1\ge (1.413b+2p+k-20)W,\qquad 1000D\ge3164p(W+1).$$

Finally $M=2npL<4p^2(W+1)^2$. Squaring gives $2502724M<1000000D^2$ in [Ceiling.lean](lean/Ceiling.lean). The large numerical cutoffs give slack in this last estimate and in Step 3. They are sufficient, with no claim of optimality.
