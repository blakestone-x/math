"""Twenty-site lift of the pinned 2322 necessary-word sweep."""
from itertools import product
from collections import Counter

surviving = []

states = tuple(product(range(3), repeat=2))    # (number selected, missing legs)

def fail(left,right,h,u):
    # Tested at a single-edge block only.
    x,y=left
    j,b=right
    if u<=2 and x+j>=3 and (x==2 and y<2 or j==2 and b<2):
        return '2291'
    if x==2 and y==0 and b<=1 or j==2 and b==0 and y<=1:
        return 'FH'
    if x==2 and y==1 and b==0 or j==2 and b==1 and y==0:
        return 'HF'
    if b==y==0 and x*j:
        return 'TWO'
    if b==y==0 and h>=5 and x+j:
        return 'FF'
    return ''

def sweep(T,u,C):
    h=len(T)
    beta=h-T.count(1)
    cap=20-sum(t+1 for t in T)-u
    if beta+u+1>cap:
        return
    C['start']+=1
    def visit(P,J,B):
        if J>cap or cap-B<beta+u+1:
            return
        if len(P)<h:
            r=len(P)
            for j,b in states:
                if j==2 and b==0 and not (T[r]==T[(r+1)%h]==1):
                    C['2302']+=1
                    continue
                why=fail(P[-1],(j,b),h,u) if r and T[r]==1 else ''
                if why:
                    C[why]+=1
                    continue
                visit(P+[(j,b)],J+j,B+b)
            return
        # T[0] is a maximum, not a single edge.
        assert T[0]>=3
        force=0
        for i,t in enumerate(T):
            if t>=3:
                ends=int(P[i]==(1,0))+int(P[i-1]==(1,0))
                force+=ends if t==4 else min(1,ends)
        if J-B<beta+1+max(force,u):
            C['terminal']+=1
            return
        if h>=5:
            for r in range(h):
                if (T[r]==T[(r+1)%h]==1 and P[r-1]==P[(r+1)%h]==(1,0)
                    and P[r][0]>0 and P[r][1]>0):
                    C['LAST']+=1
                    return
        C['open']+=1
        surviving.append((T,u,tuple(P)))
        print('OPEN',T,u,P)
    visit([],0,0)

keys='start 2302 2291 FH HF TWO FF terminal LAST open'.split()
print('h',*keys)
census=Counter()
for h in range(3,9):
    C=Counter()
    for T in product(range(1,5), repeat=h):
        if T[0]!=max(T) or T[0]<3:
            continue
        for u in range(21):
            old=C['start']
            sweep(T,u,C)
            if C['start']>old:
                kind=('short' if T[0]==3 else
                      'edge-long' if all(t in (1,4) for t in T) else 'mixed')
                paired=any(t==T[i-1]==1 for i,t in enumerate(T))
                census[kind,paired,bool(u)]+=1
    print(h,*(C[k] for k in keys))
    assert C['open'] == int(h == 6)
print('type consecutive-edges omitted-leaves count')
for k in sorted(census):
    print(*k,census[k])

assert sum(census.values()) == 359
assert surviving == [((3,1,1,1,1,1),0,((1,1),(1,0),(1,1),(1,1),(1,0),(1,1)))]
print('The sole residual shape is the all-order 2157 case P4 + 5 K2.')
