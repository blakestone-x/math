from pathlib import Path
import subprocess,concurrent.futures,sys
P=Path(__file__).resolve().parent
jobs=['structure.py','sat59.py','sat291.py','sat291b.py','familyA.py','familyB.py','regular-interval.py']
expected={
 'structure.py':'PASS exact C9 hull order, three singleton parents, and dihedral gap obstruction.',
 'sat59.py':'PASS singleton diameter parent set: []',
 'sat291.py':'PASS singleton diameter parent set: []',
 'sat291b.py':'PASS singleton diameter parent set: [2, 5, 8]',
 'familyA.py':'PASS A families134/293: all6 residual rows have no diameter incidence to any9core sites; only center remains separately.',
 'familyB.py':'PASS B families343/344: five noncenter residual rows,45 diameter-incidence gcds all constant; origin separately excluded by strict hull.',
 'regular-interval.py':'PASS nine pairwise disjoint exact rational squared-distance intervals'}
def run(name):
 text=subprocess.check_output([sys.executable,str(P/name)],cwd=P,text=True)
 assert expected[name]in text.splitlines()
 return name+': '+expected[name]
with concurrent.futures.ThreadPoolExecutor(max_workers=3)as pool:
 for result in pool.map(run,jobs):print(result,flush=True)
print('PASS all new exact leaf obstructions. With pinned exhaustive C9 classification, classes325/361 no-extension, and prior exact-template reductions, n19 h13 uniqueD is excluded. Other sectors remain open.')
