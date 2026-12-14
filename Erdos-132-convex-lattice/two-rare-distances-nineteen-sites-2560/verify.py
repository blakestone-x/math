from itertools import product

n=19
assert n*(n-1)//2==171 and 9*(n+1)>171
short={(a,b) for a in range(4,20) for b in range(2,a+1) if a+b<=8}
first={(4,2),(4,3)}
second={(4,4),(5,2),(5,3),(6,2)}
assert not (first&second) and short==first|second
assert {v for v in second if sum(v)<=7}=={(5,2)}
assert {(h,a) for h,a in product(range(3,10),range(9)) if a>=2*h+2}=={(3,8)}
print("Retained orders with a nonstar and R1+R2<=8:",sorted(short))
print("Only remaining short pair at most seven actives: (5,2)")
print("Strict nonstar h>=3 and a<9: h=3 and a=8")

pairs=[(b,f) for b,f in product(range(1,10),range(10)) if b+f>=3 and 3*b+2*f<=n]
predicates=[
 lambda b,f:b>=3 and f==0,
 lambda b,f:b>=3 and f>=1,
 lambda b,f:b==2 and f==1,
 lambda b,f:b==2 and f>=2,
 lambda b,f:b==1 and f==2,
 lambda b,f:b==1 and f>=3,
]
counts=[0]*len(predicates)
for b,f in pairs:
 hits=[i for i,fn in enumerate(predicates) if fn(b,f)]
 assert len(hits)==1
 counts[hits[0]]+=1
assert sum(counts)==len(pairs)
print("Distinct weak-cut count rows, in theorem-table order:",counts)
print("Geometric coverage relies on cited theorems, not this enumeration")
