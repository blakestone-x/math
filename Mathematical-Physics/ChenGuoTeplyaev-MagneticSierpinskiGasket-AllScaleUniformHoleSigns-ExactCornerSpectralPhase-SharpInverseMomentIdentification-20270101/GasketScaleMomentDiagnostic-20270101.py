# Exact finite-graph holonomy construction and moment check.
from fractions import Fraction as F
from collections import defaultdict
from math import comb
def add(a,b): return a[0]+b[0],a[1]+b[1]
def origins(N):
    c={(0,0)}
    for k in range(N):
        c=c|{add(z,(2**k,0)) for z in c}|{add(z,(0,2**k)) for z in c}
    return c
def graph(N):
    E=set()
    for i,j in origins(N):
        v=[(i,j),(i+1,j),(i,j+1)]
        E.update(tuple(sorted((v[k],v[(k+1)%3]))) for k in range(3))
    E=sorted(E); adj=defaultdict(list)
    for x,y in E: adj[x].append(y); adj[y].append(x)
    directions=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
    for x in adj: adj[x].sort(key=lambda y:directions.index((y[0]-x[0],y[1]-x[1])))
    return E,adj
def faces(E,adj):
    seen=set(); res=[]
    for u,v in [(x,y) for e in E for x,y in (e,e[::-1])]:
        if (u,v) in seen: continue
        path=[]; x,y=u,v
        while (x,y) not in seen:
            seen.add((x,y));path.append(x)
            x,y=y,adj[y][(adj[y].index(x)-1)%len(adj[y])]
        assert (x,y)==(u,v)
        area=sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(path,path[1:]+path[:1]))
        if area>0: res.append(path)
    return res
def upright_unit(c):
    return len(c)==3 and sum(x[1]==min(y[1] for y in c) for x in c)==2
def bits(E,faces,s0,ts):
    ind={e:i for i,e in enumerate(E)}; rows={}; raw=[]
    for C in faces:
        mask=0; b=int(s0==-1) if upright_unit(C) else int(ts[(len(C)//3).bit_length()-1]==-1)
        for x,y in zip(C,C[1:]+C[:1]): mask ^=1<<ind[tuple(sorted((x,y)))]
        raw.append((mask,b))
        while mask:
            p=mask.bit_length()-1
            if p not in rows: rows[p]=(mask,b);break
            z,c=rows[p];mask^=z;b^=c
        if mask==0: assert b==0
    assert len(rows)==len(raw)
    ans=0
    for p,(z,c) in sorted(rows.items()):
        if ((z&ans).bit_count()&1)!=c: ans|=1<<p
    assert all(((z&ans).bit_count()&1)==c for z,c in raw)
    return {e:(-1 if (ans>>i)&1 else 1) for i,e in enumerate(E)}
def ambient(x,y):
    if x[1]==y[1]:return 1
    if x[0]==y[0]:return (-1)**x[0]
    return -(-1)**min(x[0],y[0])
def hol(c,sign):
    r=1
    for x,y in zip(c,c[1:]+c[:1]):r*=sign(x,y)
    return r
def moments(E,adj,C,s0,ts,r):
    S=bits(E,C,s0,ts)
    sign=lambda x,y:S[tuple(sorted((x,y)))]
    u={x:F(int(x==(0,0))) for x in adj}; obs=[u[(0,0)]]
    for k in range(1,r+1):
        u={x:u[x]-F(1,len(adj[x]))*sum(sign(x,y)*u[y] for y in adj[x]) for x in adj}
        obs.append(u[(0,0)])
    return obs
N=5; E,adj=graph(N); C=faces(E,adj)
for s,t in ((1,1),(1,-1),(-1,1),(-1,-1)):
    obs=moments(E,adj,C,s,[t]+[1]*N,4)
    assert obs[:3]==[1,1,F(5,4)]
    assert obs[3]==F(7,4)-F(s,16)
    assert obs[4]==F(167+s*t-16*s,64)
    print(f's={s:+d}, t={t:+d}: m3={obs[3]}, m4={obs[4]}')
for j in range(3):
    ts=[1]*(N+1); us=ts[:];us[j]=-1;r=4*2**j
    p=moments(E,adj,C,-1,ts,r);q=moments(E,adj,C,-1,us,r)
    assert p[:r]==q[:r]
    gap=abs(p[r]-q[r]); expected=F(1,32)*F(1,4)**(4*(2**j-1))
    assert gap==expected
    print(f'first differing scale={j}: first differing moment={r}, exact gap={gap}')
print('all exact finite-corner checks passed')
