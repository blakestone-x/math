from itertools import combinations,product
from collections import Counter
def edge(x,y):return frozenset([x,y])
def subsets(s):
 for r in range(1<<len(s)): yield tuple(x for i,x in enumerate(s) if r>>i&1)
total=Counter(); hist=Counter(); excess=Counter(); info=Counter()
for row,(active,diam,box,spaces,leg) in enumerate([('PQABUV','PU QU AV BV','QAUV','BV','BP VU'),('PQABUV','PU QU AV BV','BUVP','QU','QV UA'), ('PQAUV','PU QU AV','QAUV','AV','AP VU')]):
 D=set(map(frozenset,diam.split())); R,S,L,M=box; A=set(active); cut={'x','y'}
 ring=active.replace(R,R+'x').replace(L,L+'y')
 def l(w):return ring[ring.index(w)-1]
 def r(w):return ring[(ring.index(w)+1)%len(ring)]
 def adj(w):return {l(w),r(w)}
 def neighbors(U):
  return {x:set().union(*(e-{x} for e in U if x in e)) for x in ring}
 mate=neighbors(D)
 options=[x for x in ring if x in A and r(x) in A]
 assert set(options)==set(spaces)|({'P'} if row==2 else {'P','A'})
 arm=[R+'y',S+'y',L+'x',M+'x']
 internal={edge(x,y) for x in (R,'x',S) for y in (L,'y',M)}
 for used in subsets(leg.split()):
  for touched in subsets(arm):
   f=4-len(touched)
   for J in subsets(options):
    spare=len(used)-f-(len(options)-len(J))
    if spare<0:continue
    hits=neighbors(D|set(map(frozenset,list(used+touched)+['xy'])))
    ctrl={'P':{'U'},'A':{'V'}} if row<2 else {'P':{'U'}}
    if used:
     a,b=spaces
     ctrl.update({a:{b,r(b)},b:{a,r(a)}})
    for singles in product(range(3),repeat=len(A)):
     key=(row,len(used),f);total[key]+=1
     E={x+r(x):{x,r(x)} for x in J}
     E.update({w+str(i):{w} for w,n in zip(active,singles) for i in range(n)})
     U={x:hits[x]|{z for z in E if x in E[z]} for x in ring};U.update(E)
     order={}
     for w in active:
      unit=hits[w]-mate[w]
      order[w]=[x for x in unit if r(x) in mate[w]]+[z for z in [l(w)+w,w+'0',w+'1',w+r(w)] if z in E]+[x for x in unit if l(x) in mate[w]]
      assert set(order[w])==U[w]-mate[w]
     def boundary(x,y):
      for w in active:
       if x not in order[w]: continue
       keep=[z for z in order[w] if z not in U[y]]
       assert x in keep
       if y==l(w) and keep[0]!=x or y==r(w) and keep[-1]!=x or x not in (keep[0],keep[-1]):return False
      return True
     def test(x,y):
      return y not in U[x] and boundary(x,y) and boundary(y,x)
     def flank(x,y):
      return not adj(y).isdisjoint(U[x])
     ext={edge(x,y) for x,y in combinations(ring,2) if edge(x,y) not in internal and flank(x,y) and flank(y,x) and test(x,y)}
     mixed={x:[] for x in ring}
     for z in E:
      for x in ring:
       if not flank(z,x) or not test(z,x):continue
       if len(E[z])==2 and z[0] in ctrl and not (E[z]&mate[x]) and not (ctrl[z[0]]&U[x]): continue
       mixed[x].append(z)
     def control(z,w):
      if len(E[z])==2:bounds=[z[0]]
      else:
       x=z[0]
       if any(x in q and q not in touched for q in arm):return True
       bounds=list(({l(x),x}&set(options))-set(J))
      return any(k not in ctrl or ctrl[k]&E[w] for k in bounds)
     graph={z:set() for z in E}
     for z,w in combinations(E,2):
      if test(z,w) and control(z,w) and control(w,z): graph[z].add(w);graph[w].add(z)
     mc=sum(min(2,len(v)) for v in mixed.values())
     debits=set()
     def discount(p,q,s,t):
      global mc
      if s in mixed[p] and t in mixed[q] and len(mixed[p])<=2 and len(mixed[q])<=2:
       assert (p,s) not in debits and (q,t) not in debits
       debits.update({(p,s),(q,t)});mc-=1
     for u in active:
      if len(mate[u])==2 and all(v not in U[u] and mate[u]-U[v] for v in adj(u)):discount(l(u),r(u),u+'0',u+'0')
     if len(used)==2 and set(spaces)<=set(J):
      for x in set(J)-set(spaces):
       seam=x+r(x)
       for y in spaces:
        if edge(y,r(y))&E[seam]:
         other=next(iter(edge(y,r(y))-E[seam])); far=next(iter(E[seam]-edge(y,r(y))))
         pivot=next(iter(mate[x]));assert other in U[pivot] and far not in U[other]
         discount(other,far,seam,y+r(y))
     def degree(z):
      if len(graph[z])!=2:return min(2,len(graph[z]))
      v,w=graph[z]
      return 1 if any(u not in E[z] and E[z]-mate[u] for u in E[v]&E[w]) else 2
     ec=sum(degree(z) for z in graph)//2
     if not used and set(map(frozenset,leg.split()))<=ext:
      other=sum(1 for z in graph if z not in ['PQ','AB'] for y in graph[z] if y not in ['PQ','AB'])//2
      ec-=int(ec>other)
     score=len(ext)+mc+ec+spare+(f*spare>0)+(not f)+f-(len(A)+len(E)+1)
     hist[key,score]+=1
     if score>0:
      assert score==1 and f==0
      possible=[]
      for v,pin in [(R,'x'),(S,'x'),(L,'y'),(M,'y')]:
       for z in mixed[pin]:
        if z in ('PQ','AB') and v in z and len(mixed[pin])<=2 and (pin,z) not in debits:
         assert v in adj(pin) and len(mate[v])==1
         assert next(iter(mate[v])) in U[pin]
         sibling=next(iter(E[z]-{v}));assert sibling not in U['xy'.replace(pin,'')]
         possible.append((v,pin,z))
      assert possible
      excess[key]+=1;info[box,tuple(possible)]+=1
print(total, sum(total.values()));print(excess,sum(excess.values()));print(info)