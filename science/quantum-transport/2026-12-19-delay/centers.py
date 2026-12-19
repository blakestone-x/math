"""Regenerate the finite witness from rounded positive inputs. Requires mpmath."""
from pathlib import Path
import mpmath as mp
import json

mp.mp.dps=90
a=[151109,699370,1871707,4162256,8331299,15478751,27040188,44387446,89854891]
b=[362839,925826,2158184,4651026,9413707,18106917,33174473,56811990,85288319]
c=37663968
h=19610627
H=10**8


def target(z,j):
    return (z*(H*z*z-h)*mp.fprod((H+x)*z*z-(H-x) for x in a)
            -mp.j*(-1)**j*c*mp.fprod((H+y)-(H-y)*z*z for y in b))


if __name__=='__main__':
    # Coarse approximations from tune.py, then Newton iteration.
    x=[1.00104,1.00098,1.00068,.99942,.99509,.98190,.94599,.85976,.68297,.38720,0]
    y=[.00136,.00590,.01590,.03611,.07400,.14045,.24847,.40595,.59809,.76930,.83978]
    centers=[]
    for j,(u,v) in enumerate(zip(x,y,strict=True)):
        z=mp.findroot(lambda z:target(z,j),mp.mpc(u,v),solver='newton',verify=False)
        centers.append([int(mp.nint(t*10**40)) for t in (z.real,z.imag)])
    out={'a':a,'b':b,'c':c,'h':h,'centers':centers}
    Path(__file__).with_name('witness.json').write_text(json.dumps(out,indent=2)+'\n')
