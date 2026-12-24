// Exhaustive small gap-incidence / digit tests, Node.js; not an FPT solver.
"use strict";
const assert=require("assert");
function cross(a,b,c,d) {if(a>b)[a,b]=[b,a];if(c>d)[c,d]=[d,c];return a<c&&c<b&&b<d||c<a&&a<d&&d<b;}
let families=0, sigpairs=0, starpairs=0, digitpairs=0;
for(let n=1;n<=7;n++){
 const edges=[];for(let a=1;a<=n;a++)for(let b=a+1;b<=n;b++)edges.push([a,b]);
 function rec(k,E){if(k<edges.length){rec(k+1,E);const [a,b]=edges[k];if(E.every(([c,d])=>!cross(a,b,c,d)))rec(k+1,E.concat([[a,b]]));return;}
 families++;
 const cls=Array.from({length:n+1},(_,g)=>E.map(([a,b],j)=>a<=g&&g<b?j:-1).filter(x=>x>=0).join(","));
 const groups=new Map();for(let g=0;g<=n;g++){if(!groups.has(cls[g]))groups.set(cls[g],[]);groups.get(cls[g]).push(g);}
 const stars=[];for(const group of groups.values())for(const g of group)stars.push([2*group[0]-1,2*g]);
 for(const [a,b] of stars)for(const [c,d] of stars){assert(!cross(a,b,c,d));starpairs++;}
 for(let g=0;g<=n;g++)for(let h=g;h<=n;h++){const x=2*g+1,y=2*h+1/2; // old vertices at 2a; both new in gap order even if equal
 const crosses=E.some(([a,b])=>cross(x,y,2*a,2*b));assert.strictEqual(cls[g]===cls[h],!crosses);sigpairs++;}
 }
 rec(0,[]);
}
for(let n=1;n<=128;n++){const L=Math.ceil(Math.log2(n+1));for(let g=0;g<=n;g++)for(let h=0;h<=n;h++){let count=+(g===h);for(let t=0;t<L;t++)count+=+((g>>t&1)===0&&(h>>t&1)===1&&(g>>(t+1))===(h>>(t+1)));assert.strictEqual(count,+(g<=h));digitpairs++;}}
console.log(JSON.stringify({families,sigpairs,starpairs,digitpairs,failures:0}));
