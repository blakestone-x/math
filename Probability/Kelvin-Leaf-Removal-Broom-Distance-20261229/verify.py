#!/usr/bin/env python3
"""Exact finite corroboration and essential small-order checks."""
from math import comb

def c(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def main():
    f=[1,1];D=2;checks=0
    for n in range(4,101):
        f=[2*(f[j] if j<len(f) else 0)+2*3**(n-4)*c(n-2,j)
           for j in range(n-1)]
        D*=6
        v=[f[0],f[0]]+[2*w for w in f[1:]]
        p=[c(n-1,j) for j in range(n)]
        assert sum(v)==2*D and sum(p)==2**(n-1)
        A=[0]*n;B=[0]*n
        for i in range(n):
            for j in range(n):
                d=(0 if i==j else 2 if i<2 and j<2 else
                   max(i,j)-1 if min(i,j)<2 else abs(i-j))
                A[d]+=v[i]*v[j]
                B[abs(i-j)]+=p[i]*p[j]
        a=b=0
        for k in range(n-1,0,-1):
            a+=A[k];b+=B[k]
            assert a*4**(n-1)<b*4*D*D,(n,k)
            checks+=1
        if n<10:
            print(n,sum(A[1:]),sum(A[2:]),4*D*D)
    print("PASS",checks)
if __name__=="__main__":
    main()
