#!/usr/bin/env python3
from itertools import product
S=list(product((-1,1),range(3)))
def canon(w): return min(w[i:]+w[:i] for i in range(len(w)))
R=set(); trials=0; cyc=0
for delta,c,d in product((-1,1),(-2,0,2),range(-4,9)):
    for a,b in product(S,repeat=2):
        initial=(a,b); state=initial; seen=[] 
        while state not in seen:
            seen.append(state)
            (s0,h0),(s1,h1)=state
            s2=c-2*h1-delta*s0
            if s2 not in (-1,1):break
            h2=s2*(d-h1*h1-delta*s0*h0)
            if h2 not in range(3):break
            state=((s1,h1),(s2,h2))
        else:
            if state==initial:
                w=tuple(a for a,b in seen)
                if any(h==0 for s,h in w):
                    R.add((delta,c,d,canon(w)))
                    cyc+=1
        trials+=1
assert len(R)==10
for row in sorted(R):print(row)
print("PASS",trials,"independent state walks;",cyc,"start-anchored cyclic walks;",len(R),"rotation classes")
