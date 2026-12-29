
let polys=0,collisions=0,profiles=0,classes=0,scalarPairs=0,scalarT=0;
for(let p of [3,5,7])for(let n=1;n<=5;n++)for(let w=0;w<=2;w++){
 let R=Math.min(23,p*p+3),pp=BigInt(p),mod=pp**BigInt(n*w+1),cl=pp**BigInt(w+1);let M=new Map();
 function rec(A,min){if(A.length===n){let f=[1n];for(let a of A){let g=Array(f.length+1).fill(0n);for(let i=0;i<f.length;i++){g[i]=(g[i]-BigInt(a)*f[i])%mod;g[i+1]=(g[i+1]+f[i])%mod}f=g}
 let key=f.map(x=>(x+mod)%mod).join(","),v=A.map(a=>Number(BigInt(a)%cl)).sort((a,b)=>a-b).join(",");polys++;if(M.has(key)){collisions++;if(M.get(key)!==v)throw Error("cluster count mismatch");profiles++;}else M.set(key,v);return}for(let a=min;a<R;a++)rec(A.concat(a),a)}
 rec([],0);classes+=M.size;
}
for(let p of [3,5,7,11])for(let t=1;t<p;t++){
 let squares=new Set(Array.from({length:p},(_,a)=>(a*a)%p));if(squares.has((p-t)%p))continue;for(let e=2;e<=(p<11?3:2);e++){let P=p**e;scalarT++;for(let x=0;x<P;x++)for(let y=0;y<P;y++){let z=(x*x+t*y*y)%P;scalarPairs++;if(z){let w=0;while(z%p===0){z/=p;w++}if(w%2)throw Error("odd valuation norm")}}}
}
console.log({polys,collisions,profiles,classes,scalarPairs,scalarT});
