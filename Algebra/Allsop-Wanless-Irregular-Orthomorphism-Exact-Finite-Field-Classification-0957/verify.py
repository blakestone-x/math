#!/usr/bin/env python3
from itertools import permutations
def rec(a):
    j = len(a)
    if j == 7:
        yield tuple(a)
        return
    used_d = {(v-i) % 7 for i,v in enumerate(a)}
    for y in range(1,7):
        if y not in a and (y-j) % 7 not in used_d:
            yield from rec(a+[y])
F=list(rec([0]))
assert len(F)==19 and len(set(F))==19
G=[(0,)+p for p in permutations(range(1,7))
   if len({0}|{(v-i-1)%7 for i,v in enumerate(p)})==7]
assert set(F)==set(G)
for f in F:
    witnesses=[(g,h) for g in range(7) for h in range(2,7)
       if all((f[(g+h*x)%7]-f[g]-h*(f[(g+x)%7]-f[g]))%7==0 for x in range(7))]
    assert witnesses
    print(''.join(map(str,f)),witnesses[0])
print("PASS: both enumerators agree on 19 normalized orthomorphisms in F7, and every map has a proper cyclotomic translation witness.")
