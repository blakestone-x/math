# An infinite continuation with two circular collisions at breadth at least six

The [adjacent-swap result](shift-defect.md) gave two specific circular three-deletion collisions at every verified greedy row from 18 through 28. The following construction shows they can both persist in an infinite extension of the verified row-28 circle even while circular breadth stays at least six. **The extension is explicit, not claimed to be the greedy continuation.**

Use the following seed order on 44 labels:
~~~text
30 43 9 22 35 14 1 27 40 6 19 32 11 24 37 16 3 29 42 8 21 34 13 26 39 5 18 31 44 10 23 36 2 15 28 41 7 20 33 12 25 38 4 17
~~~

For any \(n\ge28\), omit values above \(n\) and replace each seed label \(t\in[32,44]\) by the consecutive block of letters
\[
 t,\ t+13,\ t+26,\ \ldots \le n.
\]
In other words each of 13 high blocks holds one residue modulo 13 in increasing order; labels below 32 retain their fixed positions. Call the resulting circle \(Q_n\). Its restriction to labels at most 28 is the [verified greedy row 28](row-28.md).

## Why both collisions persist

For \(b=3\) and \(b=16\), we will show that \(x\mapsto x+2\) maps the oriented order of \([1,n-2]\setminus\{b\}\) in \(Q_n\) onto the induced order of \([3,n]\setminus\{b+2\}\). This is exactly the equality of circular patterns obtained by deleting \(\{1,2,b+2\}\) and \(\{b,n-1,n\}\).

A cyclic order is determined by the orientations of all ordered triples of distinct labels. In a triple, replace the chosen high labels in each residue block by the same number of *first* labels of that block, in increasing order, and leave all low labels unchanged. This leaves the triple's cyclic orientation unchanged: positions of blocks and low labels are fixed, and each selected internal ordering is retained. The same comparison holds after adding 2 to all three labels. Each high entry is still high, its shifted residue block is determined, and its relative ordering within that block is unchanged. The only low labels that become high after translation are 30 and 31; their images 32 and 33 precede every shifted high label in their respective blocks, so they cause no change in this argument.

At most three labels are compressed inside any block; the largest resulting source label is at most \(44+2\cdot13=70\), and all shifted labels are at most 72. Thus equality of the two orders for the two choices of \(b\) at the single constructed row \(Q_{72}\) proves equality at every later row. It is checked by literal cyclic comparisons in the [checker](verify_shift_family.js); the smaller rows also follow by restriction or by the finite checks.

## Why breadth never falls below six

The same checker verifies each finite row from 28 through 83. Once all thirteen residue blocks contain at least four letters (already the case in \(Q_{83}\)), consider the next inserted maximum \(N\). If its value differs from an earlier value by at least five, their circular Manhattan distance is automatically at least six. For the other cases compare \(N\) with \(N-d\), where \(1\le d\le4\); both labels lie in high blocks. Consecutive blocks in the oriented order have residue difference 5 modulo 13, in either orientation therefore 5 or 8. Residues differing by at most four in absolute value cannot be neighboring blocks. Both arcs between the two labels then contain a full intervening block, at least four positions, so the smaller circular positional distance is at least five. This gives total distance at least six. Inserting into a circle cannot decrease either arc length between old labels, so the previously verified lower bound continues by induction.

Consequently every \(Q_n\) in this infinite family has circular breadth at least six but has repeated circular three-deletion patterns. In particular it is not sufficient to replace linear distance by circular distance in the linear breadth theorem. This does not contradict that theorem or decide a greedy score comparison.

## Exactly two collisions if both persist

In fact this extension has **exactly** the two circular collision pairs at every size. More generally consider any continuation of the verified row-27 circle, of size \(n>27\), with circular breadth at least five that preserves both indicated last-two collisions. The [row-27 prefix filter](circular-prefix-certificate.md) forces one member of any colliding pair to be \(A_b=\{1,2,b+2\}\), for \(b=3\) or \(b=16\), and forces the other to be \(\{b,u,n\}\) for some \(u\). The known partner is \(B_b=\{b,n-1,n\}\). If some different \(u\) gave equality as well, the two partners would give equal patterns, so deleting \(u\) and deleting \(n-1\) in the reduced circle \(Q_n\setminus\{b,n\}\) would give equal circular one-deletion patterns.

That reduced circle is not of Sós type: its induced initial 15-value pattern inherited from labels \([16]\setminus\{b\}\) already fails the extreme-deletion test. The two fixed-prefix checks for \(b=3,16\) are in the checker, and every Sós circle has Sós lower-label prefixes. It follows from the [one-deletion classification](circular-deletions.md) that the equal deletion pair must lie in a consecutive monotone run. Since \(n-1\) is its largest surviving value, this would require \(n-1\) and \(n-2\) to be neighbors on the reduced circle. Their original circular positional distance is at least four, because their values differ by one and breadth is at least five. Deleting \(b,n\) can shrink it by at most two, so they cannot be neighbors. This rules out a second partner for either \(A_b\). The two classes cannot merge, since deleting \(A_3\) and \(A_{16}\) retains the same maximum at the same rank, which is forbidden in a cyclic collision at circular breadth at least five by the prefix-filter proof.
