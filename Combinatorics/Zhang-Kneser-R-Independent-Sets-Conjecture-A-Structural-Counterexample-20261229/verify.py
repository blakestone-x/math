from math import comb
from itertools import product
n,k,r=26,10,5

def parts(total,length,minimum=1):
    if length==1:
        if total>=minimum:
            yield (total,)
        return
    for m in range(minimum,total//length+1):
        for rem in parts(total-m,length-1,m):
            yield (m,)+rem

def trace(m,h):
    return [comb(m,j) if j<h else comb(m-1,j)
            for j in range(m-h+1)]

def omitted(ms,hs):
    p=[1]+[0]*k
    for m,h in zip(ms,hs):
        a=trace(m,h)
        p=[sum(p[j-l]*a[l] for l in range(min(j+1,len(a))))
           for j in range(k+1)]
    return p[k]

best=10**30
winners=[]
pc=count=0
grouped={}
for ms in parts(n,r):
    pc+=1
    for hs in product(*(range(1,(m+1)//2+1) for m in ms)):
        count+=1
        v=omitted(ms,hs)
        grouped[ms[-1]]=min(grouped.get(ms[-1],10**30),v)
        if v<best:
            best=v
            winners=[]
        if v==best:
            winners.append((ms,hs))
assert (pc,count,best)==(221,17115,350000)
assert winners==[((5,5,5,5,6),(3,3,3,3,3))]
assert grouped=={m:350000 if m==6 else 352716 for m in range(6,23)}
print(pc,count,best,winners)
print(sorted(grouped.items()))
print(comb(n,k),comb(n,k)-best)

# Independently replay the complement trade and omitted-degree count.
from itertools import combinations
from collections import Counter
six=list(range(6))
triples={frozenset(t) for t in combinations(six,3)}
O={t for t in triples if 0 not in t}
O2=(O-{frozenset((1,2,3))})|{frozenset((0,4,5))}
assert len(O)==len(O2)==10
assert all((t in O2)!=(frozenset(six)-t in O2) for t in triples)
def degrees(mid):
    # One deficient block, all other traces maximal.
    six_degrees=[5*10**4+4*5*10**3*sum(v in t for t in mid)
                 for v in six]
    five_degree=10**4+4*(3*5*10**2*10+10**3*15)
    return sorted(Counter(six_degrees+[five_degree]*20).items())
assert degrees(O)==[(50000,1),(130000,20),(170000,5)]
assert degrees(O2)==[(70000,1),(130000,20),(150000,3),(190000,2)]
assert 15*10**4+4*5*10**3*10==350000
print("canonical omitted degrees:",degrees(O))
print("modified omitted degrees:",degrees(O2))

