from itertools import combinations
import json
H=[(3,2),(5,3),(4,0),(4,5),(1,2),(2,0)]
S=[0,3,5,4,1,2]
T=[3,1,4,1,5,0]
P=[0,2,5,1,3,4]
M=[0,1,2,5] # four matched S-indexes, T-index P[i]
s,t=6,7
base=H+[(s,x) for x in S]+[(t,x) for x in T]

def is_tree(n,E,absent):
    if len(E)!=n-2:return False
    pa=list(range(n))
    def root(x):
        while pa[x]!=x:pa[x]=pa[pa[x]];x=pa[x]
        return x
    for a,b in E:
        if absent in (a,b):return False
        a,b=root(a),root(b)
        if a==b:return False
        pa[a]=b
    return len({root(i) for i in range(n) if i!=absent})==1

def separate(n,E,C,absent):
    return all(is_tree(n,[e for e,c in zip(E,C) if absent not in e and c==x],absent) for x in (0,1))

packs={}
for absent in (s,t):
    keep=[i for i,e in enumerate(base) if absent not in e]
    packs[absent]=[]
    for one in combinations(keep,6):
        ix=set(one);c=tuple(int(i in ix) for i in range(18))
        if separate(8,base,c,absent):packs[absent].append(c)
coherent=[ct[:12]+cs[12:] for cs in packs[s] for ct in packs[t] if cs[:6]==ct[:6]]
assert len(coherent)==240 and all(separate(8,base,c,s) and separate(8,base,c,t) for c in coherent)
assert not any(all(c[6+i]==c[12+P[i]] for i in M) for c in coherent)
print('base separate packings',len(packs[s]),len(packs[t]),'coherent',len(coherent),'four equalities',0)

def build(absent):
    c=packs[absent][0];used={6+i for i in M}|{12+P[i] for i in M}
    E=[e for i,e in enumerate(base) if i not in used]
    C=[cc for i,cc in enumerate(c) if i not in used]
    for j,i in enumerate(M):
        w,z=8+2*j,9+2*j
        a=S[i];b=T[P[i]]
        cpath=c[6+i] if absent==t else c[12+P[i]]
        # parallel pairs opposite; both outer gadget edges have path colour,
        # middle edge opposite. Each deletion subdivides the kept edge and
        # adds one leaf per tree.
        E += [(s,w),(s,w),(t,z),(t,z),(w,a),(z,b),(w,z)]
        C += [0,1,0,1,cpath,cpath,1-cpath]
    assert len(E)==38 and separate(16,E,C,absent)
    return E,C
E,CS=build(s);F,CT=build(t);assert E==F
print('16 vertices,38 edges, both deletion trees verified')

def simple(E,C):
    # Replace all eight gadget centers, and original vertex 1 (two parallel T edges).
    blocks={};nextid=16
    for v in [1]+list(range(8,16)):
        blocks[v]=[v,nextid,nextid+1,nextid+2];nextid+=3
    ES=[]; CC=[];seen={}
    for (a,b),c in zip(E,C):
        if a in (s,t) and b in blocks:
            key=(a,b);k=seen.get(key,0);seen[key]=k+1
            aa=a;bb=blocks[b][k]
        elif b in (s,t) and a in blocks:
            key=(b,a);k=seen.get(key,0);seen[key]=k+1
            aa=blocks[a][k];bb=b
        else:
            aa=blocks[a][0] if a in blocks else a
            bb=blocks[b][0] if b in blocks else b
        ES.append((aa,bb));CC.append(c)
    for block in blocks.values():
        for i,j in combinations(range(4),2):
            ES.append((block[i],block[j]));CC.append(int((i,j) in {(0,1),(1,2),(2,3)}))
    assert nextid==43 and len(ES)==92 and len(set(tuple(sorted(e)) for e in ES))==len(ES)
    assert all(a!=b for a,b in ES)
    return ES,CC
A,X=simple(E,CS);B,Y=simple(E,CT);assert A==B
assert separate(43,A,X,s) and separate(43,A,Y,t)
assert sum(s in e for e in A)==sum(t in e for e in A)==10
print('43 vertices,92 edges, simple; both tree packings verified')
with open('q4-compact-simple-witness.json','w') as f:
    json.dump({'n':43,'edges':A,'s':s,'t':t,'deletion_s_colors':X,'deletion_t_colors':Y,'base_H':H,'base_S':S,'base_T':T,'matched_S_indices':M,'matching':P},f,indent=2)
