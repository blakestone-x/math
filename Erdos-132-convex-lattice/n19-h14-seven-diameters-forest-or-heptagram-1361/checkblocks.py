def blocks(s):
 import re
 p=(r'^ANALYTIC u(\d+): (\d+) masked by spoke caps; (\d+) retained; cap (\d+)->(\d+)\n'
    r'PASS u\1: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9\n'
    r'((?:CHECKPOINT u\1 \d+/\d+ terminals\n)*)'
    r'PASS u\1 forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs$')
 out={}
 for a in re.finditer(p,s,re.M):
  i,cut,kept,cap,joint,raw,vis,rows,terms,c9=map(int,a.groups()[:10]);first,nodes,retry,nodes2=map(int,a.groups()[11:])
  assert i not in out and cut+kept==raw and c9+first==terms<=rows and joint<=cap
  ends=[int(x.split()[2].split('/')[0]) for x in a[11].splitlines()];assert ends==list(range(512,first,512))+([first] if first else [])
  out[i]=(a[0],tuple((raw,cut,kept,vis,rows,terms,c9,first,nodes,retry,nodes2,len(ends))))
 for a in re.finditer(r'^PASS u(\d+): zero masks \(before grouped propagation\)$',s,re.M):
  i=int(a[1]);assert i not in out;out[i]=(a[0],(0,)*12)
 return out
