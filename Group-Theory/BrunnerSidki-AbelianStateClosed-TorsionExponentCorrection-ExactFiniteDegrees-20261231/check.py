# Explicit finite actions on words of length 2 (sections trivial below level 2).
from itertools import product
from math import lcm
words=list(product(range(4),repeat=2)); ix={w:i for i,w in enumerate(words)}
s=[1,0,3,2]; t=[2,3,0,1]
a=tuple(ix[s[i],t[j] if i%2 else j] for i,j in words)
b=tuple(ix[t[i],j] for i,j in words)
identity=tuple(range(len(words)))
def mul(f,g):return tuple(g[i] for i in f)
def power(f,n):
    out=identity
    for _ in range(n):out=mul(out,f)
    return out
def order(f):
    i=1;out=f
    while out!=identity:i+=1;out=mul(out,f)
    return i
assert order(a)==4 and order(b)==2 and mul(a,b)==mul(b,a)
H={mul(power(a,i),power(b,j)) for i in range(4) for j in range(2)}
assert len(H)==8
P={tuple(words[g[ix[(i,0)]]][0] for i in range(4)) for g in H}
assert len(P)==4 and all(tuple(g[g[i]] for i in range(4))==tuple(range(4)) for g in P)
assert {g[0] for g in P}==set(range(4))
print('exact depth-two action: |H|=8, exponent=4; first-level |P|=4, exponent=2; root transitive')
# Verify path matching construction in simultaneous bases.
from itertools import combinations_with_replacement
count=0; feasible=0
for e,N in [(1,8),(2,7),(3,6),(4,5)]:
    labels=[(d,h) for h in range(e+1) for d in range(h+1)]
    for n in range(1,N+1):
        for z in combinations_with_replacement(labels,n):
            F=sum(1<<i for i,(d,h) in enumerate(z) if d)
            G=[sum(1<<i for i,(d,h) in enumerate(z) if h>=k) for k in range(1,e+1)]
            A=[sum(1<<i for i,(d,h) in enumerate(z) if d>=k) for k in range(1,e+1)]
            count+=1
            if any(a==g and g for a,g in zip(A,G)):continue
            feasible+=1
            succ=[None]*n
            for k in range(e,0,-1):
                cur=[i for i,(d,h) in enumerate(z) if d==k]
                while cur:
                    incoming={i for i in succ if i is not None}
                    used=[]
                    for i in range(n):
                        if i in incoming or z[i][1]<k:continue
                        x=i
                        while succ[x] is not None:x=succ[x]
                        if x not in cur:used.append(i)
                    assert used
                    succ[cur.pop()]=used[0]
            assert len(set(i for i in succ if i is not None))==sum(i is not None for i in succ)
            for i,(d,h) in enumerate(z):
                if d:assert succ[i] is not None and z[succ[i]][1]>=d
                x=i
                for step in range(n+1):
                    if x is None:break
                    x=succ[x]
                assert x is None
print('simultaneous intrinsic/ambient label multisets:',count,'feasible:',feasible,'all constructible')
