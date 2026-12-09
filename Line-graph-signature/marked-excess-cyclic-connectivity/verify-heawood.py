from itertools import combinations

E=tuple((p,7+l) for l in range(7) for p in range(7)
        if (p-l)%7 in (0,1,3))
def shores(V,E):
 V=tuple(sorted(V)); idx={v:i for i,v in enumerate(V)}
 E=[(idx[u],idx[v]) for u,v in E];n=len(V);allv=(1<<n)-1
 def cyclic(mask):
  d=list(range(n))
  def root(u):
   while d[u]!=u:u=d[u]
   return u
  for u,v in E:
   if (mask>>u&1) and (mask>>v&1):
    a,b=root(u),root(v)
    if a==b:return True
    d[a]=b
  return False
 best=999; seen=set(); num=0
 for S in range(1,allv,2):
  C={(V[u],V[v]) for u,v in E if (S>>u&1)!=(S>>v&1)}
  w=len(C)
  if w>best or not (cyclic(S) and cyclic(allv^S)):continue
  if w<best:best=w;seen=set();num=0
  seen|=C;num+=1
 return best,len(seen),num
def lift_child(edge):
 x,y=edge
 def nbr(u,v):
  return tuple(sorted(b if a==u else a for a,b in E if u in (a,b) and v not in (a,b)))
 F=tuple((a,b) for a,b in E if x not in (a,b) and y not in (a,b))+(nbr(x,y),nbr(y,x))
 W=set(range(14))-{x,y}
 assert len(F)==len(set(F))==18
 assert all(sum(u in z for z in F)==3 for u in W)
 return W,F
C=shores(range(14),E)
assert C[:2]==(6,21);print("Heawood cyclic cut minimum, covered links, minimizing cuts:",C)
children=[shores(*lift_child(e))[0] for e in E]
assert children==[5]*21;print("minimum after delete and suppress:",{x:children.count(x) for x in sorted(set(children))})
P,L=0,8
ne=lambda a,b:tuple(sorted((a,b))) in E
assert not ne(P,L)
theta={P,L}
for J in range(7,14):
 if ne(P,J):
  Q,=[q for q in range(7) if ne(q,J) and ne(q,L)]
  theta|={J,Q}
assert len(theta)==8
Etheta={e for e in E if set(e)<=theta}
out={e for e in E if set(e).isdisjoint(theta)}
assert len(Etheta)==9 and len(out)==6
marks=Etheta|{min(out)}
assert len(marks)==10
print("marked theta ordinaries/links, full marks, represented rank, excess:",len(theta),len(Etheta),len(marks),1+14//2+len(marks),len(Etheta)-len(theta))

