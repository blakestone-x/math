"""Evaluate every 861x861 tangency determinant modulo 1000003 at u=1.
Requires python-flint (tested with 0.9.0) and SymPy.
"""
from functools import lru_cache
import sympy as S
from flint import nmod_mat
from extract import selected,mono,X,axes
P=1000003
@lru_cache(None)
def res(f,b):
    """Sparse polynomial arithmetic in the three plane coordinates."""
    if f.is_Number:
        assert f.is_Integer
        return {(0,0,0):int(f)%P}
    if f.is_Symbol:
        if f==X[b]:return {}
        return {tuple(int(f==x) for x in axes(b)):1}
    if f.is_Add:
        d={}
        for term in f.args:
            for k,c in res(term,b).items():d[k]=(d.get(k,0)+c)%P
        return d
    if f.is_Pow:
        a,n=f.args
        assert n.is_Integer and n.is_positive
        return mul(res(a**(n//2),b),res(a**(n-n//2),b))
    assert f.is_Mul
    d={(0,0,0):1}
    for term in f.args:d=mul(d,res(term,b))
    return d
def mul(a,b):
    o={}
    for (i,j,k),x in a.items():
        for (l,m,n),y in b.items():
            q=(i+l,j+m,k+n)
            o[q]=(o.get(q,0)+x*y)%P
    return o
for b in range(3):
    cols=[]
    for p,m in selected(S.S.One,b):
        terms=mul(res(p[b],b),res(m,b))
        assert all(sum(k)==40 for k in terms)
        cols.append([terms.get(k,0) for k in mono(3,40)])
    assert len(cols)==861
    d=nmod_mat(cols,P).det()
    assert d
    print(f'B{b+1}: 861 by 861 determinant at u=1 modulo {P}: {d}',flush=True)
