from fractions import Fraction as F
from itertools import combinations
q=F(35,36)
def centre_mean(a,b,c,d):
    coeff=[F(1)]
    for p in [F(5,12)]*c+[F(4,9)]*d+[F(1,2)]*(a-c-d):
        nxt=[F(0)]*(len(coeff)+1)
        for j,v in enumerate(coeff):
            nxt[j]+=v*(1-p); nxt[j+1]+=v*p
        coeff=nxt
    def f(k):
        if b==1: return 1 if k<=1 else 2
        if b==2: return [1,3][k] if k<2 else 4
        if b==3: return 3 if k==0 else 8
        return 2**b
    return sum(v*f(k) for k,v in enumerate(coeff))
finite=[(a,1) for a in range(1,6)]+[(a,2) for a in range(4)]+[(a,3) for a in range(2)]
count=0; equality=[]
for a,b in finite:
    for c in range(a+1):
        for d in range(a-c+1):
            if c+d==0 and (a,b) in ((3,1),(4,1)):continue
            u=centre_mean(a,b,c,d)
            lhs=u**6/(F(3,2)**(2*a)*18**(2*(b-1)))*F(243,256)**(2*d)
            rhs=q**(a+2*b-2+3*c+4*d)
            assert lhs<=rhs,(a,b,c,d,lhs,rhs)
            if lhs==rhs:equality.append((a,b,c,d))
            count+=1
assert count==77 and equality==[(3,1,1,0)]
print("PASS 77 exact local stars; unique equality",equality)
assert F(243,256)**2<=q
assert F(3,2)**2*q**4>1
assert 18**2*q**2>2**6
for a,b in ((6,1),(4,2),(2,3),(0,4)):
    assert 2**(6*b)<=F(3,2)**(2*a)*18**(2*(b-1))*q**(4*a+2*b-2)
    print("PASS exact tail base",a,b)
print("PASS tail monotonicity and leaf comparison")

# Diagnostic: exhaustive small simple parent graphs with each good vertex
# of positive degree, testing the combinatorial star-cover construction.
def cover(n, edges, good):
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    matching=[]; mate={}
    for u,v in edges:
        if u in good and v in good and u not in mate and v not in mate:
            matching.append((u,v));mate[u]=v;mate[v]=u
    assigned={u:[] for u in mate}; external={}
    for u in good:
        if u in mate:continue
        neighbors=adj[u]&good
        if neighbors:
            v=min(neighbors)
            assert v in mate
            assigned[v].append(u)
        else:
            v=min(adj[u]-good)
            external.setdefault(v,[]).append(u)
    groups=[]
    for u,v in matching:
        if assigned[u] and assigned[v]:
            groups.extend([(u,assigned[u]),(v,assigned[v])])
        elif assigned[v]:
            groups.append((v,[u]+assigned[v]))
        else:
            groups.append((u,[v]+assigned[u]))
    groups.extend(external.items())
    seen=set()
    for u,leaves in groups:
        assert leaves and u not in seen
        seen.add(u)
        for v in leaves:
            assert v in good and v not in seen and v in adj[u]
            seen.add(v)
    assert good<=seen
count=0
for n in range(1,6):
    pairs=list(combinations(range(n),2))
    for mask in range(1<<len(pairs)):
        edges=[e for j,e in enumerate(pairs) if mask>>j&1]
        active=set(i for e in edges for i in e)
        for goodmask in range(1<<n):
            good={i for i in range(n) if goodmask>>i&1}
            if good<=active:
                cover(n,edges,good);count+=1
print("PASS exhaustive star-cover graph/eligible-good-set pairs",count)
r=F(399,400); qr=q*r
strict=0
for a,b in finite+[(6,1)]:
    for c in range(a+1):
        for d in range(a-c+1):
            if c+d==0 and (a,b) in ((3,1),(4,1)):continue
            if (a,b,c,d)==(3,1,1,0):continue
            u=centre_mean(a,b,c,d)
            lhs=u**6/(F(3,2)**(2*a)*18**(2*(b-1)))*F(243,256)**(2*d)
            assert lhs<=qr**(a+2*b-2+3*c+4*d)
            strict+=1
assert strict==104
print('PASS 104 stronger non-equality star comparisons')
assert F(243,256)**2<=qr
assert F(3,2)**2*qr**4>1
assert 18**2*qr**2>2**6
for a,b in ((7,1),(4,2),(2,3),(0,4)):
    assert 2**(6*b)<=F(3,2)**(2*a)*18**(2*(b-1))*qr**(4*a+2*b-2)
print('PASS four stronger tail bases and monotonicity')
s=F(1209,1225)
assert s**5<=r**7
assert F(17483,1000)**5>=F(35,2)**5*r*r
print('PASS final mass split and rational base')
from itertools import product
def factor(bits):return 1+(sum(bits)>=2)
# raw equality pair mean, with original complementary bit e and remaining four fair bits
mu=F(sum(factor((e,a,b))*factor((1-e,c,d)) for e,a,b,c,d in product((0,1),repeat=5)),32)
assert mu==F(35,16)
# extra parallel edge: old bit e, extra bit f, free bits a,b
parallel=F(sum(factor((e,f,a))*factor((1-e,1-f,b)) for e,f,a,b in product((0,1),repeat=4)),16)
assert parallel/F(35,16)<=s
# between two pair clusters: original e1,e2, shared extra f, remaining seven? each cluster other 3 free bits.
linked=F(sum(factor((e1,f,a))*factor((1-e1,b,c))*factor((e2,1-f,d))*factor((1-e2,e,g)) for e1,e2,f,a,b,c,d,e,g in product((0,1),repeat=9)),512)
assert linked/F(35,16)**2<=s
print('PASS extra parallel and between-pair exact relative losses',parallel/F(35,16),linked/F(35,16)**2)
