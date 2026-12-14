"""Exact supplementary checks; no geometric search or finite extrapolation."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations, product
from math import comb

assert __debug__
V = set(range(6))

# Distinct directions and the two defects.
possible = []
for d in (1, 2):
    q = 6 + d
    for t in range(3):
        if (15-4*t) * (q-6) <= q:
            possible.append((d,t))
            assert (15-4*t) * (q-6) == q
            assert 5-t < q-3
    for r in range(4):
        m,p = q-r,3-r
        if m == 7:
            assert 6-d > 4-r and 12-d-(3-r) == 8
        if m <= 6:
            assert 6-d >= p+3
            assert min(6-(2 if d == 2 else 0),8-2*d) > 2*p
assert possible == [(1,2)]
print("Secants and defect ranks: PASS")

# Compression ranks and the mixed bidegrees at a seven-dimensional radical.
for l in range(5, 20):
    assert 2*(l-2)>l
    assert sum(min(a,l-a)<2 for a in range(l+1)) == 4
assert [comb(3,a)*comb(3,4-a) for a in (1,2,3)] == [3,9,3]
print("Seven-dimensional moment gate: PASS")

profiles = set()
for row in product(range(5), repeat=5):
    unequal = sum(row[i]!=row[j] for i,j in combinations(range(5),2))
    if 6*unequal <= 30:
        profiles.add(tuple(sorted(Counter(row).values())))
    assert not unequal or 6*unequal > 15
assert profiles == {(5,), (1,4)}
cycles = Counter()
for pi in permutations(range(6)):
    def length(i):
        k,h = pi[i],1
        while k != i:
            k = pi[k]
            h += 1
        return h
    lengths = {length(i) for i in V}
    if 1 in lengths or len(lengths)>1:
        continue
    n = lengths.pop()
    cycles[n]+=1
    if n == 2:
        assert all(pi[pi[i]]==i for i in V)
        continue
    same = set()
    for i in V:
        pairs = []
        for j in V-{i,pi[i]}:
            if pi[j]==i:
                continue
            pairs.append({j,pi[j]})
            same.add(tuple(sorted(V-{i,pi[i],j,pi[j]})))
        assert len(pairs)==3 and not set.intersection(*pairs)
        # Two overlapping pairs intersect on a single block by triple independence.
        assert any(len(a & b)==1 for a,b in combinations(pairs,2))
    linked = {0}
    for _ in range(6):
        for i,j in same:
            if i in linked or j in linked:
                linked.update((i,j))
    assert linked==V
assert cycles == {2:15,3:40,6:120}
print("Column profiles and uniform derangements:",sorted(profiles),sorted(cycles.items()))

# Leading monomial test after (8)-(9). All but the four pure powers disappear.
def divides(a,b):
    return not (Counter(a)-Counter(b))
def drops(s):
    return any(divides(a,s) for a in ("xy","XY","xxX","xXX","yyY","yYY"))
def reduces(s):
    return drops(s) or any(divides(a,s) and drops("".join((Counter(s)-Counter(a)).elements())+b)
                           for a,b in [("xY","yX"),("yX","xY")])
for deg in (3,4):
    for word in combinations_with_replacement("xXyY",deg):
        s="".join(word)
        if len(set(s))==1 or drops(s):
            continue
        assert reduces(s)

# Compute formal quadratic leading parts modulo the three relations of (8).
def quad(*terms):
    ans=Counter()
    for c,s in terms:
        w="".join(sorted(s))
        if w in ("xy","XY"): continue
        if w=="Xy": w,c="Yx",-c
        ans[w]+=c
    return ans
def rem(t,s):
    out=t.copy()
    out.subtract(s)
    return out
def pure(lin,table):
    return Counter({u:sum(c*table[key][u+u] for c,v,key in lin if v==u)
                    for u in "xXyY"})

for idx in range(8):
    a,b,c,d,f,g,h,i=(int(s==idx) for s in range(8))
    r=tuple(zip([a,b,c,d],"xXyY"))
    t=tuple(zip([g,f,i,h],"xXyY"))
    # Coefficients from z,Z,w,W' in the cross block. Add and subtract
    # the two identities to obtain the four reductions of v(A+B).
    rows=[(f+h,b+d,-(f-h),-(b-d)),(g+i,a+c,-(g-i),-(a-c))]
    table={}
    for (s1,s2,s3,s4),labels in zip(rows,("xy","XY")):
        for sign,u in zip((1,-1),labels):
            l,m=s1+sign*s3,s2+sign*s4
            assert l%2==m%2==0
            q=quad((l//2,"xx"),(l//2,"yy"),(m//2,"XX"),(m//2,"YY"))
            form=r if u in "xy" else t
            other={"x":"Y","y":"X","X":"y","Y":"x"}[u]
            table[u]=rem(q,quad(*[(v,w+other) for v,w in form]))
    A,B,M="xX","yY","xY"
    assert table["x"]==quad((h,"xx"),(h,"yy"),(d,"XX"),(-a,M),(-c,B))
    assert table["X"]==quad((c,"XX"),(c,"YY"),(i,"xx"),(f,M),(-h,B))
    assert table["y"]==quad((f,"xx"),(f,"yy"),(b,"YY"),(-a,A),(c,M))
    assert table["Y"]==quad((a,"XX"),(a,"YY"),(g,"yy"),(-f,A),(-h,M))
    table["XM"]=quad(*[(v,w+"x") for v,w in t])
    table["xM"]=quad(*[(-v,w+"X") for v,w in r])
    assert pure([(1,"x","y")],table)==Counter(x=f)
    assert pure([(1,"x","X"),(-1,"X","x")],table)==Counter(x=i,X=-d)
    assert pure([(1,"x","XM"),(-1,"X","xM")],table)==Counter(x=g,X=b)
assert all(reduces("xx"+w) for w in ("xX","yY","xY","XX","YY"))
print("Matched-pair graded monomials and coefficient reductions: PASS")

sizes=[]
for a in range(9,20):
    for b in range(4,a+1):
        for m in range(a//2,10):
            if 18<=a+b<=19 and a<=2*(10-m):
                sizes.append((a,b,m))
assert sizes==[(9,9,4),(9,9,5),(10,8,5),(10,9,5)]
print("Angular profiles:",sizes)
