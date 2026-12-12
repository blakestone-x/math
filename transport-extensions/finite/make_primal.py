"""Optional rounding of selected motion profiles. No optimizer needed to verify."""
from decimal import Decimal
from pathlib import Path
import sys
Z=10**14
G=10**18
for B in (100,1000):
    raw=Path(sys.argv[1],f'seed{B}.dat').read_text().splitlines()
    nodes=raw[1::4]
    assert nodes[-1]==raw[-1]
    with open(f'lower{B}.txt','w') as f:
        print(raw[0][2:],file=f)
        for i,row in enumerate(nodes):
            z,*coeff=map(Decimal,row.split())
            print(round(z*Z) if i!=len(nodes)-1 else Z//2,
                  *(round(a*G) for a in coeff),file=f)
