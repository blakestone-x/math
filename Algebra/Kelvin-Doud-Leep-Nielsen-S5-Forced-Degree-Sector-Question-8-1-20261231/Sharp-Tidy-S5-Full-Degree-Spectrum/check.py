# Exact finite checks supplementary to the analytical tidy degree-spectrum proof.
from itertools import permutations, product
from collections import Counter, deque

S5=tuple(permutations(range(5)))
one=tuple(range(5))
def mul(a,b): return tuple(a[b[i]] for i in range(5))
def closure(gens):
    seen={one}; q=[one]
    for x in q:
        for g in gens:
            y=mul(x,g)
            if y not in seen:
                seen.add(y);q.append(y)
    return frozenset(seen)
# Enumerate all subgroups by adjoining a generator. Every subgroup admits
# some generating list, so this breadth-first traversal is exhaustive.
start=frozenset({one})
known={start:()}
queue=deque([start])
while queue:
    H=queue.popleft()
    gens=known[H]
    for x in S5:
        if x in H: continue
        K=closure(gens+(x,))
        if K not in known:
            known[K]=gens+(x,)
            queue.append(K)
assert len(known)==156
def parity(p):
    return sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2
A5=frozenset(p for p in S5 if not parity(p))
def smooth(n,P):
    for p in P:
        while n%p==0: n//=p
    return n==1
smooth23=[H for H in known if smooth(120//len(H),(2,3))]
assert set(len(H) for H in smooth23)=={5,10,20,60,120}
for H in smooth23:
    if len(H)>=60: assert H==A5 or len(H)==120
    else:
        # exactly one Sylow5 subgroup, hence H is contained in its normalizer
        c5s=[K for K in known if len(K)==5 and K<=H]
        assert len(c5s)==1
        C=c5s[0]
        assert all(mul(mul(h,c),tuple(h.index(i) for i in range(5))) in C
                   for h in H for c in C)
        assert (120//len(H))%6==0
pure5=[H for H in known if smooth(120//len(H),(5,))]
assert set(len(H) for H in pure5)=={24,120}
assert all(any(all(h[i]==i for h in H) for i in range(5))
           for H in pure5 if len(H)==24)
# D8 natural augmentation lines and wedge.
r=(1,2,3,0,4);s=(0,3,2,1,4)
D8=closure((r,s));assert len(D8)==8
def act(h,v,p):
    w=[0]*5
    for i,j in enumerate(h):w[j]=v[i]%p
    return tuple(w)
u0=(1,1,1,1,2);u1=(1,2,1,2,0)
assert sum(u0)%3==sum(u1)%3==0
assert all(act(h,u0,3)==u0 and act(h,u1,3) in {u1,tuple(-x%3 for x in u1)} for h in D8)
assert any((u0[i]*u1[j]-u0[j]*u1[i])%3 for i in range(5) for j in range(i+1,5))
# A4 Klein-four characters: represent V4 as F2^2 and C3 matrix as
# (x,y) -> (y,x+y); dual action permutes nonzero chars transitively.
chars=((1,0),(0,1),(1,1))
def cact(pair):
    a,b=pair
    return (b,(a+b)%2)
assert {chars[0],cact(chars[0]),cact(cact(chars[0]))}==set(chars)
# Odd-dimensional intertwiner square determinant implication in F5.
squares={1,4}
for d,lam in product((1,3,5),range(1,5)):
    assert (pow(lam,d,5) in squares)==(lam in squares)
# Exactly the even mixed-five gaps left by the source A5 theorem.
missing=[]
for a,b,c in product(range(1,7),range(7),range(1,7)):
    prior=a>=2 or a==1 and (b>=1 or c not in (2,3))
    if not prior: missing.append(2**a*3**b*5**c)
assert sorted(missing)==[50,250]
print('PASS all S5 subgroups:',len(known),'order counts',dict(sorted(Counter(map(len,known)).items())))
print('PASS 2,3-smooth index subgroup orders:',sorted(set(map(len,smooth23))))
print('PASS 5-power index subgroup orders:',sorted(set(map(len,pure5))))
print('PASS D8 lines, A4 Klein-four characters, F5 odd intertwiner determinant')
print('PASS exact even mixed-five gaps from prior A5:',sorted(missing))

