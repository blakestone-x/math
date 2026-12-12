from pathlib import Path
import json,subprocess
from streamgen import iterfullmasks,n
P=Path(__file__).resolve().parent;assert n==15
U=[[0,6],[0,7],[0,8],[0,9]]
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'4'],text=True))
assert J==json.loads((P/'independent.json').read_text())
expected=[183,0,0]
for k,c,r in zip([13,14,15],expected,J):
 assert r==dict(U=U,off=5,min=k,count=c)
 assert sum(1 for _ in iterfullmasks(tuple(map(tuple,U)),k))==c
print('PASS n19 h15 unique four-diameter star: independent Python/JS counts hull d-masks>=13:183,>=14:0,>=15:0; angular fixed-extreme contact lemma gives off<=5, hence total d<=18<20. No rank completion or circle-cap assumption.')
