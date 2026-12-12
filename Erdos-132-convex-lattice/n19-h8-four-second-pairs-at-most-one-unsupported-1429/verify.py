"""Eight centers, four marks, two unsupported sites, one gap. Python 3."""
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
    assert M0<=B<=J0 and len(B)==len(piv)>=2 and len(M0)<=2
    assert len({c for c in H if N[c]-piv})>len(M0)
    assert all(not N[i]&N[j] for i,j in G) and all(len(N[i]&N[j])<=1 for i,j in edges)
    assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
    assert all(not J0&E for E in marksets(G))
    assert (any(len(set(e+f+g+h))==8 for e,f,g,h in combinations(G,4)) and len(G)<=7) or any(len(set(t))==6 and sum(set(u)<=set(t) for u in G)==3 for a,b,c in combinations(G,3) for t in [a+b+c])
    left=set(H); b=[]
    while left:
     s={left.pop()}
     while True:
      new=set.union(*(N[v] for v in s))&left
      if not new:break
      left-=new;s|=new
     b.append(len(s))
    yield ''.join(map(str,sorted(b)))


from itertools import combinations_with_replacement as rep
def rows():
 for gap in J0:
  O={v for v in piv if tuple(sorted(N[v]))!=gap}

  for k in range(len(M0)+1):
   for Mt in combinations(M0,k):
    M=set(Mt)
    for r in range(k+4):
     for U0 in combinations(H,r):
      U=set(U0)

      if M & (B-{gap}) and any(tuple(sorted(N[c])) not in M for c in piv-U):continue
      rem=list(set(H)-U-O)
      if len(rem)>4:continue
      for S in rep(H,2):
       L={c for c in H if (not S.count(c) and (N[c]-piv or (c in O and N[c]&(piv-U)))) or (S.count(c)<=1 and c in O and N[c]-piv and (len(N[c]-piv)>=2 or N[c]&(piv-U)))}
       if r+len(L)-int(set(gap)<=L)>4+k:continue
       def rec(j,out):
        if j<len(rem):
         i=rem[j]
         for q,t in enumerate(S+(10,11)):
          if q<2 and t not in N[i]:continue
          if q in out.values() or q==3 and 2 not in out.values():continue
          yield from rec(j+1,out|{i:q})
         return
        eps=len(set(out.values())&{2,3})
        Loss=L
        slack=4+k-r-max(1,len(Loss)-int(set(gap)<=Loss))-eps
        if slack>=0:yield gap,M,U,S,Loss,out,slack
       yield from rec(0,{})
def trial(gap,M,U,S,Loss,out,slack):
 # J represented by 8-16; Z 17 W 18
 arc0=[(i,) for i in S]+[(i,(i+1)%8) for i in sorted(C) if pair(i,(i+1)%8)!=gap]
 order=sorted(range(9),key=lambda i:(arc0[i][0],len(arc0[i])))
 singles=[8+order.index(i) for i in (0,1)]
 arc=[set(arc0[i]) for i in order]
 hits={pair(*e):8+i for i,e in enumerate(arc) if len(e)==2}
 spoke=[(h,8+i) for i,a in enumerate(arc) for h in a]
 base=set(M)|{(i,(singles+[17,18])[q]) for i,q in out.items()}|{(p,hits[tuple(sorted(N[p]&C))]) for p in piv-U if tuple(sorted(N[p]))!=gap}
 eps=set(out.values())&{2,3}
 d=7

 if M & (B-{gap}):d=8
 def test(E):
    adj=[1<<x for x in range(19)]
    for a,b in E:adj[a]|=1<<b;adj[b]|=1<<a
    def expand(s):
        while s:
            t=s&-s;yield t.bit_length()-1;s-=t
    for h in C:
        s=1<<h
        for step in range(d-2):
            r=s
            for t in expand(s):r|=adj[t]
            if r==s:break
            s=r
        if any((s>>y)&1 for x,y in spoke if x==h):return False
        if any(s&adj[t] for t in N[h]):return False
    return True
 sides=[(i+8,8+(i+1)%9) for i in range(9)]
 charges=[next(iter(arc[i]&arc[(i+1)%9]),-1) for i in range(9)]
 for l in range(max(1,len(Loss)-int(set(gap)<=Loss)),5+len(M)-len(U)-len(eps)):
    for skips in combinations(range(9),l):
      if not Loss<=set.union(*[({charges[i]} if charges[i]>=0 else set(gap)) for i in skips]):continue
      E=base|{e for i,e in enumerate(sides) if i not in skips}
      if not test(E):continue

      yield skips
counts=Counter()
for kind in run():
 z=[(row,res) for row in rows() for res in trial(*row)]


 print(kind,' '.join('%d%d'%e for e in sorted(G)),len(z))
 for (gap,M,U,S,L,out,sl),skips in z:
    assert kind=='233' and M==B and not piv&U and gap not in B
    arc0=[(i,) for i in S]+[(i,(i+1)%8) for i in H if pair(i,(i+1)%8)!=gap]
    arc=sorted(arc0,key=lambda a:(a[0],len(a)))
    def filled(t):
        assert t not in gap
        assert all(not(t in arc[i] and t in arc[(i+1)%9]) for i in skips)
    if S[0]==S[1]:
        p=S[0];filled(p)
        assert p in piv and {out[v] for v in N[p]}=={0,1}
        counts['square']+=1
    else:
        a,b=S;filled(a);filled(b)
        assert (a,b) in G and len(N[a])==len(N[b])==1 and out[a]==1 and out[b]==0
        counts['opposite']+=1
assert counts=={'square':88,'opposite':22}
print(sorted(counts.items()))
from fractions import Fraction as R
D=R('1.155');m=R('.176')
assert 3*D*D>4
# 2 acos((D+1)/(2D)) > 2π/9 via cos lower estimate
t=R(22,63)
assert 1-t*t/2>(D+1)/(2*D)
assert 3>R('1.732')**2
assert D**2<1+R('1.732')*m+m**2 and D>6*m and 1>5*m
assert D>7*R('1.01')*(D-1) and 1>6*R('1.01')*(D-1)
assert R('1.01')**2*(1-m*m/4)>1
assert R('1.083')**2*(2+R('1.414'))>4
assert R('.25')**2-R('.083')**2>R('1.083')*R('.226')**2
assert R('.452')**2*(1-R('.226')**2/4)>R('.449')**2
assert 6*R('.449')+3*R('.25')>R(22,7)
print("scalar inequalities PASS")
