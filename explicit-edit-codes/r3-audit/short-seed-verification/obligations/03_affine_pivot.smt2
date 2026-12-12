; 03_affine_pivot. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const z Bool)
(declare-const f Bool)
(declare-const vy Bool)
(declare-const b Bool)
(declare-const wy Bool)
(declare-const g Bool)

(assert (= (xor z vy) f))

(check-sat)
(assert (not 
(and (= (xor f vy) z)
     (= (= (xor (and b z) wy) g)
        (= (xor wy (and b vy)) (xor g (and b f)))))))
(check-sat)
