'use strict';
const assert=require('assert');
let graphs=0, subsetChecks=0, localChecks=0, gapChecks=0, weightedChecks=0, variantChecks=0;
function localOff(side,inside,a,b,t,M,ap=a>0,bp=b>0){
 let q1,p1,q2,p2;
 if(side===0){q1=!inside&&ap?a-t:M;p1=-b;q2=inside?M:a;p2=bp?t-b:-M;}
 else{q1=a;p1=!inside&&bp?t-b:-M;q2=ap?a-t:M;p2=inside?-M:-b;}
 return q1>=p1&&q2>=p2;
}
function localLower(side,guard,a,b,t,M){
 return side===0?(guard?a-t:M)>=-b:a>=(guard?t-b:-M);
}
function pop(x){let s=0;while(x){s+=x&1;x>>>=1;}return s;}
// Every labelled graph n<=6, every subset, literal global/local conditions and size encodings.
for(let n=1;n<=6;n++){
 let edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
 const A=(1<<Math.floor(n/2))-1,B=((1<<n)-1)^A,M=n+2;
 for(let mask=0;mask<(1<<edges.length);mask++){
  const adj=Array(n).fill(0);edges.forEach(([u,v],i)=>{if(mask>>i&1){adj[u]|=1<<v;adj[v]|=1<<u;}});graphs++;
  for(let S=0;S<(1<<n);S++){
   let ok=true,enc=true,def=true,denc=true,glo=true,genc=true;
   const x=S&A,y=S&B;
   for(let v=0;v<n;v++){
    const a=pop(adj[v]&x),b=pop(adj[v]&y),d=pop(adj[v]),inside=(S>>v&1)!==0, side=(A>>v&1)?0:1;
    const t=Math.ceil((d+1)/2),u=Math.ceil((d-1)/2);
    const o=inside||a+b===0||a+b>=d-a-b+1;
    const e=localOff(side,inside,a,b,t,M);
    assert.strictEqual(e,o);localChecks++;
    const dd=!inside||a+b+1>=d-a-b,de=localLower(side,inside,a,b,u,M);
    const gg=inside||a+b>0,ge=localLower(side,!inside,a,b,1,M);
    assert.strictEqual(de,dd);assert.strictEqual(ge,gg);
    ok&&=o;enc&&=e;def&&=dd;denc&&=de;glo&&=gg;genc&&=ge;
   }
   const sx=pop(x),sy=pop(y),s=sx+sy;
   assert.strictEqual(enc,ok);
   for(let k=1;k<=n;k++){
    const low=sx>=1-sy,high=k-sx>=sy,exact=sx>=k-sy&&high;
    assert.strictEqual(enc&&low&&high,ok&&s>0&&s<=k);
    assert.strictEqual(enc&&exact,ok&&s===k);
    assert.strictEqual(enc&&denc&&genc&&low&&high,ok&&def&&glo&&s>0&&s<=k);variantChecks++;
   }
   subsetChecks++;
  }
 }
}
// All small integer half-counts, thresholds, activation statuses, and membership.
for(let side=0;side<2;side++)for(let inside=0;inside<2;inside++)
for(let a=0;a<=20;a++)for(let b=0;b<=20;b++)for(let t=-3;t<=43;t++){
 assert.strictEqual(localOff(side,!!inside,a,b,t,100),!!inside||a+b===0||a+b>=t);localChecks++;
}
// General lower-prefix/gap encoding + upper mask, for all small integer values.
function gapEnc(side,guard,a,b,h,t,u,M){
 let ok=side===0?(!guard?M:u-a)>=b:-a>=(guard?b-u:-M);
 // Upper bound: for A, query u-a >= b; for B, query -a >= b-u.
 for(let i=0;i<=h+1;i++){
  let q=side===0?(guard&&a>=i?a-t:M):(a>=i?a-t:M);
  let p=side===0?(b>=h+1-i?-b:-M):(guard&&b>=h+1-i?-b:-M);
  ok&&=q>=p;
 }return ok;
}
for(let side=0;side<2;side++)for(let guard=0;guard<2;guard++)
for(let a=0;a<=12;a++)for(let b=0;b<=12;b++)
for(let h=-1;h<=6;h++)for(let t=h+2;t<=18;t++)for(let u=t;u<=20;u++){
 assert.strictEqual(gapEnc(side,!!guard,a,b,h,t,u,100),!guard||(a+b<=h)||(a+b>=t&&a+b<=u));gapChecks++;
}
// Weighted count guards versus actual adjacency guards, including zero selected weight.
let seed=0x93fe1b83;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n;}
for(let j=0;j<200000;j++){
 const side=rnd(2),inside=!!rnd(2),a0=rnd(9),b0=rnd(9);
 // exact rational weights in eighteenth units, including zero.
 let a=0,b=0;for(let i=0;i<a0;i++)a+=rnd(40);for(let i=0;i<b0;i++)b+=rnd(40);
 let t=rnd(800)-50,M=1000;
 assert.strictEqual(localOff(side,inside,a,b,t,M),inside||a+b===0||a+b>=t);
 assert.strictEqual(localOff(side,inside,a,b,t,M,a0>0,b0>0),inside||a0+b0===0||a+b>=t);weightedChecks+=2;
}
console.log('all labeled graphs with 1..6 vertices:',graphs);
console.log('all subset offensive certificates:',subsetChecks,'PASS');
console.log('direct local threshold/guard checks:',localChecks,'PASS');
console.log('cardinality, exact size, global-powerful concatenation:',variantChecks,'PASS');
console.log('integer bounded-prefix/gap membership checks:',gapChecks,'PASS');
console.log('weighted activation checks (including zero weights):',weightedChecks,'PASS');
console.log('Checks validate the encodings; global time uses the cited exact dominance theorem.');
