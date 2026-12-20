"""Exact finite checks of overlap.md. Python 3.10+, standard library only.

Enumerate all orders from independent coordinate permutations in small
orthants. Independently count rank gaps by polynomial products. In one
dimension-four illustration compute the first overlap projections exactly.
"""
from fractions import Fraction as Q
from itertools import permutations,product
from math import factorial as fac,comb,log
from functools import lru_cache
@lru_cache(None)
def joint(k,j,d):
    # Given j shared labels, fix two compatible internal rankings. In each
    # coordinate the non-shared ranks interleave freely in the j+1 gaps.
    m=k-j
    a=[[comb(u+v,u)**d for v in range(m+1)] for u in range(m+1)]
    b=a
    for _ in range(j):
        b=[[sum(a[u][v]*b[s-u][t-v] for u in range(s+1) for v in range(t+1))
            for t in range(m+1)] for s in range(m+1)]
    return Q(fac(j)*fac(m)**2*b[m][m],fac(2*k-j)**d)
def relvar(n,k,d):
    p=Q(1,fac(k)**(d-1))
    assert joint(k,0,d)==p*p and joint(k,k,d)==p
    joint_average=sum(comb(k,j)*comb(n-k,k-j)*joint(k,j,d)/comb(n,k)
                      for j in range(k+1))
    proj=Q(k*k,n)*(joint(k,1,d)/(p*p)-1)
    result=joint_average/(p*p)-1
    assert result>=proj>=0
    return result
def exhaustive(n,d):
    # Relabel by the first coordinate, then enumerate all remaining ranks.
    M=0
    first=[0]*(n+1)
    second=[0]*(n+1)
    for ranks in product(permutations(range(n)),repeat=d-1):
        preds=[[j for j in range(i) if all(r[j]<r[i] for r in ranks)] for i in range(n)]
        level=[1]*n
        M+=1
        for k in range(1,n+1):
            total=sum(level)
            first[k]+=total
            second[k]+=total*total
            level=[sum(level[j] for j in pred) for pred in preds]
    assert M==fac(n)**(d-1)
    for k in range(1,n+1):
        assert Q(first[k],M*comb(n,k))==Q(1,fac(k)**(d-1))
        assert Q(second[k]*M,first[k]**2)-1==relvar(n,k,d)
    print(f'd={d} n={n}: exact means and variances of all {n} chain sizes matched in {M} rank arrays')
def projection(k,d):
    # Explicit double sum for one shared point.
    m=k-1
    total=sum((comb(a+b,a)*comb(2*m-a-b,m-a))**d for a in range(k) for b in range(k))
    J=Q(total*fac(k)**(2*d),k*k*fac(2*k-1)**d)
    proj=k*k*(J-1)
    if k<=8:
        assert J==joint(k,1,d)*fac(k)**(2*d-2)
    H=k**(2.5 if d==2 else d)*(1+log(k) if d==3 else 1)
    return float(proj/H)
if __name__=='__main__':
    for n,d in [(7,2),(5,3),(4,4)]:
        exhaustive(n,d)
    print('N times first variance projection / H_D(k), k=8,16,32,64,128')
    for d in (2,3,4,5):
        print(d,*[f'{projection(k,d):.7f}' for k in (8,16,32,64,128)])
    print('Overlap checks passed. Finite checks do not prove the limiting rates.')
