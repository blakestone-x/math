"use strict";
// Exact min-degree-two graph presentations in the exceptional n=7,8,9 cases.
const pc = x => {let z = 0; for (; x; x &= x - 1) z++; return z;};
function graph(n,h,H,parts) {
  const a = new Int32Array(n);
  function add(u,v) {a[u] |= 1 << v; a[v] |= 1 << u;}
  let z = 0;
  for (let i=0;i<h;i++) for (let j=i+1;j<h;j++,z++) if (H>>z&1) add(i,j);
  let s = h;
  for (const [r,i,j] of parts) {
    for (let k=s;k<s+r-1;k++) add(k,k+1);
    if (i<0) add(s,s+r-1);
    else {add(i,s); add(j,s+r-1);}
    s+=r;
  }
  return a;
}
function forcing(a,n) {
  let f=0,all=(1<<n)-1;
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++) {
    let B=(1<<i)|(1<<j)|(1<<k);
    for(;;) {
      let T=B;
      for(let t=B;t;t&=t-1) {
        const x=31-Math.clz32(t&-t), y=a[x]&~T;
        if(y&&!(y&(y-1))) T|=y;
      }
      if(T===B) break;
      B=T;
    }
    if(B===all)f++;
  }
  return f;
}
const rows=[];
for(let n=7;n<=9;n++)for(let h=0;h<=n;h++) {
  const l=n-h, s=Math.min(l,h*(h-1)/2), e=h===0?n:Math.ceil((l-s)/2);
  const U=2*l*(n-3)+3*h-e*(n-4), P=2*n*n-12*n+20;
  if(U<=P)continue;
  const types=[];
  for(let r=1;r<=l;r++) {
    if(r>=3)types.push([r,-1,-1]);
    for(let i=0;i<h;i++)for(let j=i+(r===1);j<h;j++)types.push([r,i,j]);
  }
  let total=0,twinFree=0,maximum=0;
  function go(i,L,p) {
    if(L===0) {
      for(let H=0;H<1<<(h*(h-1)/2);H++) {
        const a=Array.from(graph(n,h,H,p));
        if(a.some((x,i)=>pc(x)<(i<h?3:2)||i>=h&&pc(x)!==2))continue;
        total++;
        if(new Set(a).size<a.length)continue;
        twinFree++;
        const v=forcing(a,n);
        maximum=Math.max(maximum,v);
        if(v>P)throw Error(JSON.stringify({n,h,H,p,v,P}));
      }
      return;
    }
    for(let j=i;j<types.length;j++) {
      if(types[j][0]>L)break;
      p.push(types[j]); go(j,L-types[j][0],p); p.pop();
    }
  }
  go(0,l,[]);
  rows.push([n,h,total,twinFree,maximum,P]);
}
const expected = [[7,0,2,1,28,34],[7,1,3,2,12,34],[7,2,23,8,28,34],[7,3,123,51,26,34],[7,4,861,569,26,34],[8,1,4,2,14,52],[8,2,56,18,40,52],[8,3,471,171,37,52],[9,1,8,4,16,74],[9,2,118,40,54,74]];
if(JSON.stringify(rows)!==JSON.stringify(expected))throw Error(JSON.stringify(rows));
console.log("n,h,presentations,twin-free,max,path");
for(const row of rows) console.log(row.join(","));
