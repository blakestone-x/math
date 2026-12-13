from pathlib import Path
from collections import Counter, defaultdict
from math import gcd
B=Path('Greedy-Bh')
def table(name,skip):
    return [tuple(map(int,z.split())) for z in (B/name).read_text().splitlines()[skip:]]
six=[tuple(map(int,z.split())) for z in (B/'sixth/verification.txt').read_text().splitlines()[3:33]]
seven=table('seventh/formula/polynomials.txt',1)
eight=table('eighth/tail/polynomials.txt',1)
E=table('eighth/cutoff/exceptions.txt',1)
assert len(E)==1735 and all(a[0]<b[0] for a,b in zip(E,E[1:]))
E=dict(E)
def poly(rows,n,scale):
    r,*c=rows[n%len(rows)]
    assert r==n%len(rows)
    z=0
    for i in c:z=z*n+i
    y,t=divmod(z,scale)
    assert t==0
    return y
def formula(n):return poly(eight,n,4050000)
def value(n):return E.get(n,formula(n))
def weights(n):
    p=(n+1)**3 if n%2 else (n+1)*(n*n+n+2)
    c=((5,8,7,6),(5,7,7,9),(4,10,6,4),(7,5,9,3),(6,6,8,8),(6,6,8,6))[n%6]
    a=2
    for x in c:a=a*n+x
    return 1,n+1,n*n+n+1,p//2,a//6,poly(six,n,90),poly(seven,n,27000)
def check(h,w,T,m):
    # Split by sign first. Debit the current coefficient before bounding the residual.
    def rec(i,P,N,t):
        if not i: return -N<=t<=P
        a,b=w[i],w[i-1]
        lo,hi=max(0,-((P*b-t)//(a-b))),min(P,(t+N*b)//a)
        for k in range(lo,hi+1):
            if rec(i-1,P-k,N,t-k*a):return True
        lo,hi=max(-N,-((P*b-t)//a)),min(-1,(t+N*b)//(a-b))
        return any(rec(i-1,P,N+k,t-k*a) for k in range(lo,hi+1))
    return rec(6,h,h-m,m*T)
def spots():
    with open('spots.in','w') as f:
        for n in [96,145,146,3208,3209,4123,4124,14999]:
            print(n,*weights(n),value(n),file=f)
def audit():
    assert all(value(h)!=formula(h) for h in E)
    assert set(E)=={h-600*j for h in E for j in range((h-1)//600+1)}
    print('exceptions',len(E),max(E), 'last difference',formula(4123)-value(4123))
    print('prefix check',sum(value(z[0])==z[-1] for z in table('eighth/terms.txt',0)))
    for z in table('seventh/terms.txt',0):
        if z[0]>=92: assert weights(z[0])==z[1:]
    print('seventh agreement on 92..246')
    def sign(h):
        assert value(h)!=value(h+1)
        return value(h)>value(h+1)
    onset=max(h for h in range(1,15000) if sign(h)!=sign(h+300))+1
    assert onset==3209
    print('sign onset',onset,'3208 increase',value(3209)-value(3208))
    tail=[sign(h+15000) for h in range(600)]
    assert all(tail[j]==tail[(j+300)%600] for j in range(600))
    assert all(any(tail[j]!=tail[(j+p)%600] for j in range(600)) for p in range(1,300))
    for r in range(600):
        y=[formula(15000+r+600*j)-formula(15001+r+600*j) for j in range(8)]
        while y:
            assert y[0]==0 or (y[0]>0)==tail[r]
            y=[b-a for a,b in zip(y,y[1:])]
    down={h for h in range(1,15600) if sign(h)}
    starts=[h for h in sorted(down) if h-300 not in down]
    starters=[h for h in starts if h-30 not in starts and h+30 in starts]
    other=[h for h in starts if all((h-a)%30 for a in starters)]
    rays=[(30,h) for h in starters]+[(300,h) for h in other]
    assert all((a-b)%gcd(d,e) for i,(d,a) in enumerate(rays) for e,b in rays[:i])
    assert down=={x for d,h in rays for x in range(h,15600,d)}
    print('rays',rays)
    for h in [96,145,146,3208,3209,3507,3508,4123,4124,14999,15000,10**12+523]:
        w=weights(h)
        v=value(h)
        assert 2*v<=h*w[-1]<3*v
        assert not any(check(h,w,v,m) for m in (1,2))
        for gap in (1,2,3,4,5,25,h,h+1,h*h+1):
            assert any(check(h,w,v-gap,m) for m in (1,2))
        print(h,'formula collision',any(check(h,w,formula(h),m) for m in (1,2)))
    bad=[]
    for h in range(96,146):
        if any(check(h,weights(h),formula(h),m) for m in (1,2)):bad.append(h)
    print('96 through 145 formula failures',bad)
    print('1-copy coverage among first 95:', sorted(set(range(1,96))-{int(s.split()[1]) for s in (B/'eighth/verification.txt').read_text().splitlines() if s.startswith("two ")}))
if __name__=='__main__':
    spots()
    audit()
