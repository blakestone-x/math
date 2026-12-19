"""Independent reader for the simulated nominal files. Requires scikit-rf and NumPy."""
import sys
import json
from pathlib import Path
import numpy as np
from skrf import Network

if not __debug__:
    raise RuntimeError("Enable assertions")

rows=json.loads(Path(__file__).with_name('loss.json').read_text())
total=0
worst=[0,0,0]
for i,row in enumerate(rows):
    path,=(Path(sys.argv[1])/('row-%d'%i)).glob('*.s4p')
    w=Network(str(path))
    assert w.nports==4 and np.all(np.diff(w.f)>0) and np.allclose(w.z0,50)
    t=w.s
    total+=len(t)
    x=(w.f-5e9)/1e8
    p,z,g=row["s"]
    A=g*np.polyval(np.poly(z),x)
    B=np.polyval(np.poly(p),x)
    s=A**2/(A**2+B**2)
    Q=np.zeros_like(t.real)
    for j,k,val in ((0,2,s),(0,3,1-s),(1,2,1-s),(1,3,s)):
        Q[:,j,k]=Q[:,k,j]=val
    tr=t.transpose(0,2,1)
    errors=[np.max(abs(t@tr.conj()-np.eye(4))),np.max(abs(t-tr)),np.max(abs(abs(t)**2-Q))]
    worst=np.maximum(errors,worst)
print("frequencies",total,"worst unitarity, reciprocity and routing errors",worst)
assert max(worst)<1.e-11 and len(rows)==9
