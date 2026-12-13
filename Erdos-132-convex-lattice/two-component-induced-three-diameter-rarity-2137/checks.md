# Reproduction and scope

Run with Python 3.8 or later and standard library:

    python3 -IB verify.py | cmp - replay.txt
    python3 -IB lengths.py | cmp - lengths.txt

The first program enumerates the short path/selection strings left by the analytic reduction, up to reflecting the single possible extra pivot. An induced triple is recognized by its six endpoints spanning only its three edges. The program charges each turn once and each selected terminal arm once. The list tests necessary combinatorial conditions only. It does not establish realizability. The mathematical conclusions use the coarser branch proof, not the finite refinement alone.

The same program checks each displayed reciprocal flank table on all occupied jump masks with each list length between 1 and 4, including singleton-singleton lists independently ruled out in the proof. For every choice of ordinary junctions it finds their competing polygon entries from the incidence data and bounds duplicate payments. Arbitrary lengths are handled analytically.

The second program concerns only the eleven-site arithmetic in pin.md §2. It rechecks the polynomial identities identically on a unisolvent rational interpolation grid and the rational bounds underlying both strict branches. No approximate coordinates or tabulation of site configurations are used.
