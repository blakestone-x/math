import math
import numpy as np
import matplotlib.pyplot as plt

# The contraction a -> cos(a) on [0,1] gives the unique root.
a = 0.7
for _ in range(100):
    a = math.cos(a)
b = math.sqrt(1-a*a)
tau = 0.5*math.asin(a)

def support_point(theta):
    theta %= 2*math.pi
    sx = 1 if math.cos(theta) >= 0 else -1
    sy = 1 if math.sin(theta) >= 0 else -1
    t = math.atan2(abs(math.sin(theta)),abs(math.cos(theta)))
    if t <= tau:
        return np.array([sx*a,0.])
    if t >= math.pi/2-tau:
        return np.array([0.,sy*b])
    return np.array([sx*(math.pi/4-t+0.5*math.sin(2*t)), sy*(math.sin(t)**2-math.sin(tau)**2)])

pts = np.array([support_point(x) for x in np.linspace(0,2*math.pi,1801)])
fig,ax = plt.subplots(figsize=(7.2,6.2))
ax.fill(pts[:,0],pts[:,1],color="#dcebee",alpha=.8)
ax.plot(pts[:,0],pts[:,1],color="#155661",linewidth=2,label="Exact extremizer")
ax.plot([-a,a],[0,0],"--",color="#202020",linewidth=1.7,label=f"Diameter $2a_\\ast={2*a:.6f}$")
for theta,color in [(0,"#b84229"),(.65,"#537a24"),(math.pi/4,"#6554a4")]:
    p,q = support_point(theta),support_point(theta+math.pi/2)
    assert abs(np.linalg.norm(p-q)-1) < 1e-12
    ax.plot([p[0],q[0]],[p[1],q[1]],color=color,linewidth=1.7,label=f"Orthogonal-support chord: 1")
    for phi,pt in [(theta,p),(theta+math.pi/2,q)]:
        t=np.array([-math.sin(phi),math.cos(phi)])
        ends=np.stack([pt-.20*t,pt+.20*t])
        ax.plot(ends[:,0],ends[:,1],":",color=color,linewidth=1)
ax.scatter([a,-a,0,0],[0,0,b,-b],color="#155661",s=18,zorder=4)
handles,labels=ax.get_legend_handles_labels()
unique=dict(zip(labels,handles))
ax.legend(unique.values(),unique.keys(),loc="lower center",bbox_to_anchor=(.5,-.18),frameon=False,fontsize=10)
ax.set_title(r"$M/D=1/(2a_\ast)$,  $a_\ast=\cos a_\ast$",fontsize=16,pad=15)
ax.set_aspect("equal")
ax.set_xlim(-.92,.92)
ax.set_ylim(-.85,.85)
ax.set_xticks([]);ax.set_yticks([])
for spine in ax.spines.values(): spine.set_visible(False)
fig.tight_layout()
fig.savefig("dottie-extremizer.png",dpi=220,bbox_inches="tight")
fig.savefig("dottie-extremizer.pdf",bbox_inches="tight")
print(f"a={a:.16f}, M/D={1/(2*a):.16f}")
