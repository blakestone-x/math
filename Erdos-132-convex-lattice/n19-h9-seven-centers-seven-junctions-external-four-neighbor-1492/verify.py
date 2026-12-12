"""Distinct insertion sides; both unsupported external minimum degrees at most three."""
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
    m=F(99,500);d=F('1.19656')
    assert 1-m*m/4>F(199,200)**2
    assert 1+m*m+2*m*F(199,200)>d*d
    assert 1-35*m*m+F(199,100)*m>0
    assert F(1,5)>m
    # Two-edge capped insertion: asin(m)+asin(m/2)/2<pi/6.
    assert 1-F(13,50)**2>F(96,100)**2
    assert 1-F(13,100)**2>F(99,100)**2
    assert F(13,48)+F(13,198)<F(1,2)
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
      if any(N[i] for i in V) or not all(N[i]&C for i in C):continue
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
      assert len(M0)<=1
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
        for E in mixed(options,0):
         U=set(E)&B
         if cyc:
          charge={i for i in C-{P} if N[i]-B or i in B and N[i]<=U or i in U and N[i]&U&C}
         else:
          charge={i for i in C-{P} if N[i]-B or i in B and N[i]&U}
          if P in B and (len((N[P]-B)&C)>=2 or (N[P]-B)&C and N[P]&U&C):charge.add(P)
         for k in range(max(0,8-len(M)-len(E)),9):
          for R in combinations(sorted(sides),k):
           ct['trials']+=1
           ct['cycle trials' if cyc else 'noncycle trials']+=1
           loss=sides-set(R)
           if len(loss)<2 or any(not on[i]&loss for i in charge):continue
           v1,v2=sorted(V);inv={v:k for k,v in E.items()}
           for ab,cd in combinations(sorted(loss),2):
            for t1,t2 in [(v1,v2),(v2,v1)]:
             links=[(9+ab[0],t1),(t1,9+ab[1]),(9+cd[0],t2),(t2,9+cd[1])]
             for bits in range(16):
              Q=[e for i,e in enumerate(links) if bits>>i&1]
              for tt in [0,1]:
               if len(M)+len(E)+len(R)+len(Q)+tt+7<20:continue
               ds=[sum(t in e for e in Q) for t in (t1,t2)]
               if tt and max(ds)==2:continue
               ct['extensions']+=1
               if any(ds[i]==2 and any(a in inv for a in side) for i,side in enumerate((ab,cd))):ct['capped']+=1;continue
               ct['after caps']+=1
               assert not cyc and len(M)==1 and len(E)==2 and len(R)==6 and bits==15 and tt==0
               assert U and all(flank[i] in M for i in U)
               es=list(M)+[(i,9+j) for i,j in E.items()]+[(9+i,9+j) for i,j in R]+Q
               nei=[set() for _ in range(17)]
               for i,j in es:nei[i].add(j);nei[j].add(i)
               hit=False
               for i in H:
                reached={i};front={i}
                for d in range(1,7):
                 front=set().union(*(nei[j] for j in front))-reached;reached|=front
                 if d<=6 and front&N[i]:hit=True
                 if i in C and d<=5 and any(9+j in front and i in sites[j] for j in range(8)):hit=True
               if hit:ct['path']+=1;continue
               raise AssertionError((V,G,P,M,E,R,ab,cd))
    assert ct['graphs']==144 and ct['cycle graphs']==4 and ct['noncycle graphs']==140
    assert ct['trials']==1548050 and ct['cycle trials']==458752 and ct['noncycle trials']==1089298
    assert (ct['extensions'],ct['capped'],ct['after caps'],ct['path'])==(14504,14336,168,168)
    print('census',sorted(ct.items()))
    print('unresolved 0; an unsupported site must have at least four external minimum neighbors')
    
if __name__=='__main__':run()
