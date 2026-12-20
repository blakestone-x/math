// Deterministic exact-integer proof sanity checks; all operands < 2^53.
const assert = require('node:assert/strict');
let seed = 199195;
function rnd(n) { seed = (Math.imul(seed,1664525)+1013904223)>>>0; return seed % n; }
let zero=0, extra=0, repairs=0, peel=0, odd=0;
for (let trial=0; trial<240; trial++) {
  const nSmall=trial%4, nLarge=1+rnd(8), b=nSmall+nLarge+1, h=rnd(17), P=b+h+1;
  const t=64*P+rnd(32), H=8*(t+1), A=H*(2*t+H), m=9*t+40+Math.floor(t/2);
  const f=i=>2*(t+i)-1, avail=new Uint8Array(m+1); avail.fill(1,1);
  const blocked=new Set(); let mass=m*(2*t+m);
  const drop=i=>{ assert(avail[i]); avail[i]=0; mass-=f(i); };
  for (let z=0;z<h;z++) {
    let i=trial%3===0 ? 1+Math.floor(t/6)+z : trial%3===1 ? m-z : 1+rnd(m);
    while(blocked.has(i)) i=i===m?1:i+1;
    blocked.add(i); drop(i);
  }
  let used=new Set(blocked); let origTiles=[];
  for(let k=0;k<nSmall;k++){
    let selected=[];const q=1+rnd(4);
    for(let l=0;l<q;l++){
      let i=1+rnd(t); while(!avail[i]) i++;
      selected.push(i); drop(i); used.add(i);
    }
    const g=Math.min(H-1,selected.reduce((s,i)=>s+f(i),0)-rnd(4));
    assert(g>0&&g<H); assert(selected.reduce((s,i)=>s+f(i),0)>=g);
    origTiles.push([g,selected]);
  }
  let j=m;
  const ds=Array.from({length:nLarge},(_,k)=> H+((k+trial)%4===0? 1+rnd(6*t) : rnd(30*t)));
  const sum=ds.reduce((a,b)=>a+b,0), slack=trial%2===0 ? 0:rnd(7*t)+1;
  const anchor=mass-sum-slack;
  assert(anchor>=A);
  for(let g0 of ds){
    let g=g0, collected=[];
    function record(i){assert(!used.has(i)); used.add(i); drop(i); collected.push(i);}
    while(true){
      while(!avail[j]) j--;
      assert(j>=H);
      if(g<=3*(t+j)) break;
      g-=f(j); record(j); peel++; assert(g>=H);
    }
    if(g%2){
      let i=1; while(i<=j&&(!avail[i] || 4*f(i)<g || 3*f(i)>g)) i++;
      assert(i<=j); g-=f(i); record(i); odd++;
    }
    let got=false;
    for(let i=1;i<=j;i++){
      const z=g/2-2*t+1-i;
      if(z>i&&z<=j&&avail[i]&&avail[z]){
        assert(f(i)+f(z)===g); record(i); record(z); got=true; break;
      }
    }
    assert(got); repairs++;
    assert(collected.reduce((a,i)=>a+f(i),0)===g0);
  }
  const scanned=avail.reduce((s,v,i)=>s+v*f(i),0);
  assert.equal(scanned,mass); assert.equal(scanned,anchor+slack);
  if(slack===0) zero++; else extra++;
}
let bands=0;
for(let q=16;q<=256;q++){
  const m=2*q, t=2*m*m+1, H=8*(t+1), g=(2*q+1)*t, rem=m*(2*t+m)-g;
  const maxQ=q*(2*(t+m)-q), minQ1=(q+1)*(2*t+q+1);
  assert(g>H && rem>H && maxQ<g && g<minQ1); bands++;
}
console.log({zero,extra,repairs,peel,odd,bands});
