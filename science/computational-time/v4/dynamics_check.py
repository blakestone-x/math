"""Numerical and exact checks for dynamics.md. Python, NumPy and SciPy."""
from fractions import Fraction as F
from itertools import product
import numpy as np
from scipy.spatial import ConvexHull,HalfspaceIntersection
from scipy.special import roots_laguerre


def actual_volume(a, endpoint):
    # Intersect eight linear half-spaces directly in u,v,w coordinates.
    normals=np.array([[1+a,0,-1],[1-a,0,1],[0,1+a,-1],[0,1-a,1.]])
    h=np.vstack([np.column_stack((-normals,np.zeros(4))),
                 np.column_stack((normals,-normals@endpoint))])
    clients=HalfspaceIntersection(h,.5*endpoint).intersections
    return ConvexHull(clients).volume


def check_integrals():
    # Four Laguerre nodes integrate all powers through degree seven.
    nodes,weights=roots_laguerre(4)
    cases=0
    maxerr=0.
    for a in (0.,.25,.5,.9):
        for p in (1/7,729/1729,.5,4/5):
            q=1-p
            L2=0.
            for swap,sign in product((False,True),(-1,1)):
                rate=p if swap else q
                ell=1+sign*a
                for i,j,k in product(range(len(nodes)),repeat=3):
                    x=nodes[i]
                    y=x+nodes[j]/rate
                    z=nodes[k]
                    coords=[x+z,y+z,sign*ell*z]
                    if swap:coords[0],coords[1]=coords[1],coords[0]
                    volume=actual_volume(a,np.array(coords))
                    poly=ell*z*x*y+(1-a*a)*(x*x*y/2-x**3/6)
                    maxerr=max(maxerr,abs(volume/poly-1))
                    cases+=1
                    L2+=weights[i]*weights[j]*weights[k]*ell/rate*volume**2
            phi=2/(p*q)
            assert abs(L2/phi**3-8-2*p*q*(1-a*a))<2e-11
    assert maxerr<1e-8
    print('3D interval hulls checked:',cases,'max relative difference %.3g'%maxerr)
    p=F(729,1729)
    for a in (F(1),F(1,2),F(0)):
        value=8+2*p*(1-p)*(1-a*a)
        print('retained fraction',a,'A2',1/value,'%.10f'%float(1/value),
              'yield multiplier %.10f'%float(value/8))


def centroid_cov(poly):
    # Interior fan triangulation with exact degree-two moments of triangles.
    t=np.stack([np.broadcast_to(poly.mean(0),poly.shape),poly,np.roll(poly,-1,axis=0)],axis=1)
    w=np.abs(np.linalg.det(t[:,1:]-t[:,:1]))/2
    area=w.sum()
    sm=t.sum(1)
    mu=w@sm/(3*area)
    mom=sum(s*(np.outer(x,x)+u.T@u) for s,u,x in zip(w,t,sm))/(12*area)
    return area,mu,mom-np.outer(mu,mu)


def update(poly,u,a):
    # In local horizontal and vertical coordinates, move each vertical fiber.
    u=np.array(u,float)
    u/=np.linalg.norm(u)
    R=np.array([[u[1],u[0]],[-u[0],u[1]]])
    p=poly@R
    area,mu,cov=centroid_cov(p)
    left=int(np.argmin(p[:,0]))
    p=np.roll(p,-left,axis=0)
    right=int(np.argmax(p[:,0]))
    chains=[p[:right+1],np.vstack((p[right:],p[0]))[::-1]]
    xs=np.sort(p[:,0])
    xs=xs[np.r_[True,np.diff(xs)>2e-12]]
    def fiber(chain):
        # A vertical supporting facet contributes its lower or upper endpoint.
        chain=chain.copy()
        while abs(chain[1,0]-chain[0,0])<1e-12:chain=chain[1:]
        while abs(chain[-1,0]-chain[-2,0])<1e-12:chain=chain[:-1]
        return np.interp(xs,chain[:,0],chain[:,1])
    low,high=map(fiber,chains)
    L=mu[1]+cov[0,1]/cov[0,0]*(xs-mu[0])
    offset=(1-a)*(L-.5*(low+high))
    points=np.vstack([np.column_stack((xs,z+offset)) for z in (low,high)])@R.T
    return points[ConvexHull(points).vertices]


def check_polygons():
    poly=np.array([[0.,0.],[1.,0.],[1.,1.]])
    area,mu,cov=centroid_cov(poly)
    init=np.linalg.det(cov)
    directions=[(1,0),(0,1),(1,1),(1729/1000,1)]
    for i in range(12):
        poly=update(poly,directions[i%4],.35)
        v,m,c=centroid_cov(poly)
        assert abs(v-area)<1e-9 and np.linalg.norm(m-mu)<1e-9
        assert np.linalg.eigvalsh(cov-c).min()>-1e-9
        if i<3:assert abs(np.linalg.det(c)-init)<1e-11
        if i==3:assert np.linalg.det(c)<init-1e-6
        cov=c
        if (i+1)%4==0:
            print('2D cycle %d, %d vertices, normalized covariance determinant %.9f'%(
                (i+1)//4,len(poly),np.linalg.det(c)/area**2))
    target=1/(16*np.pi**2)
    assert target<np.linalg.det(c)/area**2<init/area**2
    print('2D ellipsoid target %.9f'%target)


if __name__=='__main__':
    check_integrals()
    check_polygons()
