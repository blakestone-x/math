const result=(()=>{let seed=90210;const rng=()=>seed=(Math.imul(seed,1664525)+1013904223)>>>0;const bit=i=>1n<<BigInt(i);const has=(a,i)=>!!(a&bit(i));function set(a,i,v){return v?a|bit(i):a&~bit(i)}
let pairs=0,edges=0,paths=0,eq=0,neq=0,zero=0,adj=0,dist1=0;
for(let [r,t,f,sizes] of [[3,1,0,[2]],[3,1,1,[3]],[3,1,4,[5]],[6,2,1,[2,3]],[6,2,4,[4,5]],[8,3,2,[3,4,5]],[8,3,10,[5,4,3]]]){
 let C=2*f+1,b=C*(1<<r),N=sizes.reduce((a,b)=>a+b,0),blocks=[];for(let g of sizes)blocks.push(Array.from({length:g},(_,i)=>i+blocks.flat().length));let bix=Array.from({length:N},(_,i)=>blocks.findIndex(v=>v.includes(i)));let label=i=>Math.floor(i/C);
 const synd=a=>{let s=0;for(let i=0;i<b;i++)if(has(a,i))s^=label(i);return s};
 const parity=z=>{let s=0;for(let i=0;i<N;i++)if(has(z,i))s^=1<<bix[i];return s}
 const typ=(z,w)=>{let p=parity(z),code=0,O=[],E=[];for(let i=t-1;i>=0;i--){let len=blocks[i].filter(k=>has(z^w,k)).length;let d=len===0?0:len%2?1:2;code=3*code+d;if(d===1)O.unshift(i);if(d===2)E.unshift(i)}return {p,O,E,s:p*(3**t)+code}}
 const catalog=(z,w)=>{let {p,O,E}=typ(z,w),allow=new Set();for(let j of [...O,...E]){let q=p^(1<<j);allow.add([Math.min(p,q),Math.max(p,q)].join(","));p=q}return allow};
 function run(c,d,z,w){if(c===d&&z===w)return;let D=Array.from({length:b},(_,i)=>i).filter(i=>has(c^d,i)),Q=Array.from({length:N},(_,i)=>i).filter(i=>has(z^w,i)),h=D.length+Q.length;
 let type=typ(z,w),delta=type.s^synd(d);if(delta===0)zero++;if(h===1)dist1++;
 let clones=Array.from({length:C},(_,i)=>i+C*delta),equal=clones.filter(i=>!has(c^d,i)),diff=clones.filter(i=>has(c^d,i));let ecase=equal.length>f;let chosen=(ecase?equal:diff).slice(0,f+1);if(chosen.length!==f+1)throw Error("majority");if(ecase)eq++;else neq++;
 let seenV=new Set(),seenE=new Set(),A=c|(z<<BigInt(b)),B=d|(w<<BigInt(b)),dataAllow=catalog(z,w);
 for(let e of chosen){let cc=c,zz=z,V=[A];function flipCtrl(i){cc^=bit(i);V.push(cc|(zz<<BigInt(b)))}function flipData(i){if(synd(cc)!==type.s)throw Error("slice");let pp=parity(zz);zz^=bit(i);let qq=parity(zz);if(!dataAllow.has([Math.min(pp,qq),Math.max(pp,qq)].join(",")))throw Error("data edge");V.push(cc|(zz<<BigInt(b)))} 
 if(ecase){flipCtrl(e);for(let j of D)flipCtrl(j)}else{let q=D.indexOf(e);for(let k=1;k<D.length;k++)flipCtrl(D[(q+k)%D.length])}
 if(cc!==(d^bit(e)))throw Error("park");
 for(let i of type.O)for(let j of blocks[i].filter(k=>has(z^w,k)))flipData(j);
 for(let i of type.E){let js=blocks[i].filter(k=>has(z^w,k));for(let j of js.slice(0,-1))flipData(j)}
 for(let i of [...type.E].reverse()){let js=blocks[i].filter(k=>has(z^w,k));flipData(js.at(-1))}
 flipCtrl(e);if(V.at(-1)!==B||V.length-1!==h+(ecase?2:0))throw Error("length/end");
 if(new Set(V).size!==V.length)throw Error("nonsimple");
 for(let v of V.slice(1,-1)){if(seenV.has(v))throw Error("intersection");seenV.add(v)}
 for(let i=1;i<V.length;i++){let key=[V[i-1],V[i]].sort((a,b)=>a<b?-1:1).join(",");if(seenE.has(key))throw Error("edge collision");seenE.add(key);edges++}paths++;
 }pairs++
 }
 // adversarial delta zero and nonzero, every clone majority count, distance one by single-coordinate changes, and mixed data.
 for(let q=0;q<Math.min(30,1<<r);q++)for(let cnt=0;cnt<=C;cnt++){
 let z=BigInt(rng()%(1<<N)),w=BigInt(rng()%(1<<N));if(q%7===0)w=z;else if(q%7===1)w=z^bit(0);
 let type=typ(z,w),delta=q%2===0?0:(q%(1<<r)),desired=type.s^delta;
 let d=0n;for(let i=0;i<2*b/10;i++)d^=bit(rng()%b);let corr=synd(d)^desired;if(corr)d^=bit(C*corr);
 let c=d;for(let i=0;i<cnt;i++)c^=bit(C*delta+i);for(let i=0;i<q%9;i++){let ix=rng()%b;if(label(ix)!==delta)c^=bit(ix)}
 run(c,d,z,w)
 }
 for(let i=0;i<Math.min(b,60);i++){let d=0n,c=bit(i);run(c,d,0n,0n)}
 for(let j=0;j<N;j++)run(0n,0n,0n,bit(j));
}
return {pairs,paths,edges,eq,neq,zero,dist1}
})();console.log(JSON.stringify(result));

