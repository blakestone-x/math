import sympy as s
from sympy import QQ
from sympy.polys.fields import field
from itertools import product
from collections import Counter
from math import comb
K=QQ.algebraic_field(s.sqrt(2));F,z=field('z',K);r=F(K.from_sympy(s.sqrt(2)))
def sq(x):return x*x
S=2*r*(1-z*z)/(1+z*z);Y=4*r*z/(1+z*z)
def sig(c):
 return tuple(sorted((int(k[0]),tuple(str(v) for v in c0.to_list())) for k,c0 in c.items()))
def sign(c):
    v=list(map(QQ.convert,c.to_list()))
    if not v:return 0
    if len(v)==1:return (v[0]>0)-(v[0]<0)
    b,a=v
    sa=(a>0)-(a<0);sb=(b>0)-(b<0)
    if not sa:return sb
    if not sb or sa==sb:return sa
    return sa if a*a>2*b*b else sb

U=F.ring; u=U.gens[0]
def Bsign(P,L,Ri):
    if not P:return 0
    d=P.degree()
    w=U.ground_new(K.convert(L))+(K.convert(Ri-L))*u
    q=U.zero
    for j in range(d,-1,-1): q=q*w+P.get((j,),K.zero)
    a=[]
    for i in range(d+1):
        ci=K.zero
        for j in range(i+1):ci+=q.get((j,),K.zero)*K.convert(QQ(comb(i,j),comb(d,j)))
        a.append(sign(ci))
    return 1 if min(a)>0 else -1 if max(a)<0 else 0
def viable(p,guards,depth=12):
    G=[f.numer*f.denom for f in guards]
    S=[(QQ.zero,QQ(1,5),0)]
    while S:
        a,b,d=S.pop()
        if Bsign(p,a,b) or any(Bsign(g,a,b)==-1 for g in G):continue
        if d>=depth:return a,b
        c=(a+b)/2
        S.extend(((a,c,d+1),(c,b,d+1)))
    return None
total=Counter()
for b,q,h1,h2 in product([1,-1],repeat=4):
    if h1>h2:continue
    D=Y*(Y+2*q)/(S+2*b);A=(S+D)/2;X=(S-D)/2
    old=[F(4),F(8),sq(X-1)+sq(1-Y),sq(X-1)+sq(1+Y),sq(X+1)+sq(1-Y),sq(X+1)+sq(1+Y),sq(A-b)+1]
    assert len(set(old))==7
    cross=[2*sq(A),sq(A-h2*Y)+sq(X),sq(A-h1*Y)+sq(X),sq(X+h1*Y)+sq(X+h2*Y)]
    C=list(dict.fromkeys(c for c in cross if c not in old))
    assert len(C)>=2
    C0,C1=C[:2]
    facts=set()
    for f in [C0-C1,*[p-o for p in (C0,C1) for o in old]]:
        assert f
        for p,e in f.numer.factor_list()[1]:
            p=p.monic()
            if p==u:continue
            facts.add(p)
    row=Counter({"factors":len(facts)})
    for p in sorted(facts,key=sig):
        def image(f):
            a,b0,d=f.denom.gcdex(p)
            if d!=U.one:return None
            return (f.numer*a).rem(p)
        labels=[image(f) for f in old+cross]
        if any(v is None for v in labels) or len(set(labels))>8:continue
        row["palette"]+=1
        if len(set(labels[:7]))!=7 or any(v in (U.zero,U.ground_new(K.convert(8))) for v in labels[7:]):
            row["forbidden identity"]+=1;continue
        G=[1-Y,A-1,X-1,*[8-d for d in old[2:]],*[8-d for d in cross]]
        box=viable(p,G)
        assert box is None,(b,q,h1,h2,sig(p),box)
        row["interval"]+=1
    print("profile",b,q,h1,h2,sorted(row.items()),flush=True)
    total.update(row)
assert total=={"factors":162,"palette":86,"forbidden identity":78,"interval":8},total
print("aggregate",sorted(total.items()),flush=True)
