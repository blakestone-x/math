const assert=require("node:assert/strict");
const sizes=Array(32).fill(0);for(let i=1;i<32;i++)sizes[i]=sizes[i&(i-1)]+1;
const masks=Array.from({length:32},(_,m)=>m).filter(m=>sizes[m]>=2).sort((a,b)=>sizes[b]-sizes[a]);
const pairs=masks.filter(m=>sizes[m]===2);
const bits=Array.from({length:32},(_,m)=>[0,1,2,3,4].filter(i=>m>>i&1));
const slots=Array(5).fill(5),cap=Array(10).fill(2),save=Array(32).fill(0);
const W=Array.from({length:26},(_,i)=>153n**BigInt(i)*200n**BigInt(25-i));
const sign=sizes.map(x=>x%2?-1n:1n);let count=0,best=[0n,0n,0n];
function walk(i,c0){if(i===masks.length){
 let a=0n;for(let j=0;j<32;j++)a+=sign[j]*W[5*sizes[j]-save[j]];
 if(a>best[c0])best[c0]=a;count++;return;
}
let m=masks[i],v=bits[m],q=pairs.flatMap((x,k)=>(x&m)===x?[k]:[]);
let u=Math.min(...v.map(x=>slots[x]),...q.map(x=>cap[x]));
for(let c=0;c<=u;c++){
 walk(i+1,m===31?c:c0);
 if(c<u){for(let x of v)slots[x]--;for(let x of q)cap[x]--;for(let j=0;j<32;j++)save[j]+=Math.max(0,sizes[j&m]-1);}
}
for(let x of v)slots[x]+=u;for(let x of q)cap[x]+=u;
for(let j=0;j<32;j++)save[j]-=u*Math.max(0,sizes[j&m]-1);
}
walk(0,0);assert.equal(count,427780);
assert.deepEqual(best,[1229320061711380751374268888379392n*10n**24n,13479694845787033568096145932288n*10n**26n,149266977982140747510867974539129933129472n*10n**16n]);
const D=200n**32n, base=153n*200n**31n-153n**7n*200n**25n,coef=6n*47n*153n**6n;
const [g0,g1,g2]=best.map(b=>base-coef*b),bad=base-coef*200n**25n;
const total=[6n*g0,5n*g0+g1,4n*g0+2n*g1,5n*g0+g2].reduce((a,b)=>a<b?a:b);
assert(125n*(499n*total+6n*bad)>500n*6n*63n*D);
const N=v=>[1,3,8,-1,-3,-8].map(d=>(v+d+21)%21);
for(let v=0;v<21;v++){
 const nb=N(v);let repeated=0;
 for(const u of nb)assert(!N(u).some(w=>nb.includes(w)));
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){const common=N(nb[i]).filter(w=>N(nb[j]).includes(w)).length;assert(common<=3);repeated+=+(common===3);}
 assert.equal(repeated,6);
}
console.log("427780 overlap profiles, exact mixture margin and strict-scope factor verified.");
