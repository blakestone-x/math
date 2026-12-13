"""Cross-check lower leading counts and the exact cone inequalities in fractions."""
from fractions import Fraction as F
from math import comb, prod
from pathlib import Path
from sys import argv, path

path.insert(0, str(Path(argv[1]) if len(argv)>1 else Path(__file__).resolve().parent))
from rec import P
from minrec import Q
from operator_data import R


def val(a,x):
    return sum(c*x**i for i,c in enumerate(a))


def unfold():
    # Sum the path products before and after imposing alpha+beta<h.
    N = 40
    seq = [0]*(N+1)
    removed = seq[:]
    for h in range(N+1):
        counts = []
        for i in range(N-h+1):
            c = [comb(2*i+h,h-a)*comb(2*i+a,i)*(a+1)//(i+a+1) for a in range(h+1)]
            counts.append(c)
        for i in range(N-h+1):
            for j in range(N-h-i+1):
                n = i+j+h
                seq[n] += sum(counts[i])*sum(counts[j])
                removed[n] += sum(x*sum(counts[j][h-a:]) for a,x in enumerate(counts[i]))
    for n in range(N+1):
        d = 2**n*comb(2*n,n)*(1+F(3*n,2*(n+1)*(n+2)))
        assert d == removed[n]
        for rec in (Q,P):
            if n+len(rec)<=N+1:
                assert sum(val(c,n)*seq[n+i] for i,c in enumerate(rec))==0
        assert sum(val(c,n+1-i)*seq[n-i] for i,c in enumerate(zip(*R)) if i<=n)==0
    print('Direct path sums, exclusions, operator and two recurrences agree for 0..40.')


def newton(samples):
    while samples:
        yield samples[0]
        samples = [y-x for x,y in zip(samples, samples[1:])]


def cone():
    L = [1,F(8,9),F(5,9),F(1,9),F(4192038997487,5921851938327)]
    r = [F(1,10)]+4*[F(1,200)]
    e = [F(1,prod(x-y for y in L if y!=x)) for x in L]
    assert [sum(x**j*v for x,v in zip(L,e)) for j in range(5)]==[0,0,0,0,1]
    assert all(sum(P[j][-1]*(9*x)**j for j in range(7))==0 for x in L)
    # Use signed finite differences instead of monomial positivity after shift.
    # A_j has degree 12, B_ij degree <=13 and the row test degree <=14.
    slab = [[] for _ in range(30)]
    row = [[] for _ in range(5)]
    for n in range(1000,1015):
        A = [9**j*val(p,n)*prod(n+i for i in range(7) if i!=j) for j,p in enumerate(P)]
        G = [sum(a*x**i for j,a in enumerate(A) for i in range(j)) for x in L]
        assert A[6]>0
        for i in range(5):
            B = [-n*e[i]*sum(A)] + [(int(i==j)*L[i]*A[6]-e[i]*G[j]) for j in range(5)]
            for j,b in enumerate(B):
                slab[6*i+j].append(b)
            row[i].append(r[i]*(n-sum(r))*A[6]-(n+1)*sum(x*abs(y) for x,y in zip([1]+r,B)))
    for s in slab:
        a = list(newton(s))
        assert min(a)>=0 or max(a)<=0
    for s in row:
        a = list(newton(s))
        assert min(a)>=0 and a[0]>0
    print('All 30 cone-entry signs and five margins verified in shifted Newton bases.')


if __name__=='__main__':
    unfold()
    cone()
