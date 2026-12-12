; 05_pairing. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(declare-sort F 0)
(declare-fun mul (F F) F)
(declare-fun lin (F) Bool)
(declare-const zero F)
(declare-const one F)
(declare-const oneL F)
(declare-const q F)
(declare-const iq F)

(assert (and (lin oneL) (distinct zero one)
  (=> (distinct q zero) (= (mul q iq) one))
  (= (mul q (mul iq oneL)) (mul (mul q iq) oneL))
  (= (mul one oneL) oneL)
  (not (lin (mul q (mul iq oneL))))))

(check-sat)
(assert (not (= q zero)))
(check-sat)
