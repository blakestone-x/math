"""Eight active vertices, six centers, one unsupported site. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)



def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def quadruples(G):
 for E in combinations([e for e in edges if e not in G],4):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)


def run():
 global C,G,J,N
 for u in range(1,5):
    C=set(H)-{0,u};c=sorted(C)
    J={pair(i,j) for i,j in zip(c,c[1:]+c[:1])}
    for G0,N in graphs((),edges):
        G=set(G0)
        if not all(s&C for s in N): continue
        counts['pre']+=1
        assert any(len(set(e+f))==4 and not any({i,j}<=set(e+f) and (i,j) not in {e,f} for i,j in G if i in C and j in C) for e,f in combinations(G&set(combinations(c,2)),2))
        if any(len(N[i]&C)<2 for i in N[0]|N[u]):continue
        assert not G&J and not any(N[i]&N[j] for i,j in G) and not N[0]&{u}
        B={tuple(sorted(e&C)) for e in N if len(e&C)==2}
        assert B<=J
        M={pair(i,(i+1)%8) for i in H if len(N[i])==1 and N[i]==N[(i+1)%8]}
        yield u,B,M

def components():
    remaining=set(C)
    while remaining:
        v=remaining.pop()
        part={v}
        while True:
            add=set.union(*(N[w] for w in part))&remaining
            if not add: break
            remaining-=add
            part|=add
        yield len(part)
def sig(g):return ' '.join(str(i)+str(j) for i,j in sorted(g))
counts=Counter()
for u,B,M in run():
    assert all(len(N[i])==1 for i in [0,u])
    for t in [0,u]:
        p=next(iter(N[t]))
        assert t in sorted(N[p],key=lambda i:(i-p)%8)[1:-1]
    assert all(len(N[i]&N[j])<=1 for i,j in edges)
    assert all(len(N[i]&C)>=1 for i in H)
    kind=''.join(map(str,sorted(components())))
    counts[kind]+=1
    assert kind in ('6','24','33')
    assert sum(i in C and j in C for i,j in G)==6-len(kind)
    if kind!='33':
        assert len(M)<=2 and not B&M
        assert all({i,j}-C for i,j in M)
        assert B

    if kind=='24':
        assert any(len(set(s))==6 and sum(set(h)<=set(s) for h in G)<=4
                   for a,b,c in combinations(G,3) for s in [a+b+c])
        piv={v for v in C if len(N[v]&C)==2}
        assert len(piv)==2 and tuple(sorted(piv)) in G
        for p in piv:
            assert len((N[p]&C)-piv)==1
            fan=sorted(N[p]-piv,key=lambda i:(i-p)%8)
            assert all(len(N[i])==1 for i in fan)
            assert all(pair(i,j) in M for i,j in zip(fan,fan[1:]))
    for E in quadruples(G):
        assert B-E
        counts[kind+'-marks']+=1
        if kind=='33':
            print(u,'|',sig(G),'|',sig(E))
assert counts=={'pre':133,'6':12,'6-marks':60,'24':4,'24-marks':20,'33':3,'33-marks':3}
print(sorted(counts.items()))
