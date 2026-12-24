# Finite exact and numerical regression receipt
Exact integer fan generation for rational epsilon=1/den uses A^2=a*a, dot=a*(b+ja), step floor(dot^3/(100 den A^2)), cap J=ceil((N^2-a*b)/A^2), N^4>=10000 den. Route coefficients tested using integer determinants. Square-root bounds via scaled integer isqrt at scale 10^12 give conservative rational lower target and upper route length. Each term generator membership and endpoint sum verified; nonnegative coordinate increments ensure all partial sums in finite rectangle. 483,600 exact route checks total, zero interval or membership failures:
[
  {
    "den": 1,
    "N": 10,
    "generators": 64,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  },
  {
    "den": 10,
    "N": 18,
    "generators": 206,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  },
  {
    "den": 100,
    "N": 32,
    "generators": 650,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  },
  {
    "den": 1000,
    "N": 57,
    "generators": 2019,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  },
  {
    "den": 10000,
    "N": 100,
    "generators": 6206,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  },
  {
    "den": 100000,
    "N": 178,
    "generators": 19747,
    "tested": 80600,
    "exactIntervalFailures": 0,
    "routeMembershipOrEndpointFailures": 0
  }
]
Separate floating-point descriptive weight and stretch run (not proof) over 754,500 displacements to x<=500:
[
  {
    "eps": 1,
    "N": 10,
    "base": 33,
    "generators": 64,
    "weight": 1149.8808801749017,
    "scaled": 1149.8808801749017,
    "maxR": 1.0012429911228444,
    "relativeExcess": 0.001242991122844428,
    "failures": 0,
    "tested": 125750,
    "maxgap": 80
  },
  {
    "eps": 0.1,
    "N": 18,
    "base": 103,
    "generators": 206,
    "weight": 6732.41603042253,
    "scaled": 1197.2116806716363,
    "maxR": 1.0002604001304995,
    "relativeExcess": 0.0026040013049954958,
    "failures": 0,
    "tested": 125750,
    "maxgap": 247
  },
  {
    "eps": 0.01,
    "N": 32,
    "base": 325,
    "generators": 650,
    "weight": 38789.653582870866,
    "scaled": 1226.6365497078286,
    "maxR": 1.000037466596448,
    "relativeExcess": 0.003746659644798811,
    "failures": 0,
    "tested": 125750,
    "maxgap": 554
  },
  {
    "eps": 0.001,
    "N": 57,
    "base": 1001,
    "generators": 2019,
    "weight": 214973.97067152604,
    "scaled": 1208.887475488572,
    "maxR": 1.000004368088217,
    "relativeExcess": 0.004368088216910593,
    "failures": 0,
    "tested": 125750,
    "maxgap": 1229
  },
  {
    "eps": 0.0001,
    "N": 100,
    "base": 3045,
    "generators": 6206,
    "weight": 1171067.1554933682,
    "scaled": 1171.067155493368,
    "maxR": 1.0000004341027406,
    "relativeExcess": 0.004341027406429276,
    "failures": 0,
    "tested": 125750,
    "maxgap": 480
  },
  {
    "eps": 0.00001,
    "N": 178,
    "base": 9655,
    "generators": 19747,
    "weight": 6617441.507748795,
    "scaled": 1176.7659980366607,
    "maxR": 1.0000000427421336,
    "relativeExcess": 0.00427421336102185,
    "failures": 0,
    "tested": 125750,
    "maxgap": 249
  }
]
All six scaled generator weights epsilon^(3/4)*sum|g| lie between 1149 and 1227; maximum observed relative excess (stretch-1)/epsilon <0.0044. Numerical evidence only; theorem relies on exact symbolic proof.