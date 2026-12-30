// Exact independent enumeration of homomorphisms and fixed subgroups
const out=[];
function run(p,exps){
 const ds=exps.map(e=>p**e), strides=ds.map((_,i)=>ds.slice(0,i).reduce((a,b)=>a*b,1)), n=ds.reduce((a,b)=>a*b,1); 
 const coords=Array.from({length:n},(_,x)=>ds.map((d,i)=>Math.floor(x/strides[i])%d));
 const enc=x=>x.reduce((s,a,i)=>s+a*strides[i],0);
 const add=coords.map(x=>coords.map(y=>enc(x.map((a,i)=>(a+y[i])%ds[i]))));
 const mul=(x,k)=>enc(coords[x].map((a,i)=>a*k%ds[i]));
 const bit=x=>1n<<BigInt(x), mask=xs=>xs.reduce((s,x)=>s|bit(x),0n), elems=m=>Array.from({length:n},(_,x)=>x).filter(x=>m&bit(x)), sz=m=>elems(m).length;
 let sub=new Set([1n]), queue=[1n];for(let z=0;z<queue.length;z++){let H=queue[z],h=elems(H);for(let x=1;x<n;x++)if(!(H&bit(x))){let K=H,v=x;while(!(H&bit(v))){for(let y of h)K|=bit(add[y][v]);v=add[v][x]}if(!sub.has(K)){sub.add(K);queue.push(K)}}}
 const autFix=new Set, fixCounts=new Map, pointCounts=new Map;let auts=0,endom=0;const choices=exps.map(e=>coords.map((_,x)=>x).filter(x=>mul(x,p**e)===0));const im=Array(exps.length);
 function visit(i){if(i<im.length){for(let x of choices[i]){im[i]=x;visit(i+1)}return}endom++;let images=coords.map(a=>a.reduce((s,k,j)=>add[s][mul(im[j],k)],0));if(new Set(images).size!==n)return;auts++;let H=mask(images.map((y,x)=>x===y?x:-1).filter(x=>x>=0));autFix.add(H);fixCounts.set(H,(fixCounts.get(H)||0n)+1n)}
 visit(0);
 let M=Math.max(...exps), As=Array.from({length:M+2},(_,e)=>e===0?0n:mask([...new Set(coords.map((_,x)=>mul(x,p**(e-1))))].filter(x=>mul(x,p)===0)));
 let singleton=exps.filter(e=>exps.filter(a=>a===e).length===1);
 for(let H of sub){let cos=Array(n).fill(-1), reps=[],he=elems(H);for(let x=0;x<n;x++)if(cos[x]<0){let j=reps.length;reps.push(x);for(let y of he)cos[add[x][y]]=j}let qsets=Array.from({length:M+2},(_,e)=>e===0?[]:[...new Set(reps.map(x=>cos[mul(x,p**(e-1))]))].filter(y=>cos[mul(reps[y],p)]===0));
 let pred=p!==2||singleton.every(e=>{let Q=qsets[e+1], proj=[...new Set(elems(As[e]).map(x=>cos[x]))], total=new Set;for(let a of Q)for(let b of proj)total.add(cos[add[reps[a]][reps[b]]]);return total.size<=sz(As[e+1])});
 if(pred!==autFix.has(H))throw Error("criterion "+p+" "+exps+" "+H);
 const Qp=[...new Set(reps.map(x=>cos[mul(x,p)]))]; let C=1n,num=1n,den=1n;
 for(let e=1;e<=M;e++){let me=exps.filter(k=>k===e).length;if(!me)continue;let killed=reps.map((x,j)=>cos[mul(x,p**e)]===0?j:-1).filter(j=>j>=0);C*=BigInt(killed.length)**BigInt(me);let killedPrev=reps.map((x,j)=>cos[mul(x,p**(e-1))]===0?j:-1).filter(j=>j>=0);let D=new Set;for(let a of Qp)for(let b of killedPrev)D.add(cos[add[reps[a]][reps[b]]]);let Adiv=coords.map((_,x)=>x).filter(x=>mul(x,p**e)===0);let I=new Set;for(let x of Adiv)for(let z of D)I.add(cos[add[x][reps[z]]]);let rr=I.size/D.size,r=0;while(rr>1){if(rr%p)throw Error('rank');rr/=p;r++}for(let j=1;j<=r;j++){let pp=BigInt(p)**BigInt(j);num*=pp-1n;den*=pp}}
 if(C*num%den)throw Error('nonint count');C=C*num/den;let actual=[...fixCounts].filter(([K])=>(K&H)===H).reduce((s,[K,c])=>s+c,0n);if(C!==actual)throw Error('point count');pointCounts.set(H,C);
 }
 for(let H of sub){let E=0n;for(let K of sub)if((K&H)===H&&elems(K).every(x=>H&bit(mul(x,p)))){let ratio=sz(K)/sz(H),d=0;while(ratio>1){ratio/=p;d++}E+=(d%2?-1n:1n)*(BigInt(p)**BigInt(d*(d-1)/2))*pointCounts.get(K)}if(E!==(fixCounts.get(H)||0n))throw Error('Mobius count')}
 let meet=[...autFix].every(H=>[...autFix].every(K=>autFix.has(H&K)));
 const contained=(H,K)=>H!==K&&(H&K)===H;
 let dense=true;for(let H of sub)for(let K of sub)if(contained(H,K)&&[...sub].some(J=>contained(H,J)&&contained(J,K))&&![...autFix].some(J=>contained(H,J)&&contained(J,K)))dense=false;
 let predMeet=p!==2||singleton.length===0||(singleton.includes(M)&&singleton.every(e=>e>=M-1));
 let allowed=h=>singleton.every(e=>e===h||e===h-1);
 let predDense=p!==2||exps.every(e=>e===1||allowed(e))&&(allowed(1)||exps.filter(e=>e===1).length<=1);
 if(meet!==predMeet||dense!==predDense)throw Error("lattice/dense");
 out.push({p,exps,n,endom,auts,subgroups:sub.size,fixed:autFix.size,meet,dense});
}
function parts(n,min=1){if(n===0)return [[]];return Array.from({length:n-min+1},(_,i)=>i+min).flatMap(i=>parts(n-i,i).map(a=>[i,...a]));}
for(let p of [2,3])for(let k=1;k<=(p===2?5:3);k++)for(let exps of parts(k))if(!(p===2&&k===5&&exps.length===5))run(p,exps);
console.log(JSON.stringify(out));
