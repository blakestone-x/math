"""Independent incidence and minimum review for batch 2292 (assertions on).
No imports from the author verifier. Graph indices 1 through 8."""
from itertools import combinations,product,permutations
from collections import Counter,defaultdict
from fractions import Fraction as F

A=tuple(range(1,9))
def edge(a,b):return tuple(sorted((a,b)))
def canonical(X,Y,D):
    # D is an ordered chain of crossing chords. Compare canonical order under
    # row exchange and reflection, placing longer components first.
    word=''.join('Y' if p==r else 'X' if q==s else 'B'
                 for (p,q),(r,s) in zip(D,D[1:]))
    assert sum(len(row)-1 for row in (X,Y))==len(word)+word.count('B')
    return word

def groups(D):
    N={a:set() for a in A}
    for x,y in D:
        N[x].add(y);N[y].add(x)
    C=[]
    seen=set()
    for i in A:
        if i in seen:continue
        p={i}
        while True:
            q=p|set().union(*(N[r] for r in p))
            if p==q:break
            p=q
        seen|=p
        pairs={(v,v):0 for v in p}
        for _ in range(7):
            for (x,y),d in list(pairs.items()):
                for z in N[y]:pairs.setdefault((x,z),d+1)
        C.append((len(p),max(pairs.values())))
    return sorted(C,reverse=True),N

def graphs():
    out={}
    nraw=0
    for n in range(1,8):
        X,Y=A[:n],A[n:]
        for edges in [6,7]:
            for D in combinations(product(X,Y),edges):
                if set(sum(D,()))!=set(A):continue
                if any(q>s for (_,q),(_,s) in zip(D,D[1:])):continue
                C,N=groups(D)
                if C not in [[(8,5)],[(8,6)],[(8,7)],[(6,4),(2,1)],
                             [(5,4),(3,2)],[(4,3),(4,3)]]:continue
                nraw+=1
                w=canonical(X,Y,D)
                if 'B' in w:
                    a,b=map(len,w.split('B'))
                    if a<b or w[0]=='Y':continue
                else:
                    s=w.translate(str.maketrans('XY','YX'))
                    if w!=min(w,w[::-1],s,s[::-1]):continue
                assert w not in out
                out[w]=(X,Y,D,N)
    print("crossing diameter graphs",nraw,"representatives",len(out))
    return out

def subsets(T):
    for a in range(len(T)+1):yield from (set(v) for v in combinations(T,a))

def paint(w,X,Y,D,N):
    # Unit candidates by successive fan turns and simultaneous steps.
    marks=set()
    for (a,b),(c,d) in zip(D,D[1:]):
        if a!=c and b!=d:marks.update(((a,d),(c,b)))
    for (a,b),(c,d),(e,f) in zip(D,D[1:],D[2:]):
        if a==c and d==f and b<d and c<e:marks.add((e,b))
        if b==d and c==e and a<c and d<f:marks.add((a,f))
    # Directly derive slot labels from the two chains.
    interior=set()
    for v in A:interior.update(sorted(N[v])[1:-1])
    corners={}
    pivots=[]
    for a,b in D:
        for z in (a,b):
            if len(N[z])>=2 and z not in pivots:pivots.append(z)
    for chain in (X,Y):
        T=[v for v in chain if v not in interior]
        for a,b in zip(T,T[1:]):
            common=N[a]&N[b]
            assert len(common)<=1
            corners[a,b]=next(iter(common),None)
    # Pivots listed by first incidence of each fan; simultaneous first
    # appearances cannot occur unless one is a leaf or an edge component.
    assert len(corners)==6-len(interior)
    assert sorted(x for x in corners.values() if x)==sorted(pivots)
    assert set(pivots)=={x for x in A if len(N[x])>=2}
    Xarm=(X[0],Y[-1]);Yarm=(X[-1],Y[0])
    # Generate all diameter triples and all 48 assignments of their ends.
    implications=set()
    for T in combinations(D,3):
        if len(set(sum(T,())))!=6:continue
        for S in permutations(T):
            for a,b,c in product((0,1),repeat=3):
                l=[S[0][a],S[1][b],S[2][c],S[0][1-a],S[1][1-b],S[2][1-c]]
                if sum(x>y for x,y in zip(l,l[1:]+l[:1])) not in (1,5):continue
                B,P,K,F,Q,O=l
                cond=frozenset([edge(B,P),edge(P,K),edge(F,Q)])
                if {Xarm,Yarm}<=cond:continue
                for u in {edge(B,Q),edge(P,F)}&marks:implications.add((cond,u))
    # All four arm bits are independent. Unit budget is evaluated directly.
    before=0;after=Counter()
    for q in product((False,True),repeat=4):
        cut={z for z,(c,d) in zip((Xarm,Yarm),(q[:2],q[2:])) if c and d}
        for L in subsets(list(corners)):
            S={corners[e] for e in L if corners[e]}
            o=len(L)-len(S)
            bit=''.join('1' if v in S else '0' for v in pivots)
            for M in subsets(sorted(marks)):
                count=1+sum(q)+len(M)+2*len(L)
                extra=9-len(L)
                for i in range(extra+1):
                    if count+extra-i<20:continue
                    before+=1
                    # The selected doubles are always low across their supports.
                    # Both cut arms may coexist with a high active span.
                    if any(req<=L|cut and not req&M and z in M for req,z in implications):continue
                    after[i]+=1
                    assert i<=2
                    if not S:
                        assert w in ('XYBXY','XYBYX') and i==0 and all(q)
                        assert marks==M and L=={(2,3),(6,7)}
                        continue
                    if 'B' in w:
                        if (i==1 and not o) or i==2:
                            assert w in ('XYYXB','XYXBX','XYXBY') and o==i-1
                            if w!='XYYXB':assert bit=='1011'
                        continue
                    r=8-len(interior)
                    sibling={edge(x,y) for x,y in combinations(A,2)
                             if len(N[x])==1 and N[x]==N[y]}
                    # Check the replacement witnesses for the weighted cap.
                    num=sum(max(0,sum(len(N[v])==1 for v in N[u])-1) for u in A)
                    assert num<=8-r
                    for a,b in D:
                        if r<7 and (num!=2 or i):continue
                        if r<7 and not any((len(N[v])>=2 and
                            any(v in N[x] for x in sum(sibling,()))) for v in (a,b)):continue
                        assert any(not ({a,b}|N[a]|N[b])&{j,k} for j,k in D)
                    if r==6 and i:
                        assert i==1 and bit=='1111'
                    if r==7 and i==1 and sibling:
                        assert w=='XXYXYX' and all(q) and sibling=={(1,2)}
                        assert bit in ('11011','11101','10101','11001','11010')
                        if bit=='11001':assert M==marks
                    if r==7 and i==2:
                        assert w=='XYXYYX' and all(q) and bit=='10111'
                        assert M==marks and {(2,7),(4,7)}<=M and interior=={7}
                    if r==8 and i==2:
                        assert all(q) and w=='XYXYXY'
                        # Exhaust possible equal-turn propagation classes:
                        # a missing mark is precisely a selected-selected join.
                        hinges=[(1,6),(3,5),(2,7),(4,6),(3,8)]
                        assert set(hinges)==marks
                        if M==marks:
                            if len({j%2 for j,v in enumerate(bit) if v=='1'})==2:
                                assert bit.count('0')>1
                                continue
                            assert bit in ('010101','101010')
                        else:
                            assert len(M)==4
                            assert all((edge not in M)==(bit[j:j+2]=='11')
                                       for j,edge in enumerate(hinges))
                        assert '00' not in bit and '101' in bit
                        for j in [2,3]:
                            if bit[j]=='0':assert bit[j-1:j+2]=='101'
    return before,after

G=graphs()
total=0;passed=Counter()
for w,(X,Y,D,N) in sorted(G.items()):
    pre,post=paint(w,X,Y,D,N)
    total+=pre
    passed.update(post)
print("incidence counts",total,"to",sum(passed.values()),"by I",sorted(passed.items()))

def image_order(w,chosen,omit):
    X,Y,D,N=G[w]
    inner=set(x for v in A for x in sorted(N[v])[1:-1])
    R=[v for v in A if v not in inner]
    db={v for j,v in enumerate([6,3,7,4,8] if inner else [5,2,6,3,7,4]) if chosen[j]=='1'}
    assert omit not in db
    letters=[v for v in A if v!=omit]
    supp={v:N[v]-inner for v in letters}
    passed=0
    for opts in product(*( [s] if v in db else [{q} for q in s] for v,s in supp.items())):
        O=dict(zip(letters,opts))
        cycle=[]
        for j,v in enumerate(R):
            L=sorted([p for p in letters if O[p]=={v}],key=lambda p:(p-v)%8)
            cycle+=L
            cycle.extend(p for p in letters if O[p]=={v,R[(j+1)%len(R)]})
            if v==X[-1]:cycle.append(-2)
            if v==Y[-1]:cycle.append(-1)
        assert cycle==[x for x in [*Y,-2,*X,-1] if x!=omit]
        missing=set()
        for x,y in zip(cycle,cycle[1:]):
            if min(x,y)<0:continue
            if N[x]&N[y] and min(len(N[x]),len(N[y]))>=2:missing.add((x,y))
            if inner and (x,y)==(1,2):missing.add((x,y))
            if not inner and (x,y) in [(5,7),(2,4)]:
                assert N[omit]<=db and len(N[omit])==2
                missing.add((x,y))
        assert len(missing)>=3
        passed+=1
    return passed

n7=sum(image_order('XXYXYX',t,None) for t in ['11011','11101','10101','11010'])
n8=sum(image_order('XYXYXY',t,om) for t in ['101010','010101','101011','101101','110101']
       for om in A if om not in {v for j,v in enumerate([5,2,6,3,7,4]) if t[j]=='1'})
print("image-support profiles with >=3 missing adjacencies",n7,n8)
def spans(n,L):
    if not L:return True
    return any(spans(n-{x,y},L[1:]) for x,y in combinations(sorted(n),2) if y-x>=L[0])
for n,L in [(10,[8,7,7]),(9,[8,7]),(10,[7,6,6,6])]:
    assert not spans(set(range(n)),L)
print("path index span tests: pass")

# Untruncated seven singles; iterate over all unordered edges directly.
def weakcomp(n,k):
    if k==1:
        yield (n,)
    else:
        for x in range(n+1):
            for T in weakcomp(n-x,k-1):yield (x,)+T
def no_seam(kind):
    H=(1,2,3,4,9,5,6,7,8,10)
    circum=dict(zip(H,H[1:]+H[:1]));back={j:i for i,j in circum.items()}
    D={(1,5),(2,5),(2,6),(3,7),(4,8),kind}
    E={(1,6),(2,7),(3,6),(4,7),(3,8),(1,9),(8,9),(4,10),(5,10),(9,10)}-D
    hi={v:set() for v in range(1,20)}
    mate={v:set() for v in H}
    for a,b in D:mate[a].add(b);mate[b].add(a)
    for a,b in D|E:hi[a].add(b);hi[b].add(a)
    left={};right={}
    for v in A:
        j=H.index(v)
        Z=H[j+1:]+H[:j]
        u=min(Z.index(w) for w in mate[v]);t=max(Z.index(w) for w in mate[v])
        left[v]=[r for r in Z[:u] if r in hi[v]]
        right[v]=[r for r in Z[t+1:] if r in hi[v]]
        assert len(left[v])<=1 and len(right[v])<=1
        for x in left[v]:assert edge(back[v],x) in D|{(9,10)}
        for x in right[v]:assert edge(circum[v],x) in D|{(9,10)}
    J={11:(2,3),12:(6,7)}
    pivot={v:next(iter(mate[v]&mate[u])) for L in [(1,2),(3,4),(5,6),(7,8)] for v,u in (L,L[::-1])}
    hist=Counter();attain=[]
    for occ in weakcomp(7,8):
        N={x:set(v) for x,v in hi.items()}
        Q=[v for v in A for z in range(occ[v-1])]
        support={**J,**{13+j:(v,) for j,v in enumerate(Q)}}
        for x,R in support.items():
            N[x].update(R)
            for v in R:N[v].add(x)
        rows=defaultdict(list)
        for v in A:
            seq=(left[v]+[j for j in J if v==J[j][1]]
                    +[13+t for t,a in enumerate(Q) if a==v]
                    +[j for j in J if v==J[j][0]]+right[v])
            assert set(seq)==N[v]-mate[v]
            for t in seq:rows[t].append((v,seq))
        def flank(x,y):
            if x<=10:
                # A low H target needs a high neighbor in H.
                return back[x] in N[y] or circum[x] in N[y]
            if x in J:
                return bool(N[y]&set(J[23-x]) or
                            (y in mate and mate[y]&set(J[x])))
            return y<=10 or pivot[Q[x-13]] in N[y]
        def extreme(x,y):
            for v,U in rows[x]:
                L=[z for z in U if z not in N[y]]
                if x!=L[0] and x!=L[-1]:return False
                if y==back[v] and x!=L[0]:return False
                if y==circum[v] and x!=L[-1]:return False
            return True
        counts={(x,y) for x,y in combinations(range(1,20),2)
                if y not in N[x] and flank(x,y) and flank(y,x)
                and extreme(x,y) and extreme(y,x)}
        hist[len(counts)]+=1
        if len(counts)>=20:
            assert len(counts)==20 and {(1,4),(5,8),(11,12)}<=counts
            attain.append(''.join(map(str,occ)))
    print("extra diameter",kind,"full single allocations",sum(hist.values()),
          "max",max(hist),"extremals",sorted(attain))
for extra in ((4,7),(3,8)):no_seam(extra)

# Alternative threshold checks.  Lower bounds on acos use the positive
# Maclaurin series for asin and downward-rounded integer square roots.
from math import isqrt,comb
def rt(a):
    n=10**12
    return F(isqrt((a*n*n).__floor__()),n)
def acos_lo(a):
    x=rt((1-a)/2)
    return 2*sum(F(comb(2*j,j),4**j*(2*j+1))*x**(2*j+1) for j in range(15))
def atan_guard(n,h):
    return sum((-1)**k*F(1,(2*k+1)*n**(2*k+1)) for k in range(h))
pi_u=F(355,113)
assert 16*atan_guard(5,9)-4*atan_guard(239,4)<pi_u
margins=[]
for d,coeff,extra,w in [(1172,4,0,195),(1136,2*rt(6),0,155),
                         (1107,6,0,122),(1114,2*rt(2),2,130)]:
    d=F(d,1000);w=F(w,1000)
    p=d*d-1
    g=acos_lo((3-d*d)/(2*d))
    L=coeff*acos_lo((1+1/d)/2)+2*g+extra*acos_lo(1/d)
    assert L>pi_u and w*(w+rt(3))>p
    margins.append(int(10**6*(L-pi_u)))
print("half-turn lower margins (microradians)",margins)
# R6 restricted cap. ξ < .155 σ and ξ < .134m.
assert 2/rt(3)<F('1.155') and 1-rt(3)/2<F('.134')
assert F('.155')*F('.172')<F('.027')
assert 1-(F('1.172')/2)**2>F('.8')**2
assert F('.8')**2-2*F('.027')>F('.76')**2
assert 2/F('1.56')<F('1.3') and 1+F('1.3')**2<F('1.65')**2
assert F('.155')*F('1.65')<1 and F('.134')/rt(3)<F('.08')
# Four-turn equality, the interior split thresholds, and omission.
d=F('1.16')
assert 4*pi_u/7+2*acos_lo((3-d*d)/(2*d))>pi_u
assert F('.445')*(d/((d-1)*F('1.06'))-2)>2
assert (F('1.06')**2)*(1-F('.619')**2/4)>1
assert F('.615')*(1-F('.27'))**2>F('.27')
assert F('.615')*(1-F('1.36')*F('.27'))>F('.36')*F('.27')
assert F('1.107')*(1-F('.619')**2/4)>9*F('.107')
# Opposite trapezoids.
r=1/(4*(1+rt(3)/2)**2)
assert (1-r)/(1+r)>F('.86')>1/rt(3)
print("cap, palette, omission and trapezoid guards: pass")
