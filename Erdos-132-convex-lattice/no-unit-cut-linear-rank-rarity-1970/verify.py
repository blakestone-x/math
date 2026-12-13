"""Exact distances; deliberately small samples, not exhaustive real geometry."""
from itertools import combinations,product
from collections import Counter

def d(x,y):
    return sum((a-b)**2 for a,b in zip(x,y))
def check(S):
    edges=list(combinations(S,2))
    m=Counter(d(x,y) for x,y in edges)
    if len(m)<3:return 0,0,0
    D,one,*short=sorted(m,reverse=True)
    A={x for x in S if any(d(x,y)==D for y in S)}
    F=set(S)-A
    if any(d(x,y)==one for x,y in combinations(F,2)):return 0,0,0
    B=sorted(x for x in F if any(d(x,y)==one for y in A))
    I=F-set(B)
    n,a,i,w=len(S),len(A),len(I),len(A)+len(I)
    J=max(0,(n-3*w)//(6*w))
    assert len(short)>=J
    assert all(m[r]<=n for r in short[:J])
    assert 9*w*sum(value<=n for value in m.values())>n
    count=exception=0
    for assign in product(*[[y for y in A if d(x,y)==one] for x in B]):
        T=dict(zip(B,assign))
        H=set(assign)
        t=len(H)
        r=sum(d(x,y)==D for x,y in combinations(H,2))
        count+=1
        for j,z in enumerate(short,1):
            normal=other=0
            pairs=Counter()
            participating=set()
            for x,y in combinations(B,2):
                if d(x,y)!=z:continue
                participating.update([x,y])
                if d(T[x],T[y])==D:
                    other+=1
                else:
                    pairs.update([x,y])
                    normal+=1
            assert max(pairs.values(),default=0)<=2
            assert len(participating)<=2*j*t
            assert normal<=2*j*t and other<=4*j*r
            assert 2*m[z]<=4*j*(t+2*r)+6*a+(9*j+8)*i<=2*(6*j+3)*w
            exception+=other
    return 1,count,exception
tot=[0]*3
grid=list(product(range(4),range(3)))
for n in range(5,len(grid)+1):
    for S in combinations(grid,n):
        for ix,num in enumerate(check(S)):
            tot[ix]+=num
assert tot[2]>0
print('no-cut sets, assignments, diameter-support pair instances:',*tot)
for w in range(2,501):
    for n in range(w,60*w,7):
        J=max(0,(n-3*w)//(6*w))
        assert 9*w*(1+J)>n
        if J: assert n>=9*w and n-2*w>=J*w and (6*J+3)*w<=n
print('PASS')
