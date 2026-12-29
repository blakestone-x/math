# Quantitative decay of central quantile bias with increasing independence

Internally independently audited research draft, 29 December 2026.

For k-wise independent uniform samples, we bound the signed expectation of a central order statistic relative to its exact independent-sample expectation. The results cover growing k (upper exponent any fixed gamma < 1/4), a complementary moment-preserving lower construction, the nearly complete independence endpoint with a vanishing relative gap, and all ranks at fixed or slowly growing deficiency.

The manuscript states exact scope and distinguishes new arguments from established moment characterizations, approximation machinery and halfspace results. It does not claim the exact intermediate rate, the endpoint gamma = 1/4, or external peer review.

- [Manuscript](manuscript.md) · [PDF](manuscript.pdf) · [Standalone LaTeX source](manuscript.tex)
- Exact supplementary checks: run `python3 verify-endpoint.py` and `python3 verify-deficiency.py`. These checks are not substitutes for the analytic arguments.
- The PDF is rendered using ReportLab/Matplotlib; the LaTeX source was generated with Pandoc and has not been compiled here.
