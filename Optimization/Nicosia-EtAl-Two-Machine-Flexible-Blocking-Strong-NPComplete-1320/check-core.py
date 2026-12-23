import itertools,random
rng=random.Random(1320)
def match(x,y,z,B):
    return any(all(a+b+c==B for a,b,c in zip(x,yy,zz)) for yy in itertools.permutations(y) for zz in itertools.permutations(z))
def jobs(x,y,z,B):
    S=[[a for a in sorted(set(x)) if B-a-c in y] for c in z]
    if sum(x+y+z)!=len(x)*B or any(not s for s in S) or max(x+y+z)>=B:return None
    # Direct operations and legal split recomputation, not formulas for modes.
    ops=[[1,2+a] for a in x]+[[B+2+b,1] for b in y]+[[2+s[0]]+[u-v for v,u in zip(s,s[1:])]+[2*B+2-c-s[-1]] for c,s in zip(z,S)]
    modes=[[(sum(o[:i]),sum(o[i:])) for i in range(1,len(o))] for o in ops]
    L=sum(map(sum,ops))
    assert L%2==0
    return modes,L//2+1
def schedule(modes,K):
    for assignment in itertools.product(*modes):
        for perm in itertools.permutations(assignment):
            t=perm[0][0]
            for (_,b),(a,_) in zip(perm,perm[1:]):
                t=max(t+b,t+a)
            if t+perm[-1][1]<=K:return True
    return False
num=yes=0
for n in (1,2):
    for tr in range(500):
        B=rng.randrange(4,13)
        if tr%2:
            xx=[]; yy=[]; zz=[]
            for _ in range(n):
                a=rng.randrange(1,B-1); b=rng.randrange(1,B-a)
                xx.append(a);yy.append(b);zz.append(B-a-b)
            rng.shuffle(yy);rng.shuffle(zz)
        else:
            xx=[rng.randrange(1,B) for _ in range(n)];yy=[rng.randrange(1,B) for _ in range(n)]
            zz=[rng.randrange(1,B) for _ in range(n-1)]
            zz.append(n*B-sum(xx+yy+zz))
            if not 1<=zz[-1]<B:continue
        expected=match(xx,yy,zz,B)
        J=jobs(xx,yy,zz,B)
        actual=bool(J and schedule(*J))
        assert expected==actual,(xx,yy,zz,B,expected,actual)
        num+=1;yes+=expected
print("PASS",num,"instances;",yes,"yes; direct permutation/split exhaustive replay")
