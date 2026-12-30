#!/usr/bin/env python3
from math import factorial, gcd, prod
from collections import Counter

def partitions(n, lo=2):
    if n==0:
        yield ()
    else:
        for a in range(lo,n+1):
            if n==a:
                yield (a,)
            elif n-a>=a:
                for tail in partitions(n-a,a):
                    yield (a,)+tail

def bezout(a,b):
    if b==0:
        return a,1,0
    g,u,v=bezout(b,a%b)
    return g,v,u-(a//b)*v

def main():
    total=0
    for n in range(2,41):
        a=b=d=count=0
        F=factorial(n)
        for part in partitions(n):
            c=F//prod(k**e*factorial(e) for k,e in Counter(part).items())
            y=c*part.count(2)
            if not a:
                a,b=c,y
            else:
                g,u,v=bezout(a,c)
                d=gcd(d,(c//g)*b-(a//g)*y)
                a,b=g,u*b+v*y
                if d:b%=d
            count+=1
        assert a==n-1
        if n==2:
            assert (a,b,d)==(1,1,0)
        elif n==3:
            assert (a,b,d)==(2,0,0)
        else:
            D=n*(n-1)*(n-2)*(n-3)
            target=D//2 if n%2==0 else D
            base=-n*(n-1)*(n-3)//2
            assert d==target and b==base%d
            v=(n**3-6*n*n+9*n-3)*(n-3)*n*(n-1)//2
            w=-(n*n-n-1)*(n-3)*n*(n-1)//2
            assert (v-b)%d==(w-b)%d==0
        total+=count
        print(f'n={n:2d} classes={count:6d} HNF=({a},{b};0,{d}) PASS')
    print(f'TOTAL {total} derangement conjugacy classes; n=2..40 PASS')

if __name__=='__main__':
    main()
