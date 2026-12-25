"""Small standard-library reader illustration of the published planar estimator.
No hardware or empirical performance claim. Coordinates are floating point.
The input is a list of normal angles (radians) sampled by perimeter.
The output is a Steiner-centered polygon plus a small round disk.
"""
import math
import random

TAU = 2 * math.pi

def correction(samples):
    """Opposing atom correction; output sorted (angle, mass)."""
    n = len(samples)
    if not n:
        raise ValueError("At least one normal is required")
    b = (sum(math.cos(a) for a in samples)/n,
         sum(math.sin(a) for a in samples)/n)
    norm = math.hypot(*b)
    raw = [(a % TAU, 1/n) for a in samples]
    if norm:
        raw.append((math.atan2(-b[1], -b[0]) % TAU, norm))
    return sorted((a, m/(1+norm)) for a, m in raw)

def reconstruct(samples):
    """Return polygon vertices, Steiner-centered; disk radius separately."""
    atoms = correction(samples)
    n = len(samples)
    x = y = 0.0
    vertices = []
    for a, m in atoms:
        x -= (1-1/n)*m*math.sin(a)
        y += (1-1/n)*m*math.cos(a)
        vertices.append((x,y))
    assert math.hypot(x,y) < 1e-10
    # Vertex after edge i supports all angles up to the next edge normal.
    gaps = [((atoms[i+1][0] if i+1<len(atoms) else atoms[0][0]+TAU)
             -atoms[i][0])/TAU for i in range(len(atoms))]
    cx = sum(w*v[0] for w,v in zip(gaps,vertices))
    cy = sum(w*v[1] for w,v in zip(gaps,vertices))
    return [(x-cx,y-cy) for x,y in vertices], 1/(TAU*n)

def support(vertices, rad, theta):
    return rad+max(x*math.cos(theta)+y*math.sin(theta) for x,y in vertices)

def green(t):
    t %= TAU
    return (math.pi-t)*math.sin(t)/TAU-math.cos(t)/(4*math.pi)

def green_support(samples,theta):
    n=len(samples)
    return (1-1/n)*sum(m*green(theta-a) for a,m in correction(samples))+1/(TAU*n)

def demo():
    # Unit-perimeter circle target; synthetic noiseless normal samples.
    # Polygon support must match the Green-convolution construction.
    rng=random.Random(20261225)
    for n in (1,2,8,32,128):
        samples=[rng.random()*TAU for _ in range(n)]
        vertices,rad=reconstruct(samples)
        error=max(abs(support(vertices,rad,a)-green_support(samples,a))
                  for a in [TAU*i/256 for i in range(256)])
        assert error<1e-10
        print("n =",n,"Green/polygon agreement =",error)
    # Four equally weighted normal directions describe a square of side 1/4.
    normals=[0,math.pi/2,math.pi,3*math.pi/2]*25
    vertices,rad=reconstruct(normals)
    n=len(normals)
    for i in range(256):
        a=TAU*i/256
        exact=(1-1/n)*(abs(math.cos(a))+abs(math.sin(a)))/8+rad
        assert abs(support(vertices,rad,a)-exact)<1e-10
    print("Equal-axis square check passed.")

if __name__=="__main__":
    demo()
