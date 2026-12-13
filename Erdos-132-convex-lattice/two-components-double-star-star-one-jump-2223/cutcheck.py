from itertools import combinations, product
from collections import Counter
def sub(s):
    return [frozenset(v) for k in range(len(s)+1) for v in combinations(s,k)]
def pair(x,y):return tuple(sorted((x,y)))
def pos(row,word,preserve):
    a=['PQAUVB','PQAUVBF','PQACUVB'][row]
    D=['PU','QU','QV','AB']+[[],['AF'],['BC']][row]
    r,s,l,m='QAVB'
    vacant=['PV','CP' if row==2 else 'AP','FU' if row==1 else 'BU']
    g,k=['x0'],['y0']
    cuts=set([(g[0],k[0])])
    for t in word:
        if t!='Y':g.append('x'+str(len(g)))
        if t!='X':k.append('y'+str(len(k)))
        cuts.add((g[-1],k[-1]))
    end=[(r,k[0]),(l,g[0]),(s,k[-1]),(m,g[-1])]
    if not preserve:
        g=list(dict.fromkeys([g[0],g[-1]]))
        k=list(dict.fromkeys([k[0],k[-1]]))
        cuts={(x,y) for x,y in cuts if x in g and y in k}
    H=[]
    for w in a:
        H.append(w)
        if w==r:H.extend(g)
        if w==l:H.extend(k)
    cond=[len(g)==1,len(k)==1,(g[0],k[-1]) in cuts,(g[-1],k[0]) in cuts]
    return a,D,vacant,g,k,cuts,end,H,tuple(cond)
def geom(p,U,W):
    a,D,vac,g,k,cut,end,H,cond=p
    starts=[c[0] for c in end]
    r,l,s,m=starts
    inner={pair(x,y) for x in [r]+g+[s] for y in [l]+k+[m]}
    order={w:H[i+1:]+H[:i] for i,w in enumerate(H)}
    hi={w:set() for w in H}
    mate={w:set() for w in H}
    for x,y in D:mate[x].add(y);mate[y].add(x)
    for x,y in D+list(U)+list(W)+list(cut):
        hi[x].add(y);hi[y].add(x)
    left={};right={};fl={}
    for t,R in order.items():
        left[t]=next(i for i,s in enumerate(R) if s in hi[t])
        right[t]=len(R)-1-next(i for i,s in enumerate(R[::-1]) if s in hi[t])
        assert right[t]-left[t]+1==len(hi[t])
        assert left[t]>=1 and right[t]+1<len(R)
        fl[t]={R[left[t]-1],R[right[t]+1]}
    potential={pair(u,w) for u in H for w in fl[u] if u in fl[w]}
    return potential-inner, potential&inner,order,hi,mate

n=0;shape=set()
for row in (0,1,2):
  for t in range(7):
    for word in product("XYB",repeat=t):
        p=pos(row,word,True);q=pos(row,word,False)
        a,D,vac,g,k,cut,end,H,cond=p
        assert p[-1]==q[-1]
        shape.add(cond)
        for units in sub(vac[1:]):
            for arms in sub(end):
                if len(units)<4-len(arms): continue
                ext,intr,order,hi,mate=geom(p,units,arms)
                clipped,cintr,cord,chi,cmate=geom(q,units,arms)
                assert ext<=clipped
                assert all(chi[w]==hi[w]&set(q[-2]) for w in chi)
                assert all(order[w][0]==cord[w][0] and order[w][-1]==cord[w][-1] for w in a)
                assert len(intr)<=len(g)+len(k)-1+4-len(arms)+int(t==0 and len(arms)==4)
                assert len(intr)<=len(g)+len(k)-1+4-len(arms) or {pair("Q","B"),pair("A","V")}<=intr
                n+=1
print("full cut words through six steps",n,len(shape))
