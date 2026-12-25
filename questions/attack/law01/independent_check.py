# Independent check, written fresh: build the two households from the entry's three
# allowed inputs only, compute household_net_income for 2026, subtract.
import json, sys, copy
from policyengine_us import Simulation
spec = json.load(open(sys.argv[1]))
sit  = spec["situation"]
# refuse anything the entry does not allow
for pid, p in sit["people"].items():
    extra = set(p) - {"age", "employment_income"}
    assert not extra, f"person {pid} sets {extra}"
for grp in ("tax_units","families","spm_units","marital_units","households"):
    for gid, g in sit.get(grp, {}).items():
        extra = set(g) - {"members", "state_code"}
        assert not extra, f"{grp}/{gid} sets {extra}"
assert len(sit["tax_units"])==len(sit["families"])==len(sit["spm_units"])==len(sit["households"])==1

def net(s):
    return float(Simulation(situation=s).calculate("household_net_income", 2026)[0])

base = net(sit)
up = copy.deepcopy(sit)
up["people"]["head"]["employment_income"]["2026"] += 1000
after = net(up)
print(f"head employment_income           : {sit['people']['head']['employment_income']['2026']:,} -> "
      f"{up['people']['head']['employment_income']['2026']:,}")
print(f"household_net_income 2026, base  : {base:,.2f}")
print(f"household_net_income 2026, +1000 : {after:,.2f}")
print(f"FALL                             : {base-after:,.2f}")
# show the mechanism from the engine's own variables
for v in ("aca_ptc","aca_magi_fraction","household_refundable_tax_credits","household_benefits"):
    a=float(Simulation(situation=sit).calculate(v,2026)[0]); b=float(Simulation(situation=up).calculate(v,2026)[0])
    print(f"  {v:36s} {a:14,.2f} -> {b:14,.2f}")
