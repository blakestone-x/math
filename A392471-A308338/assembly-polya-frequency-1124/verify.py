#!/usr/bin/env python3
"""Offline exact replay. Optional argument: path to OEIS b392471.txt."""
from math import comb, factorial, log, sqrt, exp, pi
from itertools import permutations
from hashlib import sha256
from collections import Counter
import sys

N=150
B=[1]+[0]*N
for j in range(1,N+1):
    cycle=factorial(j-1)
    for n in range(N,j-1,-1):
        B[n]+=comb(n,j)*cycle*B[n-j]
T=[[1]]
for n in range(1,N+1):
    t=[0]*(n+1)
    for j in range(1,n+1):
        w=comb(n-1,j-1)*B[j]
        for k,h in enumerate(T[n-j]):
            t[k+1]+=w*h
    T.append(t)
flat=[v for row in T for v in row]
canonical=''.join(f'{i} {v}\n' for i,v in enumerate(flat))
# Canonicalized data from https://oeis.org/A392471/b392471.txt (Heinz).
assert sha256(canonical.encode()).hexdigest()=='33862c97079022ec05c5dcd7afdfea1a520fd5f53b2916785acbe1f190a0db87'
if len(sys.argv)>1:
    assert list(enumerate(flat))==[tuple(map(int,l.split())) for l in open(sys.argv[1]) if l.strip() and l[0].isdigit()]
print('PASS A392471: all',len(flat),'entries through row 150 match the canonical b-file digest')

# Independently decompose each permutation into cycles, then put distinguishable
# cycles in unlabeled groups, with no repeated length within a group.
def groups(lengths,groups_so_far,total):
    if not lengths:
        total[len(groups_so_far)]+=1
        return
    j=lengths[0]
    for g in groups_so_far:
        if j not in g:
            g.add(j)
            groups(lengths[1:],groups_so_far,total)
            g.remove(j)
    groups(lengths[1:],groups_so_far+[{j}],total)
for n in range(9):
    total=[0]*(n+1)
    for p in permutations(range(n)):
        seen=set()
        lengths=[]
        for i in range(n):
            if i in seen:continue
            j=i
            size=0
            while j not in seen:
                seen.add(j)
                size+=1
                j=p[j]
            lengths.append(size)
        groups(lengths,[],total)
    assert total==T[n]
print('PASS literal permutation and cycle-group enumeration through n=8')

def bareiss(M):
    if not M:return 1
    prev=1
    sign=1
    while len(M)>1:
        j=next((i for i,row in enumerate(M) if row[0]),None)
        if j is None:return 0
        if j:
            sign=-sign
            M[0],M[j]=M[j],M[0]
        x=M[0][0]
        M=[[(x*a-b[0]*c)//prev for a,c in zip(b[1:],M[0][1:])] for b in M[1:]]
        prev=x
    return sign*M[0][0]

# Sylvester condensation, direct Bareiss at a zero denominator or sampled cross-check.
def minors(seq,R):
    n=len(seq)-1
    prev=[1]*(n+1)
    curr=seq
    for r in range(2,R+1):
        nxt=[0]*(n+1)
        for k in range(1,n+1):
            v=curr[k]**2-curr[k-1]*(curr[k+1] if k<n else 0)
            if prev[k]:
                nxt[k],rem=divmod(v,prev[k])
                assert not rem
            if not prev[k] or k in (1,n,n//2) and n<=22:
                direct=bareiss([[seq[k+i-j] if 1<=k+i-j<=n else 0 for j in range(r)] for i in range(r)])
                if prev[k]:assert direct==nxt[k]
                else:nxt[k]=direct
        yield r,nxt
        prev,curr=curr,nxt
for ordered in (False,True):
    for_result={}
    for n in range(1,N+1):
        seq=[v*(factorial(k) if ordered else 1) for k,v in enumerate(T[n])]
        for r,d in minors(seq,6):
            bad=[k for k in range(1,n+1) if d[k]<=0]
            if bad:for_result[r]=(n,bad)
            if r==2:assert not bad
    print('Contiguous orders 2..6; ordered =',ordered,'; last nonpositive row and offsets per order in n=1..150:',for_result)

# A support-hole example with alpha=2 and a noninteger alpha=1/2
# via binomial coefficients. Exact common row scalings do not affect signs.
for name,q,ordered in [('alpha 2 ordered',[0]+[i if i not in (3,7) else 0 for i in range(1,91)],True),
                       ('alpha 1/2 unordered',[0]+[comb(2*i,i) if i not in (3,7) else 0 for i in range(1,91)],False)]:
    W=[[1]]
    for n in range(1,91):
        row=[0]*(n+1)
        for j in range(1,n+1):
            for k,x in enumerate(W[n-j]): row[k+1]+=q[j]*x
        W.append(row)
    bad={}
    for n in range(1,91):
        seq=[v if ordered else v*(factorial(n)//factorial(k)) for k,v in enumerate(W[n])]
        for r,d in minors(seq,4):
            if min(d[1:])<=0:bad[r]=n
    print(name,'last nonpositive contiguous row per order in 1..90:',bad)

# Numerical diagnostics, not proofs. q via descending products, Z via exp
# recurrence, factorial moments via Q exp Q and Q^2 exp Q.
M=3500
q=[1.]+[0.]*M
for j in range(1,M+1):
    for m in range(M,j-1,-1):q[m]+=q[m-j]/j
q[0]=0.
Z=[1.]; F=[0.]; G=[0.]
A=exp(-0.57721566490153286061)
a=sqrt(A)
B0=A*(.5-log(2))-1
for n in range(1,M+1):
    Z.append(sum(j*q[j]*Z[n-j] for j in range(1,n+1))/n)
    F.append(sum(q[j]*Z[n-j] for j in range(1,n+1)))
    G.append(sum(q[j]*F[n-j] for j in range(1,n+1)))
    mean=F[n]/Z[n]
    var=G[n]/Z[n]+mean-mean*mean
    if n<=N:
        tot=sum(T[n])
        assert abs(Z[n]/(tot/factorial(n))-1)<1e-12
        assert abs(mean-sum(k*v for k,v in enumerate(T[n]))/tot)<1e-11
        assert abs(var-sum(v*(k-mean)**2 for k,v in enumerate(T[n]))/tot)<1e-10
    if n in (50,150,500,1500,3500):
        H=a*sqrt(n)+A*.5*log(n)-A*log(2*a)
        logZ=2*a*sqrt(n)+B0-log(2*sqrt(pi))+(A/2-.75)*log(n)+(.25-A/2)*log(A)
        print(f'n={n}: residuals log Z={log(Z[n])-logZ:.8f}, mean={mean-H+.75:.8f}, variance={var-H+a*sqrt(n)/2+1+A/2:.8f}')
        if n<=N:print(f'  exact mode={T[n].index(max(T[n]))}, predicted center={H-1:.8f}')
print('PASS exact tests; numerical diagnostics do not certify asymptotic thresholds')
