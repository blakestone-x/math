from itertools import combinations
from math import gcd
def trial(n,S,L,q,r):
    p=q+L
    assert gcd(n,p*q)==gcd(p,q)==1
    slopes={min(a,(-a)%n) for a in S}
    W=q//2+(n+1)*L
    bad={0} | {(2*a)%n for a in S}|S|{(a+n//2)%n for a in S}
    clean={a for a in S if (-a)%n!=a}
    assert bad|{(a+b)%n for a,b in combinations(clean,2)}==set(range(n))
    costs=[]
    for i,j in combinations(slopes,2):
        assert L%(i-j)==0
        def covers(h):
            return len({((x+y)%q,(i*x+j*y)%p) for x in range(-h,h+1) for y in range(-h,h+1)})==q*p
        h=q//2
        while not covers(h):
            h+=1
            assert h<=W
        costs.append(h-q//2)
    A={(x,z) for x in range(q) for z in range(1,r+1)}
    B={(1,(r*t-1)%p) for t in range(p//r+1)}
    assert len({((x+a)%q,(z+b)%p) for x,z in A for a,b in B})==p*q
    assert all((2*x%q,2*y%p)!=(0,0) for x,y in A|B)
    print('seed',n,'q,p',q,p,'extra widths needed',costs,'holes',len(bad),'repair sizes',len(A),len(B))
for case in [(6,{0,1,2,3,4,5},6,13,3),(8,{0,1,2,4,6,7},24,49,4),(10,{0,1,3,5,7,9},60,61,4),(12,{0,1,3,4,6,8,9,11},60,121,5)]:
    trial(*case)
