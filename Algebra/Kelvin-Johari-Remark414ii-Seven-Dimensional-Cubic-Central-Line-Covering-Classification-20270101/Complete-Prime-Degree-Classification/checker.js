// Exact finite remainder of prime-degree character separation.
let cases=0,pairs=0,triples=0;
function run(d,q,h){
 const Q=BigInt(q),P=Array.from({length:d},(_,i)=>Q**BigInt(i));
 const N=(Q**BigInt(d)-1n)/(Q-1n),M=N/BigInt(h);
 const residues=new Map;
 const add=(key,value)=>{let s=String(value%M);if(residues.has(s)&&residues.get(s)!==key)throw Error(JSON.stringify({d,q,h,key,old:residues.get(s)}));residues.set(s,key)};
 for(let i=0;i<d;i++)for(let j=i+1;j<d;j++){pairs++;add(i+","+j,P[i]+P[j])}
 for(let i=0;i<d;i++)for(let j=i;j<d;j++)for(let k=j;k<d;k++)if(i!==k){triples++;add(i+","+j+","+k,P[i]+P[j]+P[k])}
 cases++;
}
for(let d of [5,7,11])for(let t=1;t<=3;t++)run(d,t*d+1,d);
for(let d of [5,7,11,13,17,19,23])run(d,3,1);
for(let d of [5,7,11,13,17,19])run(d,4,1);
console.log("PASS cases="+cases+" pair weights="+pairs+" triple weights="+triples);
