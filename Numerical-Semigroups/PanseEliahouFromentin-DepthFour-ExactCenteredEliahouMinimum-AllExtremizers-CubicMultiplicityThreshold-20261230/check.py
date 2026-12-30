#!/usr/bin/env python3
"""Supplementary exhaustive exact check; no role in the general proof."""
from itertools import product,combinations_with_replacement
from collections import defaultdict
from math import comb

def admissible(B,s,m):
    if len(B)<2 or not (2<=s<=m and B[1]>=s and 3*B[-1]<m+s):return False
    sums=[sum(t)%m for t in combinations_with_replacement(B,3)]
    return len(sums)==len(set(sums))

def generate(B,s,m):
    c=3*m+s
    S={0}
    for z in range(c):
        if z in S:
            S.update(z+m+b for b in B if z+m+b<c)
    assert c-1 not in S
    return tuple(min(x for x in range(i,c+m,m) if x in S or x>=c) for i in range(m))

def main():
    T=E=0
    for m in range(2,11):
        observed=set()
        count=eq=triv=0
        for k in product(range(1,5),repeat=m-1):
            w=(0,)+tuple(i+m*k[i-1] for i in range(1,m))
            if any(w[i]+w[j]<w[(i+j)%m] for i in range(1,m) for j in range(1,m)):continue
            c=max(w)-m+1
            if not 3*m<c<=4*m:continue
            p=[x for x in w[1:] if not any(w[i]+w[j]==x for i in range(1,m) for j in range(1,m))]
            e=1+sum(x<c for x in p)
            L=sum(max(0,(c-1-x)//m+1) for x in w)
            D=(m-1)-len(p)
            v=e*(L-4)-4*D
            bound=-comb(e,3)-e*(e-1)
            B=tuple(sorted([0]+[x-m for x in p if x<c]))
            s=c-3*m
            assert v>=bound
            if e>=2:
                assert (v==bound)==admissible(B,s,m)
                if v==bound:observed.add(w);eq+=1
            else:
                assert v==0
                triv+=1
            count+=1
        predicted=set()
        for mask in range(1,1<<(m-1)):
            B=(0,)+tuple(b for b in range(1,m) if mask>>(b-1)&1)
            for s in range(2,m+1):
                if admissible(B,s,m):predicted.add(generate(B,s,m))
        assert predicted==observed
        T+=count;E+=eq
        print(f'm={m} depth4={count} equality_nontrivial={eq} equality_e1={triv}')
    print(f'PASS total={T}, nontrivial equality={E}')
    # Exhaustive sharp-attainment minima for e=2,3,4,5.
    def find_B(e,m):
        def rec(B,R):
            if len(B)==e:return B
            lo=B[-1]+1 if len(B)>1 else 2
            for b in range(lo,(m-1)//2+1):
                if len(B)>1 and 3*b>=m+B[1]:break
                if len(B)==1 and 2*b>=m:break
                X=[(u+v+b)%m for u,v in combinations_with_replacement(B,2)]
                X += [(u+2*b)%m for u in B]+[(3*b)%m]
                F=set(X)
                if len(F)!=len(X) or F&R:continue
                ans=rec(B+(b,),R|F)
                if ans:return ans
            return None
        return rec((0,),{0})
    for e,expected in ((2,5),(3,13),(4,32),(5,65)):
        for m in range(e*comb(e,2)+e,expected+1):
            B=find_B(e,m)
            if B:
                assert m==expected and admissible(B,B[1],m)
                print(f'e={e} least_m={m} witness_B={B}')
                break
        else:raise AssertionError('no equality witness')
if __name__=='__main__':main()
