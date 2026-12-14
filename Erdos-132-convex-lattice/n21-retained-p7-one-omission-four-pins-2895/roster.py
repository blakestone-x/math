from fractions import Fraction as F
from math import factorial

D=F('1.194')
c6=lambda x:sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
assert c6(F('.4058'))>(D+1)/(2*D) and c6(F('.578'))>1/D
assert F('4.898')**2<24
assert F('4.898')*F('.4058')+2*F('.578')>F(22,7)
assert F('.219')**2+F('1.732')*F('.219')>D*D-1
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert F('1.732')**2<3
assert F('0.0015')<1/(512*D)
assert F('.49')-F('.49')**3/6>1/(2*F('1.0673'))
assert (2**23)*F('1.572')**13<factorial(13)
assert [(e,J) for e in range(7) for J in range(8) if e+9+J>=22]==[(6,7)]
names=[]
for split in range(5):
    if split>4-split:continue
    group=[];q=0
    for j in range(5):
        l=1+(j==split)
        group.append(tuple(range(q,q+l)));q+=l
    assert q==6
    graph=[[] for _ in range(q)]
    for j in range(4):
        a,b=group[j][-1],group[j+1][0];graph[a].append(b);graph[b].append(a)
    check=set();runs=[]
    for j in range(q):
        if j in check:continue
        R=[j];check.add(j)
        for a in R:
            for b in graph[a]:
                if b not in check:R.append(b);check.add(b)
        runs.append(R)
    assert len(runs)==2 and sum(map(len,runs))==6
    names.append(f'1:{split}:127:63')
assert names==['1:0:127:63','1:1:127:63','1:2:127:63']
print("scale and literal unit maximum guards: exact")
print("original split representatives:",names)
print("original signed components per split: 2; dimensions including D: 3")
