# Verification

Two independent nonauthor analytic reviews reconstructed the unimodular score gauge, exact cycle gcd, modular counts, variance degeneracy, full endpoint-residue Fourier inversion, cumulant and projector-amplitude cancellation, uniform local error bound, lattice sum and periodic tie/win coefficients. Both separately checked the fair binary four-versus-four signed count formula using transfer equations and binomial identities.

Author checker executions:
- gauge-checker.py: 7,698 score arrays, 45,337 direct simple-cycle scores, 2,274 modular arrays, all exact.
- periodic-winner-checker.py: 120 horizons, 7,500 exact Laurent coefficient comparisons and every signed count.

Independent checker:
- independent-periodic-winner-checker.py: symbolic matrix inverse and 524,280 literal strings, as reported by the independent reviewer.

Run each with Python 3 (the independent symbolic checker requires SymPy). These finite diagnostics do not replace the complete analytic proofs and no arbitrary-array asymptotic numerical testing is claimed. Internal independent review is not external expert acceptance; priority is provisional.