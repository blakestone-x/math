"""Exact diagnostics; run with python3 -IB verify.py. No imports outside stdlib."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt

def norm(a):
    return a[0]**2 + a[1]**2

def sub(a,b):
    return (a[0]-b[0], a[1]-b[1])

def dist(a,b):
    return norm(sub(a,b))

def chain(a):
    s = []
    for p,q in zip(a,a[1:]):
        dx,dy = sub(q,p)
        assert dx>0 and abs(dy)<dx
        s.append(F(dy,dx))
    assert all(x>y for x,y in zip(s,s[1:]))

def energy(name,U,X,witness):
    # U contains the anchor chains; X contains all pins.
    k,m = len(U),len(X)
    M = m+sum(map(len,U))
    assert M==2*m and k**6<=M and m>=4*k
    for a in U:
        chain(a)
    assert max(y for a in U for x,y in a)<=min(y for x,y in X)
    P = sum(U,[])+X
    assert len(set(P))==M
    lab = {v:i+1 for i,v in enumerate(sorted({dist(p,q)
                        for p,q in combinations(P,2)}))}
    D = len(lab)
    occ = defaultdict(list)
    ties = 0
    for c,a in enumerate(U):
        lengths = [dist(p,q) for p,q in zip(a,a[1:])]
        for z,x in enumerate(X):
            R = [lab[dist(x,p)] for p in a]
            signs = [(b>u)-(b<u) for u,b in zip(R,R[1:])]
            assert signs==sorted(signs) and signs.count(0)<=1
            assert sum(abs(u-b) for u,b in zip(R,R[1:]))<=2*D
            for i,(r,s) in enumerate(zip(R,R[1:])):
                if r==s:
                    ties+=1
                    continue
                occ[r,s].append((z,c,i,lengths[i]))
    E = sum(len(v)**2 for v in occ.values())
    scale = 8*k*D
    wt = {f:max(0,scale-m*abs(f[0]-f[1])) for f in occ}
    assert 4*sum(wt[f]*len(v) for f,v in occ.items())>=scale*m*m
    assert 3*m*sum(z*z for z in wt.values())<=16*k*D*D*scale**2
    assert 256*k*D**2*E>=3*m**5
    Eeq = sum(sum(z*z for z in Counter(u[-1] for u in v).values())
              for v in occ.values())
    groups = defaultdict(list)
    for (r,s),v in occ.items():
        for (x,c,i,l),(y,d,j,h) in product(v,repeat=2):
            if l!=h:
                groups[x,y,c,d,r<s].append((i,j))
    assert E==Eeq+sum(map(len,groups.values()))
    L = isqrt(isqrt(M*k*k-1))+1
    assert (L-1)**4<M*k*k<=L**4
    charge = defaultdict(list)
    skipped = 0
    for (x,y,c,d,_),g in groups.items():
        g.sort()
        skipped+=1
        for (i,j),(p,q) in zip(g,g[1:]):
            assert i<p and j<q
            if max(p-i,q-j)>L:
                skipped+=1
                continue
            assert (p==i+1)==(q==j+1)
            charge[c,d,i,j,p,q].append((x,y))
    assert sum(map(len,charge.values()))+skipped==E-Eeq
    assert L*skipped<=m**2*(2*k*k*L+4*k*m)
    target = {}
    rich = 0
    for (c,d,i,j,p,q),v in charge.items():
        assert len(set(x for x,y in v))==len(set(y for x,y in v))==len(v)
        if len(v)>2*k:
            assert target.setdefault((c,d,i,j,p),q)==q
        if len(v)**2>=16*M:
            rich+=1
    if witness:
        assert rich>=2*(m//2-2)
        assert all(len(charge[0,1,i,i,i+1,i+1])>=m//2 for i in range(m//2-2))
    else:
        assert Eeq>m*(m-k) and ties>0
    print(name, 'D',D,'ties',ties,'equal',Eeq,'unequal',E-Eeq,
          'charged',E-Eeq-skipped,'rich',rich)

def ellipse(z,s):
    u = F(z,10000)
    return (s[0]*2*u/(1+u*u),s[1]*(1-u*u)/(1+u*u))

def swap(name,A,B,start):
    # Swapped radii on circles or on confocal ellipses.
    assert A[0]**2-B[0]**2==A[1]**2-B[1]**2>0
    arc = lambda z,s: [ellipse(z+i,s) for i in range(66)]
    a,b = arc(start,A),arc(start,B)
    x,y = arc(70,B),arc(70,A)
    chain(x+b)
    chain(y+a)
    for (p,q),(u,v) in product(zip(a,b),zip(x,y)):
        assert dist(u,p)==dist(v,q)
    energy(name,[a,b],x+y,True)

swap('circular',(F(11,10),)*2,(F(1),)*2,3600)
swap('nonscalar',(F(5,3),F(13,5)),(F(4,3),F(12,5)),2400)
# Translated anchor lists, with several pins on bisectors.
y = [(256*t+128,-(2*t+1)**2) for t in range(-20,20)]
p = [(t*256,5000-t*t) for t in range(-20,20)]
energy('ties',[y,[(x+256*100,v) for x,v in y]],
       p+[(x+256*100,v) for x,v in p],False)


def rotations():
    # Inverse normalizations w -> q**j*w + c in three translated caps.
    # For w=0 all three large fibers occur together. The cutoff 2*sqrt(t)
    # here is the counting split (8), not the higher concurrence threshold R.
    q = F(39999,40001), F(-400,40001)
    assert norm(q)==1
    mul = lambda z,w:(z[0]*w[0]-z[1]*w[1],z[1]*w[0]+z[0]*w[1])
    def divide(z,w):
        d = norm(w)
        return mul(z,(w[0]/d,-w[1]/d))
    C = [(0,0),(7,1),(0,12)]
    Q = [(F(1),F(0))]
    for j in range(24):
        Q.append(mul(Q[-1],q))
    chain([mul(w,(0,1)) for w in Q])
    T = list(product(Q[:-1],C))
    t = len(T)
    fibers = defaultdict(set)
    parallel = 0
    for i,j in combinations(range(t),2):
        (a,b),(c,d) = T[i],T[j]
        if a==c:
            parallel+=1
            continue
        w = divide(sub(d,b),sub(a,c))
        p = sub(mul(a,w),(-b[0],-b[1]))
        assert p==sub(mul(c,w),(-d[0],-d[1]))
        fibers[w,p].update([i,j])
    B = Counter()
    large = []
    for (w,p),v in fibers.items():
        B[w]+=len(v)*(len(v)-1)
        if len(v)**2>4*t:
            large.append(v)
    assert sum(B.values())+2*parallel==t*(t-1)
    assert B[0,0]==3*24*23
    assert len(large)==3 and 3*sum(map(len,large))<=4*t
    assert all(len(v&w)<=1 for v,w in combinations(large,2))
    print('rotation centers',len(B),'ordered nontranslations',sum(B.values()),
          'large fibers',*sorted(map(len,large)))

def arithmetic():
    # For a grid subset the rational squared-label span has dimension one
    # whenever a pair exists. Test all nonzero ordered translation vectors.
    grid = list(product(range(3), repeat=2))
    cnt = multi = 0
    for mask in range(1,1<<9):
        S = [grid[j] for j in range(9) if mask>>j&1]
        r = max(0,len({dist(a,b) for a,b in combinations(S,2)})-1)
        U = defaultdict(list)
        for a,b in product(S,repeat=2):
            if a!=b:
                U[sub(b,a)].append(a)
        labels = set()
        for t,pins in U.items():
            cnt+=1
            assert len(pins)<=2*(4*r+1)**2
            for x,y in combinations(pins,2):
                multi+=1
                v = sub(x,y)
                R = Counter([norm(sub(v,t)),norm(sub(v,(-t[0],-t[1])))])
                R[norm(v)]-=2
                R[norm(t)]-=2
                assert R[norm(v)]<0 and R[norm(t)]<0
                assert sum(x*w for x,w in R.items())==0
                labels.update(x for x,w in R.items() if w and x)
        assert len(labels)<=4*r
    print('translation domains',cnt,'two-point tests',multi)

def polygons():
    cnt = [0]*5
    for h in range(5,15):
        for bits in range(1<<h):
            A = [i for i in range(h) if bits>>i&1]
            if 2*len(A)<=h:
                continue
            chords = Counter(min(y-x,h-y+x) for x,y in combinations(A,2))
            assert sorted(chords)==list(range(1,1+h//2))
            for e in [0,1]:
                n = len(A)+e
                pop = chords.copy()
                if e:
                    pop[h//6 if h%6==0 else -1]+=len(A)
                assert len(pop)==h//2+e*(h%6!=0)
                flag = [not e and h==n,not e and h%2==1 and n==h-1,
                        e and h%2==1 and n==h+1,
                        e and h%6==0 and n>=h]
                assert sum(flag)==(n>=2*len(pop))
                if any(flag):
                    assert (max(pop.values())>n)==bool(flag[-1])
                cnt[1+flag.index(True) if any(flag) else 0]+=1
    print('polygon counts outside and in families 1..4:',*cnt)

def constants():
    # Both exponent and coefficient comparisons, no floating operations.
    assert 128**5>=40**6
    assert F(2)+F(28,3)+F(3,2)<=13 and F(3,2)**2>2
    assert 4*13<8**2 and 4*F(4,3)<3**2
    assert 2*F(4,3)**2+1<5 and F(16*4,9)<8
    assert 6+8+8+8+4==34 and 34+8<=48
    assert 162<6**3 and 48+4+2*6==64 and 128-64>=13
    assert F(3,4)+F(1,2)*F(1,6)==F(5,6)==F(1,6)+F(2,3)
    assert F(3,2)*F(1,6)==F(1,4)
    print('coefficient checks OK')

rotations()
arithmetic()
polygons()
constants()
