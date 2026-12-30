from itertools import combinations
from collections import Counter
def faces(F):
    return {s for t in F for k in range(len(t)+1) for s in combinations(t,k)}
def boundary(F):
    c=Counter(s for t in F for s in combinations(t,3))
    assert set(c.values())<={1,2}
    return {s for s,n in c.items() if n==1}
def link(F,s):
    return {tuple(x for x in t if x not in s) for t in F if set(s)<=set(t)}
def contraction(F,u,v):
    return {tuple(sorted({u if x==v else x for x in t})) for t in F}
Q={tuple(map(int,s)) for s in '1249 1269 1569 1589 1489 1458 1457 4578 1256 0125 0256 0123 1234 1347'.split()}
maps=[(0,1,2,3,4,5,6,7,8,9),(0,10,2,3,4,11,6,7,8,12),(9,13,8,5,7,14,4,1,3,15),(9,16,6,5,0,17,2,1,3,18),(12,19,8,11,7,20,4,10,3,21),(12,22,6,11,0,23,2,10,3,24)]
T={tuple(sorted(m[x] for x in t)) for m in maps for t in Q}
assert len(T)==84
history=[[1, 5], [10, 11], [2, 4], [13, 14], [8, 15], [8, 13], [1, 8]]
expected={(1, 7, 10, 19), (2, 6, 22, 23), (6, 9, 16, 17), (6, 12, 22, 23), (1, 12, 19, 20), (2, 6, 10, 12), (3, 7, 19, 20), (1, 2, 3, 7), (3, 16, 17, 18), (0, 3, 22, 23), (2, 22, 23, 24), (3, 19, 20, 21), (2, 16, 17, 18), (7, 10, 19, 20), (3, 7, 10, 20), (1, 2, 6, 9), (0, 6, 16, 18), (1, 7, 19, 21), (2, 3, 7, 10), (0, 2, 3, 10), (1, 2, 7, 10), (0, 3, 16, 18), (1, 6, 9, 16), (1, 2, 10, 12), (1, 2, 19, 21), (2, 6, 16, 18), (3, 22, 23, 24), (1, 10, 12, 19), (2, 19, 20, 21), (2, 6, 12, 23), (0, 6, 22, 24), (0, 1, 16, 17), (0, 1, 6, 16), (0, 1, 2, 3), (0, 3, 10, 23), (0, 1, 2, 6), (0, 1, 3, 17), (2, 6, 22, 24), (0, 6, 10, 22), (0, 10, 22, 23), (2, 6, 16, 17), (0, 3, 16, 17), (3, 7, 19, 21), (1, 2, 19, 20), (0, 3, 22, 24), (1, 2, 12, 20), (0, 2, 6, 10), (6, 10, 12, 22), (2, 6, 9, 17)}
weights={(0, 1, 17): 1, (0, 3, 16, 17): 1, (0, 3, 22, 23): 1, (0, 10, 23): 1, (0, 17): -1, (0, 23): -1, (1, 2, 19, 20): 1, (1, 12, 19, 20): 1, (1, 17): -1, (1, 19, 20): -1, (2,): 1, (2, 6, 16, 17): 1, (2, 6, 22, 23): 1, (2, 16): -1, (2, 16, 18): 1, (2, 18): -1, (2, 19): -1, (2, 19, 21): 1, (2, 21): -1, (2, 22): -1, (2, 22, 24): 1, (2, 24): -1, (3,): 1, (3, 7, 19, 20): 1, (3, 16): -1, (3, 16, 18): 1, (3, 18): -1, (3, 19): -1, (3, 19, 21): 1, (3, 21): -1, (3, 22): -1, (3, 22, 24): 1, (3, 24): -1, (6, 9, 17): 1, (6, 12, 23): 1, (6, 17): -1, (6, 23): -1, (7, 10, 19, 20): 1, (7, 19, 20): -1, (9, 17): -1, (10, 19, 20): -1, (10, 23): -1, (12, 19, 20): -1, (12, 23): -1, (17,): 1, (19, 20): 1, (23,): 1}
for u,v in history:
    F=faces(T); B=boundary(T); BF=faces(B)
    assert (u,v) in BF
    for K in (F,BF): assert link(K,(u,))&link(K,(v,))==link(K,(u,v))
    S=T|{tuple(sorted((*t,25))) for t in B}
    SF=faces(S)
    assert link(SF,(u,))&link(SF,(v,))==link(SF,(u,v))
    TT={t for t in contraction(T,u,v) if len(t)==4}
    assert faces(TT)==contraction(F,u,v)
    assert faces(boundary(TT))==contraction(BF,u,v)
    assert faces(TT|{tuple(sorted((*t,25))) for t in boundary(TT)})==contraction(SF,u,v)
    T=TT
    print(u,v, len(T),len(boundary(T)))
assert T==expected
F=faces(T)
assert Counter(map(len,F))=={0:1,1:18,2:82,3:114,4:49}
assert set(weights)<=F and Counter(weights.values())=={-1:24,1:23}
hist=Counter(sum(weights.get(s,0) for s in faces({t}) if set(r)<=set(s)) for t in T for r in faces({t}))
assert hist=={0:616,1:164,2:4}
print('PASS',dict(hist),'sum',sum(weights.values()))
