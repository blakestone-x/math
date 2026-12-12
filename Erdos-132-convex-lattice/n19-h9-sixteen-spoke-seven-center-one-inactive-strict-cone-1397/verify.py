"""One missing junction and one inactive hull site, seven centers. Python 3, assertions on."""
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

from fractions import Fraction as F
def arithmetic():
 u=F(63,200)
 assert F(137,100)+u<F(17,10)
 assert 3*F(137,100)**2>(1+F(137,100))**2
 assert F(43,25)**2<3
 assert (1-F(43,50)*u)**2+(1-F(43,50)*u)*u+u*u<1
 assert (2*F(5,6)**2-1)**2<1-F(11,12)**2
 d=F(6,5);m=F(23,100)
 assert 1+F(43,25)*m+m*m>d*d
 assert 3*u<1 and (F(53,50)+F(1013,2000))*u<F(1,2)
 assert F(1013,2000)*u<F(1,6)
 assert F(26,25)*u<F(2,5)
 v,w,e=F(86,100),F(14,100),F(87,100)
 assert 3<4*e*e
 assert 2*v-1-w>(v*v-w)*u
 assert 2*v-F(2,5)-e>v*v*u and e*u<1
 assert 2*(1-w*m)*(1-m)**2>1
 assert v*(1+v*m)>4*m
 assert F(101,100)**2*(1-(m/2)**2)>1
 assert F(104,100)**2*(1-m*m)>1
 assert F(101,100)*(d+2*m)<2 and F(104,100)+F(101,200)<2/d
 assert F(53,50)**2*(1-u*(1+u)/4)>1
 assert F(1013,1000)**2*(1-u*u/4)>1
 c=F(53,50);k=F(1013,1000);a=F(27,100)
 assert (1-c*a)**2>k*k*F(4,3)*a*(1+a)
 for x in (a,u):assert x*(1-c*x)**2>k*k*u*u*(1+x)
 print('strict angular inequalities PASS')

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)


def check(G,N):
 A={i for i in H if N[i]}
 ct["graphs"]+=1
 z=1
 B={i for i in A if len(N[i]&C)==2}
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in edges)
 assert all(tuple(sorted(N[i]&C)) in adj for i in B)
 for i in B:
  if N[i]<=B:assert len(N[i])==2
 assert any(len(set(sum(Q,())))==6 for Q in combinations(G,3))
 assert not set(G)&adj
 if not M0:return
 def near(i,j):
  for u,v in G:
   if len({u,v,i,j})!=4:continue
   a,b,c,d=sorted((u,v,i,j))
   if ((u,v) not in ((a,c),(b,d))) and (a,c) not in G and (b,d) not in G:return False
  return True
 allowed0={i:{c for c in C if c!=i and all(c in N[i] or c in N[v] for v in N[i]) and (c in N[i] or near(i,c))} for i in A}
 share={(i,k) for i in A for k in A if k not in N[i] and not N[i]&N[k]}
 for gap in sorted(adj):
  U={i for i in B if tuple(sorted(N[i]&C))!=gap}
  ct['gaps']+=1
  for MM in subsets(M0):
   if not MM:continue
   M=set(MM)
   low={i for i in U if tuple(sorted(N[i]&C)) in M}
   allowed={i:{c for c in allowed0[i] if pair(i,c) not in M} for i in A if not low or i not in U or i in low}
   if sum(not allowed.get(i) for i in A)>len(M)-1+z:continue
   order=sorted(A,key=lambda i:len(allowed.get(i,set())))
   offs={i:sorted(allowed.get(i,set())) for i in A}
   cap=len(M)-1
   Js=[set(e) for e in sorted(adj-{gap})]
   opts={i:([k for k,ss in enumerate(Js) if ss<=allowed.get(i,set())] if i not in U else [Js.index(N[i]&C)] if i in allowed else []) for i in A}
   def go(a,r,ou,sn):
    if r>cap+z or len(sn)>4:return
    if a==len(A):
     mA=A-ou.keys()
     high={i for i in mA if i not in U and (not N[i]&C or N[i]&C&set(gap))}
     t,=set(H)-A
     high={i for i in high if abs(i-t) in (1,8)}
     if len(mA)-min(len(high),z)>cap:return
     mc=cap-max(0,len(mA)-min(z,len(high)))
     ct["assigned"]+=1
     if mc==0 and len(mA)>cap:
      H0=[]
      for i in high:
       if not N[i]&C or i in gap or any(pair(i,q) in M for q in gap):continue
       s=1 if (i-t)%9==1 else -1
       for q in gap:
        if all(p!=q and near(p,q) and ((q-t)*s)%9<((p-t)*s)%9 for p in N[i]):H0.append((i,sum(gap)-q,q))
      if not H0:return
     ct["gap"]+=1
     reg={i for i in C-set(sn)-set(gap) if all(pair(i,j) not in adj for j in N[i])}
     loss={i for i in reg if not N[i]<=B or i in B and N[i]<=U&ou.keys() and i in U}
     if len(loss)>mc+z+4-len(sn)-int(mc==0 and len(mA)>cap):return
     ct["arc"]+=1
     def own(i,p):return i in ou and p in (Js[ou[i]] if ou[i]<6 else [sn[ou[i]-6]])
     prod=[(i,j) for i,j in M if own(i,next(iter(N[i]))) and own(j,next(iter(N[i])))]
     if any(tuple(sorted(N[i]&C)) not in M for i in U&ou.keys()) and len(prod)>mc:return
     ct["linked"]+=1
     UX=U&ou.keys()
     if any(N[i]&UX for i in UX) and any(sum(set(e)<=N[i] for e in M)>=2 and len(N[i])==3 for i in UX):
      assert any(len(K:=set(sum(Q,())))==6 and sum(i in K and j in K for i,j in G)<=4 for Q in combinations(G,3))
      ct["fan"]+=1
      return
     assert mc==0 and len(mA)>cap and len(sn)==4 and UX
     assert any(len(K:=set(sum(Q,())))==6 and sum(i in K and j in K for i,j in G)<=4 for Q in combinations(G,3))
     assert gap not in G and all(p in N[i] and q not in N[i] for i,p,q in H0)
     if any(tuple(sorted(N[i]&C)) in M for i in UX):
      ct['angle']+=1;return
     assert any(N[i]&UX for i in UX)
     if any(sn.count(u)==2 and N[u]&C=={i for i,j in ou.items() if j>=6 and sn[j-6]==u} for u in UX):
      ct['close']+=1;return
     for a,p,q in H0:
      assert N[a]=={p} and sn.count(p)==2 and p in UX
      B0={i for i,j in ou.items() if j>=6 and sn[j-6]==p}
      assert B0==N[p]-{a} and len(B0)==2 and a in C
      b,=B0-C
      c,=B0&C
      assert pair(a,b) in M
      assert ((b-p)%9-(a-p)%9)*((t-p)%9-(a-p)%9)<0
      assert ((c-p)%9-(a-p)%9)*((t-p)%9-(a-p)%9)<0
     ct['rhombus']+=1
     return
    i=order[a]
    for j in opts[i]:
     if not any(j==p and (i,k) not in share for k,p in ou.items()):go(a+1,r,ou|{i:j},sn)
    if i not in U:
     for s in offs[i]:
      for j,v in enumerate(sn):
       if s==v and not any(j+6==p and (i,k) not in share for k,p in ou.items()):go(a+1,r,ou|{i:j+6},sn)
      go(a+1,r,ou|{i:len(sn)+6},sn+[s])
    go(a+1,r+1,ou,sn)
   go(0,0,{},[])
arithmetic()
ct=Counter()
for G,N in allgs():
 if sum(not r for r in N)==1:check(G,N)
for k in ("graphs","gaps","assigned","gap","arc","linked","fan","angle","close","rhombus"):
 print(k,ct[k])
assert ct["linked"]==sum(ct[k] for k in ("fan","angle","close","rhombus"))
print("unresolved 0")
