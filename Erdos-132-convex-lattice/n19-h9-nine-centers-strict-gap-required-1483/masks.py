"""All centers, one or two occupied junctions and weak gap."""
import sys
from collections import Counter
from itertools import combinations

H=range(9)
C=set(H)
J0={(0,8)}|{(i,i+1) for i in range(8)}
edges=list(combinations(H,2))

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(sorted(G)<=sorted(pair((i*t+p)%9,(j*t+p)%9) for i,j in G) for p in H for t in (-1,1)):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len(N[i])>=2 or len(N[j])>=2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def marks(G,N):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    for r in range(8,10):
     for five in combinations(cand,r):
        if not all(diagonal(e,f,G,1) for e,f in combinations(five,2)):continue
        M=set(five)
        for i in H:
            hits={sum(e)-i for e in M if i in e}
            L=sorted(hits|N[i],key=lambda j:(j-i)%9)
            if any(j in hits for j in L[1:-1]):break
        else:yield M

def tests(G,M,J):
    for s in (1,-1):
        for B in H:
            A,P,U=((B+s*t)%9 for t in (-1,1,2))
            for F in H:
                Q=(F+s)%9
                D={pair(B,F),pair(P,Q)}
                if not D<=G or pair(B,Q) not in M:continue
                v=(A,B,P,F,Q)
                h=hull(v)
                single={pair(B,Q)}
                full=single|{pair(P,F)}
                if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P)}<=J and h&M in (full,full|{pair(A,F)}):
                    E,R=(F-s)%9,(Q+s)%9
                    if pair(F,Q) in J: yield 'short',word(*v)
                    elif E not in v:
                        if R not in v: yield 'autoQ',word(*v)
                        if pair(E,F) in J:
                            h6=hull(v+(E,))
                            if h6&G==D|{pair(A,E)} and h6&M==h&M:
                                yield 'leg',word(*v,E)
                if ordered(v,s) and h&G==D and {pair(A,B),pair(B,P),pair(F,Q)}<=J:
                    E,R=(F-s)%9,(Q+s)%9
                    if h&M in (single,single|{pair(A,F)}):
                        yield 'front',word(*v)
                    if h&M in (full,full|{pair(A,F)}):
                        for i,j in ((A,(A-s)%9),(P,U),(F,E),(Q,R)):
                            if j not in v and pair(i,j) in J:
                                yield 'opposed',word(*v),word(i,j)
                v=(B,P,U,F,Q);h=hull(v)
                if (ordered(v,s) and h&G==D and h&M in (single,single|{pair(U,Q)})
                        and {pair(B,P),pair(P,U),pair(F,Q)}<=J):
                    yield 'flip',word(*v)
                if not full<=M:continue
                v=(B,P,F,Q,A,U)
                h=hull(v)
                if ordered((A,B,P,U,F,Q),s) and h&G==D and h&M in (full,full|{pair(A,F)},full|{pair(U,Q)}):
                    if {pair(A,B),pair(B,P),pair(P,U)}<=J:
                        for i,j in ((A,(A-s)%9),(U,(U+s)%9)):
                            if j not in v and pair(i,j) in J:
                                yield 'joint',word(*v),word(i,j)
                if pair(F,Q) not in J:continue
                R,V=(Q+s)%9,(Q+2*s)%9
                for X in H:
                    if not ordered((B,P,X,F,Q),s):continue
                    v=(B,P,F,Q,X)
                    h=hull(v)
                    if h&G!=D|{pair(B,X)} or h&M!=full:continue
                    if pair(B,P) in J:
                        for i,j in ((P,U),(Q,R)):
                            if j not in v and pair(i,j) in J:
                                yield ('armP' if i==P else 'armQ'),word(*v),word(i,j)
                    if not ordered((B,P,X,F,Q,R),s) or V in v:continue
                    h=hull(v+(R,))
                    if h&G==D|{pair(B,X)} and h&M in (full,full|{pair(R,P)}):
                        if {pair(Q,R),pair(R,V)}<=J:yield 'wing',word(*v,R),word(R,V)

def pack(G,N):
    return any(len(U:={x for e in E for x in e})==8 and all(len(N[i]&U)==1 for i in U)
               for E in combinations(G,4))



def sparse(G):
    return any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=5
               for E in combinations(G,4))

def chain(G,M,J):
    for s in (-1,1):
        for B in H:
            off=lambda i:(B+s*i)%9
            P,K,A,F,Q,T=(off(i) for i in (1,2,4,5,6,7))
            v=(B,P,K,A,F,Q,T)
            h=hull(v)
            if h&G!={pair(B,F),pair(P,Q),pair(K,T),pair(B,A)}:continue
            if h&M!={pair(B,Q),pair(P,F),pair(P,T),pair(K,Q)}:continue
            if pair(F,Q) not in J:continue
            if pair(B,P) in J:yield 'chain0',word(*v)
            if pair(P,K) in J:yield 'chain1',word(*v)

def double(G,M,J):
    for s in (1,-1):
        for B in H:
            P=(B+s)%9
            for F in H:
                Q=(F+s)%9
                if not {pair(B,P),pair(F,Q)}<=J:continue
                for E in H:
                    if not ordered((B,P,E,F,Q),s):continue
                    u=(B,P,E,F,Q)
                    if any(E in k and set(k)<=set(u) for k in J):continue
                    H5=hull(u)
                    for name,G0,M0 in [('D', {pair(B,E)},set()),('unit',set(),{pair(B,E)})]:
                        if H5&G==G0|{pair(B,F),pair(P,Q)} and H5&M==M0|{pair(B,Q),pair(P,F)}:
                            yield name,word(B,P,F,Q,E)

def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))

def charts(G,M,J):
    assert any(len(U:={x for e in E for x in e})==8 and sum(i in U and j in U for i,j in G)<=5
               for E in combinations(G,4))
    for s in (-1,1):
        for B in H:
            P=(B+s)%9
            if pair(B,P) not in J:continue
            for F in H:
                Q=(F+s)%9
                for E in H:
                    v=B,P,E,F,Q
                    if not ordered(v,s):continue
                    h=hull(v)
                    D={pair(B,F),pair(P,Q)}
                    if (h&G==D and h&M=={pair(B,Q),pair(P,F),pair(B,E)}
                        and pair(E,F) in J and pair(F,Q) not in J
                        and all(pair(Q,i) not in J for i in (B,P,E))
                        and any(E in e and not set(e)<=set(v) for e in G)):
                        yield 'marked',word(*v)
                    if pair(F,Q) not in J:continue
                    if any(pair(E,i) in J for i in (B,P,F,Q)):continue
                    if h&G==D|{pair(B,E)} and h&M=={pair(B,Q)}:
                        yield 'halfD',word(*v)
                    if h&G==D and h&M=={pair(B,Q),pair(B,E)}:
                        yield 'halfU',word(*v)
    if G!=decode('0405162738'):return
    for s in (-1,1):
        B,P,U,E,F,Q,T=(s*i%9 for i in (0,1,3,4,5,6,8))
        v=B,P,U,E,F,Q,T
        if hull(v)&M!={pair(B,Q),pair(P,F),pair(B,U),pair(T,E)}:continue
        if pair(F,Q) not in J:continue
        if pair(U,E) in J:yield 'fork0',word(*v)
        if pair(B,T) in J:yield 'fork1',word(*v)


def recent(G,M,J):
 if not sparse(G):return
 for name,w in charts(G,M,J):
    if name=='marked':
       B,P,E,F,Q=map(int,w)
       A=(2*B-P)%9
       v=[B,P,E,F,Q,A]
       if not ordered(v,P-B):continue
       h=hull(v)
       if G&h!={pair(B,F),pair(P,Q),pair(E,A)}:continue
       if (M&h)-{pair(A,F)}!={pair(B,Q),pair(P,F),pair(B,E)}:continue
       if J&h!={pair(B,P),pair(E,F)}:continue
       for R in H:
        for S in H:
         if ordered([B,P,R,E,F,Q,S,A],P-B) and pair(R,S) in G and len(G & hull(v+[R,S]))<=5:
            yield 'marked',word(*v,R,S)
    elif name=='fork0':
       B,P,U,E,F,Q,T=map(int,w)
       if not any(T in e and set(e)<=set(map(int,w)) for e in J):yield name,w
    else:yield name,w

def fresh(G,M,J):
 if not sparse(G):return
 for s in (1,-1):
  for B in H:
   A,P,K=((B+i*s)%9 for i in (-1,1,2))
   if pair(B,P) not in J:continue
   for F in H:
    Q,T=((F+i*s)%9 for i in (1,2))
    v=[B,P,K,F,Q,T]
    base={pair(B,F),pair(P,Q)}
    full={pair(B,Q),pair(P,F)}
    if ordered(v,s) and G&hull(v)==base|{pair(K,T)} and M&hull(v)==full|{pair(P,T),pair(K,Q)}:
       for idx in range(4):
        use={pair(B,P)}
        if idx in (0,1):use.add(pair(F,Q))
        if idx in (0,2):use.add(pair(P,K))
        if J&hull(v)!=use:continue
        if idx==1:
          for C in H:
            if C not in v and G&hull(v+[C])==(G&hull(v))|{pair(K,C)} and M&hull(v+[C])==M&hull(v):
              yield 'new1',word(*v,C)
        elif idx!=3 or show(G)=='0405162738':
          yield 'new'+str(idx),word(*v)
        elif pack(G,[{a+b-i for a,b in G if i in (a,b)} for i in H]):
          yield 'wide',word(*v)
    u=[A,B,P,F,Q];h=hull(u)
    if ordered(u,s) and G&h==base and M&h==full|{pair(A,F)} and J&h=={pair(A,B),pair(B,P)}:
       if any(len(U:={x for e in E for x in e})==8 and len(G&hull(U))==4 for E in combinations(G,4)):
          yield 'new4',word(*u)

def run():
 stats=Counter();nine=0
 for G,N in graphs((),edges):
    flanks={tuple(sorted(n)) for n in N if len(n)==2}
    assert flanks<=J0
    names='armQ armP wing joint'.split()
    if sparse(G):names.extend(('front','flip','leg'))
    if pack(G,N):names.append('opposed')
    if show(G)=='0405162738':names.extend(('short','autoQ','chain0','chain1','unit'))
    names.append('D')
    names.extend(['halfD','halfU','fork0','fork1','marked'])
    names.extend('new'+str(i) for i in range(5))
    names.append('wide')
    for M in marks(G,N):
      if len(M)==9:
        nine+=1;assert flanks==J0
      for jj in combinations(sorted(J0-flanks),2):
        J=set(jj)
        assert any(len(U:={x for e in E for x in e})==8 and len(G&hull(U))<=6 for E in combinations(G,4))
        opts=list(tests(G,M,J))+list(chain(G,M,J))+list(double(G,M,J))+list(recent(G,M,J))+list(fresh(G,M,J))
        w=min([k for k in opts if k[0] in names],key=lambda k:names.index(k[0]),default=('open',))
        stats[w[0]]+=1
        print(show(G),show(M),show(J),*w)
 print('nine-mark assignments',nine)
 print(sum(stats.values()),sorted(stats.items()))
 assert stats['open']==0
 

if __name__=='__main__':run()
