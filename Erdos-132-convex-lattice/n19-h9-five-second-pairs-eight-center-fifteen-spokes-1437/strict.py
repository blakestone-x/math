"""The strict gap with all sites supported and five singles."""
from itertools import combinations
from collections import Counter
import sys
H,C,T=range(9),set(range(8)),8
edges=list(combinations(H,2))
J0={(0,7)}|{(i,i+1) for i in range(7)}

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def paths(E,d,neighbors):
    # Distances in number of edges must be >=d for D, >=d-1 for spokes.
    g=[0]*19
    for a,b in E:
        g[a]|=1<<b
        g[b]|=1<<a
    for i,dia,unit in neighbors:
        seen=layer=1<<i
        for t in range(1,d):
            out=0
            while layer:
                bit=layer&-layer
                out|=g[bit.bit_length()-1]
                layer-=bit
            layer=out&~seen
            if not layer:break
            if layer&dia or (t<d-1 and layer&unit):return False
            seen|=layer
    return True


cnt=Counter()
for G,N in graphs((),edges):
   A={i for i in H if N[i]}
   B={i for i in H if len(N[i]&C)==2}
   hinges=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
   for k in range(2,len(hinges)+1):
    for M in combinations(hinges,k):
     if T in A:
        if 5+len(B)<11-k:cnt['scarce']+=1;continue
        if any(N[i]=={T} for i in A):
         if sum(N[i]=={T} for i in A)>k-2:cnt['sterile']+=1;continue
        assert len(B)==4 and k==2
        assert any(i in C and j in C and i in B and j in B for i,j in G)
        assert any(tuple(sorted(N[i]&C)) in M for i in B) or set(M)=={(0,8),(7,8)} and any(N[i]&C=={0,7} for i in B)
        cnt['adjacent pivots']+=1
        continue
     assert k==2 and len(G)==5
     cnt["inactive models"]+=1
     F={tuple(sorted(N[i])) for i in B}
     assert F==set(M) and len(B)==2
     for w in A-B:
         for gaps in combinations(sorted(J0-F),3):
             singles={i:sum(N[i]) for i in A-B-{w}}
             dup=[v for v in sorted(set(singles.values())) if list(singles.values()).count(v)>1]
             for bitmask in range(1<<len(dup)):
                 sites=[]
                 L=[(w,T)]
                 for i in sorted(C):
                     for x,p in sorted(singles.items(),reverse=i in dup and bool(bitmask>>dup.index(i)&1)):
                         if i==p:L.append((x,len(sites)+9));sites.append({p})
                     e=pair(i,(i+1)%8)
                     if e not in gaps:
                         if e in F:
                             b,=[z for z in B if N[z]==set(e)]
                             L.append((b,len(sites)+9))
                         sites.append(set(e))
                 assert len(sites)==10
                 if not set().union(*sites)==C:continue
                 cnt["layouts"]+=1
                 neighbors=[(i,sum(1<<v for v in N[i]),sum(1<<(j+9) for j,S in enumerate(sites) if i in S)) for i in H]
                 for a in range(9,19):
                     order=list(range(9,a+1))+[T]+list(range(a+1,19))
                     sides=[pair(i,j) for i,j in zip(order,order[1:]+order[:1])]
                     for e in sides:
                         E=list(M)+L+[f for f in sides if f!=e]
                         cnt['trials']+=1
                         if not paths(E,9,neighbors):continue
                         cnt['pass']+=1;print(show(G),w,show(gaps),L,e,a)
print('strict full support',sorted(cnt.items()))
assert cnt['trials']==380160 and not cnt['pass']
