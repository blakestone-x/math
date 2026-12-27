# Independent integration check for the plate

Run **python3 -B independent.py** from this directory with NumPy, SciPy and assertions enabled. The [script](independent.py) generates the same four pairs of rounded primal and stream-function fields as the [primary verification](verify.py). It independently computes the energy gap and both bounds on the mean, then compares all three rational numbers exactly with the primary checker. See the [recorded output](independent.txt).

On each rectangle the script expands the degree-six Bernstein polynomials into ordinary powers of the two local coordinates. It differentiates the power coefficients and integrates products using the moments $1/(i+j+1)$ of the unit interval. In particular it forms the full second flux component $q_y=y-16-W_x$ before squaring, including its trace on the bottom boundary when the exchange coefficient is finite. It evaluates the material layout at rectangle midpoints and checks interface knots and prescribed zero traces. The arrays use Python integers and rational numbers with NumPy object storage.

This tests the polynomial integration and boundary terms by a second route. It shares the sparse candidate generator. The corner subdivision bounds and the continuum passage from energy to peak temperature are explained in the [main note](README.md) and are outside the independent integration test.
