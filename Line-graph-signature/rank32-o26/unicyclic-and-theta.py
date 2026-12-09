from itertools import combinations,product
from collections import Counter,deque
def forestmatch(g,S):
    S=set(S)
    R=S.copy()
    while R:
        L={v for v in R if len(g[v]&R)<=1}
        if not L:return False
        R-=L
    while S:
        a=next(v for v in S if len(g[v]&S)<=1)
        B=g[a]&S
        if not B:return False
        S.remove(a);S-=B
    return True

for l in range(6,11):
    good=bad=0; samples=[]
    for par in product(*(range(j) for j in range(l,10))):
        g=[set() for j in range(10)]
        for a,b in [(i,(i+1)%l) for i in range(l)]+list(zip(range(l,10),par)):g[a].add(b);g[b].add(a)
        if max(map(len,g))>3:continue
        if any(any(len(g[z])<=2 for z in T) and forestmatch(g,set(range(10))-set(T)) for T in combinations(range(10),2)):
            good+=1
        else:
            bad+=1;samples.append(par)
    print(l,good,bad,samples[:15])

# Exceptional isolated + theta(2,4,4); assign each low ordinary to exactly one port.
g=[set() for i in range(9)]
for r in [(0,2,1),(0,3,4,5,1),(0,6,7,8,1)]:
    for a,b in zip(r,r[1:]):g[a].add(b);g[b].add(a)
def dist(a,b):
    q=deque([(a,0)]);seen={a}
    while q:
        x,t=q.popleft()
        if x==b:return t
        for y in g[x]-seen:seen.add(y);q.append((y,t+1))
V=set(range(2,9));count=bad=0
for p in combinations(V,2):
    if dist(*p)<4:continue
    for q in combinations(V-set(p),2):
        if q<p or dist(*q)<4:continue
        rem=V-set(p)-set(q)
        if any(b in g[a] for a,b in combinations(rem,2)):continue
        count+=1
        V2=set(range(15))
        h=[set(z) for z in g]+[set() for _ in range(7)]
        for port,vs in enumerate([p,q,*[(9,z) for z in sorted(rem)]],10):
            for v in vs:h[port].add(v);h[v].add(port)
            h[port].add(15);h[15].add(port)
        found=None
        for port in range(10,15):
            for xs in combinations(sorted(V2-{port}),8):
                if not forestmatch(h,xs):continue
                S=set(xs)|{port,15}
                while S:
                    L={v for v in S if len(h[v]&S)<=1}
                    if not L:break
                    S-=L
                if not S:found=(port,xs);break
            if found:break
        if not found:bad+=1
        print("theta",p,q,rem,found)
print("theta ports",count,bad)
