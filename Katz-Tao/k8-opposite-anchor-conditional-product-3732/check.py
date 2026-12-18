# Verify all measured forms are uniformly distributed on each parity coset.
from itertools import combinations
coords=range(8)
forms=[((),7)]+[((i,),7) for i in coords]+[(p,6) for p in combinations(coords,2)]
for j,(u,v) in enumerate(combinations(coords,2),8):
    forms += [((j,)+x,7) for x in ((),(u,),(v,),(u,v))]
assert len(forms)==149 and sum(w for row,w in forms)==145*7
assert sum(w for row,w in forms if row)==144*7
assert all(1<=len(set(row))<=3 for row,w in forms if row)
assert all(max(row)<36 for row,w in forms if row)
for row,w in forms:
    if not row: continue
    i=row[0]; j=next(k for k in range(36) if k not in row)
    # Translation by these two bits preserves total parity and flips this form.
    assert len({i,j})%2==0 and len(set(row)&{i,j})%2==1
# h=log2(3)-2/3 > 5/6 since 3^2>2^3, which makes both tests fail.
assert 3**2>2**3 and 5*7>5*6
print('149 distinct tests, weighted total 145; every nonempty row is fair on each parity coset')
