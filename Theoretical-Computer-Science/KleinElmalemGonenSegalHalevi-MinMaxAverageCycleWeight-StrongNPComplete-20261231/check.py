"""Exact finite diagnostics for the constant-weight reduction. No optimizer needed."""
from itertools import product, permutations
from random import Random

def construct(clauses):
    # Literals positive/negative nonzero ints. Agents occurrence ids then dummies.
    groups={}; clause_agents=[]; signs={}
    for row in clauses:
        ids=[]
        for literal in row:
            i=len(signs); signs[i]=literal
            groups.setdefault(abs(literal),[]).append(i); ids.append(i)
        clause_agents.append(ids)
    n=len(signs)
    for vs in groups.values():
        if len(vs)==1: vs.append(n); n+=1
    h=n; N=n+1
    succ={i:vs[(k+1)%len(vs)] for vs in groups.values() for k,i in enumerate(vs)}
    V=[[1]*N for _ in range(N)]
    E=[[0 if i==j else 3 for j in range(N)] for i in range(N)]
    for i in range(n):
        V[i][i]=V[i][succ[i]]=V[i][h]=14
        E[h][i]=-53
    V[h][h]=57
    for ids in clause_agents:
        for k,i in enumerate(ids):
            j=ids[(k+1)%3]
            false_obj=j if signs[j]>0 else succ[j]
            V[i][false_obj]=5
            E[i][j]=-10
    def weight(A):
        return [[0 if i==j else V[i][A[j]]-V[i][A[i]]-E[i][j] for j in range(N)] for i in range(N)]
    def valid(A):
        return A[h]==h and all(A[i] in (i,succ[i]) for i in range(n))
    def assignment(t):
        A=list(range(N))
        for x,vs in groups.items():
            if t[x]:
                for i in vs:A[i]=succ[i]
        return tuple(A)
    return weight,valid,assignment,groups,h

def has_positive_cycle(W, num=0, den=1):
    # Check mean > num/den: longest distances from a free common source.
    n=len(W); d=[0]*n
    for _ in range(n):
        e=d[:]
        for i in range(n):
            for j in range(n):
                if i!=j: e[j]=max(e[j], d[i]+den*W[i][j]-num)
        if e==d: return False
        d=e
    return True

# Exhaust every allocation for one 3-variable clause (3 occurrence + 3 padding + h).
for signs in [(1,2,3),(1,-2,3)]:
    W,valid,assignment,groups,h=construct([signs])
    accepted=valid_count=invalid_count=0
    for a in permutations(range(h+1)):
        w=W(a)
        if valid(a):
            valid_count+=1
            unsat=all((a[i]!=i)==(signs[i]<0) for i in range(3))
            # Here own means false, successor means true.
            assert has_positive_cycle(w)==unsat
            if not unsat:
                assert not has_positive_cycle(w,-1,3)
                accepted+=1
        else:
            invalid_count+=1
            assert any(w[h][i]+w[i][h]>=3 for i in range(h))
            assert has_positive_cycle(w)
    assert valid_count==8 and accepted==7
    print('clause',signs,'all allocations',valid_count+invalid_count,'valid',valid_count,'accepted',accepted)

# Eight clauses with all sign patterns: known unsatisfiable. Every valid allocation checked.
clauses=[tuple((i+1)*s for i,s in enumerate(ss)) for ss in product([-1,1],repeat=3)]
w,valid,a,groups,h=construct(clauses)
for t in product([False,True],repeat=3):
    p=a(dict(zip(sorted(groups),t)))
    assert valid(p) and has_positive_cycle(w(p))
    W=w(p)
    assert any(sum(W[3*j+k][3*j+(k+1)%3] for k in range(3))==3 for j in range(8))
print('unsatisfiable 8-clause formula: every truth assignment has exact +1 clause cycle')

# Deterministic mixed multi-clause inputs and random invalid permutations.
rng=Random(726)
for _ in range(30):
    f=[tuple((i+1)*rng.choice([-1,1]) for i in rng.sample(range(5),3)) for _ in range(6)]
    w,valid,a,groups,h=construct(f)
    for t in product([False,True],repeat=len(groups)):
        val=dict(zip(sorted(groups),t)); p=a(val)
        assert valid(p)
        sat=all(any(val[abs(l)]==(l>0) for l in row) for row in f)
        assert has_positive_cycle(w(p)) != sat
        if sat: assert not has_positive_cycle(w(p),-1,3)
    for _ in range(40):
        p=list(range(h+1)); rng.shuffle(p); p=tuple(p)
        if not valid(p):
            W=w(p)
            assert any(W[h][i]+W[i][h]>=3 for i in range(h))
print('30 six-clause formulas: all valid allocations and 1200 invalid-permutation attempts checked')
print('PASS')
