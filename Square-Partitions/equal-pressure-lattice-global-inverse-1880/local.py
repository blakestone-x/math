"""Independent exact support-plane diagnostic for 1880, not a proof."""
from itertools import product,combinations
from random import Random
dirs=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
def twice(a):
    vv=set()
    for i,j in combinations(range(6),2):
        x,y=dirs[i]; z,t=dirs[j]
        d=x*t-y*z
        if not d: continue
        assert abs(d)==1
        P=((a[i]*t-a[j]*y)//d,(x*a[j]-z*a[i])//d)
        if all(x*P[0]+y*P[1]<=b for (x,y),b in zip(dirs,a)): vv.add(P)
    if not vv:return -1
    pp=sorted(vv)
    if len(pp)<3:return 0
    def chain(ps):
        out=[]
        for x,y in ps:
            while len(out)>=2:
                u,v=out[-2]; z,t=out[-1]
                if (z-u)*(y-v)>(t-v)*(x-u):break
                out.pop()
            out.append((x,y))
        return out
    hull=chain(pp)[:-1]+chain(pp[::-1])[:-1]
    return sum(x*t-y*z for (x,y),(z,t) in zip(hull,hull[1:]+hull[:1]))
def feasible(a):return all(a[i-1]+a[(i+1)%6]>=a[i] for i in range(6))
def translate(a,u,v):return tuple(b+x*u+y*v for (x,y),b in zip(dirs,a))
cells=[(a,twice(a)) for a in product(range(4),repeat=6) if feasible(a)]
rng=Random(1880)
counts=[0]*4
for _ in range(30000):
    a,A=rng.choice(cells); b,B=rng.choice(cells)
    a=translate(a,rng.randrange(-5,6),rng.randrange(-5,6))
    b=translate(b,rng.randrange(-5,6),rng.randrange(-5,6))
    assert A==twice(a) and B==twice(b)
    v=tuple(y-x for x,y in zip(a,b)); T=twice(v)
    if T<0:
        counts[0]+=1
        continue
    assert B-A-T>=0 and (B-A-T)**2>=4*A*T
    assert sum(v)>=0 and sum(v)**2>=6*T
    counts[1+(T>0)]+=1
    if A==0 or B==0:counts[3]+=1
print("local closed support words:",len(cells))
print("T empty / lower dimensional / positive area; collapsed input in nonempty:",*counts)
