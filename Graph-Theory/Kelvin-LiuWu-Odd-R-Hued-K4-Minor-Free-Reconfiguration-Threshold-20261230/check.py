from itertools import combinations
def check(nu):
 J=range(3); hubs=[(j,h) for j in J for h in ('u','v')]
 L=[[('L',j,i) for i in range(nu-1)] for j in J]
 H=[[('H',j,i) for i in range(nu+1)] for j in J]
 V=hubs+sum(L,[])+sum(H,[])
 N={x:set() for x in V}; color={}
 def edge(x,y):N[x].add(y);N[y].add(x)
 k=3*(nu+1)
 for j in J:
  u,v=(j,'u'),(j,'v')
  edge(u,v)
  B=[u,v]+L[j]
  for i,x in enumerate(B):color[x]=j*(nu+1)+i
  for x in L[j]:edge(x,u);edge(x,v)
  for i,x in enumerate(H[j]):
   edge(x,v);edge(x,((j+1)%3,'u'))
   color[x]=((j-1)%3)*(nu+1)+i
 assert max(map(len,N.values()))==2*nu+1
 sq={x:N[x]|set().union(*(N[y] for y in N[x]))-{x} for x in V}
 for x in V:sq[x].discard(x)
 assert all(color[x]!=color[y] for x in V for y in sq[x])
 assert all({color[x]}|{color[y] for y in sq[x]}==set(range(k)) for x in V)
 assert len(V)==6*(nu+1)
 return len(V),sum(map(len,sq.values()))//2
nv=ne=0
for nu in range(2,101):
 v,e=check(nu);nv+=v;ne+=e
print('PASS 99 fixtures,',nv,'vertices,',ne,'square edges')
