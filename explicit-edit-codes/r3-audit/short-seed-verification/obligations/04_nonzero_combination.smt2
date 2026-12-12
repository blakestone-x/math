; 04_nonzero_combination. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const pivot_coordinate Bool)
(declare-const b Bool)
(declare-const w Bool)
(declare-const v Bool)

(assert (ite pivot_coordinate (xor b b) (xor w (and b v))))

(check-sat)
(assert (not (and (not pivot_coordinate) (xor w (and b v)))))
(check-sat)
