import json,sys
from pathlib import Path
from slots import build,evaluate
sys.path.insert(0,sys.argv[1])
from generate import n,solve,fullmasks
from contact import cap
assert n==15
R=solve(6)
raw=drop=oldlift=typ=0
for i,U in enumerate(R):
    A={v for e in U for v in e}
    if len(A)!=8 or max(sum(a in e for e in U) for a in A)!=int(sys.argv[2]):continue
    typ+=1
    old=min(8,cap(U)[0])
    data=build(n,U)
    lift=evaluate(4,data,(1<<len(data[2]))-1)
    if lift<old:oldlift+=1
    allm=fullmasks(U,20-old)
    raw+=len(allm)
    for D in allm:
        M=sum(1<<data[2][e] for e in D)
        new=min(old,evaluate(4,data,M))
        if len(D)+new<20:drop+=1
print(f'{typ} types; {oldlift} type caps improve; {drop}/{raw} raw masks rejected.')
