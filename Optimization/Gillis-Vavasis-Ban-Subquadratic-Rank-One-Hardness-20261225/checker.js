// Finite deterministic regressions for the dyadic Ferrers decomposition used in the proof.
let seed=0x4f1a8c23;
function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}
function H(i,j){let k=i&j,p=0;while(k){p^=1;k&=k-1}return p?-1:1;}
function dyadicPrefix(n){let out=[],a=0;while(n){let s=1;while(s*2<=n)s*=2;out.push([a,s]);a+=s;n-=s;}return out;}
let tests=0,rects=0,maxErr=0;
for(let L of [2,4,8,16,32,64])for(let t=0;t<150;t++){
 let uu=Array.from({length:L},()=>rnd(21)-10),vv=Array.from({length:L},()=>rnd(21)-10),thr=rnd(201)-100,actual=0,covered=Array.from({length:L},()=>Array(L).fill(0));
 for(let i=0;i<L;i++)for(let j=0;j<L;j++)if(uu[i]*vv[j]>=thr)actual+=H(i,j);
 let sum=0;
 for(let s of [0,1])for(let q of [0,1]){
   let rr=Array.from({length:L},(_,i)=>i).filter(i=>(uu[i]<0?1:0)===s);
   let cc=Array.from({length:L},(_,i)=>i).filter(i=>(vv[i]<0?1:0)===q);
   // Sort so predicate is prefix for every row: product positive => descending |v|, negative=>ascending |v|.
   cc.sort((i,j)=> s===q?Math.abs(vv[j])-Math.abs(vv[i]):Math.abs(vv[i])-Math.abs(vv[j]));
   let R=new Map();for(let i of rr){let n=cc.filter(j=>uu[i]*vv[j]>=thr).length;
     if(cc.some((j,k)=>(uu[i]*vv[j]>=thr)!==(k<n)))throw Error("not a prefix");
     for(let [a,b] of dyadicPrefix(n)){let key=a+","+b;if(!R.has(key))R.set(key,{a,b,rows:[]});R.get(key).rows.push(i);}
   }
   let perSize=new Map();
   for(let {a,b,rows} of R.values()){
     rects++;let z=0;for(let i of rows)for(let j of cc.slice(a,a+b)){z+=H(i,j);covered[i][j]++;}
     sum+=z;if(z*z>L*rows.length*b)throw Error("spectral cut inequality");
     let p=perSize.get(b)||{rows:new Set(),cols:new Set()};
     for(let i of rows){if(p.rows.has(i))throw Error("duplicate row at a scale");p.rows.add(i)}
     for(let j of cc.slice(a,a+b)){if(p.cols.has(j))throw Error("duplicate col at a scale");p.cols.add(j)}
     perSize.set(b,p);
   }
 }
 if(sum!==actual)throw Error("Ferrers discrepancy mismatch");
 for(let i=0;i<L;i++)for(let j=0;j<L;j++)if(covered[i][j]!==+(uu[i]*vv[j]>=thr))throw Error("cell partition mismatch");
 let bound=4*Math.pow(L,1.5)*(Math.log2(L)+1);if(Math.abs(actual)>bound+1e-9)throw Error("discrepancy bound");
 maxErr=Math.max(maxErr,Math.abs(actual)/bound); tests++;
}
const result={tests,rects,maxRatioToBound:maxErr,status:"PASS"}; if(typeof nodeOutput==="function")nodeOutput(result);else console.log(JSON.stringify(result));