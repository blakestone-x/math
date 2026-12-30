from itertools import combinations

def adjacency(U,n):
    return {u:{v for v in U if
        (u//n==v//n and (u-v)%n in (1,n-1)) or
        (u%n==v%n and abs(u-v)==n)} for u in U}

def components(U,A):
    U=set(U); sizes=[]
    while U:
        todo=[U.pop()]; size=0
        while todo:
            u=todo.pop();size+=1
            new=A[u]&U;U-=new;todo.extend(new)
        sizes.append(size)
    return sorted(sizes)

# n, number of retained vertices, omitted sites, edge count, component sizes.
W=[
(4,10,[7,11],3,[2,3]),
(5,11,[8,9,13,14],5,[3,4]),
(5,12,[9,11,12],7,[2,5]),
(5,13,[9,14],3,[2,2,2]),
(5,14,[14],2,[2,2]),
(6,12,[9,10,11,15,16,17],8,[3,5]),
(6,13,[8,11,13,14,15],10,[2,7]),
(6,14,[11,15,16,17],4,[3,3]),
(6,15,[11,16,17],4,[2,4]),
(6,16,[16,17],2,[2,2]),
(6,17,[17],2,[2,2]),
(7,12,[4,5,6,11,12,13,18,19,20],4,[3,3]),
(7,13,[10,11,12,13,17,18,19,20],12,[3,6]),
(7,14,[9,12,13,14,18,19,20],12,[2,9]),
(7,15,[13,14,15,18,19,20],6,[4,4]),
(7,16,[13,17,18,19,20],4,[3,3]),
(7,17,[13,18,19,20],4,[2,2,3]),
(7,18,[18,19,20],2,[2,2]),
(7,19,[19,20],2,[2,2]),
(7,20,[20],2,[2,2])]
for n,h,M,count,cc in W:
    U=set(range(3*n))-set(M);A=adjacency(U,n)
    assert len(U)==h and components(U,A)==[h]
    E=[(u,v) for u,v in combinations(sorted(U),2)
       if len(components(U-{u,v},A))>1]
    D={u:set() for e in E for u in e}
    for u,v in E:
        D[u].add(v);D[v].add(u)
    result=components(D,D)
    assert len(E)==count and result==cc and len(result)>1
    print("D2",n,h,len(E),result)

def rank2(columns):
    basis={}
    for x in columns:
        while x:
            k=x.bit_length()-1
            if k in basis: x ^= basis[k]
            else: basis[k]=x;break
    return len(basis)

cases=[
(4,3,[8,28,56,64,32],[1,7,21,35,28,0],[0,0,0,1,4]),
(4,4,[8,28,56,32],[1,7,21,32,0],[0,0,3,0]),
(4,5,[8,12,8],[1,6,6,0],[1,0,2]),
(6,8,[12,66,184,141],[1,11,55,128,0],[0,0,1,13])]
for n,k,expected_f,expected_r,expected_b in cases:
    U=set(range(2*n));A=adjacency(U,n)
    facets=[F for F in combinations(sorted(U),2*n-k)
        if len(components(U-set(F),A))>1]
    cells=[sorted({x for F in facets for x in combinations(F,j)})
        for j in range(1,2*n-k+1)]
    r=[1]
    for lower,upper in zip(cells,cells[1:]):
        idx={face:i for i,face in enumerate(lower)}
        r.append(rank2(sum(1<<idx[sub] for sub in combinations(face,len(face)-1))
              for face in upper))
    r.append(0)
    f=list(map(len,cells)); b=[f[j]-r[j]-r[j+1] for j in range(len(f))]
    assert f==expected_f and r==expected_r and b==expected_b and any(b[:-1])
    print("F2",n,k,f,r,b)
print("PASS")

