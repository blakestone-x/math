# Independent numerical calculation in physical variables

Run [harmonic.py](harmonic.py) with NumPy and SciPy. The [sample output](harmonic.txt) is a floating-point cross-check of the four-center point equations. Use physical coordinates $(\mu_A,T_A,\mu_B,T_B)$, $s=1$, $(\mu_H,T_H)=(-20,2)$ and $(\mu_C,T_C)=(18,1/2)$. Particle and energy inputs $J,K$ at each probe give $\dot\mu=J$, $\dot T=(K-\mu J)/(cT)$. The script locates the Hopf point through eigenvalues of an extrapolated central difference Jacobian $A$, with critical eigenvalue $i\omega$ and right and left eigenvectors $q,p$ normalized by $q_1=1$ and $pq=1$.

A Fourier test recovers the cubic coefficient directly from the vector field $f$, without using the printed derivative tensors. Center the coordinates at equilibrium. Set $z=e^{i\theta}$ and $x_1=2\Re(zq)$. Let $F_2$ be the limit as $h\to0$ of $[f(hx_1)+f(-hx_1)]/(2h^2)$, and use subscripts in brackets for Fourier coefficients. The quadratic response has only a mean and a second harmonic and its conjugate,
$$
  x_2=-A^{-1}F_2[0]+2\Re\left(z^2(2i\omega I-A)^{-1}F_2[2]\right).
$$
At $y=h x_1+h^2 x_2$ the predicted first Lyapunov coefficient is the limit of $\Re(p(f(y)-Ay)[1])/(h^3\omega)$. Indeed the quadratic terms in $f(y)-Ay$ have no first harmonic. The cubic first harmonic gives the projected resonant term after including the mean and second-harmonic corrections. The first harmonic of any further cubic change of coordinates cancels since $p(i\omega I-A)=0$. The test uses 64 equispaced phases at $h=.001,.002$ with extrapolation in $h^2$. It gives $-3.897405$ and the independent real hot-current response $-0.1213852$.

The final two tests start close to the leading harmonic amplitude predicted below the crossing and integrate for roughly four periods. They compare section amplitudes to the local asymptotic prediction. This is a short-time consistency test. Orbital stability follows from the separate Hopf argument.
