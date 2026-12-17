# A noninterval alphabet beats every interval for even-base carries

When the *same* digit alphabet must serve as both inputs and output, the interval rule fails in base four modulo 16. For nine addends the alphabet {0,1,2,7} gives 65,024 ordered zero-carry sums, compared with 63,680 for the best interval or unit dilation. Exact enumeration certifies the global maximum at nine addends. The same alphabet beats every interval for every addend count n≥305 with n≡17 mod 32; the proof does not claim a global maximum there.

[Proof and Fourier comparison](theorem.md) · [Exact finite checker](verify-even-carries.js) · [Independent audit](independent-audit.md)

This is a modular same-alphabet counterexample, not a contradiction to the mixed-digit optimum or a claim about integer carries without wrap. Run `node verify-even-carries.js` and `sha256sum -c 3552.sha256`. Internally audited, not externally peer reviewed.
