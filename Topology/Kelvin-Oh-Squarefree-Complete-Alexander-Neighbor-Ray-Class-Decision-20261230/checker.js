// Exact finite residue-state diagnostics for Oh's prior two examples.
// Not a general ray class computation or a proof by finite tests beyond these fixtures.
function run(p,gen,unitgens,full){
const mul=(i,j)=>((Math.floor(i/p)*Math.floor(j/p))%p)*p+(i%p*(j%p)%p), enc=(a,b)=>a*p+b,one=enc(1,1), units=[];
for(let a=1;a<p;a++)for(let b=1;b<p;b++)units.push(enc(a,b));
const image=new Set([one]);let queue=[one];
for(let i=0;i<queue.length;i++)for(let z of unitgens){let t=mul(queue[i],z);if(!image.has(t)){image.add(t);queue.push(t)}}
let inv=i=>units.find(j=>mul(i,j)===one);
if(!full){let target=enc(3,3),pass=false;for(let sign of [1,p-1])for(let s of image){let v=mul(mul(target,enc(sign,sign)),inv(s));if(image.has(v)&&Math.floor(s/p)===v%p&&s%p===Math.floor(v/p))pass=true;}return{p,unitImage:image.size,allUnits:units.length,index:units.length/image.size,targetInImage:image.has(target),unitIdealPass:pass};}
let code=(a,b)=>a*(p*p)+b,decode=z=>[Math.floor(z/(p*p)),z%(p*p)];
let id=[code(one,one)],key=t=>t.join(','),states=[id],seen=new Set([key(id)]),tests=0,fail=0;
for(let k=0;k<states.length;k++){let T=states[k];
for(let g of gen){let out=new Set();for(let z of T){let [a,b]=decode(z);out.add(code(mul(a,g),b));out.add(code(a,mul(b,g)));}let arr=[...out].sort((a,b)=>a-b),s=key(arr);if(!seen.has(s)){seen.add(s);states.push(arr)}}
let [a,b]=decode(T[0]),tot=mul(a,b);for(let r of image){let w=mul(tot,r);if(Math.floor(w/p)!==w%p)continue;tests++;let pass=false;
for(let z of T){let [u0,v0]=decode(z);for(let s of image){let u=mul(u0,s),v=mul(v0,mul(r,inv(s)));if(Math.floor(u/p)===v%p&&u%p===Math.floor(v/p)){pass=true;break}}if(pass)break;}if(!pass)fail++}}
return{p,unitImage:image.size,allUnits:units.length,states:states.length,tests,fail};
}
const r5=run(5,[2,10],[16,8],true), r17=run(17,[],[16*17+16,7*17+12,6*17+11,3*17+3],false);
if(r5.states!==81||r5.tests!==1028||r5.fail!==0||r17.unitImage!==128||r17.index!==2||!r17.targetInImage||r17.unitIdealPass)throw Error('unexpected result');
console.log(JSON.stringify({r5,r17}));