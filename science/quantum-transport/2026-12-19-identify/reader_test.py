"""Check screen decisions and malformed or incomplete synthetic tables."""
from assess import assess, simulate, template, X, EPS
from band import BAND
from fractions import Fraction as F

def accepted(rows, mode):
    return assess(iter(rows), mode)

def reject_invalid(rows):
    try:
        accepted(rows,"point")
    except ValueError:
        return
    raise AssertionError("Invalid table accepted")

for reference in (2,3):
    for mode in ("point","symmetric"):
        rows=list(simulate(reference))
        assert accepted(rows,mode)==[reference]
        assert accepted([rows[0]]+rows[:0:-1],mode)==[reference]
        rows[1][-1]="0.001"
        assert accepted(rows,mode)==[]
        for j in range(6):
            for i in range(19):
                rows=list(simulate(reference))
                rows[i+1][j+1]=str(F(rows[i+1][j+1])+F(".00015"))
                assert accepted(rows,mode)==[]
        baseline=template(reference)
        threshold=EPS[reference] if mode=="point" else BAND[reference]-F(".000009")
        rows=[rows[0]]+[[str(x),*map(str,baseline[x]),str(threshold)] for x in X]
        assert accepted(rows,mode)==[reference]
        rows[1][-1]=str(threshold+F(1,10**18))
        assert accepted(rows,mode)==[]
    rows=list(simulate(reference))
    reject_invalid(rows[:-1])
    reject_invalid(rows+[rows[1]])
    for index,value in ((0,"0"),(2,"2"),(7,"-.01")):
        rows=list(simulate(reference))
        rows[1][index]=value
        reject_invalid(rows)

print("Both templates and both apertures passed. All 456 single-reading departures abstained.")
print("Exact thresholds, excess uncertainty, invalid entries, order and coverage passed.")
