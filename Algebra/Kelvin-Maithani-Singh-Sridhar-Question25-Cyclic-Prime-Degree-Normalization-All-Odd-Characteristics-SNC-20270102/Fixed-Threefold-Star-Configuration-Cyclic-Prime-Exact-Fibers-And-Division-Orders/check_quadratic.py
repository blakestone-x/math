#!/usr/bin/env python3
"""Exact finite-field test of the full quadratic star G lift.
Solves the polynomial target congruences by independent Gaussian elimination.
This is a finite diagnostic, not the general gluing proof."""
from itertools import product,combinations
p=5;q=p**3;nlines=4
digits=[(i%p,(i//p)%p,i//(p*p)) for i in range(q)]
enc=lambda t:t[0]+p*t[1]+p*p*t[2]
mod=next(c for c in product(range(p),repeat=3)
         if all((a**3+c[2]*a*a+c[1]*a+c[0])%p for a in range(p)))
def add0(i,j):return enc(tuple((a+b)%p for a,b in zip(digits[i],digits[j])))
def mul0(i,j):
    v=[0]*5
    for a,x in enumerate(digits[i]):
        for b,y in enumerate(digits[j]):v[a+b]=(v[a+b]+x*y)%p
    for a in (4,3):
        for b in range(3):v[a-3+b]=(v[a-3+b]-v[a]*mod[b])%p
    return enc(tuple(v[:3]))
A=[[add0(i,j) for j in range(q)] for i in range(q)]
M=[[mul0(i,j) for j in range(q)] for i in range(q)]
neg=[next(j for j in range(q) if A[i][j]==0) for i in range(q)]
inv=[0]+[next(j for j in range(1,q) if M[i][j]==1) for i in range(1,q)]
def sub(a,b):return A[a][neg[b]]
def va(a,b):return tuple(A[x][y] for x,y in zip(a,b))
def vs(a,b):return tuple(sub(x,y) for x,y in zip(a,b))
def sc(a,v):return tuple(M[a][x] for x in v)
def det(a,b,c):
    return A[sub(M[a[0]][sub(M[b[1]][c[2]],M[b[2]][c[1]])],M[a[1]][sub(M[b[0]][c[2]],M[b[2]][c[0]])])][M[a[2]][sub(M[b[0]][c[1]],M[b[1]][c[0]])]]
def prop(a,b):return all(M[a[i]][b[j]]==M[a[j]][b[i]] for i,j in combinations(range(3),2))
def lin_in(v,B):
    # Cramer's rule for expressing a row linear form in row basis B.
    d=det(*B)
    return tuple(M[inv[d]][det(*(B[:i]+(v,)+B[i+1:]))] for i in range(3))
def polyadd(a,b):
    c=dict(a)
    for e,x in b.items():
        z=A[c.get(e,0)][x]
        if z:c[e]=z
        elif e in c:del c[e]
    return c
def polyscale(a,s):return {e:M[s][x] for e,x in a.items() if M[s][x]}
def polymul(a,b):
    c={}
    for e,x in a.items():
        for f,y in b.items():
            g=tuple(v+w for v,w in zip(e,f))
            z=A[c.get(g,0)][M[x][y]]
            if z:c[g]=z
            elif g in c:del c[g]
    return c
one={(0,0,0):1}
def linpoly(v):
    return {tuple(int(i==j) for j in range(3)):x for i,x in enumerate(v) if x}
def prodpoly(ls):
    v=one
    for u in ls:v=polymul(v,u)
    return v
def replace_coords(ls,B):return [linpoly(lin_in(x,B)) for x in ls]
def rat_divx_mod_y(poly):
    res={}
    for (x,y,z),c in poly.items():
        if y>=2:continue
        assert x>=1, (x,y,z,c)
        res[(x-1,y,z)]=c
    return res
L=[(1,t,M[t][t]) for t in range(nlines)]
pairs=list(combinations(range(nlines),2))
pencils=[(L[a],L[b]) for a,b in pairs]
basis=[]
E=[(1,0,0),(0,1,0),(0,0,1)]
for i,(l1,l2) in enumerate(pencils):
    reps=[va(l1,sc(t,l2)) for t in range(q)]+[l2]
    def good(u):return all(j==i or det(u,*H)!=0 for j,H in enumerate(pencils))
    found=None
    for y in reps:
        if not good(y) or any(det(y,Bi[1],Bj[1])==0 for Bi,Bj in combinations(basis,2)):continue
        for x in reps:
            if prop(x,y) or not good(x):continue
            for lam in range(1,q):
                yy=sc(lam,y)
                if all(good(vs(x,sc(a,yy))) for a in range(p)):
                    z=next(v for v in E if det(x,yy,v)!=0)
                    found=(x,yy,z);break
            if found:break
        if found:break
    assert found is not None
    basis.append(found)
r=len(pairs)
# B_j and C_i in global linear coordinates, represented as products
# (list of linear forms, scalar coefficient).
Bterms=[]; Cterms=[]
for j,(a,b) in enumerate(pairs):
    Bj=basis[j]; xj,yj,zj=Bj
    aa=lin_in(L[a],Bj)[0]; ab=lin_in(L[b],Bj)[0]
    Gj=[L[c] for c in range(nlines) if c not in (a,b)]
    Yj=[B[1] for k,B in enumerate(basis) if k!=j]
    combo=va(sc(aa,L[b]),sc(ab,L[a]))
    Bterms.append(([zj]+Yj+Gj+[combo],neg[1]))
    Cterms.append(([zj,zj]+Yj+Yj+Gj,M[aa][ab]))
N=nlines+2*(r-1)
mons=[(a,b,N-a-b) for a in range(N+1) for b in range(N-a+1)]
rows=[]
for i,Bi in enumerate(basis):
    C_i=polyscale(prodpoly(replace_coords(Cterms[i][0],Bi)),Cterms[i][1])
    target={e:c for e,c in C_i.items() if e[1]<2}
    Yi=[B[1] for j,B in enumerate(basis) if j!=i]
    for j in range(r):
        if j==i:continue
        numer=polyscale(prodpoly(replace_coords(Bterms[j][0]+[Bi[2]]+Yi,Bi)),neg[Bterms[j][1]])
        target=polyadd(target,rat_divx_mod_y(numer))
    # Build transformed global monomial coefficients, polynomial powers cached.
    powers=[]
    for e in E:
        Lp=linpoly(lin_in(e,Bi)); P=[one]
        for a in range(N):P.append(polymul(P[-1],Lp))
        powers.append(P)
    polys=[polymul(polymul(powers[0][a],powers[1][b]),powers[2][c]) for a,b,c in mons]
    for yexp in (0,1):
        for a in range(N-yexp+1):
            e=(a,yexp,N-a-yexp)
            rows.append([P.get(e,0) for P in polys]+[target.get(e,0)])
# Independent exact linear solve over GF(125).
nc=len(mons);i=0;piv=[]
for j in range(nc):
    k=next((k for k in range(i,len(rows)) if rows[k][j]),None)
    if k is None:continue
    rows[i],rows[k]=rows[k],rows[i]
    u=inv[rows[i][j]]
    rows[i]=[M[u][x] for x in rows[i]]
    for k in range(i+1,len(rows)):
        a=rows[k][j]
        if a:rows[k]=[sub(x,M[a][y]) for x,y in zip(rows[k],rows[i])]
    piv.append(j);i+=1
assert all(not row[-1] for row in rows[i:])
# Back solve with free variables zero, then verify all lifted syzygy factor identities.
sol=[0]*nc
for row,j in reversed(list(zip(rows[:i],piv))):
    acc=row[-1]
    for k in range(j+1,nc):
        acc=sub(acc,M[row[k]][sol[k]])
    sol[j]=acc
C={e:c for e,c in zip(mons,sol) if c}
B={}
for ls,c in Bterms:B=polyadd(B,polyscale(prodpoly([linpoly(v) for v in ls]),c))
Ga=[prodpoly([linpoly(L[j]) for j in range(nlines) if j!=a]) for a in range(nlines)]
Ba=[]
for a in range(nlines):
    v={}
    for i,(c,d) in enumerate(pairs):
        j=next(j for j in (c,d) if j!=a)
        alpha=lin_in(L[j],basis[i])[0]
        Yi=[Bi[1] for k,Bi in enumerate(basis) if k!=i]
        factors=[basis[i][2]]+Yi+[L[k] for k in range(nlines) if k not in (a,j)]
        v=polyadd(v,polyscale(prodpoly([linpoly(x) for x in factors]),neg[alpha]))
    Ba.append(v)
def transform(poly,Bi):
    if not poly:return {}
    powers=[]
    maxdeg=max(sum(e) for e in poly)
    for e in E:
        Lp=linpoly(lin_in(e,Bi)); P=[one]
        for _ in range(maxdeg):P.append(polymul(P[-1],Lp))
        powers.append(P)
    out={}
    for (a,b,c),v in poly.items():
        u=polymul(polymul(powers[0][a],powers[1][b]),powers[2][c])
        out=polyadd(out,polyscale(u,v))
    return out
def divisible_y(poly,Bi,n):
    return all(e[1]>=n for e,c in transform(poly,Bi).items() if c)
checks=0
for a in range(nlines):
    La=linpoly(L[a])
    twice=polyscale(polymul(La,Ba[a]),2)
    D=polyadd(twice,polyscale(B,neg[1]))
    # T coefficient of E is G_a*D; constant after subtracting Y H Q_a is:
    E0=polyadd(polyadd(polyscale(polymul(La,polymul(Ba[a],Ba[a])),neg[1]),
                     polymul(B,Ba[a])),polyscale(polymul(Ga[a],C),neg[1]))
    for Bi in basis:
        assert divisible_y(D,Bi,1);checks+=1
        assert divisible_y(E0,Bi,2);checks+=1
    for b in range(a):
        odd=polyadd(polymul(La,Ba[a]),polyscale(polymul(linpoly(L[b]),Ba[b]),neg[1]))
        for Bi in basis:
            assert divisible_y(odd,Bi,1);checks+=1
print(f"PASS: full quadratic G lift over GF({q}) solved exactly; {len(rows)} equations, {nc} coefficients, rank {len(piv)}, no inconsistent row; {checks} exact lifted factor-identity checks.")
