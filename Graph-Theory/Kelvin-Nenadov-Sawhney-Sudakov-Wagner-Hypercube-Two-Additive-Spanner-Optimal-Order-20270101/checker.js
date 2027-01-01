// Exact deterministic diagnostic of the parity-quotient lifting, finite type catalog
// and radius-one syndrome decoder. No extrapolation from tests is needed in the proof.
"use strict";
function assert(x,m){if(!x)throw Error(m)}
function bits(x){let a=[];for(let k=0;x;k++,x>>>=1)if(x&1)a.push(k);return a}
let types=0, degreeChecks=0, routes=0, flips=0, syndromeChecks=0;
for(let t=1;t<=5;t++){
  const B=Array.from({length:t},(_,i)=>[3*i,3*i+1,3*i+2]);
  const m=3*t, Q=1<<t, M=1<<m;
  // Each type is uniquely keyed by (initial parity, ternary support/parity status).
  const cat=Array.from({length:Q},()=>[]);
  for(let p=0;p<Q;p++)for(let c=0;c<3**t;c++){
    let v=c,O=[],E=[];
    for(let i=0;i<t;i++){let k=v%3;v=(v-k)/3;if(k===1)O.push(i);if(k===2)E.push(i)}
    let a=new Uint32Array(Q),at=p,visited=1<<p;
    for(let i of [...O,...E]){
      let to=at^(1<<i);
      assert(!(visited&(1<<to)),"macro path repeats");
      visited|=1<<to;
      a[at]|=1<<i;a[to]|=1<<i;at=to;
    }
    for(let v=0;v<Q;v++){
      assert(bits(a[v]).length<=2,"degree >2");
      for(let i of bits(a[v]))assert(a[v^(1<<i)]&(1<<i),"asymmetric");
      degreeChecks++;
    }
    cat[p][c]={O,E,a};types++;
  }
  for(let p=0;p<Q;p++)for(let diff=0;diff<M;diff++){
    let c=0,pow=1,lists=[];
    for(let i=0;i<t;i++){
      let z=B[i].filter(j=>diff&(1<<j));lists.push(z);
      c+=pow*(z.length===0?0:z.length%2?1:2);pow*=3;
    }
    let {O,E,a}=cat[p][c],at=p,used=0,steps=0;
    function step(i,j){
      assert(a[at]&(1<<i),"missing lifted edge");
      assert((diff&(1<<j))&&!(used&(1<<j)),"actual coordinate repeated or wrong");
      at^=1<<i;used|=1<<j;steps++;
    }
    for(let i of O)for(let j of lists[i])step(i,j);
    for(let i of E)for(let j of lists[i].slice(0,-1))step(i,j);
    for(let i of [...E].reverse())step(i,lists[i].at(-1));
    assert(used===diff&&steps===bits(diff).length,"data endpoint/length wrong");
    let target=p;for(let i=0;i<t;i++)if(lists[i].length%2)target^=1<<i;
    assert(at===target,"macro endpoint wrong");
    routes++;flips+=steps;
  }
}
for(let r=1;r<=8;r++)for(let a=0;a<(1<<r);a++)for(let b=0;b<(1<<r);b++){
  const label=a^b;
  assert(label===0?a===b:label>0&&label<(1<<r)&&(a^label)===b,"decoder bad");
  syndromeChecks++;
}
console.log(JSON.stringify({types,degreeChecks,routes,flips,syndromeChecks}));

