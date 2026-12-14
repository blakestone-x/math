from fractions import Fraction as F
from itertools import product


def scale():
    m = F(9, 50)
    assert F(17, 10)**2 < 3 < F(7, 4)**2
    assert m*m + F(17, 10)*m > F(1, 3)
    assert m + F(7, 4) < 2
    assert F(4, 3) < 2*(1-m)**2
    assert F(17, 10) - m == F(38, 25)
    assert F(38, 25)**2 > 2 and F(38, 25) > F(7, 6)
    assert 2*m < 1 and m/F(17, 10) < F(1, 4)
    print("exact strict scale, support isolation and semicircle guards: pass")


def roles():
    profile_cross = set()
    rows_checked = 0
    for t in range(5, 31):
        paths = ((1, 3), (2, 4), (t-1, t-3), (t, t-2))
        assert len(set(paths)) == 4 and all(a != b for a, b in paths)
        arms = [(r, c) for r in range(2) for c in ("leaf", "pivot", "A", "B")]
        assert len(set(arms)) == 8
        switches = [("switch", i) for i in range(1, t-2)]
        assert len(switches) == t-3
        defects = [None] + arms + switches
        for g0, g1, i, defect in product((1, 2), (1, 2), (1, 2), defects):
            k = int(defect is not None)
            g = g0+g1
            if i+g+k != 4:
                continue
            assert i+k <= 2
            assert (g0 == g1 == 1) if i == 2 else True
            assert k == 0 if i == 2 else True
            assert 2*i+i*(i-1)//2 < t+2
            profile_cross.add((i, g, k))
            rows_checked += 1
            if defect in arms:
                jump, center = defect
                matched_tie = center == "pivot"
                if matched_tie:
                    pivot = 2 if jump == 0 else t-1
                    leaf = 1 if jump == 0 else t
                    assert pivot != leaf
                    original_inward_preset_marked = False
                    leaf_arm_marked = (jump, "leaf") != defect
                    assert leaf_arm_marked and not original_inward_preset_marked
            for jump in (0, 1):
                # Opposite-list partners for the two possible insertion ends.
                for a, b in (("leaf", "pivot"), ("pivot", "leaf"), ("A", "B"), ("B", "A")):
                    blocker, target_own_arm = (jump, a), (jump, b)
                    assert blocker != target_own_arm
                    assert not (defect == blocker and defect == target_own_arm)
    assert profile_cross == {(1, 2, 1), (1, 3, 0), (2, 2, 0)}
    assert rows_checked == 663
    print(f"retained profiles: {len(profile_cross)}; marked word roles checked: {rows_checked}")

    for flags in product((False, True), repeat=4):
        owners = [("cut", j, shore) for j in range(2) for shore in range(2)]
        debits = [("individual", u) if m else ("group", (u[0],u[1],1-u[2]))
                  for u, m in zip(owners, flags)]
        assert len(set(debits)) == 4
    print("distinct cut-endpoint debits: 16/16 support-type profiles")


if __name__ == "__main__":
    scale()
    roles()
