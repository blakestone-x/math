import collections,json,sys,sympy as S
t=S.symbols('t')
D=[json.loads(line) for line in sys.stdin if line.strip()]
assert [d['ord'] for d in D]==[1,-1]
for d,N,H in zip(D,[88,54],[{1:30,2:30,3:146},{1:13,2:13,3:95}]):
    K=d['K']
    assert len(K)==N
    count=collections.Counter()
    for a in K:
        p=S.Poly.from_list([int(x) for x in a][::-1],t)
        assert p.degree()==6
        for f,m in S.factor_list(p)[1]:
            count[f.degree()]+=m
    assert dict(count)==H
    print('Side',d['ord'],':',N,'sextic guards, all irreducible factors have degree at most 3.')
