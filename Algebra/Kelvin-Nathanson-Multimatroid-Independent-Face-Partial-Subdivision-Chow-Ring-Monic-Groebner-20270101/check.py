from itertools import combinations, combinations_with_replacement, product
import random

# Independent verification of the recursive basis against direct SR+linear
# presentation over F_2,F_3. Ambient color size two (rays labelled 2i,2i+1).
# A fan is represented by its maximal cones, ray names are integers.
def base(available):
    return [frozenset(q) for q in product(*[a or [None] for a in available])
            for q in [tuple(x for x in q if x is not None)]]
def contains(fan,T):
    return any(T <= F for F in fan)
def subdiv(fan,T,r):
    assert contains(fan,T)
    out=set()
    for F in fan:
        if T<=F:
            out.update((F-{a})|{r} for a in T)
        else:
            out.add(F)
    return sorted(out,key=lambda f:tuple(sorted(f)))
def runfan(available,seq,n):
    fan=base(available)
    for T,z in seq: fan=subdiv(fan,T,z+n)
    return fan
def starseq(available,prev,S,n):
    fan=base(available); seq=[]
    for T,z in prev:
        if contains(fan,T|S):
            Q=T-S
            assert Q
            if len(Q)>=2:seq.append((Q,z))
        fan=subdiv(fan,T,z+n)
    occupied={a//2 for a in S}
    return [([] if i in occupied else a) for i,a in enumerate(available)],seq
def basis(available,seq,n):
    B={()}
    for i,A in enumerate(available):
        if len(A)==2:B|={tuple(sorted(t+(i,))) for t in B}
    prev=[]
    for S,z in seq:
        Av,ss=starseq(available,prev,S,n)
        C=basis(Av,ss,n)
        for q in range(1,len(S)):
            B|={tuple(sorted(t+(z,)*q)) for t in C}
        prev.append((S,z))
    return B

# Direct presentation: each original ray divisor is common color class
# minus exceptional rays of blowups containing it; exceptional strict classes
# are unchanged by future subdivisions of original cones. This eliminates
# the lattice-character linear relations exactly.
def minimal_nonfaces(fan,rays,dim):
    faces={frozenset()}
    for F in fan:
        faces.update(frozenset(t) for k in range(1,len(F)+1) for t in combinations(sorted(F),k))
    return [T for k in range(2,dim+2) for t in combinations(rays,k)
            if (T:=frozenset(t)) not in faces and all(T-{a} in faces for a in T)]
def mul(P,Q,p):
    R={}
    for a,ca in P.items():
        for b,cb in Q.items():
            t=tuple(sorted(a+b));R[t]=(R.get(t,0)+ca*cb)%p
    return {t:c for t,c in R.items() if c}
def addrow(row,piv,p):
    row={i:c%p for i,c in row.items() if c%p}
    while row:
        k=max(row)
        if k not in piv:
            c=pow(row[k],-1,p)
            piv[k]={i:(v*c)%p for i,v in row.items()}
            return True
        c=row[k]
        for i,v in piv[k].items():
            a=(row.get(i,0)-c*v)%p
            if a:row[i]=a
            elif i in row:del row[i]
    return False
def direct(available,seq,n,p):
    fan=runfan(available,seq,n)
    R=sorted(set().union(*fan)); dim=sum(bool(a) for a in available)
    vs=[i for i,A in enumerate(available) if len(A)==2]+[z for _,z in seq]
    forms={}
    for i,A in enumerate(available):
        for a in A:
            forms[a]=({(i,):1} if len(A)==2 else {})|{(z,):p-1 for T,z in seq if a in T}
    for T,z in seq:forms[z+n]={(z,):1}
    generators=[]
    for T in minimal_nonfaces(fan,R,dim):
        P={():1}
        for a in T:P=mul(P,forms[a],p)
        if P:generators.append((len(T),P))
    B=basis(available,seq,n)
    counts=[]; row_count=0
    for d in range(dim+2):
        M=list(combinations_with_replacement(vs,d)); ix={t:i for i,t in enumerate(M)}
        piv={}
        for g,P in generators:
            if g>d:continue
            for t in combinations_with_replacement(vs,d-g):
                row={ix[tuple(sorted(t+u))]:c for u,c in P.items()}
                addrow(row,piv,p);row_count+=1
        b=[t for t in B if len(t)==d]; assert len(M)-len(piv)==len(b),(available,seq,p,d,len(M)-len(piv),len(b))
        for t in b:assert addrow({ix[t]:1},piv,p),(available,seq,p,d,t)
        assert len(piv)==len(M)
        counts.append(len(b))
    return counts,row_count

def seq_of(n,sets):
    return [(frozenset(t),n+i) for i,t in enumerate(sorted(sets,key=lambda t:(-len(t),tuple(t))))]
cases=[]
pairs=list(product([0,1],[2,3]))
# Exhaustive 16 two-color face subsets.
for mask in range(16):cases.append(([[0,1],[2,3]],seq_of(2,[t for i,t in enumerate(pairs) if mask>>i&1])))
# Partial and non-descending admissible sequences; both disjoint and overlapping.
r=random.Random(734)
faces=[t for t in combinations(range(6),2) if t[0]//2!=t[1]//2]+list(product([0,1],[2,3],[4,5]))
for i in range(12):
    selected=r.sample(faces,3+i%5)
    cases.append(([[0,1],[2,3],[4,5]],seq_of(3,selected)))
cases += [([[0],[2,3],[4,5]],seq_of(3,[(0,2,4),(0,3),(2,4),(3,5)])),
          ([[],[2,3],[4]],seq_of(3,[(2,4),(3,4)])),
          ([[0,1],[2,3],[4,5]],[(frozenset([0,2]),3),(frozenset([1,3,5]),4),(frozenset([2,4]),5)])]
checks=rows=0
for i,(A,seq) in enumerate(cases):
    out=[]
    for p in [2,3]:
        count,rc=direct(A,seq,len(A),p);out.append(count);rows+=rc;checks+=1
    assert out[0]==out[1]
    print(i,len(seq),out[0])
print('PASS',len(cases),'fans',checks,'field comparisons',rows,'relation rows')

