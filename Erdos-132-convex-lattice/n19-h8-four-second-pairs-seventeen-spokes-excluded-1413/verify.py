"""Four marks, seventeen spokes: incidence transfer. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
C=set(H)


def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need

def labels(G):
 eligible=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
 for E in combinations(eligible,4):
  if all(diagonal(e,f,G,1) for e,f in combinations(E,2)):yield set(E)

def canon(G):return min(tuple(sorted(pair((s*i+k)%8,(s*j+k)%8) for i,j in G)) for s in (-1,1) for k in H)


n=8
def word(*v):return ''.join(map(str,v))
def witness(M,J):
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            for s in (1,-1):
                A,P,F=(B-s)%n,(B+s)%n,(Q-s)%n
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,T in ((P,(P+s)%n),(F,(F-s)%n)):
                    if T in vertices or pair(K,T) not in J:continue
                    return 'single',word(*vertices),word(K,T)
    for B in range(n):
        for F in range(n):
            P,Q=(B+1)%n,(F+1)%n
            corners=(B,P,F,Q)
            S,C,E,T=(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
            if len(set(corners+(S,C,E,T)))!=8:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,C)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,T)}&J)<2:continue
            for k in (S,C):
                if all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    for B in H:
        for s in (1,-1):
            P=(B+s)%8
            for F in H:
                Q=(F+s)%8
                for A in H:
                    z=(B,P,A,F,Q)
                    if len(set(z))!=5:continue
                    seq=[(i-B)*s%8 for i in z]
                    if seq!=sorted(seq):continue
                    hh={pair(i,j) for i,j in combinations(z,2)}
                    if hh&G!={pair(B,F),pair(P,Q),pair(B,A)}:continue
                    if hh&M!={pair(B,Q),pair(P,F)}:continue
                    R=(Q+s)%8
                    if R in z or not {pair(B,P),pair(F,Q),pair(Q,R)}<=J:continue
                    return 'arm',word(B,P,F,Q,A),word(Q,R)
    return None

def sig(g):return ' '.join(word(*e) for e in sorted(g))
print("MATCHING")
G={(i,i+4) for i in range(4)}
J0={pair(i,(i+1)%8) for i in H}
E4=list(labels(G))
assert len(E4)==70 and all(j-i in (3,5) for E in E4 for i,j in E)
for gaps in [{(0,7)},{(0,1),(0,7)},{(0,7),(3,4)}]:
    stats=Counter()
    for M in E4:
        w=witness(M,J0-gaps)
        if not w:
            if len(gaps)==2 and (0,1) in gaps:
                assert sig(M)=='03 05 14 47'
                w=('adjacent',)
            else:
                assert gaps=={(0,7),(3,4)}
                if (0,5) in M: s=1
                else:s=-1
                E={pair((s*i+(s-1)//2)%8,(s*j+(s-1)//2)%8) for i,j in M}
                assert {(0,5),(1,4)}<=E and not {(2,5),(1,6)}&E
                w=('opposite',s)
        print(sig(M),*w)
        stats[w[0]]+=1
    print('gaps',sig(gaps),sorted(stats.items()))
print("NONMATCHING C8")
count=Counter()
for G0,N in graphs((),edges):
    if G0!=canon(G0) or len(G0)!=5:continue
    G=set(G0)
    gaps={tuple(sorted(k)) for k in N if len(k)==2}
    assert len(gaps)==2 and gaps<=J0
    print('diameters',sig(G),'gaps',sig(gaps))
    for M in labels(G):
        w=witness(M,J0-gaps)
        assert w
        print(sig(M),*w)
        count[w[0]]+=1
assert count==Counter(single=53,full=7,arm=5)
print(sorted(count.items()))
print("NONMATCHING C7")
C=set(range(1,8));J0={pair(i,i+1) for i in range(1,7)}|{(1,7)}

n=7
def witness7(M,J):
    nxt=lambda i:1+(i-1)%7
    for edge in sorted(M):
        if 0 in edge: continue
        for B,Q in (edge,edge[::-1]):
            for s in (1,-1):
                A,P,F=nxt(B-s),nxt(B+s),nxt(Q-s)
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,T in ((P,nxt(P+s)),(F,nxt(F-s))):
                    if T in vertices or pair(K,T) not in J:continue
                    return 'single',word(*vertices),word(K,T)


cnt=Counter()
for G0,N in graphs((),edges):
    if len(G0)==4:continue
    cnt['graphs']+=1
    G=set(G0)
    assert not G&J0 and not any(N[i]&N[j] for i,j in G)
    assert any(len(set(sum(M,())))==6 for M in combinations(G0,3))
    B={tuple(sorted(e&C)) for e in N if len(e&C)==2}
    assert B<=J0
    for gap in sorted(J0):
        if any(len(N[i]&C)<=1 for i in N[0]) and gap!=(1,7):continue
        J=J0-{gap}
        for M in labels(G):
            if not (B&J)<=M:continue
            assert G=={(0,4),(1,4),(2,5),(3,6),(4,7)} and gap==(1,7)
            W=witness7(M,J)
            if not W:
                if (1,5) in M:B0,P,A,F,Q,R=4,5,7,1,2,3
                else:B0,P,A,F,Q,R=4,3,1,7,6,5
                z=(B0,P,A,F,Q)
                hh={pair(i,j) for i,j in combinations(z,2)}
                assert hh&G=={pair(B0,F),pair(P,Q),pair(B0,A)}
                assert hh&M=={pair(B0,Q),pair(P,F)}
                assert R not in z and {pair(B0,P),pair(F,Q),pair(Q,R)}<=J
                W='armQ',word(B0,P,F,Q,A),word(Q,R)
            cnt[W[0]]+=1
            print(*(word(*x) for x in sorted(M)),*W)
print(sorted(cnt.items()))
assert cnt==Counter(graphs=80,single=12,armQ=3)


def run():
 global G,N
 for G0,N in graphs((),edges):
   G=set(G0)
   if not all(x&C for x in N):continue
   counts["pre"]+=1
   assert any(len(set(e+f+g))==6 for e,f,g in combinations(G,3))
   if any(len(N[v]&C)<2 for v in N[0]):continue
   assert len(N[0])==1 and not G&J0
   assert all(not N[x]&N[y] for x,y in G)
   assert all(len(N[x]&N[y])<=1 for x,y in edges)
   assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
   p=next(iter(N[0]))
   assert 0 in sorted(N[p],key=lambda i:(i-p)%8)[1:-1]
   C0=set(C);b=[]
   while C0:
    s={C0.pop()}
    while True:
     new=set.union(*(N[v] for v in s))&C0
     if not new:break
     C0-=new;s|=new
    b.append(len(s))
   k=''.join(map(str,sorted(b)))+('c' if len(G)==8 else '')
   yield k


counts=Counter()
for kind in run():
    counts['post']+=1
    B={tuple(sorted(x&C)) for x in N if len(x&C)==2}
    for E in labels(G):
        counts['quad']+=1
        assert B-E
assert counts['pre']==50 and counts['post']==16
print("C7 with one unsupported",sorted(counts.items()))
print("NONMATCHING C6")
def run():
 global C,G,J,N
 for u in range(1,5):
    C=set(H)-{0,u};c=sorted(C)
    J={pair(i,j) for i,j in zip(c,c[1:]+c[:1])}
    for G0,N in graphs((),edges):
        G=set(G0)
        if not all(s&C for s in N): continue
        counts['pre']+=1
        assert any(len(set(e+f))==4 and not any({i,j}<=set(e+f) and (i,j) not in {e,f} for i,j in G if i in C and j in C) for e,f in combinations(G&set(combinations(c,2)),2))
        if any(len(N[i]&C)<2 for i in N[0]|N[u]):continue
        assert not G&J and not any(N[i]&N[j] for i,j in G) and not N[0]&{u}
        B={tuple(sorted(e&C)) for e in N if len(e&C)==2}
        assert B<=J
        M={pair(i,(i+1)%8) for i in H if len(N[i])==1 and N[i]==N[(i+1)%8]}
        yield u,B,M

def components():
    remaining=set(C)
    while remaining:
        v=remaining.pop()
        part={v}
        while True:
            add=set.union(*(N[w] for w in part))&remaining
            if not add: break
            remaining-=add
            part|=add
        yield len(part)
def sig(g):return ' '.join(str(i)+str(j) for i,j in sorted(g))
counts=Counter()
for u,B,M in run():
    assert all(len(N[i])==1 for i in [0,u])
    for t in [0,u]:
        p=next(iter(N[t]))
        assert t in sorted(N[p],key=lambda i:(i-p)%8)[1:-1]
    assert all(len(N[i]&N[j])<=1 for i,j in edges)
    assert all(len(N[i]&C)>=1 for i in H)
    kind=''.join(map(str,sorted(components())))
    counts[kind]+=1
    assert kind in ('6','24','33')
    assert sum(i in C and j in C for i,j in G)==6-len(kind)
    if kind!='33':
        assert len(M)<=2 and not B&M
        assert all({i,j}-C for i,j in M)
        assert B
    for E in labels(G):
        assert B-E
        counts[kind+'-marks']+=1
        if kind=='33':
            key=(u,sig(G))
            A,B0,P,F,R,U={
              (1,'04 14 24 35 36 47'):(2,3,4,5,6,7),
              (1,'05 15 25 36 46 57'):(7,6,5,4,3,2),
              (3,'05 15 26 36 46 57'):(4,5,6,7,1,2)
            }[key]
            assert G&set(combinations(sorted(C),2))=={pair(A,P),pair(P,U),pair(B0,F),pair(B0,R)}
            assert E=={pair(A,F),pair(B0,P),pair(B0,U),pair(P,R)}
            print(u,'|',sig(G),'|',sig(E))
assert counts=={'pre':133,'6':12,'6-marks':60,'24':4,'24-marks':20,'33':3,'33-marks':3}
print(sorted(counts.items()))



