"""Directly enumerate all cuts and solve each alternating limit by elimination."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product

if not __debug__:
    raise RuntimeError("Use Python without -O")


def cuts(n):
    def weight(z):
        return sum(min(n[i],n[j]) for i in range(5) for j in range(i)
                   if z[i] != z[j])
    costs = {(0,1)+z:weight((0,1)+z) for z in product(range(2),repeat=3)}
    cap = max(costs.values())
    assert cap == sum(sum(k>=level for k in n)**2//4
                      for level in range(1,max(n)+1))
    return {z for z,c in costs.items() if c==cap}


def solve(A,B,s):
    rho = F(A,B)
    u,v,w = -s, s*rho/2, s*(1+rho)
    # Four limiting equations in X,Y,Z and the adjustable B load.
    mat = [[1,0,-1,0,A],[u,0,-w,0,0],[0,1,1,-1,0],[0,v,w,0,0]]
    # Keep B fixed at its design value and independently solve the two
    # particle equations and the moment equation at the regular probe.
    def rowsolve(rows):
        rows = [list(map(F,r)) for r in rows]
        for i in range(len(rows)):
            j = next(k for k in range(i,len(rows)) if rows[k][i])
            rows[i],rows[j] = rows[j],rows[i]
            rows[i] = [z/rows[i][i] for z in rows[i]]
            for j in range(len(rows)):
                if i != j:
                    rows[j] = [x-rows[j][i]*y for x,y in zip(rows[j],rows[i])]
        return [r[-1] for r in rows]
    x,y,z = rowsolve([r[:3]+[r[-1]-B*r[3]] for r in mat[:3]])
    assert x>0 and y>0>z and v*y+w*z==0
    assert (x,y,z,B)==tuple(rowsolve(mat))
    assert x==A+z and y==B-z and z==-A/(2+rho)
    return x,y,z


def check(n):
    opt = cuts(n)
    pairs = [(a,b) for a in opt for b in opt
             if sum(a)==2 and sum(b)==3 and all(i<=j for i,j in zip(a,b))]
    assert bool(pairs)==(n[2]<=min(n[:2]) or n[0]==n[1])
    for a,b in pairs:
        k = next(i for i in range(2,5) if a[i]!=b[i])
        for side,phase in enumerate((a,b)):
            i, = (i for i in range(2,5) if i!=k and a[i]==side)
            A = sum(min(n[i],n[j]) for p in (a,b) for j in range(5)
                    if p[j]!=side)
            B = sum(min(n[k],n[j]) for j in range(5) if phase[j]!=side)
            values = solve(A,B,1-2*side)
            if max(n)==1:
                assert values==(F(35,9),F(28,9),-F(10,9))
    return len(pairs)


def damping():
    for start in (2,4):
        for power in (0,1):
            assert sum(sign*((start+F(i+1,4))**(power+1)
                             -(start+F(i,4))**(power+1))/(power+1)
                       for i,sign in enumerate((1,-1,-1,1)))==0


if __name__=="__main__":
    r = range(1,9)
    counts = [check(leads+probes) for leads in product(r,repeat=2)
              for probes in combinations_with_replacement(r,3)]
    print('mode lists',len(counts),'with alternation',sum(bool(x) for x in counts))
    print('alternating pairs',sum(counts),'group solves',2*sum(counts))
    damping()
    print('transition moments 4 exact zeros')
