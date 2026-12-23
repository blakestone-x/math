import itertools,random
def build(n,clauses,M):
    intervals=[[],[]]
    def client(a,b):
        assert a[1]-a[0]==b[1]-b[0]
        intervals[0].append(a);intervals[1].append(b)
    sat=(0,1)
    for _ in range(2*M):client(sat,sat)
    occs={(v,s):[] for v in range(n) for s in [1,-1]}
    for ci,c in enumerate(clauses):
        for j,(v,s) in enumerate(c):occs[v,s].append((ci,j))
    A=B=1;centers={};locs={};clauseslots=[]
    for v in range(n):
        lens={s:max(1,len(occs[v,s])) for s in [1,-1]}
        for s in [1,-1]:
            t=lens[s];client((A,A+t),(B,B+t));centers[v,s]=len(intervals[0])-1
            for j,o in enumerate(occs[v,s]):locs[o]=(B+j,B+j+1)
            B+=t
        for _ in range(M-1):client((A,A+1),sat)
        A+=max(lens.values())
    for c in clauses:
        clauseslots.append((A,A+1));A+=1
    for ci,c in enumerate(clauses):
        for j,_ in enumerate(c):
            client(clauseslots[ci],locs[ci,j])
            for _ in range(M-1):client(sat,locs[ci,j])
        for _ in range(M-2):client(clauseslots[ci],sat)
    return intervals
def solver(intervals,M):
    n=len(intervals[0]);constraints=[]
    for d,row in enumerate(intervals):
        for t in sorted(set(b for a,b in row)):
            c=tuple(i for i,(a,b) in enumerate(row) if a<t<=b)
            if len(c)>M:constraints.append((d,c))
    def recurse(vals):
        while True:
            ch=False
            for d,c in constraints:
                hit=sum(vals[v]==d for v in c)
                if hit>M:return False
                if hit==M:
                    for v in c:
                        if vals[v]<0:vals[v]=1-d;ch=True
            if not ch:break
        if -1 not in vals:return True
        # First try saturation clients; then branch in constructed order.
        j=vals.index(-1)
        for d in (0,1):
            cc=vals.copy();cc[j]=d
            if recurse(cc):return True
        return False
    return recurse([-1]*n)
def sat(n,clauses):
    return any(all(any(bool(x[v])==(s==1) for v,s in c) for c in clauses) for x in itertools.product([0,1],repeat=n))
rng=random.Random(240703987)
tests=unsat=balanced=0
cases=[]
for _ in range(100):
    n=rng.randint(3,5);clauses=[]
    for _ in range(rng.randint(1,12)):
        clauses.append([(v,rng.choice([1,-1])) for v in rng.sample(range(n),3)])
    cases.append((n,clauses))
# Distinct clauses not required by the gadget. Test all eight sign patterns, and each single deletion.
allclauses=[list(zip(range(3),sgn)) for sgn in itertools.product([1,-1],repeat=3)]
cases += [(3,allclauses)]+[(3,[c for j,c in enumerate(allclauses) if j!=i]) for i in range(8)]
# Exactly twice each sign and three distinct variables per clause, using random partitions.
while balanced<40:
    n=6
    arr=[(v,s) for v in range(n) for s in [1,-1] for _ in range(2)]
    rng.shuffle(arr);clauses=[arr[j:j+3] for j in range(0,len(arr),3)]
    if not all(len({v for v,s in c})==3 for c in clauses):continue
    cases.append((n,clauses));balanced+=1
for n,c in cases:
    ans=sat(n,c)
    for M in (2,3):
        intervals=build(n,c,M)
        assert solver(intervals,M)==ans,(n,c,M)
        tests+=1;unsat+=not ans
print(dict(formulas=len(cases),balanced_2_2=balanced,checks=tests,infeasible=unsat))