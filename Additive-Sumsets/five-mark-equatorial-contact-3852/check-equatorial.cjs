"use strict";
const assert = require("node:assert/strict");
let shapes = 0, points = 0, contacts = 0;
for (let j = 1; j <= 48; ++j) for (let i = 0; 2 * i <= j; ++i) {
  // s=i/j, h*=n/d. Coordinates have common denominator T.
  const n = 4 * i <= j ? 3 * j : 2;
  const d = 4 * i <= j ? 5 * j - 2 * i : 3;
  const T = 2 * j * d, Y = 2 * j * n;
  const R = T - Y / 2, P = 2*T - 2*(j+i)*n, Q = 2*T-2*(2*j-i)*n;
  assert(R>T/2 && P>=Q && Q>=R && Q-T/2<R);
  const r = Math.min(R, P-T/2);
  assert.equal(r-(T/2-Q),T);
  assert(r>=T/2 && r<T);
  assert(5*Y>=3*T && 2*Y>T);
  const v = (a,b,c) => [T*a+(2*r-T)*b+r*c,T*b+(T/2)*c,Y*c];
  const gauge2j = ([u,w,h]) => Math.max(2*j*Math.abs(h),
     j*Math.abs(u+w)+(j+i)*Math.abs(h),
     j*Math.abs(u-w)+(2*j-i)*Math.abs(h),
     2*j*Math.max(Math.abs(u),Math.abs(w))+j*Math.abs(h));
  for(const x of [[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[-1,0,1],[0,-1,1],[-1,-1,1]]) {
    assert.equal(gauge2j(v(...x)),2*j*T); ++contacts;
  }
  for(let a=-3;a<=3;++a) for(let b=-3;b<=3;++b) for(let c=-3;c<=3;++c) {
    if(!a&&!b&&!c) continue;
    assert(gauge2j(v(a,b,c))>=2*j*T); ++points;
  }
  ++shapes;
}
console.log({shapes,contacts,points});
