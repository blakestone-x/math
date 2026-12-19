"""Export simulated nominal four-port targets, one Touchstone file per design."""
import json
from fractions import Fraction
from pathlib import Path
import sys
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'2026-12-19-three-poles'))
from rf import export
from poles import certify


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    dest=Path(sys.argv[1])
    dest.mkdir(parents=True,exist_ok=False)
    raw=(here/'loss.json').read_text()
    for i,(exact,row) in enumerate(zip(json.loads(raw,parse_float=Fraction,parse_int=Fraction),
                                      json.loads(raw),strict=True)):
        certify(exact)
        folder=dest/('row-%d'%i)
        folder.mkdir()
        export(row,folder)
