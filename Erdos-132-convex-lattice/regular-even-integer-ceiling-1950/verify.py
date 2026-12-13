"""Integer feasibility of the displayed necessary inequalities only."""
assert 44*179+16==7892
assert 180*7892+35==1420595
assert 180*(7894-14)-(179*7894+34)==5340
possible=[]
for k in range(316,100002,2):
    qmin=(k-16+43)//44
    qmax=(179*k+34)//(k-14)
    if qmin<=qmax: possible.append(k)
assert max(possible)==7892
print("largest even k allowed by both q inequalities:",max(possible))
print("corresponding inclusive n ceiling:",180*max(possible)+35)
