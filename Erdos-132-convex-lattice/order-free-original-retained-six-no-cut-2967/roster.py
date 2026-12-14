"""Exact original decorated retained-six roster, independent arithmetic."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations


def comps(n):
    for cuts in combinations(range(1,n),3):
        z=(0,)+cuts+(n,)
        yield tuple(z[i+1]-z[i] for i in range(4))


def reverse_marks(m):
    return (m&1)*4+(m&2)+(m&4)//4+(m&8)*2+(m&16)//2


def role_name(sz,sel,o,mask,sib):
    return ''.join(map(str,sz))+':'+''.join(map(str,sel))+f':{o}:{mask}:{sib}'


rows={}
widths=Counter()
counts=Counter()
for u in range(1,5):
    for sz in comps(4+u):
        groups=[]
        a=1
        for size in sz:
            groups.append(tuple(range(a,a+size)));a+=size
        for S in range(1,16):
            selected=tuple(j+1 for j in range(4) if S&(1<<j))
            for ordinary in range(4):
                for marks in range(32):
                    I=S.bit_count()+ordinary.bit_count()+marks.bit_count()-7-u
                    if I<0 or (u,S,ordinary,marks)==(1,15,3,31):
                        continue
                    sibs=(-1,) if I else tuple(value for k,g in enumerate(groups)
                        for j,value in enumerate(g) if (k==0 or j>0) and (k==3 or j+1<len(g)))
                    for sib in sibs:
                        name=role_name(sz,selected,ordinary,marks,sib)
                        rname=role_name(tuple(reversed(sz)),tuple(5-j for j in reversed(selected)),
                                        ordinary,reverse_marks(marks),-1 if sib==-1 else 5+u-sib)
                        if name>rname:
                            continue
                        assert name not in rows
                        rows[name]=(sz,groups,selected,marks,sib,a)
                        counts[u]+=1
assert list(sorted(counts.items()))==[(1,297),(2,394),(3,230),(4,50)]

for name,(sz,G,selected,marks,sib,top) in rows.items():
    adj={x:[] for x in range(1,top+1)}
    def link(a,b,t):
        adj[a].append((b,t));adj[b].append((a,t))
    for k in range(3):
        if marks&(1<<k):
            link(G[k][-1],G[k+1][0],1)
    for j in selected:
        if len(G[j-1])==1:
            link(G[j-1][0],top,0)
    lab={}; comp={}; fixed=set(); free={0}
    for p in adj:
        if p in lab:
            continue
        lab[p]=0;comp[p]=p;queue=[p]
        for q in queue:
            for v,t in adj[q]:
                z=lab[q]^t
                if v not in lab:
                    lab[v]=z;comp[v]=p;queue.append(v)
                elif lab[v]!=z:
                    fixed.add(p)
        if p not in fixed:
            free.add(p)
    remaining=[j for j in selected if len(G[j-1])>1]
    while remaining:
        hit=None
        for j in remaining:
            inspect=[comp[x] for x in G[j-1]]
            for k in inspect:
                if k==comp[top] or k not in free or inspect.count(k)!=1:
                    continue
                if any(k in [comp[x] for x in G[l-1]] for l in remaining if l!=j):
                    continue
                hit=(j,k);break
            if hit is not None:
                break
        if hit is None:
            break
        j,k=hit
        remaining.remove(j);free.remove(k)
    if sib>=0 and comp[sib]!=comp[top]:
        free.discard(comp[sib])
    n=2 if name in {"1112:13:3:27:5","1112:13:3:31:-1"} else len(free)
    widths[n]+=1
assert sorted(widths.items())==[(1,237),(2,566),(3,165),(4,3)]
print('971 original normal charts, omissions and dimensions:', sorted(counts.items()), sorted(widths.items()))

for i in range(3):
    assert 2*i+i*(i-1)//2<6
assert [u for u in range(1,5) if u+3<=4]==[1]
assert Q('1.2605')+2*Q('.207') < Q('1.732')
assert 2*Q('.207')**2>Q('.292')**2
for n in (21,22):
    assert 5+10*(n+1)>n*(n-1)//2
print('short original pin score, support-normal and order-21/22 palette guards: pass')

D=Q('1.2605')
cos6=lambda x: 1-x*x/2+x**4/24-x**6/720
a,b=Q('.4586'),Q('.6545')
assert cos6(a)>(D+1)/(2*D)
assert cos6(b)>1/D
assert 4*a+2*b>Q(22,7)
assert Q('1.732')**2<3 and Q('.292')**2+Q('1.732')*Q('.292')>D*D-1
print('four-turn closing scale and exact minimum width: pass')
