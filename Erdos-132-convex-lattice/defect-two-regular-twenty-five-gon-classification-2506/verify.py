"""Supplementary diagnostics, not a finite cutoff. Python 3.9+."""
from itertools import product, combinations
from math import comb, gcd
from fractions import Fraction


def rank(A):
    piv={}
    for row in A:
        x=list(map(Fraction,row))
        for j in range(len(x)):
            a=x[j]
            if not a: continue
            if j in piv:
                x=[u-a*v for u,v in zip(x,piv[j])]
            else:
                piv[j]=[u/a for u in x]
                break
    return len(piv)


# Test the Schur alternatives, including degree-four eigenvalues.
cases=set()
out=[]
for s in range(7,501):
    for q in range(4,8):
        for e in range(q-3):
            assert (2*s-e)*2 > 3*s
            for r in range(4):
                for t in range(1,q//(q-r)+1):
                    if s%t: continue
                    assert 2*s-e > s+t
                    if q-r>2: continue
                    cases.add((q,e,r,t))
                    m=s//t
                    if r==2:
                        assert e==0 and t<=2 and m>=4
                        assert m*(m-2)>comb(m,2)
                    elif e:
                        assert (q,e,r)==(5,1,3) and m>=4
                    elif m<3:
                        out.append((s,q,e,r,t))
            for k in range(3,s):
                unused=s-1-k
                # Lower bound on the rank of equations in unused blocks.
                b=int(unused>0 and e>0)
                if e==3 and 3*unused>s: b=2
                assert 2*k-2*(e-b)>3
assert out==[(8,4,0,3,4)]
print('Schur cases (q,e,r,t):', sorted(cases))
print('exceptional (s,q,e,r,t):',out)

# For m=4 check every nonconstant partition of a column on its orbit.
for n in (3,4):
    for a in product(range(n),repeat=n):
        if len(set(a))>1:
            assert 4*sum(x!=y for x,y in combinations(a,2))>comb(4,2)

# In the exceptional case use actual diagonal blocks of a pencil on
# W with four distinct eigenvalues. Verify all pairwise deletion tests
# span both scalar coefficients of the corresponding mixed entry.
pairs=0
for j,k in combinations(range(8),2):
    coeff=[]
    for i in range(8):
        if i==j or i==k: continue
        tau=i//2
        diag=[[int(a==b)*(a-tau) for a in range(4)] for b in range(4)]
        assert rank(diag)==3
        coeff.append((1,tau))
    assert rank(coeff)==2
    pairs+=1
print('exceptional off-diagonal pairs:',pairs)

for N in range(18,2001):
    for i,j in [(2,3),(3,3)]:
        dim=lambda n:comb(n+2,2)
        assert dim(N)-dim(N-i)-dim(N-j)+dim(N-i-j)==i*j

# Positive control: squared chord vectors of a regular 25-gon in
# Q[X]/Phi_25, with exponents reduced via X^20=-(1+X^5+X^10+X^15).
def reduce25(a):
    a=list(a)+[0]*25
    for k in range(len(a)-1,19,-1):
        for b in (5,10,15,20): a[k-b]-=a[k]
    return a[:20]


def chord(j):
    return reduce25([2*int(i==0)-int(i==j)-int(i==25-j)
                     for i in range(25)])


A=[chord(j) for j in range(1,13)]
assert len(set(map(tuple,A)))==12
assert rank(A)==10
assert [sum(col) for col in zip(*A)]==[25]+[0]*19
assert all(a!=[1]+[0]*19 for a in A)
print('25-gon positive control (n,d,s):',25,len(A),rank(A))
assert [k for k in range(19,500,2)
        if sum(gcd(k,j)==1 for j in range(k))==k-5]==[25]
for missing in range(25):
    T=set(range(25))-{missing}
    axes=[a for a in range(25) if {(a-x)%25 for x in T}==T]
    assert axes==[(2*missing)%25]
    assert sorted(min((x-missing)%25,(missing-x)%25)
                  for x in T)==sorted(list(range(1,13))*2)
print('one-deletion axes and paired chord lists:',25)
