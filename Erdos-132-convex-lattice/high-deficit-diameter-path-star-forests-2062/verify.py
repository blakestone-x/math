"""Exact short-path fixtures and local ownership diagnostics.
These are not a geometric search or a finite reduction.
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt
from collections import Counter


# Sum c[q] sqrt(q) with positive rational q, collecting equal radicands.
# Only rational square simplification is needed for the exact identities.
def root(q):
    q=F(q)
    assert q>=0
    if not q:
        return {}
    u,v=isqrt(q.numerator),isqrt(q.denominator)
    if u*u==q.numerator and v*v==q.denominator:
        return {F(1):F(u,v)}
    return {q:F(1)}


def scale(x,t):
    return {q:a*t for q,a in x.items() if a*t}


def rat(t):
    return scale(root(1),F(t))


def add(*xs):
    out={}
    for x in xs:
        for q,a in x.items():
            out[q]=out.get(q,0)+a
    return {q:a for q,a in out.items() if a}


def mul(x,y):
    return add(*(scale(root(p*q),a*b)
                 for p,a in x.items() for q,b in y.items()))


def bounds(x):
    n=10**12
    lo=hi=F(0)
    for q,a in x.items():
        t=isqrt(n*n*q.numerator//q.denominator)
        l,h=F(t,n),F(t+1,n)
        assert l*l<=q<h*h
        lo+=min(a*l,a*h)
        hi+=max(a*l,a*h)
    return lo,hi


def inspect(C,D2,d2,largest,unit,third):
    assert d2<1<D2 and 1-d2>=D2-1
    expected={}
    for val,labels in [(D2,largest),(F(1),unit),(d2,third)]:
        for e in labels:
            assert tuple(sorted(e)) not in expected
            expected[tuple(sorted(e))]=val
    for i,j in combinations(range(len(C)),2):
        dx,dy=(add(s,scale(t,-1)) for s,t in zip(C[i],C[j]))
        q=add(mul(dx,dx),mul(dy,dy))
        v=expected.pop((i,j),None)
        if v is not None:
            assert q==rat(v),(i,j,q,v)
        else:
            l,h=bounds(q)
            assert 0<l and h<d2,(i,j,l,h)
    assert not expected
    print("fixture (sites, all pairs, top ranks):",len(C),len(C)*(len(C)-1)//2,
          len(largest),len(unit),len(third))


def fixtures():
    # P,U,Q,V,R,X,J and three extra crossing diameters.
    a=F(1,10)
    D2,d2=1+a*a,1-a*a
    B=root(1-5*a*a/4)
    C=[(rat(a/2),B),(rat(-a),rat(0)),(rat(0),rat(1)),
       (rat(a),rat(0)),(rat(-a/2),B),(rat(0),rat(0)),(rat(0),root(d2))]
    for r,s in ((root(D2/4),rat(0)),(root(D2/8),root(D2/8)),
                (root(D2/8),scale(root(D2/8),-1))):
        for sign in (-1,1):
            C.append((scale(r,sign),add(rat(F(1,2)),scale(s,sign))))
    inspect(C,D2,d2,[(i,i+1) for i in (0,1,2,3,7,9,11)],
            [(2,5),(1,6),(3,6)],[(0,3),(1,4),(0,5),(4,5),(5,6)])

    # Length-five path with J_1 and J_3 selected at once.
    D,c,s=F(501,500),F(312,313),F(25,313)
    assert c*c+s*s==1
    P=[(D/2,D/50)]
    for _ in range(2):
        x,y=P[0]
        P.insert(0,(-c*x+s*y,-s*x-c*y))
    for _ in range(3):
        x,y=P[-1]
        P.append((-c*x-s*y,s*x-c*y))
    C=[(rat(x),rat(y)) for x,y in P]
    for k in (1,3):
        L,R=P[k-1],P[k+1]
        M=tuple((x+y)/2 for x,y in zip(L,R))
        a2=sum((x-y)**2 for x,y in zip(L,R))/4
        H2=sum((x-y)**2 for x,y in zip(P[k],M))
        v=root((1-a2)/H2)
        C.append(tuple(add(rat(y),scale(v,x-y)) for x,y in zip(P[k],M)))
    z=root(D*D/8)
    for r,s in ((rat(0),rat(D/2)),(z,z),(z,scale(z,-1))):
        for sign in (-1,1):
            C.append((scale(r,sign),scale(s,sign)))
    inspect(C,D*D,(F(311,313)*D)**2,
            [(i,i+1) for i in (0,1,2,3,4,8,10,12)],
            [(0,6),(2,6),(2,7),(4,7)],[(0,3),(1,4),(2,5)])

def diagram(sig,out):
    # t=abs(entry); sign exchanges rows. Index all vertices in active order.
    lengths=[abs(z) for z in sig]
    blocks=[[(j,k) for k in range(abs(t)+1) if k%2==r^(t<0)]
            for r in (0,1) for j,t in enumerate(sig)]
    A=sum(blocks,[])
    N=len(A)
    def diameter(x,y):
        return x[0]==y[0] and abs(x[1]-y[1])==1
    def diag(x,y):
        return x[0]==y[0] and abs(x[1]-y[1])==3
    def outer(w,x):
        return w[0]==x[0] and w[1] in (0,lengths[w[0]])
    # For a scan at x, identify sites 1 and 2 steps out from its mate
    # block on each side. A step-two d-pair requires a unit predecessor.
    step={}
    for ix,x in enumerate(A):
        ms=[j for j,y in enumerate(A) if diameter(x,y)]
        assert 1<=len(ms)<=2 and max(ms)-min(ms)==len(ms)-1
        for base,direction in ((min(ms),-1),(max(ms),1)):
            y=A[(base+direction)%N]
            z=A[(base+2*direction)%N]
            step[x,y]=()
            step[x,z]=(y,)
    possible_units={(x,y) for (x,y),v in step.items()
                    if not v and (y,x) in step and not step[y,x]}
    h=len(sig)
    legs=set()
    for j in range(h):
        a=blocks[j][-1]
        b=blocks[j+1][0]
        u=blocks[j+h][-1]
        v=blocks[(j+h+1)%(2*h)][0]
        legs.update(((a,v),(v,a),(b,u),(u,b)))
    assert possible_units==legs|{p for p in step if diag(*p)}
    out["diagrams"]+=1
    for x,y in combinations(A,2):
        if (x,y) not in step or (y,x) not in step:
            continue
        forward,reverse=step[x,y],step[y,x]
        if ((forward and (x,forward[0]) not in possible_units) or
            (reverse and (y,reverse[0]) not in possible_units)):
            continue
        # Every possible active d-pair surviving the two necessary scans.
        slots=[(w,y) for w in forward]+[(w,x) for w in reverse]
        if not slots:
            assert (x,y) in legs or diag(x,y)
            continue
        if len(slots)==1:
            assert outer(*slots[0])
            out["one-slot"]+=1
        else:
            assert len(slots)==2 and not any(outer(*s) for s in slots)
            count=sum(w[0]==z[0] for w,z in slots)
            out[("regular","mixed","two-inward")[count]]+=1
            if count==2:
                assert x[0]==y[0] and abs(x[1]-y[1])==5
            if count==1:
                # The paired ordinary slot is at a terminal leaf.
                w,z=next(s for s in slots if s[0][0]!=s[1][0])
                assert w[1] in (0,lengths[w[0]])
                if lengths[z[0]]>=3:
                    out["mixed-other-path"]+=1


def profiles():
    out=Counter()
    for h,m in ((4,6),(5,3)):
        types=(1,)+tuple(t for j in range(2,m+1) for t in (j,-j))
        for sig in product(types,repeat=h):
            diagram(sig,out)
    for s,t in product((7,11,27,-7,-11,-27),repeat=2):
        diagram((s,t,2,-3),out)
    for key in ("diagrams","one-slot","regular","mixed","mixed-other-path","two-inward"):
        print(key,out[key])

def payments():
    tests=ambidextrous=0
    # Binary uses on d-windows. Rank-one and lower windows need no
    # ordinary d-neighbor charge from an interior support.
    for t in range(2,9):
        for sig in product((0,1),repeat=t-1):
            if any(x and y for x,y in zip(sig,sig[1:])):
                continue
            # window: -1 other rank, 0 no use at d, 1 left, 2 right, 3 both
            for word in product(range(-1,4),repeat=t-2):
                need=[0]*(t-1)
                double=False
                for j,b in enumerate(word):
                    if b<0:
                        continue
                    if b==3:
                        # L4 forbids sharing on the opposite support if a
                        # selected side is populated in the current window.
                        if sig[j] and j+1<len(word) and word[j+1] in (1,3):
                            break
                        if sig[j+1] and j>0 and word[j-1] in (2,3):
                            break
                    wt=2*(bool(b&1)+bool(b&2))-2
                    use=0
                    if sig[j] or sig[j+1]:
                        if b==3:
                            need[j+sig[j]]+=2
                            use=2
                            double=True
                    else:
                        for s in (0,1):
                            if b&(1<<s):
                                need[j+s]+=1
                                use+=1
                    assert wt<=use
                else:
                    assert all(val<=2 and not (val and flag)
                               for val,flag in zip(need,sig))
                    tests+=1
                    ambidextrous+=double
    print("window debit masks",tests,"with two-unit payment",ambidextrous)
    # Common ordinary-junction extra vacancy inequality. 'm' is number
    # of ordinary used slots, b counts d legs; a is active half cost;
    # mark=1 denotes a marked home junction. Every requesting end is
    # blocked. Use only the stated mandatory lower bounds for z.
    total=0
    for requests in (1,2):
        for m,b,a,mark in product(range(3),range(3),range(3),range(2)):
            if max(m,a)>2-requests or (a and mark):
                continue
            z=m+(a and m)
            if mark and b==2:
                z+=requests+m
            assert 8-2*m+z-2*(b+1+mark)-a>=requests
            total+=1
    print("home spare ledger masks",total)
    for j in range(14):
        h,l,c,e,i,v,gaps,a,b,f,q,s,u,chi=[int(k==j) for k in range(14)]
        n=2*h+l+c+e+i
        unit=c+e+3*(h-v)-gaps-a+f+q+s+u
        third=c-(h-v)+a+2*h+l+e+2*i+chi+b+(2*v-f-b-q)+(l-s-u-chi)
        assert unit+third==2*n-gaps
    print("coefficient checks",14)


if __name__=='__main__':
    fixtures()
    profiles()
    payments()
