"use strict";
const top=4*64**3+2000,comp=new Uint8Array(top+1);for(let p=2;p*p<=top;p++)if(!comp[p])for(let t=p*p;t<=top;t+=p)comp[t]=1;
function factor(n){let a=[];for(let p=2;p*p<=n;p++)if(n%p===0){let e=0;while(n%p===0){n/=p;e++}a.push([p,e]);}if(n>1)a.push([n,1]);return a}
let fixtures=0,vectors=0,pairs=0,twos=0,maxMod=0n,withCollision=0;
for(let h=1;h<=64;h++){let hp=factor(h),p=4*h**3+1;for(let l=0;l<3;l++){while(comp[p])p++;if(p<=4*h**3||p===2||h%p===0)throw Error("prime threshold");
 for(let e=1;e<=4;e++){let m=BigInt(h)*BigInt(p)**BigInt(e),R=4n*m-1n,fs=[...hp,[p,e]],ds=[1n];for(let [q,f] of fs){let a=ds.slice(),power=1n;for(let j=1;j<=2*f;j++){power*=BigInt(q);for(let v of a)ds.push(v*power);}}
 let hist=new Map;for(let d of ds){let w=(((-4n*d)%R)+R)%R;if(w===0n)throw Error("not unit");let z=hist.get(w);if(z!==undefined){if(z===null)throw Error("triple collision");if(d!==4n*m*z&&z!==4n*m*d)throw Error("noncanonical collision");pairs++;hist.set(w,null);}else hist.set(w,d);}
 let f=hp.find(([q])=>q===2)?.[1]||0,N=fs.reduce((s,[q,j])=>s*(2*j+1),1),expected=f>=2?(f-1)*fs.filter(([q])=>q!==2).reduce((s,[q,j])=>s*(j+1),1):0;
 if(ds.length!==N||hist.size!==N-expected)throw Error("formula");if(expected){withCollision++;twos+=expected;}fixtures++;vectors+=N;if(R>maxMod)maxMod=R;
 }p++;}}
if(pairs!==twos)throw Error("aggregate pair count");
console.log(JSON.stringify({fixtures,vectors,pairs,withCollision,maxMod:maxMod.toString()}));
