"""Small exact diagnostics for the balance bound, not a proof."""
from itertools import permutations, product
from random import Random
from math import log2

def rank_points(points):
    xs = {x:i for i,x in enumerate(sorted({x for x,y,c in points}))}
    ys = {y:i for i,y in enumerate(sorted({y for x,y,c in points}))}
    return [(xs[x],ys[y],c) for x,y,c in points],len(xs),len(ys)

def solve(points):
    points,nx,ny = rank_points(points)
    constraints=[]
    for i,(x,y,c) in enumerate(points):
        for X,Y,C in points[:i]:
            if c!=C:
                a,b=sorted((x,X));l,r=sorted((y,Y))
                constraints.append(((1<<r)-(1<<l),a,b-1))
    constraints.sort(key=lambda q:q[-1])
    opt=len(points)*2
    pairs=set()
    for H in range(1<<max(0,ny-1)):
        h=H.bit_count()
        if h>opt: continue
        prev=-1;v=0
        for Y,l,r in constraints:
            if Y&H: continue
            if l>r: break
            if prev<l:
                prev=r;v+=1
        else:
            if h+v<opt:
                opt=h+v;pairs=set()
            if h+v==opt: pairs.add((h,v))
    s=min(min(h,v) for h,v in pairs)
    return opt,s,{(h,v) for h,v in pairs if min(h,v)==s},nx,ny

def brute(points):
    points,nx,ny=rank_points(points)
    pair=[]
    for i,(x,y,c) in enumerate(points):
        for X,Y,C in points[:i]:
            if c!=C:
                a,b=sorted((x,X));l,r=sorted((y,Y))
                pair.append(((1<<r)-(1<<l),(1<<b)-(1<<a)))
    opt=2*len(points);counts=set()
    for H in range(1<<max(0,ny-1)):
        for V in range(1<<max(0,nx-1)):
            h=H.bit_count();v=V.bit_count()
            if h+v>opt or not all(H&a or V&b for a,b in pair): continue
            if h+v<opt: opt=h+v;counts=set()
            counts.add((h,v))
    s=min(min(h,v) for h,v in counts)
    return opt,s,{(h,v) for h,v in counts if min(h,v)==s},nx,ny

def check(points,full=False):
    out=solve(points)
    if full: assert out==brute(points),(points,out,brute(points))
    opt,s,cnts,nx,ny=out
    n=len(points)
    dx=n-nx;dy=n-ny
    gaps=[]
    for h,v in cnts:
        if h<=v:
            gaps.append(6*n+3*dx+dy-4-11*h-5*v)
        if v<=h:
            gaps.append(6*n+3*dy+dx-4-11*v-5*h)
    assert min(gaps)>=0,(points,out,gaps)
    return min(gaps),s

def main():
    count=0;brutes=0;min_slack=10**9;max_ratio=(0,1)
    for n in range(1,7):
        for p in permutations(range(n)):
            for c in range(1<<max(0,n-1)): # fix last color 0 by color symmetry
                points=[(i,p[i],(c>>i)&1) for i in range(n)]
                gap,s=check(points,n<=4);count+=1;brutes+=n<=4;min_slack=min(min_slack,gap)
                if s*max_ratio[1]>max_ratio[0]*n:max_ratio=(s,n)
        print('GP complete n=',n, 'cumulative',count,flush=True)
    print('GP min slack',min_slack,'max s/n',max_ratio,'brute crosschecks',brutes)
    random=Random(20261230);count=0;min_slack=10**9
    for n in range(2,11):
        for _ in range(200):
            gx=random.randrange(1,n+1);gy=random.randrange(1,n+1)
            while gx*gy<n:
                gx=random.randrange(1,n+1);gy=random.randrange(1,n+1)
            raw=random.sample(list(product(range(gx),range(gy))),n)
            points=[(x,y,random.randrange(2)) for x,y in raw]
            gap,s=check(points,n<=4);count+=1;min_slack=min(min_slack,gap)
    print('random weak order cases',count,'min slack',min_slack)
    base=[(1,3,0),(3,1,0),(4,7,0),(6,5,0),(8,10,0),(10,8,0),(2,2,1),(5,4,1),(7,6,1),(9,9,1)]
    assert solve(base)[:2]==(6,3)
    print('source ten-point lower example',solve(base)[:3])
    assert 8**8*100000**8 < 193783**8*3**3*5**5
    assert 400**400 < 2**384*153**153*247**247
    assert 2**24*100000**25 < 194531**25
    print('three exact integer entropy certificates passed')

if __name__=='__main__':
    main()
