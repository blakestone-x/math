"""Eight centers, three unsupported sites, full junction occupancy. Python 3."""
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



def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def marksets(G):
 for E in combinations([e for e in edges if e not in G],4):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)




C=set(H);J0={pair(i,(i+1)%8) for i in H}
def run():
 global N,G,piv,B,M0
 seen=set()
 for G0,N in graphs((),edges):
    if len(G0)==4: continue
    G=set(G0)
    key=min(tuple(sorted(pair((a*s+b)%8,(c*s+b)%8) for a,c in G)) for s in (-1,1) for b in H)
    if key in seen:continue
    seen.add(key)
    assert not G&J0 and all(j-i not in (2,6) for i,j in G)
    M0={e for e in edges if N[e[0]]==N[e[1]] and len(N[e[0]])==1 and e[1]-e[0] in (1,7)}
    piv={v for v in H if len(N[v])==2}
    B={tuple(sorted(N[v])) for v in piv}
    assert B<=J0 and len(B)==len(piv)>=2 and len(M0)<=2
    assert len({c for c in H if N[c]-piv})>len(M0)
    assert all(not N[i]&N[j] for i,j in G) and all(len(N[i]&N[j])<=1 for i,j in edges)
    assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
    assert all(not J0&E for E in marksets(G))
    # Consecutive triple of occupied junctions: AD=D forces
    # at least one strict non-nested side AB or CD.
    for a in H:
        b,c,d=[(a+i)%8 for i in (1,2,3)]
        if d in N[a]:
            assert (N[b]-N[a]) or (N[c]-N[d])
    left=set(H); b=[]
    while left:
     s={left.pop()}
     while True:
      new=set.union(*(N[v] for v in s))&left
      if not new:break
      left-=new;s|=new
     b.append(len(s))
    yield ''.join(map(str,sorted(b)))




def rows():
 for num in range(len(M0)+1):
  for sub in combinations(M0,num):
   M=set(sub)
   for r in range(9):
    for U in combinations(H,r):
     mixed=piv-set(U)
     if M and any(tuple(sorted(N[c])) not in M for c in mixed):continue
     L={c for c in H if N[c]-piv or (c in piv and N[c]<=mixed)}
     # local maximum on an uncharged connected component of exceptional pivots
     remex=piv&set(U); extra=0
     while remex:
        part={remex.pop()}
        while True:
           new=set.union(*(N[z] for z in part))&remex
           if not new:break
           remex-=new;part|=new
        if not part&L:extra+=1
     if len(L)+r+extra>num+5:continue
     rem=list(set(H)-set(U)-piv)
     def rec(j,out):
        if j<len(rem):
         i=rem[j]
         for t in (10,11,12):
          if t>10 and t-1 not in out.values():continue
          if list(out.values()).count(t)>=2:continue
          if any(v==t and (w in N[i] or N[w]&N[i]) for w,v in out.items()):continue
          if any(v==t and any(pair(a,b) not in G for a in N[i] for b in N[w]) for w,v in out.items()):continue
          yield from rec(j+1,out|{i:t})
         return
        slack=num+5-(r+max(1,len(L)+extra))
        if slack>=0:yield M,U,L,out,slack
     yield from rec(0,{})

cnt=Counter()
for kind in run():
 z=list(rows())
 print(kind,' '.join('%d%d'%e for e in sorted(G)),len(z))
 cnt[kind]+=len(z)
 for M,U,L,out,sl in z:
    if sl==0:
        assert len(set(out.values()))>=2
        cnt['triangle']+=1
    else:
        assert sl==1 and kind=='44' and not U and len(out)==4
        assert any(out[i]==out[j] and len(N[i])==len(N[j])==1 and
                   pair(next(iter(N[i])),next(iter(N[j]))) in G
                   for i,j in combinations(out,2))
        cnt['sharing']+=1
assert cnt==Counter({'8':5,'35':12,'44':23,'233':40,'triangle':77,'sharing':3})
print('triangle',cnt['triangle'],'sharing',cnt['sharing'])

from fractions import Fraction as R
def f(x,a,v):
 t=a*x
 return 1-t*t/2+R('1.732')*(t-t**3/6-x)-v*x*x
b=R('.222')
assert R('1.732')**2<3<R('1.733')**2
assert R('.44')-R('.56')*R('1.733')*b-R('1.56')*b*b>0
assert f(b,R('1.5'),0)>1
for x in [R('.19656'),b]:
 assert f(x,R('1.8'),0)>R('1.19656')
 assert f(x,R(2),1)>R('1.19656')
assert (R('1.1')**2)*(R('.96')**2-R('.14')**2)>1
assert R('1.28')**2*(R('.96')**4-R('.96')**2/4)>1
assert R('1.28')*2*b/R('1.96')<R('.30')
assert R('1.19656')+b<R('.96')*R('1.5')
print('rational comparisons PASS')

