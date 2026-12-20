"""Symbolic and sampling checks for section 5 of local.md."""
import numpy as np
import sympy as sp

t, r, theta, phi = coords = sp.symbols('t r theta phi', positive=True)
v = sp.Function('v')(r)
F = 1-v**2
g = sp.Matrix([[-F, v, 0, 0], [v, 1, 0, 0], [0, 0, r**2, 0],
               [0, 0, 0, r**2*sp.sin(theta)**2]])
ix = range(4)
gi = g.inv()
def diff(x, i):
    return sp.diff(x, coords[i])
gam = [[[sp.simplify(sum(gi[k,b]*(diff(g[b,j],i)+diff(g[b,i],j)-diff(g[i,j],b))
                           for b in ix)/2)
         for j in ix] for i in ix] for k in ix]
def ricci(i,j):
    return sp.simplify(sum(diff(gam[k][i][j],k) - diff(gam[k][i][k],j) +
        sum(gam[k][k][l]*gam[l][i][j]-gam[k][j][l]*gam[l][i][k] for l in ix)
        for k in ix))
rm = gi*sp.Matrix(4,4,ricci)
G = rm-sp.eye(4)*sp.trace(rm)/2
A = (r*sp.diff(F,r)+F-1)/r**2
B = sp.diff(F,r,2)/2+sp.diff(F,r)/r
assert all(sp.simplify(x)==0 for x in G-sp.diag(A,A,B,B))
R = sp.Symbol('R', positive=True)
assert all(sp.simplify(x.subs(v,sp.sqrt(R/r)).doit())==0 for x in G)
print("Mixed Einstein tensor in regular coordinates: 16/16 identities, 16/16 vacuum entries")
rng = np.random.default_rng(8105)
n = 100_000
radius = rng.uniform(.5, 1.0, n)
s = rng.uniform(0,.2,n)
u = rng.normal(size=(n,3))
u *= (rng.uniform(size=n)**(1/3)/np.linalg.norm(u,axis=1))[:,None]
x = u*s[:,None]
x[:,0] += radius-s/np.sqrt(radius)
assert np.all(np.linalg.norm(x,axis=1)<radius)
outside = np.linspace(1.0001,1.5,500)
assert np.all(outside+.01*((1+1/np.sqrt(outside))/2-1/np.sqrt(outside))>outside)
print("Sampled inward-shell jumps: 0/100000 moved outward. Exterior outward controls: 500/500")
