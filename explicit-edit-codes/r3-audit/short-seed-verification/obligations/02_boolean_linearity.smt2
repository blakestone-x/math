; 02_boolean_linearity. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const a Bool)
(declare-const b Bool)
(declare-const t Bool)
(declare-const u Bool)
(declare-const v Bool)
(declare-const w Bool)

(assert true)

(check-sat)
(assert (not 
(and (= (and a (xor b t)) (xor (and a b) (and a t)))
     (= (xor (xor u v) (xor a b)) (xor (xor u a) (xor v b)))
     (= (xor (and a (xor v w)) (and b (xor v w)))
        (xor (and (xor a b) v) (and (xor a b) w))))))
(check-sat)
