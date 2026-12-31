"""Reproduce six transition modules, with declaration bodies byte-identical to the unsplit source."""
from pathlib import Path
import re, hashlib
p=Path('Transitions-unsplit.lean.txt')
s=p.read_text()
a=s.index('theorem Ishift_step')
b=s.index('#print axioms Lee.Ishift_step')
prefix=s[:a]
body=s[a:b]
decls=[d for d in re.split(r'(?=^theorem )',body,flags=re.M) if d]
assert len(decls)==19
groups=(4,3,3,3,3,3)
mods=[]; rows=[]; off=0
for i,n in enumerate(groups):
    part=decls[off:off+n]; off+=n
    mod=f'Transitions{i:02d}'
    mods.append('Lee/'+mod)
    names=[re.match(r'theorem\s+([A-Za-z0-9_]+)',d).group(1) for d in part]
    reports=['#print axioms Lee.'+name for name in names]
    dst=Path('Lee/'+mod+'.lean')
    dst.write_text(prefix+''.join(part)+'\n'+'\n'.join(reports)+'\n\nend Lee\n')
    for d,name in zip(part,names):
        assert d in dst.read_text()
        rows.append((name,mod,hashlib.sha256(d.encode()).hexdigest()))
assert off==len(decls)
Path('Lee/Transitions.lean').write_text(''.join('import '+m.replace('/','.')+'\n' for m in mods))
Path('TRANSITIONS-DECLARATION-SHA256.txt').write_text(''.join(f'{h}  {decl}  {mod}\n' for decl,mod,h in rows))
modules=Path('modules.txt')
lines=modules.read_text().splitlines()
lines=[m for m in lines if m not in mods]
idx=lines.index('Lee/Transitions')
lines[idx:idx]=mods
modules.write_text('\n'.join(lines)+'\n')
print('19 declaration bodies byte-identical; six ordered proof modules.')
