"""Independent compact parent-catalog check for the one-sixteenth Q2 proof.
Reads the exact ROWS data in the archived 0120 verifier by AST literal parsing;
never executes that verifier. All new arithmetic decisions are integer.
Usage: python3 this.py riis-p16-independent-parent-extension-checker-games-0120.py
"""
import ast, json, sys
node=next(n for n in ast.parse(open(sys.argv[1]).read()).body
          if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name)
          and n.targets[0].id=="ROWS")
rows=json.loads(ast.literal_eval(node.value.args[0]))
D=15**102
def h(c):
    z,o=c; return 16**(z+o)*15**(102-z)
def raw_bound_ok(V,S,z,o):
    O=max(o,4); Z=max(z,1,16-O); n=Z+O
    return (16**n<2**56*15**Z and V*16**n<=2*n*15**Z*S)
def admissible(A,C):
    Z,O=C; z,o=A[0]; N=Z+O; n=z+o
    if N<=n or Z<z or O<o:return False
    d=N-n
    if d>=n:return Z>=2*z and O>=2*o
    dz,do=Z-z,O-o
    if not(dz and do):return False
    k,r=divmod(N,d)
    rz,ro=Z-k*dz,O-k*do
    if not(0<=rz<=dz and 0<=ro<=do):return False
    majors=tuple((Z-i*dz,O-i*do) for i in range(1,k))
    if majors!=tuple(c for c in A if sum(c)>=d):return False
    return not r or (rz,ro) in A

count=0;gates=0
for AA,BB,CC in rows:
    A=tuple(map(tuple,AA)); B=tuple(map(tuple,BB)); Cs=set(map(tuple,CC))
    assert A and B and A[0]!=B[0]
    common=set(A)&set(B)
    assert all(o==0 for z,o in common)
    t=max([z for z,o in common]+[0])
    ma=sum(map(h,A)); mb=sum(map(h,B)); ja=sum(sum(c)*h(c) for c in A); jb=sum(sum(c)*h(c) for c in B)
    diff={}
    for c in A:diff[sum(c)]=diff.get(sum(c),0)-h(c)
    for c in B:diff[sum(c)]=diff.get(sum(c),0)+h(c)
    V=abs(mb-ma);S=sum(map(abs,diff.values()))
    assert V and S
    # Any common parent contains both top profiles. Bound monotonicity
    # excludes z>=103 and o>=6 by these two exact boundary checks.
    assert not raw_bound_ok(V,S,103,1)
    assert not raw_bound_ok(V,S,max(A[0][0],B[0][0]),6)
    got={(z,o) for z in range(103) for o in range(6)
         if raw_bound_ok(V,S,z,o) and admissible(A,(z,o)) and admissible(B,(z,o))}
    assert got==Cs
    for z,o in got:
        # For any further common parent X, X>= (2z-t,2o).
        assert not raw_bound_ok(V,S,2*z-t,2*o)
        count+=1
        n=z+o;H=h((z,o))
        if z>=1 and o>=4 and n>=16 and H<2**56*D and V*H<=2*n*D*S:
            a,b=ma+H,mb+H;JA,JB=ja+n*H,jb+n*H
            X=(b-a)*a*b+D*(JB*a-JA*b)
            assert 25*n*n*D*D*S*a*b<abs(X)*H*H
            gates+=1
assert (len(rows),count,gates)==(36,1980,594)
print("PASS compact parent cutoff and no-extension proof: 36 rows, 1980 immediate parents, 594 exact rank gates")

