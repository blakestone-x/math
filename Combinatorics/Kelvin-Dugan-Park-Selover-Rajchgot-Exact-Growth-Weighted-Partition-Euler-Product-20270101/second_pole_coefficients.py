"""Exact finite checks: actual permutations vs independent partition formula."""
from collections import Counter
from itertools import permutations
from math import comb

def inv_maj_raj(p):
    n=len(p)
    lis=[1]*n
    for a in range(n-1,-1,-1):
        lis[a]=1+max((lis[b] for b in range(a+1,n) if p[b]>p[a]),default=0)
    inv=sum(p[a]>p[b] for a in range(n) for b in range(a+1,n))
    maj=sum(a+1 for a in range(n-1) if p[a]>p[a+1])
    raj=sum(n-a-lis[a] for a in range(n))
    return raj-inv,raj-maj

def tag1_ok(p):
    # Compare longest increasing lengths with and without the maximum
    # from each other start, independently of the insertion cost formula.
    n=len(p)
    def lens(skip):
        L=[0]*n
        for a in range(n-1,-1,-1):
            if skip and p[a]==n: continue
            L[a]=1+max((L[b] for b in range(a+1,n) if p[b]>p[a]),default=0)
        return L
    a,b=lens(False),lens(True)
    return all(a[k]==b[k] for k,x in enumerate(p) if x!=n)

I=3
U={}
A_direct={}
for n in range(1,9):
    u=Counter();a=Counter()
    for p in permutations(range(1,n+1)):
        i,j=inv_maj_raj(p)
        if j==0:
            u[i]+=1
            if tag1_ok(p): a[i]+=1
    U[n]=u;A_direct[n]=a

def partitions(k, bound):
    dp=[1]+[0]*k
    for j in range(1,bound+1):
        for t in range(j,k+1): dp[t]+=dp[t-j]
    return dp[k]

A=[1]+[sum(sum(U[l][d]*partitions(i-l-d,l)
                for d in range(i-l+1)) for l in range(1,i+1))
       for i in range(1,I+1)]
for i in range(I+1):
    for n in range(max(2*i+2,2),9):
        assert A_direct[n][i]==A[i],(n,i,A_direct[n][i],A[i])
assert A==[1,1,3,7],A
print("Direct stable prefix counts vs partition formula through I=3:",A)
print("Checked",sum(__import__('math').factorial(n) for n in range(1,9)),"permutations.")
