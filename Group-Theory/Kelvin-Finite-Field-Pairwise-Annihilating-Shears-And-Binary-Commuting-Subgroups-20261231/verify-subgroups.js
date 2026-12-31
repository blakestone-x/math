const assert=(v,m)=>{if(!v)throw Error(JSON.stringify(m))};
function scan(d){let N=1<<d,M=1<<(d*d),mask=N-1,I=0;for(let i=0;i<d;i++)I|=(1<<i)<<(i*d);
let apply=(A,x)=>{let y=0;for(let i=0;i<d;i++)if((x>>i)&1)y^=(A>>(i*d))&mask;return y};
let mul=(A,B)=>{let C=0;for(let i=0;i<d;i++)C|=apply(A,(B>>(i*d))&mask)<<(i*d);return C};
let unit=new Uint8Array(M),units=[],invol=[];for(let A=0;A<M;A++){let seen=0n,ok=true;for(let x=0;x<N;x++){let b=1n<<BigInt(apply(A,x));if(seen&b){ok=false;break}seen|=b}if(ok){unit[A]=1;units.push(A);if(mul(A,A)===I)invol.push(A)}}
let words=Math.ceil(units.length/32),compat=new Map;for(let A of invol){let bit=new Uint32Array(words);units.forEach((B,i)=>{if(unit[A^B])bit[i>>5]|=1<<(i&31)});compat.set(A,bit)}
let queue=[[I]],seen=new Set([String(I)]);for(let i=0;i<queue.length;i++){let H=queue[i],set=new Set(H);for(let A of invol)if(!set.has(A)&&H.every(B=>mul(A,B)===mul(B,A))){let J=[...H,...H.map(B=>mul(A,B))].sort((a,b)=>a-b),key=J.join();if(!seen.has(key)){seen.add(key);queue.push(J)}}}
let stats={},yes=0,no=0,regular=0;for(let H of queue){let T=H.map(A=>A^I),non=false;for(let A of T)for(let B of T)if(mul(A,B)!==0)non=true;let pred;
if(non){assert(d===4&&(H.length===4||H.length===8),["unexpected regular",d,H]);pred=H.length===4;regular++}else{let U=new Set([0]),K=new Set(Array.from({length:N},(_,x)=>x));for(let A of T)for(let x=0;x<N;x++){let y=apply(A,x);if(y!==0)K.delete(x);if(!U.has(y))for(let u of [...U])U.add(u^y)}pred=d!==1&&!(U.size===K.size&&(U.size===2||K.size===N/2))}
let b=new Uint32Array(words).fill(0xffffffff);for(let A of H){let bits=compat.get(A);for(let i=0;i<words;i++)b[i]&=bits[i]}let actual=b.some(x=>x!==0);assert(actual===pred,[d,H,non,pred]);if(actual)yes++;else no++;let k=[H.length,non?"nonann":"ann",actual?"yes":"no"].join(":");stats[k]=(stats[k]||0)+1}
return{d,involutions:invol.length,subgroups:queue.length,yes,no,regular,stats}}
for(let d=1;d<=4;d++)console.log(scan(d));
let I=[1,2,4,8],B=[11,6,2,1],families=[[1,2,4,8],[3,2,12,8],[5,10,4,8],[15,10,12,8]],a=(C,x)=>C.reduce((s,v,i)=>s^((x>>i)&1?v:0),0);for(let C of [B,...families.map(A=>A.map((v,i)=>v^B[i]))])assert(new Set(Array.from({length:16},(_,x)=>a(C,x))).size===16,C);console.log({explicitBaseChecks:80});