"""Independent 2131 checks. Flank incidence over lists, selected claims, exact vacancy algebra."""
from itertools import product, combinations
from random import Random
from collections import Counter
from fractions import Fraction as F

# lists encode connected walks by words rather than table edges
def walk(w,J,K):
    m,n=1+w.count(0),1+w.count(1)
    A=tuple(J+str(i) for i in range(m))
    B=tuple(K+str(i) for i in range(n))
    i=j=0
    E=[(A[i],B[j])]
    for u in w:
        i+=1-u
        j+=u
        E.append((A[i],B[j]))
    return A,B,E

def outside(order,ends):
    return set(order[(order.index(e)+s)%len(order)] for e in ends for s in (-1,1))-set(ends)

counts=Counter()
def test(a,b,hinge):
    z,t,L=walk(a,'z','t')
    y,x,R=walk(b,'y','x') if b else ((),(),[])
    V='V' if hinge else 'U'
    h=('P','Q')+y+('A',)+z+tuple('UV' if hinge else 'U')+x+('B',)+t
    conn=L+R+[('P','U'),('U','Q'),('A','B')]
    if hinge: conn += [('Q','V'),('V','P')]
    gapset=[]
    for side,O,S,J,K in ((z,'AU','BP',z,t),(y,'QA',V+'B',y,x)):
        if side:
            conn.extend([(O[0],K[0]),(O[1],K[-1]),(S[0],J[0]),(S[1],J[-1])])
        else:
            conn.extend([(O[0],S[1]),(O[1],S[0])])
        gapset.append((set(O)|set(J),set(S)|set(K)))
    adj={p:set() for p in h}
    for u,v in conn:
        adj[u].add(v); adj[v].add(u)
    borders={u:outside(h,adj[u]) for u in h}
    near=[(u,v) for u in h for v in borders[u] if u<v and u in borders[v]]
    dist=[0,0]
    extra=[]
    for u,v in near:
        k=[i for i,(g,j) in enumerate(gapset) if (u in g and v in j) or (u in j and v in g)]
        if not k:
            extra.append((u,v))
        else:
            assert len(k)==1
            dist[k[0]]+=1
    assert dist[0]<=len(a)+1 and dist[1]<=(len(b)+1 if b else 0)
    assert len(extra)==4+2*hinge
    # Assign a bucket to each potential d pair of relevance: support, immediate neighbor.
    # A new E-to-hull d pair never increases a bucket's capacity.
    slot={(w,u) for a0,b0 in extra for u,v in ((a0,b0),(b0,a0))
          for w in adj[v] if w[0].isupper() and w in outside(h,[u])}
    for q in (['QA',V+'B'] if not b else ['']):
        if not hinge:
            up={('U',r) for r in outside(h,['U'])}
            if q:
                fringe=outside(h,q)
                assert len(fringe)==2
                requests=[]
                for r in fringe:
                    o,=set(q)&outside(h,[r])
                    requests.append((o,r))
                assert set(requests)<=slot|up
                # Distinct underlying polygon pairs must pay the requested slots
                # outside up (there are no hidden repeats of one pair).
                targets=[]
                for w,r in set(requests)-up:
                    match=[frozenset((a0,b0)) for (a0,b0) in extra
                           if (a0==r and w in adj[b0]) or (b0==r and w in adj[a0])]
                    assert len(match)==1
                    targets.extend(match)
                assert len(set(targets))==len(targets)
            counts[2,bool(b)] += 1
        else:
            if q: assert len(outside(h,q))==2
            counts[3,bool(b)] += 1
    counts['d-set']+=len(near)

# Include long flat segments, large degree and unilateral extreme walks
R=Random(2131)
W=[w for i in range(1,10) for w in product((0,1),repeat=i)]
for t in range(2):
    for a in W:
        test(a,(),t)
        test(a,R.choice(W),t)
    for i,j in product([1,2,9,20],repeat=2):
        for a,b in product((0,1),repeat=2):
            test((a,)*i,(b,)*j,t)
print('path/occupation counts, polygon candidates:',counts)

# Symbolic radical equalities on the two-vacancy fork.
# Basis D,H,T=sin(theta),R=sqrt(3), with D²=1+p, H²=(3-p)/4, T²=1-p²/4.
import sympy as S
p,D,H,T,R=S.symbols("p D H T R")
Gb=S.groebner([D**2-1-p,H**2-(3-p)/4,T**2-1+p**2/4,R**2-3],D,H,T,R,p,domain=S.QQ)
def eq(a,b):
    assert Gb.reduce(S.expand(a-b))[1]==0
def v(x,y):return S.Matrix([x,y])
def sq(A,B):
    return (A-B).dot(A-B)
A=v(0,0); B=v(D,0); U=v(D/2,H); Q=v(p*D/2,-p*H); P=v(D-p*D/2,-p*H)
J=v(D/4+R*H/2,H/2-D*R/4)
J2=v(p*D/4+T*H,D*T/2-p*H/2)
for a,b in [(A,P),(B,Q),(A,U),(B,U),(A,J),(U,J),(A,J2),(Q,J2)]:
    eq(sq(a,b),1)
for a,b in [(P,U),(Q,U),(A,B)]:
    eq(sq(a,b),1+p)
eq(sq(P,Q),(1+p)*(1-p)**2)
eq(sq(J,Q),1-p+4*p*J[1]**2)
eq(sq(J2,U),sq(J2,B))
eq(sq(J2,U),2-2*((D**2/4-H**2)*p/2+D*H*T))
eq(sq(J2,P),2+2*((1-2*D**2*H**2)*p/2+2*D*H*(D**2/4-H**2)*T))
val=S.Rational(2,5)
cosgamma=-((1-2*(1+val)*(3-val)/4)*val/2+
    2*S.sqrt((1+val)*(3-val)/4)*((1+val)/4-(3-val)/4)*S.sqrt(1-val**2/4))
assert S.simplify(cosgamma-(41+6*S.sqrt(546))/250)==0
assert F(18,7)**2 > F(144,23) and 36*546<(F(750,4)-41)**2
print('symbolic lengths and tangent guards: PASS')
