"""Five marks, seven centers, sixteen spokes. No residual-file input."""
from itertools import combinations
from collections import Counter
H=range(9)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N[i] for i in C):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
def allgs():
 global C,V,L,adj
 for u in range(1,5):
  V={0,u};C=set(H)-V
  L=sorted(C)
  adj={pair(i,j) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N
def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N):
    for E in combinations([e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)],5):
        if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
        M=set(E)
        for i in H:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j in C and pair(i,j) in M for j in L[1:-1]):break
        else:yield M

def word(*v):return ''.join(map(str,v))
def witness(G,M,J):
    n=7
    nn=lambda v,s: L[(L.index(v)+s)%7]
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if not set(edge)<=C:continue
            for s in (1,-1):
                A,P,F=nn(B,-s),nn(B,+s),nn(Q,-s)
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((L.index(v)-L.index(A))*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,l1 in ((P,nn(P,+s)),(F,nn(F,-s))):
                    if l1 in vertices or pair(K,l1) not in J:continue
                    return 'single',word(*vertices),word(K,l1)
    for B in C:
        for F in C:
            P,Q=nn(B,+1),nn(F,+1)
            corners=(B,P,F,Q)
            S,U,E,R=nn(B,-1),nn(P,+1),nn(F,-1),nn(Q,+1)
            if len(set(corners+(S,U)))!=6 or E in corners or R in corners or E==R:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,U)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,R)}&J)<2:continue
            for k in (S,U):
                if k not in (E,R) and all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    return ('open',)

def show(E):return ' '.join(word(i,j) for i,j in sorted(E))
import sys

def at(G,M,J):
    first=witness(G,M,J)
    if first[0]!='open':return first
    for B in C:
        for s in (1,-1):
            off=lambda i:L[(L.index(B)+s*i)%7]
            A,P,U=off(-1),off(1),off(2)
            for d in range(3,5):
                E,F,Q,R=(off(i) for i in (d-1,d,d+1,d+2))
                e={pair(B,F),pair(P,Q)}
                base={pair(B,Q),pair(P,F)}
                if not e<=G:continue
                if base<=M:
                    sel=(B,P,F,Q,A,U)
                    h=set(combinations(sorted(sel),2))
                    if h&G==e and h&M in (base,base|{pair(A,F)},base|{pair(U,Q)}) and {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,off(-2)),(U,off(3))):
                            if j not in sel and pair(i,j) in J:return 'joint',word(*sel),word(i,j)
                    for X in H:
                        sel=(B,P,F,Q,X)
                        if len(set(sel))!=5 or not (s*(P-B))%9<(s*(X-B))%9<(s*(F-B))%9:continue
                        h=set(combinations(sorted(sel),2))
                        if h&G!=e|{pair(B,X)} or h&M!=base or pair(F,Q) not in J:continue
                        if pair(B,P) in J:
                            for k,l,lbl in ((Q,R,'armQ'),(P,U,'armP')):
                                if l not in sel and pair(k,l) in J:return lbl,word(*sel),word(k,l)
                        V=off(d+3)
                        if R not in sel and V not in sel and pair(Q,R) in J and pair(R,V) in J:
                            h=set(combinations(sorted(sel+(R,)),2))
                            if h&G==e|{pair(B,X)} and h&M in (base,base|{pair(R,P)}):return 'wing',word(*sel,R),word(R,V)
    return 'open',
def regular(G,M,J):
    for B in C:
        for s in (1,-1):
            off=lambda i:L[(L.index(B)+s*i)%7]
            A,P,U=off(-1),off(1),off(2)
            for d in range(3,5):
                E,F,Q,R=(off(i) for i in (d-1,d,d+1,d+2))
                e={pair(B,F),pair(P,Q)}
                v=(B,P,U,F,Q)
                h=set(combinations(sorted(v),2))
                base={pair(B,Q)}
                if (h&G==e and h&M in (base,base|{pair(U,Q)}) and E not in v and {pair(B,P),pair(P,U),pair(F,Q),pair(E,F)}<=J):
                    yield 'flip',word(*v),word(E,F)

def cases():
 for tt,N in allgs():
  G=set(tt)
  B=[tuple(sorted(n&C)) for n in N if len(n&C)==2]
  if len(B)>1:continue
  z=sum(not n for n in N)
  for M in marks(G,N):
   for gap in sorted(adj):
    if set(B)-{gap}:continue
    J=adj-{gap}
    if any(sum(t in e and sum(e)-t in C for e in M)>=2 for t in V if not N[t]):
     W=('inactive',)
    elif any({sum(e)-i for e in M if i in e and sum(e)-i in C}-set(gap) for i in C if not N[i]&C):
     W=('isolate',)
    else:
     W=at(G,M,J)
     if W[0]=='open':W=next(regular(G,M,J),W)
    yield z,len(B),G,N,gap,M,W


# Independent final local words. No earlier residual list is read.
def hullset(v):return set(combinations(sorted(v),2))
def hullorder(v,s):
    a=[s*(i-v[0])%9 for i in v]
    return len(set(v))==len(v) and a==sorted(a)
def final_words(V,G,gap,M):
    from itertools import permutations
    C=set(H)-V;cycle=sorted(C)
    J={pair(i,j) for i,j in zip(cycle,cycle[1:]+cycle[:1])}-{gap}
    for e,t in permutations(sorted(G),2):
      for B,F in (e,e[::-1]):
       for P,Q in (t,t[::-1]):
        D={pair(B,F),pair(P,Q)};marks={pair(B,Q),pair(P,F)}
        if not marks<=M or pair(B,P) not in J:continue
        for s in (1,-1):
         if not hullorder((B,P,F,Q),s):continue
         nxt=lambda x,k:cycle[(cycle.index(x)+s*k)%7]
         A,U=nxt(B,-1),nxt(P,1)
         if pair(A,B) not in J:continue
         sel=(A,B,P,U,F,Q);hh=hullset(sel)
         if hullorder(sel,s) and pair(P,U) in J and hh&G==D and hh&M in (marks,marks|{pair(A,F)},marks|{pair(U,Q)}):
          for i,j in ((A,nxt(A,-1)),(U,nxt(U,1))):
           if j not in sel and pair(i,j) in J:yield 'joint',word(B,P,F,Q,A,U),word(i,j)
         sel=(A,B,P,F,Q);hh=hullset(sel)
         if hullorder(sel,s) and pair(F,Q) in J and hh&G==D and hh&M in (marks,marks|{pair(A,F)}):
          for i,j in ((A,nxt(A,-1)),(P,U),(F,nxt(F,-1)),(Q,nxt(Q,1))):
           if j not in sel and pair(i,j) in J:yield 'opposed',word(*sel),word(i,j)
def induced_four(G,N):
    for E in combinations(sorted(G),4):
        ends={i for e in E for i in e}
        if len(ends)==8 and all(len(N[i]&ends)==1 for i in ends):return E
    return None

def run():
    first=Counter();later=Counter();seen=set()
    for z,b,G,N,gap,M,W in cases():
        assert len(M)==5
        key=(tuple(sorted(V)),tuple(sorted(G)),gap,tuple(sorted(M)))
        assert key not in seen;seen.add(key)
        first[W[0]]+=1
        if W[0]!='open':continue
        a,b=gap;mid={i for i in H if a<i<b}
        slot=set(H)-mid-{a,b} if mid&C else mid
        assert slot<=V
        bad=next(((tag,v,i) for E,tag in ((G,'gap-diameter'),(M,'gap-mark'))
                    for v in sorted(V-slot) for i in H if i!=v
                    and not N[i]&C and pair(i,v) in E),None)
        if bad:
            later[bad[0]]+=1
            continue
        packing=induced_four(G,N)
        assert packing is not None
        w=min(final_words(set(V),G,gap,M),key=lambda a:('joint','opposed').index(a[0]),default=('open',))
        assert w[0]!='open',(V,G,gap,M)
        later[w[0]]+=1
        if '--ledger' in sys.argv:
            print('V',word(*sorted(V)),'D',show(G),'gap',word(*gap),'marks',show(M),*w,'pack',show(packing))
    print('five-mark initial labels',len(seen))
    print('first local tests',sorted(first.items()))
    print('gap localization and final tests',sorted(later.items()))
    assert len(seen)==36948
    assert first==Counter(inactive=6279,isolate=14332,single=11815,full=2950,joint=256,armQ=431,armP=60,wing=9,flip=304,open=512)
    assert later==Counter({'gap-diameter':392,'joint':58,'opposed':62})
    print('unresolved 0; s16/c7/e5 excluded; s15 not tested')
if __name__=='__main__':run()
