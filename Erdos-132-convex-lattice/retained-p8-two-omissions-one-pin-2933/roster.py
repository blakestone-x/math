"""Independent original u2/i1 roster via a two-sheet signed-cell graph."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
from math import factorial

D=F(1143,1000)
c6=lambda x:sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(4))
assert c6(F(711,2000))>(D+1)/(2*D) and c6(F(1011,2000))>1/D
assert 6*F(711,2000)+2*F(1011,2000)>F(22,7)
assert F(81,500)**2+F(433,250)*F(81,500)>D*D-1
assert (433**2)<3*250**2 and D+3*F(81,500)<F(433,250)
assert F(1,169)+F(433,250)/13>F(10673,10000)**2-1
assert F(32,1000)<1/(26*D)
assert F(49,100)-F(49,100)**3/6>1/(2*F(10673,10000))
assert F(1572,1000)**13*2**23<factorial(13)

names=[];dims=Counter();pinmask=Counter();removed=0
def reversebits(v,k):
    return sum(((v>>i)&1)<<(k-1-i) for i in range(k))
for breaks in combinations(range(1,8),5):
    p=(0,*breaks,8)
    groups=[tuple(range(a,b)) for a,b in zip(p,p[1:])]
    lens=tuple(map(len,groups))
    for mask in range(1,256):
        S=tuple(j for j in range(6) if (mask>>j)&1); O=mask>>6
        J=mask.bit_count()
        if J<5 or not S or any(set(range(j,j+4)).issubset(S) for j in range(3)): continue
        for M in range(128):
            if M.bit_count()+J<12: continue
            ss=''.join(str(j+1) for j in S)
            rs=''.join(str(6-j) for j in reversed(S))
            rm=reversebits(M&31,5)+32*reversebits(M>>5,2)
            nm=''.join(map(str,lens))+f':{ss}:{O}:{M}:'
            rn=''.join(map(str,reversed(lens)))+f':{rs}:{O}:{rm}:'
            if nm>rn: continue
            par=list(range(18))
            def find(x):
                while par[x]!=x: x=par[x]
                return x
            def union(x,y): par[find(x)]=find(y)
            def link(a,b,k):
                union(2*a,2*b+k)
                union(2*a+1,2*b+(1-k))
            for j in range(5):
                if (M>>j)&1: link(groups[j][-1],groups[j+1][0],1)
            for j in S:
                if len(groups[j])==1: link(groups[j][0],8,0)
            U=[(find(2*j),find(2*j+1)) for j in range(9)]
            fix=lambda x:x[0]==x[1]
            bad=False
            for j in range(5):
                if (M>>j)&1: continue
                a,b=U[groups[j][-1]],U[groups[j+1][0]]
                if a==b[::-1] or (fix(a) and fix(b)):
                    bad=True
                    break
            if bad:
                removed+=1
                continue
            root=[min(z) for z in U];free={root[j] for j in range(9) if not fix(U[j])}
            residual=[list(root[i] for i in groups[j]) for j in S if len(groups[j])>1]
            while True:
                for i,row in enumerate(residual):
                    eligible=[z for z in row if z!=root[8] and z in free and
                              sum(r.count(z) for r in residual)==1]
                    if eligible:
                        free.remove(eligible[0]);residual.pop(i)
                        break
                else: break
            names.append(nm);dims[1+len(free)]+=1;pinmask[(len(S),O.bit_count(),M.bit_count())]+=1
assert len(names)==len(set(names))==2067
assert dims=={1:461,2:1185,3:410,4:11}
assert removed==381
print("original 8-raw/6-full, literal one-pin occupancy and complement guards: exact")
print("original parity roster by dimensions",sorted(dims.items()),"forced-missing exclusions",removed)
print("roster sorted names SHA-256",sha256(("\n".join(sorted(names))+"\n").encode()).hexdigest())

