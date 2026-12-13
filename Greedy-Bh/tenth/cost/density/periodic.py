"""Prove the least periods, including on each individual progression."""
from count import *

PRIMES=(2,3,5,7,11,13,23)
def verify():
    x=P//30
    for p in PRIMES:
        check(x%p==0 and all(p%j for j in range(2,p)))
        while x%p==0:
            x//=p
    check(x==1)
    print('global period',P,'progression period',P//30)
    print('r, then witness order and exact difference at p =',*PRIMES)
    n=0
    for r in range(30):
        if r in S:
            continue
        tests=[]
        for p in PRIMES:
            for x in (r,r+30,r+60):
                diff=constituent(x+P//p,x)-constant(x)
                if diff:
                    break
            check(diff,r,p)
            tests.append(f'{x}:{diff}')
            n+=1
        print(r,*tests)
    print('strict obstructions',n)
    check(n==175)
    print('constant terms at 0',constant(0),*[constituent(P//p,0) for p in PRIMES])

@cache
def constant(x):
    return constituent(x,x)

if __name__=='__main__':
    verify()
