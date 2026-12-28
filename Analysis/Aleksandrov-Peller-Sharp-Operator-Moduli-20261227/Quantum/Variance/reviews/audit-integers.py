from math import isqrt,comb
from collections import Counter
def ceilq(p,q):
    return -((-p)//q)
count=Counter()
for D in range(9, 1001):
    m=D-1
    h=isqrt(D)
    for k in range(3,101):
        b=ceilq(D+k*k,2*k) if k<=h else (min(k,ceilq(D,h)) if k==h+1 and D<=k*k-2 else ceilq(D,h))
        assert 2*k+m<=D*(k-1)+1<=D*k-b
        for s in range(2,b):
            for r in range(2,min(k,s)+1):
                if D>r*(2*s-r):count['basic']+=1
                elif r<k and ((k>s and m>=r*s) or m>=r*s+s-r): count['cross']+=1
                elif r==s and ((r<k and r*r-r<=m<=r*r-2) or (r==k and m==k*k-2)):count['edge']+=1
                else:raise AssertionError((D,k,s,r,b))
        s=b
        if k<=h or b==ceilq(D,h):
            r=min(k,h)
            extra=m-r*r+1
            assert 0<=s-r<=extra<=(2 if r==k else 1)*r*(s-r)
            count['complete' if r==k else 'partial']+=1
        else:
            r=k
            d=r*r-m
            assert r==s and r>=4 and 3<=d<=r
            e=(d-(1 if d%2 else 2))//2
            a=max(i for i in range(2,r) if comb(i,2)<=e)
            c=a+1
            assert c<=r-1
            assert c<=r-2 or e==comb(a,2)
            assert m-(2*r-1)>=2
            count['incomplete']+=1
print(dict(count))
