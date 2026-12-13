from fractions import Fraction as F

# Solve endpoint from raw radial and ellipse exponents, motion and d=3.
# Variables a,z,g,s; each row LHS | RHS
A=[list(map(F,r)) for r in [
    [17,-17,-14,0,0], [2,1,-6,0,-2],
    [29,0,0,-7,12], [11,0,2,7,7]]]
for j in range(4):
    p=A[j][j]
    assert p
    A[j]=[x/p for x in A[j]]
    for i in range(4):
        if i!=j:
            A[i]=[x-A[i][j]*y for x,y in zip(A[i],A[j])]
a0,z,g,s=[r[-1] for r in A]
print('reconstructed a,z,g,s',a0,z,g,s)
assert [a0,z,g,s]==[F(1068,2371),F(109,2371),F(2329,4742),F(360,2371)]
h=5*(a0+s)/14

def terms(delta):
    e=delta/40
    a=a0-delta
    st={}
    # Part sizes, extraction overhead and the raw costs divided by total mass.
    for lo,hi,u in [(g,F(57,100),z),(F(57,100),F(3,4),F(21,100))]:
        tag='low' if lo==g else 'high'
        assert F(0)<u<min(lo,F(1,4))
        st[tag+' extraction']=[2*a-u-1,(3*a-u)/2-1,hi+a-u-1]
        E=(a-u)/2
        # Worst when r=n^(1+u-a)*eta for all costs.
        r=1+u-a+E
        rw=2*r+1-lo
        R=lo+E
        st[tag+' radial']=[
            3*(E-2*r-1+(2+2*rw+R)/3),
            11*(E-2*r-1+(6+9*rw+2*R)/11+3*e),
            hi+2*(E-r),E-lo]
        V=1+(a+u)/2
        M=1+u
        ew=M+1-lo
        st[tag+' ellipse']=[(2*V+2*ew+lo)/3-M-1,
                          (4*V+7*ew+lo)/8+2*e-M-1,
                          V+hi-M-1,ew-M-1]
    k=1-a+s
    def motion(p,E):
        r=p-E/2
        return [E/2+x for x in (a-r,(a-1)/2,3*(a-r)/4,-r/4,2*(g-r),F(1,6)+g/2-r)]
    assert k<F(49,50) and (2*(1+s)+g)/3<F(49,50)
    st['motion']=motion(k,h)
    for t in [F(0),1+s-g]:
        U=motion(g+2*t/3,t/3)
        assert U.pop(4)==-5*t/6
        st['tau'+str(t)]=U
    M=1+2*s
    l=2*(M+1)-(1+a+s)
    st['collision']=[]
    for p in [F(0),g,1+s]:
        v=min(p,(2*p+g)/3)
        b=M-p
        assert M+v+1-l==v-k
        st['collision'].extend(M+v+u-l for u in [b,2*(b+1)/3,(6+9*b)/11+2*e])
    assert st['low radial'][1]==-307*delta/40
    assert st['low ellipse'][1]==-delta/5
    assert st['motion'][2]==-3*delta/2
    assert max(st['collision'])==-19*delta/20
    return st

U=terms(F(0))
V=terms(F(1,10000))
for name in U:
    print(name,max(U[name]),max(V[name]))
    assert all(y<=x<=0 and y<0 for x,y in zip(U[name],V[name]))
assert sum(w.count(0) for w in U.values())==4
print('all independent endpoint checks pass')
