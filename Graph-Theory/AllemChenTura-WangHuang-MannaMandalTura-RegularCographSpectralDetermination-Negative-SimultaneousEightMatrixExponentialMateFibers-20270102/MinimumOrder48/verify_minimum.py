from collections import defaultdict, Counter
N=48
# Each entry stores canonical multiset of complement components as a
# recursively immutable tuple, and the exact integer adjacency spectrum.
classes=defaultdict(list)
classes[0].append((1,(),(0,)))
per_n=Counter({1:1})
hits=[]
for n in range(2,N+1):
    pending=[]
    for d in range(n//2):
        possible=[x for x in classes[d] if x[0]<n]
        groups=defaultdict(list)
        def visit(rem,start,picked):
            if rem==0:
                if len(picked)<2:return
                sig=tuple(sorted(v for i in picked for v in possible[i][2]))
                assert sig[-1]==d
                s=tuple(sorted([-1-v for v in sig[:-1]]+[n-1-d]))
                shape=tuple((possible[i][0],possible[i][1]) for i in picked)
                groups[s].append(shape)
                pending.append((n-1-d,(n,shape,s)))
                return
            for i in range(start,len(possible)):
                sz=possible[i][0]
                if sz>rem:break
                visit(rem-sz,i,picked+(i,))
        visit(n,0,())
        for spectrum,shapes in groups.items():
            if len(shapes)>1:hits.append((n,n-1-d,len(shapes)))
    for d,record in pending:
        classes[d].append(record);per_n[n]+=1
print("connected <=47:",sum(per_n[n] for n in range(1,48)))
print("connected 48:",per_n[48])
print("collisions:",hits)
assert sum(per_n[n] for n in range(1,48))==3946 and per_n[48]==691
assert sorted(hits)==[(48,d,2) for d in (26,27,28,31,32,33)]
