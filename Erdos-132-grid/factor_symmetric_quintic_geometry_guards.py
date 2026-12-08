import collections,json,sys,sympy as S
t=S.symbols('t')
D=[json.loads(line) for line in sys.stdin if line.strip()]
assert [d['ord'] for d in D]==[1,-1]
for d,N,H in zip(D,[123,78],[{1:100,2:66,3:157},{1:43,2:55,3:97}]):
    K=d['K'];assert len(K)==N
    count=collections.Counter()
    for a in K:
        p=S.Poly.from_list([int(x) for x in a][::-1],t)
        assert p.degree()>=5
        for f,m in S.factor_list(p)[1]:count[f.degree()]+=m
    assert dict(count)==H
    print('Side',d['ord'],':',N,'geometric guards of degree at least five, all irreducible factors have degree at most 3.')
