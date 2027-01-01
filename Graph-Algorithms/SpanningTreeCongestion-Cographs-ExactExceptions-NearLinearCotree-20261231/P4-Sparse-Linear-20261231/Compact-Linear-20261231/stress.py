from marked import *
from test import check
from random import Random
rng=Random(822)
def random(n,j,sp=False):
 if n==1:return ()
 if sp and n>=4 and rng.randrange(6)==0:
    k=rng.randint(2,n//2)
    return ('T' if k==2 or rng.randrange(2) else 'F',k,random(n-2*k,rng.randrange(2),sp) if n>2*k else None)
 r=rng.randrange(7)
 if r==0:return ('J' if j else 'U',)+((),)*n
 if r==1:s=1
 elif r==2:s=n//2
 else:s=rng.randrange(1,n)
 a,b=random(s,not j,sp),random(n-s,not j,sp)
 return ('J' if j else 'U',a,b)
def reduce(t):
 if t==():return ()
 if t[0] not in 'JU':return (t[0],t[1],reduce(t[2]) if t[2] else None)
 z=[t[0]]
 for i in t[1:]:
    a=reduce(i)
    if a and a[0]==t[0]:z.extend(a[1:])
    else:z.append(a)
 return tuple(z)

if __name__=='__main__':
    for i in range(1000):
        n=rng.randint(13,95)
        x=reduce(random(n,True,True))
        check(x,False)
    print('random decompositions',1000)
    for n in range(3,80):
        a=('U',(),())
        b=('U',)+((),)*n
        t=('J',a,b,b)
        assert solve(t)[0]==2*n+2
    print('tripartite family',77)
    t=('J',('U',(),()),('U',(),()),('U',(),('J',(),('U',(),()))))
    assert solve(t)[0]==8
    t=('J', ('U', ('J', (), ('U', ('J', (), ()), ('J', (), (), ()))), ('J', ('U', (), (), ()), ('U', ('J', (), ()), ('J', (), ())))), ('U',)+((),)*14)
    assert solve(t)[0]==29
    u,d=prepare(t)
    assert trial(t,1)(31) in range(6)
    from census import graph
    from test import oracle
    assert all(not oracle(graph(t),d,i,31) for i in range(6,27))
    print('shortcut regressions',2)
