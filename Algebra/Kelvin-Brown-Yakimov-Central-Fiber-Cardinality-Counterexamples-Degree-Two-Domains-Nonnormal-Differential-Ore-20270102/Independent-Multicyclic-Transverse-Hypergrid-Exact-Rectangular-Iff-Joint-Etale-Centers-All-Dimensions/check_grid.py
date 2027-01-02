"""Finite consistency checks for the exact hypergrid theorem; not a proof."""
from itertools import product
from math import prod
def ind(a,b): return int(a<b)
def triangle(e,ells):
    levels=[list(product(range(ei),range(li))) for ei,li in zip(e,ells)]
    checked=0
    for levels_i in levels:
        for a,c,b in product(levels_i,repeat=3):
            assert ind(a,b)<=ind(a,c)+ind(c,b)
            checked+=1
        for a,b in product(levels_i,repeat=2):
            alpha,u=a; beta,v=b
            # diagonal sheet uses P precisely when outer base strictly upper.
            assert ind(a,b)==int(alpha<beta or (alpha==beta and u<v))
    return checked
def classify(a,e):
    ell=len(e); levels=tuple(max(j[i] for j in a)+1 for i in range(ell))
    if any(r%q for r,q in zip(levels,e)): return False
    l=tuple(r//q for r,q in zip(levels,e))
    for u in product(*(range(v) for v in l)):
        vals=[a[tuple(alpha[i]*l[i]+u[i] for i in range(ell))] for alpha in product(*(range(q) for q in e))]
        if len(set(vals))!=1: return False
    return True
def check_repeated(e,ells):
    c={u:(sum((i+1)*v for i,v in enumerate(u))%3) for u in product(*(range(l) for l in ells))}
    a={j:c[tuple(j[i]%ells[i] for i in range(len(e)))] for j in product(*(range(ei*li) for ei,li in zip(e,ells)))}
    assert classify(a,e)
    assert sum(a.values())==prod(e)*sum(c.values())
    for j in a:
        altered=dict(a); altered[j]+=1
        assert not classify(altered,e)
    return len(a)
if __name__=='__main__':
    t=0; cells=0
    for ell in (2,3,4):
        for e in product((2,3),repeat=ell):
            for ls in product((1,2),repeat=ell):
                t+=triangle(e,ls); cells+=check_repeated(e,ls)
    diag={(i,j):2*int(i==j) for i,j in product(range(4),repeat=2)}
    blk={(i,j):2 if i<2 and j<2 else 1 if i>=2 and j>=2 else 0 for i,j in product(range(6),repeat=2)}
    assert not classify(diag,(2,2)) and not classify(blk,(2,2))
    assert [sum(diag[i,j] for j in range(4)) for i in range(4)]==[2]*4
    assert [sum(blk[i,j] for j in range(6)) for i in range(6)]==[4]*6
    print(f'PASS {t} coordinate triangle checks; {cells} single-cell perturbation checks; two strict examples.')

