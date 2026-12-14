#!/usr/bin/env python3
from collections import Counter
from itertools import combinations, product
from math import comb

def cyc(x,y,m):
    d=abs(x-y)
    return min(d,m-d)

def top_ok(p,m):
    return all(p[i]!=p[j] and cyc(p[i],p[j],m)+j-i>=7
               for i,j in combinations(range(5),2))

def weight(m,i,h):
    return comb(m-i-h,5-i-h) if 1<=h<=5-i else 0

def hist_top(p,m):
    n=m+1; A=Counter(); B=Counter(); safe=0; triples=Counter()
    for g in range(m):
        old=[x+(x>g) for x in p]
        h=[(x-g-1)%n for x in old]
        marks=[(i,1 if u<n-u else -1,min(u,n-u),weight(m,i,min(u,n-u)))
               for i,u in enumerate(h) if 1<=min(u,n-u)<=5-i]
        if not marks:safe+=1
        if len(marks)==3:
            key=tuple((i,h) for i,s,h,w in marks)
            assert key in (((0,4),(1,4),(4,1)),((0,5),(1,4),(4,1)))
            triples[key]+=1
        assert len(marks)<=3
        D=sum(x[-1] for x in marks); H={s:max((h for i,t,h,w in marks if t==s),default=0) for s in (-1,1)}
        A[D]+=n-sum(H.values())
        for s in H:
            for c in range(1,H[s]+1):
                A[D-sum(w for i,t,h,w in marks if t==s and h>=c)]+=1
        for c in range(n):
            u=(g+1-c)%n
            B[sum(weight(m,i,abs((x-c)%n-u)) for i,x in enumerate(old))]+=1
    assert A==B
    pp=sum(max(0,min(2*(5-j),10-i-j-cyc(p[i],p[j],m))) for i,j in combinations(range(5),2))
    assert safe==m-30+pp-sum(triples.values())
    return triples

def completion(m,p):
    allbits=(1<<m)-1
    allowed=[[sum(1<<y for y in range(m) if cyc(x,y,m)>=7-k) for x in range(m)]
             for k in range(6)]
    def bits(v):
        while v:
            b=v&-v
            yield b.bit_length()-1
            v-=b
    count=0
    def visit(d):
        nonlocal count
        count+=1
        while True:
            before=d[:]; used=seen=multi=0
            for w in d:
                if not w:return False
                multi|=seen&w;seen|=w
                if w.bit_count()==1:
                    if used&w:return False
                    used|=w
            if seen!=allbits:return False
            unique=allbits^multi
            for v,w in enumerate(d):
                a=w&unique
                if a.bit_count()>1:return False
                if a:d[v]=a
                elif w.bit_count()>1:d[v]&=~used
                if not d[v]:return False
            for v in range(m):
                for x in list(bits(d[v])):
                    if any(j!=v and not (d[j]&allowed[abs(j-v)][x])
                           for j in range(max(v-5,0),min(v+6,m))):
                        d[v]&=~(1<<x)
                if not d[v]:return False
            if d==before:break
        q=[(w.bit_count(),-v,v) for v,w in enumerate(d) if w.bit_count()>1]
        if not q:return True
        v=min(q)[2]
        for x in bits(d[v]):
            D=d[:];D[v]=1<<x
            if visit(D):return True
        return False
    D=[allbits]*m
    for i,x in enumerate(p):D[m-1-i]=1<<x
    return visit(D),count

def bad_top(m):
    for delta in product(range(29-m),repeat=4):
        if sum(delta)!=28-m:continue
        u,v,w,x=[a-b for a,b in zip((8,7,6,7),delta)]
        if min(u,v,w,x)<=0:continue
        for p4 in (3,4,m-3,m-4):
            p=(0,u+v,u,u+v+w,p4)
            if top_ok(p,m):yield p

for m,expected in ((28,1),(27,3),(26,4),(25,4),(24,3)):
    cases=tuple(bad_top(m))
    assert len(cases)==expected
    out=[completion(m,p) for p in cases]
    assert not any(ok for ok,n in out)
    print('finite coverage exclusion',m,'top rosters',len(cases),'search nodes',sum(n for ok,n in out))

# Independent elementary histogram/cut comparison on a deterministic grid
seed=3847183
def rnd(m):
    global seed
    seed=(1664525*seed+1013904223)&0xffffffff
    return seed%m
nc=0; tt=Counter()
for i in range(90000):
    m=19+2*(i%11);p=[0]+[rnd(m) for t in range(4)]
    if not top_ok(p,m):continue
    nc+=1;tt+=hist_top(p,m)
assert nc==812 and tt=={((0,4),(1,4),(4,1)):13,((0,5),(1,4),(4,1)):5}
print('constraint-compatible top rosters',nc,'triple witnesses',sorted(tt.values()))

# True linear child counts, different from the preceding abstract rosters.
for m,a,g,c,expected in ((25,7,12,23,231),(29,8,14,27,50),(29,17,27,27,1)):
    p=[i*a%m+1 for i in range(m)]
    assert all(cyc(i,j,m)+abs(p[i]-p[j])>=7 for i,j in combinations(range(m),2))
    q=p[:g+1]+[m+1]+p[g+1:]; q=q[c:]+q[:c]
    pred=sum(weight(m,i,abs(q.index(m-i)-q.index(m+1))) for i in range(5))
    def standard(k):
        values={v:i for i,v in enumerate(sorted(k))}
        return tuple(values[v] for v in k)
    pats=set()
    for D in combinations(range(m+1),5):
        miss=set(D)
        pats.add(standard([v for i,v in enumerate(q) if i not in miss]))
    truth=comb(m+1,5)-len(pats)
    assert truth==pred==expected
    print('true child deficit',m,a,g,c,truth)
