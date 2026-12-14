"""Check exact Cox pressure-order upper bounds with signed 2618 cut floors."""
from collections import Counter,defaultdict
from itertools import combinations,product
from fractions import Fraction
from math import isqrt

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

def mask(es):
    return sum(1<<j for j in es)

E=[(('A',-1,0),('A',1,0))]
for s,t in product((1,-1),repeat=2):
    a,b,d,v,w=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
    E.extend(((a,b),(b,d),(b,v),(d,w)))
E.extend((('D',1,t),('D',-1,t)) for t in (1,-1))
IDX={frozenset(e):i for i,e in enumerate(E)}
assert len(E)==len(IDX)==19
ALL=(1<<19)-1
LAB=list(rows)
LF=(1<<10)-1

def wall_side(a,b):
    if a[0] in 'SW' and b[0] in 'SW' and a[1]==b[1]:
        assert a[1] in (-1,1)
        return int(a[1]>0)
    if a[0] in 'TW' and b[0] in 'TW' and a[2]==b[2]:
        assert a[2] in (-1,1)
        return 2+int(a[2]>0)
    raise AssertionError((a,b))

wall_order=nodes('W-- T-- T+- W+- S+- S++ W++ T++ T-+ W-+ S-+ S--')
wall_expected=Counter(zip(wall_order,wall_order[1:]+wall_order[:1]))
wall_found=Counter()
WALL=[]
EDGE_USE=[[]for _ in E]
for fi,f in enumerate(LAB):
    w=0; face=rows[f]
    for a,b in zip(face,face[1:]+face[:1]):
        e=IDX.get(frozenset((a,b)))
        if e is None:
            wall_found[a,b]+=1
            w|=1<<wall_side(a,b)
        else:
            EDGE_USE[e].append((fi,1 if E[e]==(a,b)else-1))
    WALL.append(w)
assert wall_found==wall_expected and len(wall_found)==12
assert all(len(u)==2 and u[0][0]!=u[1][0] and u[0][1]==-u[1][1]for u in EDGE_USE)
DUAL=[(u[0][0],u[1][0])for u in EDGE_USE]

# Machin's identity + alternating terms. The two sums bound pi below.
def atan_part(q,n):
    return sum((Fraction((-1)**j,(2*j+1)*q**(2*j+1))for j in range(n)),Fraction(0))
PI=Fraction(3141592653589,10**12)
assert 16*atan_part(5,10)-4*atan_part(239,9)>PI
S=10**10

def iso(k,factor):
    v=PI*factor*k*S*S/10
    return isqrt(v.numerator//v.denominator)

def wall_mask(q):
    w=0
    for j in range(10):
        if q>>j&1:w|=WALL[j]
    return w

def cut_support(q):
    return mask(j for j,(a,b) in enumerate(DUAL) if ((q>>a)^(q>>b))&1)

def components_cut(D):
    incident=defaultdict(list)
    for j in range(19):
        if D>>j&1:
            for a in E[j]:incident[a].append(j)
    assert all(len(es) in (1,2) for es in incident.values())
    assert all(len(es)==2 if a[0] in 'ABD' else len(es)==1 for a,es in incident.items())
    remaining={j for j in range(19)if D>>j&1};out=[]
    while remaining:
        seed=min(remaining);remaining.remove(seed);J=[seed]
        for j in J:
            for a in E[j]:
                for k in incident[a]:
                    if k in remaining:J.append(k);remaining.remove(k)
        out.append(mask(J))
    assert not any(a&b for a,b in combinations(out,2)) and sum(out)==D
    return tuple(out)

ALL_CUTS={}
ONE_CUT={}
for q in range(1,LF):
    if not q&1:continue
    D=cut_support(q);assert D and D not in ALL_CUTS
    parts=components_cut(D)
    n=min(q.bit_count(),10-q.bit_count())
    lower=min(S,iso(n,1))  # public 2599 v3
    for side in (q,LF^q):
        k=side.bit_count();W=wall_mask(side);n=W.bit_count()
        if n==0:lower=max(lower,iso(k,4))
        elif n==1:lower=max(lower,iso(k,2))
        elif n==2 and W&3 and W&12:lower=max(lower,iso(k,1))
    if len(parts)==1:
        deg=Counter(v for j,e in enumerate(E)if D>>j&1 for v in e)
        ends=[u for u,d in deg.items()if d==1]
        assert len(ends)in (0,2)
        if ends:
            a,b=ends
            assert a[0]in 'ST' and b[0]in 'ST'
            if a[0]==b[0] and a[1 if a[0]=='S' else 2]!=b[1 if b[0]=='S' else 2]:
                lower=max(lower,S)  # opposite-wall endpoints
        ONE_CUT[D]=lower
    ALL_CUTS[D]=(lower,parts)
assert len(ALL_CUTS)==511 and len(ONE_CUT)==103
assert all(C in ONE_CUT for _,parts in ALL_CUTS.values()for C in parts)


# All quantities before dividing by GRID are integer outward endpoints.
GRID=10**10
DEFECT=tuple(2 if f[0]=='H' else -1 if f[0]=='K' else 0 for f in LAB)
assert sum(DEFECT)==0 and sum(max(v,0)for v in DEFECT)==4
def ceil_div(a,b):
    assert a>=0 and b>0
    return -(-a//b)

def make_rate(include_components):
    rates=[0]+[None]*(LF-1)+[0]
    for z in range(1,LF):
        value=sum(DEFECT[j] for j in range(10) if z>>j&1)
        if value<0:continue
        k=min(z.bit_count(),10-z.bit_count())
        if include_components:
            cut=cut_support(z)
            base,components=ALL_CUTS[cut]
            floor=max(base,sum(ONE_CUT[c]for c in components))
        else:
            floor=min(S,iso(k,1))
        rates[z]=ceil_div(value*GRID*S,floor)
    return rates

def maximal_chain(rates, include):
    B=[None]*(LF+1);prev=[None]*(LF+1)
    B[0]=0
    for z in range(1,LF+1):
        if rates[z] is None:continue
        choices=[(B[z^(1<<i)],i)for i in range(10)if z>>i&1 and B[z^(1<<i)]is not None]
        if not choices:continue
        value,i=max(choices)
        B[z]=value+(rates[z] if include(z)else 0);prev[z]=i
    order=[];z=LF
    while z:
        i=prev[z];assert i is not None
        order.append(i);z^=1<<i
    assert len(order)==10 and len(set(order))==10
    return B[LF],order[::-1]

def verify():
    if not __debug__:raise RuntimeError('Run with assertions enabled.')
    rates=make_rate(True)
    upper,order=maximal_chain(rates,lambda z:True)
    assert upper==185131109676<19*GRID
    assert rates.count(None)==400
    print('400 negative-defect proper subsets cannot be pressure prefixes.')
    old,_=maximal_chain(make_rate(False),lambda z:True)
    assert old==321322216870
    print('511 complementary cuts; 103 connected; exact weights assigned to every admissible labeled pressure prefix.')
    print(f'Full pressure oscillation at most {upper}/{GRID}; generic signed cut floors alone give {old}/{GRID}.')
    # The explicit representatives are named by ordered labels rather than
    # by whatever order the face rows assigned to an unoriented interface.
    pairs=[
        ('I_top-I_bottom',('I',0,1),('I',0,-1),121531089144,121531089144),
        ('I_top-J_right',('I',0,1),('J',1,0),129442880682,113844209648),
        ('I_top-K_ur',('I',0,1),('K',1,1),152509700397,115946820083),
        ('J_right-K_ur',('J',1,0),('K',1,1),138421339047,108358412676),
        ('H_top-K_ur',('H',0,1),('K',1,1),185131109676,31739906132),
        ('I_top-H_top',('I',0,1),('H',0,1),51882691251,154152498423),
    ]
    e_reps=(0,1,2,3,4,17)
    def r(v,s,t):return (v[0],v[1]*s,v[2]*t)
    assert {IDX[frozenset(r(v,s,t)for v in E[e])]for e in e_reps for s,t in product((1,-1),repeat=2)}==set(range(19))
    actual={frozenset((LAB[a],LAB[b]))for a,b in DUAL}
    assert {frozenset((r(A,s,t),r(B,s,t)))for _,A,B,_,_ in pairs for s,t in product((1,-1),repeat=2)}==actual
    for name,A,B,p,q in pairs:
        i,j=map(LAB.index,(A,B))
        x,_=maximal_chain(rates,lambda z:bool(z>>i&1)and not z>>j&1)
        y,_=maximal_chain(rates,lambda z:bool(z>>j&1)and not z>>i&1)
        assert (x,y)==(p,q)
        print(f'{name}: forward {x}/{GRID}; reverse {y}/{GRID}.')

if __name__=='__main__':
    verify()
