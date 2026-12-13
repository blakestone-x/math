"""P4+P4 only. Recompute public 2242's last-mask census; no data files."""
from itertools import combinations, product, permutations
from collections import Counter
from fractions import Fraction as F

assert __debug__
V=tuple(range(8))
def e(a,b):return tuple(sorted((a,b)))
D={(0,3),(0,4),(1,5),(1,6),(2,6),(3,7)}
M={(0,5),(1,4),(2,5),(2,7),(3,6),(4,7)}
G={e(j,(j+1)%8) for j in V}
O={(0,1),(2,3),(4,5),(6,7)}
def meet(p,q):
    a,b=p;c,d=q
    return len({a,b,c,d})<4 or a<c<b<d or c<a<d<b
def data():
    seen=0
    for v in permutations(V):
        x={e(v[i],v[i+1]) for i in (0,1,2,4,5,6)}
        if not all(meet(p,q) for p,q in combinations(x,2)):continue
        assert any({e((k+h*i)%8,(k+h*j)%8) for i,j in x}==D
                   for h in (1,-1) for k in V)
        seen+=1
    print('oriented path readings',seen)
    pool=set()
    for p in set(combinations(V,2))-D:
        for q in D:
            if meet(p,q):continue
            a,b,c,d=sorted(p+q)
            if (a,c) not in D or (b,d) not in D:break
        else:pool.add(p)
    assert pool==M and not (M|D)&G
data()
def subsets(A):
    L=sorted(A)
    for j in range(len(L)+1):
        for z in combinations(L,j):
            yield set(z)
laws=[]
for six in combinations(V,6):
    for k in range(6):
        for sign in (1,-1):
            b,p,u,f,q,v=(six[(k+j*sign)%6] for j in range(6))
            if {e(b,f),e(p,q),e(u,v)}<=D:
                laws.append(({e(b,p),e(f,q),e(p,u)},{e(b,q),e(f,p)}))
def masks():
    for J in subsets(G):
        forbidden=set()
        for triple,bad in laws:
            if triple<=J:forbidden|=bad
        for marks in subsets(M-forbidden):
            for i in range(min(11-len(J),len(marks)+len(J)-9)+1):
                assert i<=1
                yield J,marks,i
print('strict masks by i',dict(sorted(Counter(i for J,marks,i in masks()).items())))

def rat(n):return F(n,1000)
pi0=F(314,100);pi1=F(22,7)
def coslo(x):return 1-x*x/2+x**4/24-x**6/720
for D0,ta,ps in [(1120,328,465),(1080,273,387),(1050,218,309)]:
    u=rat(D0);t=rat(ta);s=rat(ps)
    assert coslo(t)>(1+1/u)/2 and coslo(s)>1/u
    if D0==1120:assert 4*(s+t)>pi1
    if D0==1080:assert pi1-4*t-2*s<rat(1300)
    if D0==1050:assert pi1-4*t-2*s<rat(1660)
for D0,wu,pl in [(1050,58,2),(1080,93,pi0*rat(1050)*(1-rat(1660)**2/24)),
                 (1120,137,pi0*rat(1080)*(1-rat(1300)**2/24))]:
    assert rat(D0)**2-1<rat(wu)**2+rat(1732)*rat(wu)
    assert pl>1+(9+2*pi1)*rat(wu)
U=rat(1120)
assert 2*(1-U*rat(578))>rat(800)**2
assert F(1,2)+(U**2-1)*rat(578)/rat(1600)<rat(600)
assert rat(578)-1/(U+1)<rat(107)
assert rat(107)/(2*rat(800)**2)<rat(84)<1/(2*(U+1))
print('rational guards passed')

def choices(n,k=8):
    if k==1:
        yield (n,)
    else:
        for x in range(n+1):
            for tail in choices(n-x,k-1):
                yield (x,)+tail
def nb(A,j):return {x for x in V if e(j,x) in A}
def plus(j,k=1):return (j+k)%8
def after(j):return e(j,plus(j))
def before(j):return e(j,plus(j,-1))
def weak(J,marks,i):
    # Rows and controller tests of 2242 section 3.
    high0=D|marks
    ctrl={};full=set()
    for g in G:
        a,b=g
        if g not in O:
            ctrl[g]=nb(D,a)&nb(D,b)
            assert len(ctrl[g])==1
        else:
            c,d=plus(a,4),plus(b,4)
            assert e(a,c) in D and e(b,d) in D
            ctrl[g]={c,d}
            legs={e(a,d),e(b,c)}
            assert legs&marks
            if legs<=marks and g in J and e(c,d) in J:full.add(g)
    assert not i or set(sum(sorted(J),()))==set(V)
    flank={};left={};right={}
    for a in V:
        h=nb(high0,a)
        Z=[t for t in range(1,8) if plus(a,t) in h]
        assert Z==list(range(min(Z),max(Z)+1)) and 1<min(Z)<=max(Z)<7
        flank[a]={plus(a,min(Z)-1),plus(a,max(Z)+1)}
        left[a]=list(nb(marks,a)&nb(D,plus(a,-1)))
        right[a]=list(nb(marks,a)&nb(D,plus(a)))
        assert len(left[a])<=1 and len(right[a])<=1
        assert sorted(left[a]+right[a])==sorted(nb(marks,a))
    base=[(a,b) for a,b in combinations(V,2) if a in flank[b] and b in flank[a]]
    tally=Counter()
    for ns in choices(11-i-len(J)):
        near=[nb(high0,a) for a in V]
        slots=[[] for a in V];jj={};control={};candidates=list(base)
        for a in V:
            for _ in range(ns[a]):
                x=len(near);slots[a].append(x);near.append({a});near[a].add(x)
                control[x]=set().union(*(ctrl[g] for g in (before(a),after(a)) if g not in J))
                candidates.extend([(plus(a,-1),x),(plus(a),x)])
            if after(a) in J:
                x=len(near);jj[after(a)]=x;near.append(set(after(a)))
                for t in after(a):near[t].add(x)
                control[x]=ctrl[after(a)]
                candidates.extend([(plus(a,-1),x),(plus(a,2),x)])
        assert len(near)==19-i
        for x,y in combinations(range(8,len(near)),2):
            if near[x]&control[y] and near[y]&control[x]:
                candidates.append((x,y))
        tests=[[] for _ in near]
        for a in V:
            row=left[a]+([jj[before(a)]] if before(a) in J else [])+slots[a]+([jj[after(a)]] if after(a) in J else [])+right[a]
            for k,x in enumerate(row):
                tests[x].append((a,set(row[:k]),set(row[k+1:])))
        def allowed(x,y):
            for a,L,R in tests[x]:
                if (y==plus(a) or L-near[y]) and (y==plus(a,-1) or R-near[y]):return False
            return True
        C={(x,y) for x,y in candidates if allowed(x,y) and allowed(y,x)}
        cost=len(C)+2*i
        assert cost<=20
        if cost==20:
            def obstruction(w,n,v):
                return e(w,n) in full and any(e(x,n) in C and e(x,y) in C
                        for x in slots[w] for y in slots[v])
            assert obstruction(0,1,3) or obstruction(3,2,0)
            tally['radial']+=1
        else:tally['small']+=1
    return tally
tally=Counter()
for J,marks,i in masks():
    if J<=O:
        tally['mask-i']+=1
        tally.update(weak(J,marks,i))
print('weak',dict(sorted(tally.items())))
assert tally==Counter({'mask-i':12,'small':51450,'radial':30})
