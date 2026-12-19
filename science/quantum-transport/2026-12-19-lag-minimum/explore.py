"""Numerical discovery replay from the earlier switch witness.

Optional path argument locates witness.json. The stationary equation
evaluator is shared with refine.py. The initial design does not use the
rounded parameters in refine.py or any value from seed.json.
"""
import json
from pathlib import Path
import sys

from mpmath import mp
import refine


def starting_point(path):
    witness=json.loads(path.read_text())
    Z=[mp.mpc(x,y)/10**40 for x,y in witness['centers']]
    # Align the known positive peak of the earlier example near x=1.
    minus=Z[::2]+[-z.conjugate() for z in Z[:-1:2]]
    peak=mp.findroot(lambda x: mp.im(mp.fsum((x-z)**-2 for z in minus)),Z[0].real,
                     solver='newton')
    H=mp.mpf(10**8)
    p=[mp.sqrt((H-a)/(H+a))/peak for a in witness['a']]
    p.append(mp.sqrt(witness['h']/H)/peak)
    q=[mp.sqrt((H+b)/(H-b))/peak for b in witness['b']]
    c=witness['c']/H*mp.fprod(H-b for b in witness['b'])
    c/=mp.fprod(H+a for a in witness['a'])*peak**3
    # Replace every initial pole irrespective of the defaults in refine.py.
    refine.roots[:]=[z/peak for z in Z]
    return p+q+[c,mp.mpf('1.3')]


def run(path):
    state=starting_point(path)
    h=mp.mpf('1e-32')
    print('step    max residual    sampled delay    loss in ppm')
    for step in range(15):
        f,delay,R=refine.fg(state)
        residual=max(abs(v) for v in f)
        print(step,mp.nstr(residual,6),mp.nstr(delay,22),mp.nstr(10**6*(1-R),15),
              flush=True)
        if residual<mp.mpf('1e-79'):
            break
        H=mp.matrix(len(state))
        for j in range(len(state)):
            temp=state.copy()
            temp[j]+=h
            column=(refine.fg(temp)[0]-f)/h
            for i,x in enumerate(column):
                H[i,j]=x
        state=list(mp.matrix(state)-mp.lu_solve(H,f))
    assert residual<mp.mpf('1e-76')
    single=lambda x:int(mp.nint(10**70*x))
    candidate={'digits':70,'state':list(map(single,state)),
               'poles':[[single(z.real),single(z.imag)] for z in refine.roots]}
    saved=json.loads(Path(__file__).with_name('seed.json').read_text())
    assert candidate==saved
    print('All entries reproduced from the earlier one-ppm witness.')


if __name__=='__main__':
    path=(Path(sys.argv[1]) if len(sys.argv)>1 else
          Path(__file__).resolve().parent.parent/'2026-12-19-delay'/'witness.json')
    run(path)
