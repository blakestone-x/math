// Exact combinatorial diagnostics for the finite witness construction.
let cases=0,negative=0,rotationChecks=0,swapChecks=0,positive=0;
function delta(w){let i=w.indexOf('y'),j=w.indexOf('z');return (j-i-1+w.length)%w.length;}
function words(i,m){let w='x'.repeat(m-i)+'y'+'x'.repeat(i)+'z',a=[];for(let t=0;t<w.length;t++)a.push(w.slice(t)+w.slice(0,t));return [...new Set(a)];}
for(let m=1;m<=11;m++)for(let mask=0;mask<2**Math.max(0,m-1);mask++){
 const A=[];for(let k=2;k<=m;k++)if(mask>>(k-2)&1)A.push(k);
 let B=new Set([0]),q=[0];while(q.length){let i=q.pop();for(let k of A)for(let j of [i-k,i+k])if(j>=0&&j<=m&&!B.has(j)){B.add(j);q.push(j);}}
 cases++; if(B.has(m)){positive++;continue;}negative++;
 let Z=new Set();for(let i of B)for(let w of words(i,m)){if(delta(w)!==i)throw Error('delta');Z.add(w);}
 if(!Z.has('x'.repeat(m)+'yz')||Z.has('x'.repeat(m)+'zy'))throw Error('witness');
 for(let w of Z){for(let t=0;t<w.length;t++){rotationChecks++;if(!Z.has(w.slice(t)+w.slice(0,t)))throw Error('rotation');}
 for(let k of A)for(let s=k;s<=m;s+=k){if(!w.startsWith('x'.repeat(s)))continue;
 for(let j=s+1;j<w.length;j++){let swapped=w.slice(0,s)+w.slice(j)+w.slice(s,j);swapChecks++;if(!Z.has(swapped))throw Error('power-swap');}}
 }
}
console.log(JSON.stringify({cases,positive,negative,rotationChecks,swapChecks}));
