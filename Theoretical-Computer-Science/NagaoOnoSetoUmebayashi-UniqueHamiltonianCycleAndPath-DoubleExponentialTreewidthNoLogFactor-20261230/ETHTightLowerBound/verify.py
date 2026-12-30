"""Local truth tables and exact compact baseline/challenge clue checks.
Does not reconstruct source Hamiltonian graph gadgets.
"""
from itertools import product
from random import Random
bits=(0,1)
for A,B in product(bits,repeat=2):
    sol=[q for q in product(bits,repeat=4) if q[2]+q[3]==A and q[0]+q[1]==1-A and q[1]+q[3]==B and q[0]+q[2]==1-B]
    assert len(sol)==1 and sol[0][2*A+B]==1
for r in bits:
    sol=[(u,v) for u,v in product(bits,repeat=2) if r+u+v==1 and 1-r+1-u+v==1 and 1-r+u+1-v==1]
    assert sol==([(0,0)] if r else [])
private={x:[q for q in product(bits,repeat=4) if q[0]+q[1]+x==1 and q[2]+q[3]+1-x==1] for x in bits}
assert all(len(v)==2 for v in private.values())
print('Exact local truth tables: 4 input gates, 2 output constraints, 2 private-state groups.')
rng=Random(15465); cases=clues=0
for n in (1,2,3):
    # For every chosen original assignment, retain one baseline and one
    # challenge per falsified clause; auxiliaries have unique extensions.
    for _ in range(100):
        f=[]
        for j in range(rng.randrange(1,7)):
            f.append([(i,rng.randrange(2)) for i in rng.sample(range(n),rng.randrange(1,n+1))])
        M=1<<(len(f)-1).bit_length()
        f=(f*((M+len(f)-1)//len(f)))[:M]
        states=[]; sat=False
        for x in product(bits,repeat=n):
            bad=sum(not any(x[i]==v for i,v in clause) for clause in f)
            sat|=bad==0
            states.extend((p,1+bad) for p in product(*(private[b] for b in x)))
        found=False
        # By the private-state switching argument all successful budgets
        # have exactly one clue in every private group and none elsewhere.
        for C in product(tuple(product(range(4),bits)),repeat=n):
            surviving=sum(mult for p,mult in states if all(p[i][j]==v for i,(j,v) in enumerate(C)))
            found|=surviving==1; clues+=1
        assert found==sat; cases+=1
print('Exact compact clue-budget cases:',cases,'clue sets:',clues)
