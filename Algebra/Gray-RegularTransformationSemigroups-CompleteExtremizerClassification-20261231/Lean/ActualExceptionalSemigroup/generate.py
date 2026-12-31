from itertools import product
from collections import deque
T=list(product(range(4),repeat=4))
def H(i,f):return i!=0 and len(set(f))==3 and f[0]==f[i] and i not in f
def S(f):return any(H(i,f) for i in range(1,4)) or (len(set(f))==2 and f[0] in f[1:]) or len(set(f))==1
def mul(f,g):return tuple(g[x] for x in f)
allS=[f for f in T if S(f)]
gens=[]
for i in range(1,4):
    Y=[x for x in range(4) if x!=i]
    def lift(p):
        return tuple(p[Y.index(0 if x==i else x)] for x in range(4))
    gens.extend([lift([Y[1],Y[0],Y[2]]),lift([Y[1],Y[2],Y[0]])])
    assert mul(*gens[-2:])!=mul(*gens[-2:][::-1])
seen={g:[i] for i,g in enumerate(gens)}
Q=deque(seen)
while Q:
    f=Q.popleft()
    for i,g in enumerate(gens):
        h=mul(f,g)
        if h not in seen:
            seen[h]=seen[f]+[i];Q.append(h)
assert set(seen)==set(allS)
inverse={f:next(g for g in allS if mul(mul(f,g),f)==f) for f in allS}
def leanf(f):return '('+','.join(map(str,f))+')'
with open('Gray/Data.lean','w') as o:
    o.write('import Gray.Model\nnamespace Gray\nopen Finset\n')
    o.write('def gen (i : Fin 6) : T :=\n  '+ '\n  '.join(f'if i={i} then {leanf(g)} else' for i,g in enumerate(gens[:-1]))+' '+leanf(gens[-1])+'\n')
    o.write('def words : List (Fin 6 × List (Fin 6)) := [\n  '+',\n  '.join('('+str(w[0])+',['+','.join(map(str,w[1:]))+'])' for f,w in seen.items())+'\n]\n')
    o.write('def inversePairs : List (T × T) := [\n  '+',\n  '.join('('+leanf(f)+','+leanf(g)+')' for f,g in inverse.items())+'\n]\nend Gray\n')
print('members',len(allS),'generators',gens,'max word',max(map(len,seen.values())))
