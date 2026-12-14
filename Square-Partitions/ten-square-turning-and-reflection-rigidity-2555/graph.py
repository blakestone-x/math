"""Finite incidence checks complementing the analytic turning argument."""
from collections import defaultdict, Counter
from itertools import product

def reflect(v,s,t):
    kind,x,y=v
    return kind,x*s,y*t

def nodes(symbol):
    sign={'-':-1,'+':1,'0':0}
    return tuple((z[0],sign[z[1]],sign[z[2]])for z in symbol.split())

I=nodes('A-0 A+0 B++ D++ D-+ B-+')
J=nodes('A+0 B+- S+- S++ B++')
H=nodes('D++ T++ T-+ D-+')
K=nodes('B++ S++ W++ T++ D++')
rows={}
def polygon(label,base,s,t):
    L=base if s*t>0 else base[::-1]
    rows[label]=tuple(reflect(v,s,t)for v in L)
for t in (1,-1):
    polygon(('I',0,t),I,1,t)
    polygon(('H',0,t),H,1,t)
for s in (1,-1):
    polygon(('J',s,0),J,s,1)
for s,t in product((1,-1),repeat=2):
    polygon(('K',s,t),K,s,t)
assert len(rows)==10

def main():
    if not __debug__:raise RuntimeError('Run without -O')
    is_tri='ABD';is_tip='ST'; is_sq='W'
    expected={'I':(6,0,0),'J':(3,2,0),'H':(2,2,0),'K':(2,2,1)}
    edges=defaultdict(list); inc=defaultdict(set); defects={}
    for lbl,L in rows.items():
        assert len(set(L))==len(L)
        counts=[sum(v[0] in field for v in L)for field in (is_tri,is_tip,is_sq)]
        assert tuple(counts)==expected[lbl[0]]
        tri,tip,sq=counts
        defects[lbl]=12-2*tri-3*tip-3*sq  # units of π/6
        for a,b in zip(L,L[1:]+L[:1]):
            assert a!=b
            edges[frozenset((a,b))].append((lbl,a,b))
            inc[a].add(lbl)
    assert Counter(k[0]for k in inc)==dict(A=2,B=4,D=4,S=4,T=4,W=4)
    for v in inc:assert len(inc[v])==(3 if v[0] in is_tri else 2 if v[0] in is_tip else 1)
    assert Counter(map(len,edges.values()))=={1:12,2:19}
    dual=[]
    for leaf in edges.values():
        if len(leaf)==1:
            _,u,v=leaf[0]
            assert u[0] in is_tip+is_sq and v[0] in is_tip+is_sq
            continue
        (i,u,v),(j,a,b)=leaf
        assert u==b and v==a
        tri=next(w for w in (u,v) if w[0] in is_tri)
        k,=inc[tri]-{i,j}
        others=[{x[0]for x in L}for W,L in edges.items() if tri in W and len(L)==2]
        assert {i,k}in others and {j,k}in others
        dual.append((i,j))
    labels=list(rows)
    assert sum(defects.values())==0 and sum(max(0,u)for u in defects.values())==4
    cuts=[{i for j,i in enumerate(labels) if b>>j&1}for b in range(1,(1<<len(labels))-1)]
    num=min(sum((i in S)!=(j in S) for i,j in dual)for S in cuts)
    mx=max(sum(defects[i]for i in S)for S in cuts)
    assert num==3 and mx==4
    print('10 disk cycles, 10 triples, 8 wall tips, 4 square corners, 19 inside edges')
    print('1022 nontrivial pressure cuts: at least 3 edges; defect at most 4 units of pi/6')
    print('every interface has a trivalent endpoint with a distinct third label')
if __name__=='__main__':main()
