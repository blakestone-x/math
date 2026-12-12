"""Seven centers, eight supported sites, exactly one inactive hull vertex. No mark count."""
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
    # Adjacent-mixed loss, endpoint bounds for D<=5/4.
    assert F(59,64)>F(24,25)**2
    assert F(1,5)<F(56,125)**2
    assert F(289,500)**2*3>1
    assert F(6,5)-F(25,48)>F(56,125)*(F(4,5)*F(289,500)+F(251,250)*F(25,24))
    # b(x)<=x+.043x^3<1.004x for 0<x<=.3.
    u=F(9,100)
    assert F(8,1000)-F(47859,1000000)*u-F(16641,4000000)*u*u>0
    assert F(43,1000)*u<F(1,250)
    assert F(51,50)**2*(1-u/4)>1
    assert F(17,10)**2<3 and F(6,5)>F(151,100)/F(17,10)
    # Unsupported representatives, m<.26 and D<1.25.
    assert 3*F(37,50)**2>F(5,4)**2
    assert F(24,25)**2+F(37,50)**2-F(5,4)**2> -F(1,10)*2*F(24,25)*F(37,50)
    assert F(7,50)/F(24,25)<F(1,6)
    # Coarse diameter/turn bounds from 1385.
    t=F(22,49)
    assert 1-t*t/2+t**4/24-t**6/720>F(9,10)
    a=F(5,4)*t/2;m=F(13,50)
    assert F(25,16)-1<m*m+2*m*F(959,1000) and 1-a*a>F(959,1000)**2
    d=F('1.19656')
    assert d*d*(d+1)**2<16*(d*d-1)
    assert 4*F('1.37')**3+6*F('1.37')**2<30
    assert F('1.2')**2-1<F('.23')**2+F('1.72')*F('.23')
    assert F(13,50)/F(37,50)<F(1,2)
    assert F(13,50)/F(24,25)<F(1,3)
    assert F('1.19656')<F(16,13)
    assert F('0.9797')**2<F(24,25)
    assert F('1.19656')**2<F(26,25)+F(2,5)*F('0.9797')
    print('rational scalar checks PASS')

def subsets(pool):
    for k in range(len(pool)+1):yield from combinations(sorted(pool),k)
def mixed(options,need):
    from itertools import product
    for k in range(max(0,need),len(options)+1):
      for selected in combinations(options,k):
       for targets in product(*(a[1] for a in selected)):
        if len(set(targets))==k:yield dict(zip((a[0] for a in selected),targets))
def run():
    arithmetic();ct=Counter()
    for tt,N in allgs():
      G=set(tt)
      if sum(bool(N[i]) for i in H)!=8 or not all(N[i]&C for i in C):continue
      ct['graphs']+=1
      assert not any(N[i]&N[j] for i,j in G)
      assert all(len(N[i]&N[j])<=1 for i,j in edges)
      assert not G&adj
      for a,b in G:
        mid={i for i in C if a<i<b}
        assert mid and C-mid-{a,b}
      B={i for i in H if len(N[i]&C)==2}
      flank={i:tuple(sorted(N[i]&C)) for i in B}
      assert B&C and set(flank.values())<=adj and len(set(flank.values()))==len(B)
      assert all(len(N[i])==2 and N[i]<=C for i in C&B if N[i]<=B)
      cyc=all(len(N[i]&C)==2 for i in C)
      if cyc:
        assert {e for e in G if set(e)<=C}=={tuple(sorted((L[i],L[(i+3)%7]))) for i in range(7)}
        ct['cycle graphs']+=1
      else:
        assert any(len(U:={v for e in E for v in e})==6 and sum(a in U and b in U for a,b in G)<=4 for E in combinations(G,3))
        ct['noncycle graphs']+=1
      M0={e for e in edges if e[1]-e[0] in (1,8) and N[e[0]]==N[e[1]] and len(N[e[0]])==1}
      assert len(M0)<=3
      for P in sorted(C):
       sites=[]
       for k,i in enumerate(L):
        if i==P:sites.append({i})
        sites.append({i,L[(k+1)%7]})
       assert len(sites)==8
       sides={(i,(i+1)%8) for i in range(8)}
       on={i:{e for e in sides if i in sites[e[0]]&sites[e[1]]} for i in C}
       assert all(len(on[i])==1+(i==P) for i in C)
       for M0s in subsets(M0):
        M=set(M0s);ct['layouts']+=1
        low={i for i in B if flank[i] in M}
        options=[]
        for i in H:
         if not N[i]:continue
         if low and i in B and i not in low:continue
         targets=[j for j in range(8) if sites[j]<=N[i] and (i not in B or sites[j]==N[i]&C)]
         if targets:options.append((i,targets))
        for E in mixed(options,3-len(M)):
         U=set(E)&B
         if cyc:
          charge={i for i in C-{P} if N[i]-B or i in B and N[i]<=U or i in U and N[i]&U&C}
         else:
          charge={i for i in C-{P} if N[i]-B or i in B and N[i]&U}
          if P in B and (len((N[P]-B)&C)>=2 or (N[P]-B)&C and N[P]&U&C):charge.add(P)
         for k in range(max(0,11-len(M)-len(E)),9):
          for R in combinations(sorted(sides),k):
           ct['trials']+=1
           ct['cycle trials' if cyc else 'noncycle trials']+=1
           loss=sides-set(R)
           if not loss or any(not on[i]&loss for i in charge):continue
           ct['span survivors']+=1
           assert len(M)+len(E)+len(R)==11
           T=next(i for i in H if not N[i])
           for a,b in loss:
            ct['extensions']+=1
            if a in E.values() or b in E.values():ct['capped']+=1;continue
            assert not cyc
            assert any(any(pair(flank[i][0],z) in M and pair(z,flank[i][1]) in M for z in H) for i in U)
            if any(N[i]&U&C for i in U&C):ct['adjacent pivots']+=1;continue
            es=list(M)+[(i,9+j) for i,j in E.items()]+[(9+i,9+j) for i,j in R]+[(T,9+a),(T,9+b)]
            nei=[set() for _ in range(17)]
            for i,j in es:nei[i].add(j);nei[j].add(i)
            hit=False
            for i in C:
             reached={i};front={i}
             for d in range(1,6):
              front=set().union(*(nei[j] for j in front))-reached;reached|=front
              if any(9+j in front and i in sites[j] for j in range(8)):hit=True
            assert hit,(V,G,P,M,E,R,(a,b))
            ct['short unit path']+=1
    assert ct['graphs']==400 and ct['cycle graphs']==8 and ct['noncycle graphs']==392
    assert ct['trials']==423692 and ct['cycle trials']==148248 and ct['noncycle trials']==275444
    assert (ct['span survivors'],ct['extensions'],ct['capped'],ct['adjacent pivots'],ct['short unit path'])==(176,440,368,48,24)
    print('census',sorted(ct.items()))
    print('unresolved 0; exactly one inactive hull excluded; two-inactive case not tested')
if __name__=='__main__':run()
