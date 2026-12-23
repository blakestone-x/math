#!/usr/bin/env python3
"""Exact ordinary two-heap regression for the nonnegative NOR embedding.
The toy radius-two CA spreads ones by OR of the five radius-two neighbor bits.
All moves decrease x strictly and y by either zero or one. Ordinary negative
coordinates are absent; no externally-supplied boundary is used.
"""
R=527
C=(0,1,4)
labels=("Z","I","J","H","A","V","T","Q","B","state","Y")
D=dict(zip(labels,(10,18,34,53,76,104,130,166,240,338,378)))
active=set(C)|set(D.values())
diff=[(a-b)%R for a in active for b in active if a!=b]
assert len(diff)==len(set(diff))==182
protected={0}|set(diff)
F=set()
for r in set(range(R))-active:
    f=next(r-c for c in C if c<r and r-c not in protected)
    F.add((f,0))
assert all((f+c)%R not in active for f,_ in F for c in C)

def rules(seed,variant):
    # Input tuples: source type, horizontal cell lag, time row lag.
    wires={
     "Z":[(0,0,0)],
     "I":[(0,1,0)],
     "J":[(0,0,1)],
     "H":[("Z",0,0)]+[("I",j,0) for j in sorted(seed)],
     "A":[("state",h,1) for h in (1,2,3,4,5)],
     "V":[("J",0,0)],
     "T":[("V",0,0),("H",0,0)],
     "Q":[("J",0,0),("A",0,0)],
     "B":[("T",0,0),("Q",0,0)],
     "state":[("B",0,0)],
     "Y":[("Z",0,0)]+([("state",0,0)] if variant else [])
    }
    taps=set();expected={}
    for name,edges in wires.items():
        d=D[name];expected[d]=set()
        for src,l,t in edges:
            u=src if isinstance(src,int) else D[src]
            s=(l*R+d-u,t)
            assert d!=u and s[0]>0 and s[1] in (0,1)
            assert s not in taps
            taps.add(s);expected[d].add((u,s))
    assert not (F&taps)
    S=F|taps
    # Check exactly WHICH active predecessor is reached by each entire vector.
    for d in active:
        got={((d-a)%R,(a,b)) for a,b in S if (d-a)%R in active}
        assert got==expected.get(d,set())
    return sorted(S)

def ordinary(S,X,Y):
    # Compute in increasing x. All moves strictly increase x from an old
    # losing position to each later position thereby made winning.
    block=[bytearray(X) for _ in range(Y)]
    out=[bytearray(X) for _ in range(Y)]
    for x in range(X):
        for y in range(Y):
            if not block[y][x]:
                out[y][x]=1
                for a,b in S:
                    if x+a<X and y+b<Y:
                        block[y+b][x+a]=1
    return out

def supports(seed,rows):
    S=[set(seed)]
    for _ in range(1,rows):
        S.append({j+k for j in S[-1] for k in (-2,-1,0,1,2)})
    return S

def expected_cell(i,t,seed,S,variant):
    j=i-3*t
    prev=int(t>0 and any(j+k in S[t-1] for k in (-2,-1,0,1,2)))
    I=int(i==0);J=int(t==0)
    H=int(i not in seed);A=1-prev;V=1-J
    T=J*(1-H);Q=(1-J)*(1-A)
    out=int(j in S[t])
    assert out==int(T or Q)
    word=bytearray(R)
    for c in C:word[c]=1
    for lab,bit in zip(labels,(0,I,J,H,A,V,T,Q,1-out,out,1-out if variant else 1)):
        word[D[lab]]=bit
    return word

tot=states=cases=0
for seed in (set(),{0},{1,3},{2,5},{0,2,4,7}):
    rows=9
    cells=5*rows+max(seed|{0})+4
    S=supports(seed,rows)
    rules0=rules(seed,False);rules1=rules(seed,True)
    assert set(rules1)-set(rules0)=={(D["Y"]-D["state"],0)}
    assert not set(rules0)-set(rules1)
    out0=ordinary(rules0,R*cells,rows)
    out1=ordinary(rules1,R*cells,rows)
    changed=0
    for t in range(rows):
        for i in range(cells):
            p0=out0[t][i*R:(i+1)*R]
            p1=out1[t][i*R:(i+1)*R]
            assert p0==expected_cell(i,t,seed,S,False),(t,i,seed)
            assert p1==expected_cell(i,t,seed,S,True),(t,i,seed)
            diff=[r for r,(a,b) in enumerate(zip(p0,p1)) if a!=b]
            exp=[D["Y"]] if i-3*t in S[t] else []
            assert diff==exp
            changed+=len(diff)
            states+=1
    assert bool(changed)==bool(seed)
    tot+=2*rows*cells*R;cases+=1
    print("seed",sorted(seed),"rows",rows,"cells",cells,"moves",len(rules0),len(rules1),"changed Y positions",changed)
print("CA cell checks",states,"ordinary board outcomes",tot,"initial seed cases",cases)
print("RADIUS TWO PLANAR NONNEGATIVE SIMULATION EXACT PASS")

# Independent support-envelope check of the permanent erasure wave:
# test maximal-radius-one activity, which overcounts any quiescent ordinary CA.
tests=steps=0
for B in range(1,13):
    for j0 in range(-B,B+1):
        active=set(range(-B,B+1))-{j0}
        erase={j0}
        for t in range(B+abs(j0)+4):
            assert erase==set(range(j0-2*t,j0+2*t+1))
            assert active <= set(range(-B-t,B+t+1))
            if t>=B+abs(j0):assert not active
            erase={j+h for j in erase for h in (-2,-1,0,1,2)}
            active={j+h for j in active for h in (-1,0,1)}-erase
            steps+=1
        tests+=1
print("erasure envelope tests",tests,"steps",steps)
print("RADIUS TWO ERASURE ENVELOPE EXACT PASS")

