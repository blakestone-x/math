#!/usr/bin/env python3
"""Exact finite population and original-role diagnostics for 2761."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb

def direct():
    W=set()
    for beta in range(6,11):
      for a in range(6):
        for R in range(1,4):
          for L in combinations_with_replacement(range(4,22),R):
            k=beta+a+R; t=2*beta+3*a+sum(L)
            if t>21:continue
            for z,b,u,i in product(range(beta),repeat=4):
              if z+b+u+i>=beta:continue
              e=21-t-k+z-u-i; j=k-z
              if e<0:continue
              if max(L)==4 and not u:continue
              assert R==1 and a==0 and 2<=j<k and beta in (6,7)
              W.add((beta,L[0],e,b,u,i,j,z))
    return W

def reform():
    W=set()
    for B in (6,7):
        for l in range(4,20-2*B):
            C=19-2*B-l
            for e,b,u,i in product(range(C+1),repeat=4):
                if e+b+2*u+2*i>C or l==4 and not u:continue
                j=21-2*B-l-e-u-i
                z=B+1-j
                assert 2<=j<=B-1 and z>=2
                W.add((B,l,e,b,u,i,j,z))
    return W

W=direct();assert reform()==W and len(W)==16
mx=Counter();cnt=Counter();tight=[]
for B,l,e,b,u,i,j,z in W:
    assert i<=1 and u<=1 and (not i or b<=1)
    if u and b:assert (B,l,e,b,u,i,j,z)==(6,4,0,1,1,0,4,3)
    C=1+4*e+3*b+(5 if l==4 else 6)*u+2*i+3*j+comb(e,2)
    mx[B,l]=max(mx[B,l],C);cnt[B,l]+=1
    if C==21:tight.append((B,l,e,b,u,i,j,z))
assert cnt=={(6,4):3,(6,5):8,(6,6):3,(6,7):1,(7,5):1}
assert mx=={(6,4):21,(6,5):19,(6,6):13,(6,7):7,(7,5):7}
assert tight==[(6,4,0,1,1,0,4,3)]
print("original population and weighted selectors:",[(p,cnt[p],mx[p]) for p in sorted(mx)])
print("unique tight (beta,l,e,b,u,i,j,z):",tight[0])

words=0; referrals=0
for k in (7,8):
    for sel in product((-1,0,1),repeat=k): # none or chosen endpoint of side
      j=sum(v>=0 for v in sel)
      if not 2<=j<k:continue
      words+=1
      corr={}
      for t,b in enumerate(sel):
        if b<0:continue
        h=(t+1)%k
        corr[t]={(t,b),(h,b^(h==0))}
      graph=set()
      for a,b in combinations(corr,2):
        ca={c for c,_ in corr[a]}&{c for c,_ in corr[b]}
        assert len(ca)<=1
        if not ca:continue
        c,=ca
        h,=(h for v,h in corr[a] if c==v)
        l,=(l for v,l in corr[b] if c==v)
        if h==l:continue
        assert (a,b) not in graph and ((b-a)%k in (1,k-1))
        graph.add((a,b))
      assert len(graph)<=j-1
      referrals+=len(graph)
print("cycle selected subsets with signs / actual cross referrals:",words,referrals)

cells=[("A","U"),("H","U"),("B","U"),("B","P")]
marks=[]
for a,b,c in zip(cells,cells[1:],cells[2:]):
    if a[0]!=b[0] and b[1]!=c[1]: marks.append((a[0],c[1]))
assert marks==[("H","P")] and ("A","P") not in marks
print("terminal P4 one hidden: one actual owner extension HP, old AP absent")
print("PASS exact arithmetic and role diagnostics only")
