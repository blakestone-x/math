from itertools import product

def geom(cols):
    u=sum(a for a,b in cols); v=sum(b for a,b in cols)
    a=sum(x*y==1 for x,y in cols)
    b=sum(x*y==2 for x,y in cols)
    return u,v,a,b

def ge(a,b):
    x,y=a[0]-b[0],a[1]-b[1]
    if x==0: return y>=0
    if y==0: return x>=0
    if x>0 and y>0: return True
    if x<0 and y<0: return False
    return x*x>=2*y*y if x>0 else 2*y*y>=x*x

tested=checks=0
for k in range(2,9):
    for col in product(((1,0),(0,1),(1,1)),repeat=k):
        near=[]; far=[]; tested+=1
        for i in range(k):
            for j in range(i+1,k):
                for r in range(2):
                    out=near if j==i+1 else far
                    if col[i][r] and col[j][r]:
                        m=[0,0]
                        m[r]=1; m[1-r]=col[i][1-r]+col[j][1-r]
                        out.append(geom((*col[:i],tuple(m),*col[j+1:])))
                    if col[i][1-r] and col[j][r]:
                        m=list(col[j]); m[r]=0
                        out.append(geom((*col[:i+1],tuple(m),*col[j+1:])))
        for y in far:
            checks+=1
            assert any(x[0]>=y[0] and x[1]>=y[1] and ge(x[2:],y[2:]) for x in near)
assert (tested,checks)==(9837,319296)
print(f"{checks} exact componentwise comparisons passed on {tested} templates.")
