from itertools import combinations
H=[(3,2),(5,3),(4,0),(4,5),(1,2),(2,0)]
S=[0,3,5,4,1,2]
T=[3,1,4,1,5,0]
P=[0,2,5,1,3,4]
s,t=6,7
base=H+[(s,x) for x in S]+[(t,x) for x in T]

def is_tree(n, E, absent):
    verts=[i for i in range(n) if i!=absent]
    if len(E)!=len(verts)-1: return False
    pa=list(range(n))
    def root(x):
        while pa[x]!=x:
            pa[x]=pa[pa[x]]; x=pa[x]
        return x
    for u,v in E:
        if u==absent or v==absent:return False
        u,v=root(u),root(v)
        if u==v:return False
        pa[u]=v
    return len({root(x) for x in verts})==1

def separate(n,E,col,absent):
    return all(is_tree(n,[e for e,c in zip(E,col) if absent not in e and c==z],absent) for z in (0,1))

# Enumerate both deletion colorings separately with their exact edge labels.
packs={}
for absent in (s,t):
    keep=[i for i,e in enumerate(base) if absent not in e]
    ans=[]
    for one in combinations(keep,6):
        ix=set(one)
        col=tuple(int(i in ix) for i in range(18))
        if separate(8,base,col,absent):ans.append(col)
    packs[absent]=ans
    print('base deletion',absent,'packings',len(ans))
# Coherence is exactly the agreement of the two deletion packs on H.
coherent=[]
for cs in packs[s]:
    for ct in packs[t]:
        if cs[:6]!=ct[:6]: continue
        c=ct[:12]+cs[12:]
        assert separate(8,base,c,s) and separate(8,base,c,t)
        coherent.append(c)
matching=[c for c in coherent if all(c[6+i]==c[12+P[i]] for i in range(6))]
print('base coherent assignments',len(coherent),'satisfying equalities',len(matching))
assert len(coherent)>0 and not matching
# Make the enlarged multigraph: six new pendant triples, then 12 pair expansions.
# Label S and T original edges, and all gadget edges. Only the H edges remain untouched.
def build(absent):
    cbase=packs[absent][0]
    E=list(H); col=list(cbase[:6])
    v=list(range(8,14)); w=list(range(14,20)); z=list(range(20,26))
    for i in range(6):
        # Attach all pendant triples to core vertex 0, independently in each deletion.
        # In G−t choose S_i and S_v opposite, in G−s choose T_P(i) and T_v opposite.
        a=cbase[6+i] if absent==t else cbase[12+P[i]]
        E.append((v[i],0));col.append(a)
        # In surviving S-star, split has opposite old labels; when S absent both s-w
        # edges are removed and the two other edges attach w as a leaf (one per colour).
        E += [(s,w[i]),(s,w[i]),(w[i],S[i]),(w[i],v[i])]
        col += [0,1,cbase[6+i],1-cbase[6+i]] if absent==t else [0,1,0,1]
        E += [(t,z[i]),(t,z[i]),(z[i],T[P[i]]),(z[i],v[i])]
        col += [0,1,cbase[12+P[i]],1-cbase[12+P[i]]] if absent==s else [0,1,0,1]
    assert len(E)==60 and separate(26,E,col,absent)
    return E,col
E,cs=build(s); Et,ct=build(t); assert E==Et
print('expanded multigraph n=26,m=60 separate packs verified')
# Replace each pair-gadget internal vertex by K4. Distribute the two parallel
# edges to distinct K4 vertices. Every other incident edge can use root v.
# K4 decomposes into two spanning paths; this lifts every deletion pack.
def simple(E,C):
    EV=[];CV=[]; dup={}; nextid=26
    replace={}
    for x in range(14,26):
        replace[x]=[x,nextid,nextid+1,nextid+2];nextid+=3
    for (a,b),cc in zip(E,C):
        if a in (s,t) and b in replace:
            k=dup.get((a,b),0);dup[a,b]=k+1
            EV.append((a,replace[b][k])); CV.append(cc)
        else:
            EV.append((replace[a][0] if a in replace else a,replace[b][0] if b in replace else b));CV.append(cc)
    for u in replace.values():
        reds={(0,1),(1,2),(2,3)}
        for i,j in combinations(range(4),2):
            EV.append((u[i],u[j]));CV.append(int((i,j) in reds))
    assert nextid==62 and len(EV)==132
    assert len({tuple(sorted(e)) for e in EV})==len(EV)
    return EV,CV
ES,CS=simple(E,cs);ET,CT=simple(E,ct);assert ES==ET
assert separate(62,ES,CS,s)
assert separate(62,ES,CT,t)
print('simple graph n=62,m=132; both deletion graphs partition into two spanning trees')
# Independent output artifact with exact labeled edges and two separate packings.
import json
with open('q4-simple-witness.json','w') as f:
    json.dump({'n':62,'s':s,'t':t,'edges':ES,'deletion_s_colors':CS,'deletion_t_colors':CT,'base_H':H,'base_S':S,'base_T':T,'matching':P},f,indent=2)
