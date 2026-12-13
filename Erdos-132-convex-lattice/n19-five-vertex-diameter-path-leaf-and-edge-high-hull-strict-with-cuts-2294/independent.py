"""Independent reconstruction for 2294. Only the Python standard library."""
import itertools as it
from collections import Counter
from fractions import Fraction as F
assert __debug__
V='01234567'
def pair(x,y): return ''.join(sorted((x,y)))
def allpairs(Z): return {pair(x,y) for x,y in it.combinations(Z,2)}
def intersect(p,q,w):
    # chord crossing in a cyclic word by which points of q lie on (p[0],p[1])
    if set(p) & set(q): return True
    t=w[w.index(p[0]):]+w[:w.index(p[0])]
    return len(set(t[1:t.index(p[1])]) & set(q))==1
def needed(p,q,w):
    # two non-crossing segments; the two cross diagonals
    return {a for a in allpairs(p+q) if any(
        not set(a)&set(b) and intersect(a,b,w) for b in allpairs(p+q))}
def orbit(C,D):
    accepted=[]
    for p in it.permutations(V[1:]):
        w='0'+''.join(p)
        if all(intersect(u,v,w) for u,v in it.combinations(D,2)):
            accepted.append(w)
    def canonical(w):
        # Minimize relabeled diameter-diagram code over rotations and reflection
        return min(tuple(sorted(pair(str(t.index(x)),str(t.index(y))) for x,y in D))
                   for u in [w,w[::-1]] for j in range(8) for t in [u[j:]+u[:j]])
    assert {canonical(w) for w in accepted}=={canonical(V)}
    print(C,'crossing orders',len(accepted))
def setup(C,D,hid):
    orbit(C,D)
    N={a:{v for v in V if pair(a,v) in D} for a in V}
    fan,=[a for a in N if len(N[a])==3]
    assert [b for b in V[int(fan):]+V[:int(fan)] if b in N[fan]][1]==hid
    marks={e for e in allpairs(V)-D if all(intersect(e,d,V) or
                                          needed(e,d,V)<=D for d in D)}
    W=V.replace(hid,'')
    gaps={pair(W[j-1],W[j]) for j in range(len(W))}
    seams={e for e in gaps if N[e[0]] & N[e[1]]}
    assert not (gaps & (D|marks)) and len(seams)==3
    jumps={}
    # insert two new cut symbols and recover actual arms by separation
    for x,y in it.combinations(range(8),2):
        w=V[:x+1]+'a'+V[x+1:y+1]+'b'+V[y+1:]
        if not all(intersect('ab',d,w) for d in D):continue
        a,b=(pair(V[k],V[(k+1)%8]) for k in [x,y])
        for v,opp in [('a',b),('b',a)]:
            assert set(opp)=={z for z in V if all(intersect(z+v,d,w) for d in D)}
        jumps[(a,b)]={e for e in marks if not intersect('ab',e,w)}
    assert len(jumps)==2 and set().union(*jumps)==gaps-seams
    assert all(len(l)==2 for l in jumps.values()) and len(set.union(*jumps.values()))==4
    print(C,'marks',sorted(marks),'seams',sorted(seams),'occupied legs',
          [(A,sorted(B)) for A,B in jumps.items()])
    for occupied,vacant in it.permutations(jumps):
        for a in occupied:
            applicable=set()
            for choice in it.combinations(V,6):
                for u in [choice,choice[::-1]]:
                    for shift in range(6):
                        U,P,K,F,Q,T=w=u[shift:]+u[:shift]
                        if not {pair(U,F),pair(P,Q),pair(K,T)}<=D: continue
                        if {pair(U,P),pair(F,Q),pair(P,K)} != {a,*vacant}:continue
                        if {pair(U,Q),pair(P,F)}==jumps[vacant]:
                            applicable.add(''.join(w))
            assert applicable
            print(' ',occupied,'support',a,'local',sorted(applicable))
    return marks,jumps

def counts(C):
    e=int(C=='S')
    pre=set();final=set()
    # Work directly with unit and minimum counts, including inactive sites.
    for i in range(10):
        b=11-i
        for r in (1,2):
          for c in range(2*r,b+1):
           for a in range(7-2*r):
            for arms in range(4*r+1):
             for ncut in range(r,c-r+1):
              for s,o in it.product(range(4),range(5-2*r)):
                if s+o>b-c: continue
                if a+arms+ncut+(b-c)+s+o<20: continue
                assert i<=3
                for k in range(1,b+1):
                 for q in range(1+min(8,b-c-o)):
                  if q+b-k+3*i+(i==3)+e<20:continue
                  assert q>0 and i>=1
                  pre.add((i,r,c,k,q,s,o))
                  if c==o==2:
                      assert arms>=3 and a>=3
                      continue
                  if C=='C':
                      # 4 pairwise disjoint diameters: at least q-4 full.
                      # If k=1, every cut needs an 8-slot jump outside these.
                      if k==1:
                          possible=set(range(b-7))|set(range(7,b))
                          if len(possible)<2*(q-4): continue
                          if not any(y-x>=8 and len(possible-{x,y})>=2*(q-4)
                               for x,y in it.combinations(range(b),2)):continue
                  elif s==3 and a==6-2*r:continue
                  final.add((i,r,c,k,q,s,o,a,arms,ncut))
    print(C,'initial coarse rows',len(pre),'after cut and shape',sorted(final))
    return final

C=set('04 14 15 16 26 37'.split())
S=set('05 15 25 26 36 47'.split())
setup('C',C,'5')
M,J=setup('S',S,'1')
assert not counts('C')
assert counts('S')=={(1,1,2,1,7,2,1,4,4,1),(1,1,2,1,7,3,1,3,4,1)}
assert 159*327>228**2 and F(1325-228,1568)**2<F(1,2)
for x in [7*2*F(3,25),8*2*F(3,28)]: assert x*x<3
assert 16*3<49

# Assign seven matched labels IN ORDER along the path, with the last omitted.
# Three holes represent the two ordered cut sites and a vacant-jump junction.
masks=[]
for first,other in it.permutations(J):
    for g in other:
        for piv,miss in [('25',''),('26',''),('256','16'),('256','35')]:
            masks.append((first+(g,),piv,miss,M-J[first]-{miss}))
hist=Counter(); hist2=Counter()
slots=[]
for a,b in it.combinations(range(10),2):
    if b-a<6: continue
    for z in range(10):
        if z in (a,b):continue
        H=(a,b,z); slots.append((H,tuple(j for j in range(10) if j not in H)))
for w in it.permutations(V):
    omitted=w[-1]
    if omitted=='2':continue
    # Two consecutive matched letters that are at diameter can never be
    # separated by five steps, since the three holes supply at most three.
    if any(pair(x,y) in S for x,y in zip(w[:6],w[1:7])):continue
    dchecks=[(w.index(x),w.index(y)) for x,y in S if omitted not in (x,y)]
    for H,pos in slots:
        if not all(abs(pos[a]-pos[b])>=5 for a,b in dchecks):continue
        p=dict(zip(w,pos))
        for j,(supports,pivot,miss,marks) in enumerate(masks):
            if omitted in pivot:continue
            if any(abs(p[x]-t)<5 for gap,t in zip(supports,H) for x in gap if x in p):continue
            if any(abs(p[x]-p[y])<4 for x,y in marks if x in p and y in p):continue
            hist[j]+=1
            dist=abs(p['0']-p['1']) if omitted not in '01' else 10
            hist2[dist]+=1
assert len(masks)==16 and sum(hist.values())==166 and not hist2[9] and not hist2[10]
print('masks',len(masks),'counts',[hist[j] for j in range(16)],
      'total',sum(hist.values()),'sibling separations',sorted(hist2.items()))
