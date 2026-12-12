"""Derive row-33 parent rotation caps from the certified row-32 ledgers."""
from pathlib import Path
from contextlib import redirect_stdout
from io import StringIO
import sys
from parent import PARENT,N,SCORE

def caps(prior,preprior):
    prior=Path(prior).resolve()
    preprior=Path(preprior).resolve()
    sys.path.insert(0,str(prior))
    import replay
    sys.path.pop(0)
    with redirect_stdout(StringIO()):
        data=replay.ledger(preprior)
        replay.final(data)
    old_words=data[-1]
    out=[]
    for c in range(N):
        w=PARENT[c:]+PARENT[:c]
        g=w.index(32)
        old=w[:g]+w[g+1:]
        u=replay.P31.index(old[0])
        assert replay.put_cut(replay.P31,u,g)==w
        out.append(old_words[u,g])
    assert max(out)==out[0]==SCORE
    return out

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    assert len(sys.argv)==3
    print(*caps(*sys.argv[1:]))
