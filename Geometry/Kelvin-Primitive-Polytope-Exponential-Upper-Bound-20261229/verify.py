"""Exact rational certificate and weighted cycle UBT identities."""
from math import comb
Mhi=22757;Lhi=26527;D=10000
assert 105*Mhi**4>2816*D**4
assert Lhi**2-D**2>Mhi*Lhi
assert 21*Lhi**4*200**5<16*D**4*461**5
print('Three exact integer upper rate inequalities: PASS')
checks=0
for d in range(3,15):
 E=[(i,(i+1)%d) for i in range(d)]
 hist=[0]*(d//2+1)
 for mask in range(1<<d):
    selected=[E[i] for i in range(d) if mask>>i&1]
    vertices=[v for e in selected for v in e]
    if len(set(vertices))==len(vertices):hist[len(selected)]+=1
 for l,c in enumerate(hist):
    expected=comb(d-l,l)+(comb(d-l-1,l-1) if l else 0)
    assert c==expected
    checks+=1
print('Exact cyclic matching coefficients:',checks)
