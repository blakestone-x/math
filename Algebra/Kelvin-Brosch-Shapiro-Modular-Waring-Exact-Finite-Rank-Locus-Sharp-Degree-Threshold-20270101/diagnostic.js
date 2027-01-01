function* comp(s,n,p=[]){if(n===1){yield [...p,s];return}for(let a=0;a<=s;a++)yield* comp(s-a,n-1,[...p,a])}
function claim(a,p,k,d){for(let P=p;P<=k;P*=p)if(a.reduce((u,v)=>u+v%P,0)>d*(k%P))return false;return true}
function alloc(c,s){let a=[];for(let x of c){let z=Math.min(x,s);a.push(z);s-=z}if(s)throw Error("allocation");return a}
function run(){let cases=0,monomials=0,elig=0,mesh=0;
for(let p of [2,3,5,7,13])for(let n=1;n<=4;n++)for(let k=1;k<=12;k++)for(let d=1;d<=5;d++){if(n===4&&k*d>30)continue;
let factors=[],K=k,P=1,top=1;while(K){let a=K%p;if(a){for(let i=0;i<a;i++)factors.push(P);top=P}K=Math.floor(K/p);P*=p}P=top;
let A=new Map([["0,".repeat(n-1)+"0",Array(n).fill(0)]]),D=[...comp(d,n)];
for(let f of factors){let B=new Map;for(let a of A.values())for(let b of D){let c=a.map((x,i)=>x+f*b[i]);B.set(c.join(","),c)}A=B}
let all=true,groups=new Map;
for(let a of comp(k*d,n)){monomials++;let ok=claim(a,p,k,d);if(ok!==A.has(a.join(",")))throw Error("span");if(!ok){all=false;continue}elig++;
let r=a.map(x=>x%P),v=a.map((x,i)=>(x-r[i])/P),s=v.reduce((a,b)=>a+b),q=Math.max(1,Math.floor(d/n)),f=v.map(x=>q*Math.floor(x/q)), w=alloc(f,s-d),L=d*(k%P),C=(L-r.reduce((a,b)=>a+b))/P;
if(C<0||C!==Math.floor(C))throw Error("C");let z=alloc(w,C),u=r.map((x,i)=>x+P*z[i]);if(!claim(u,p,k%P,d))throw Error("lower");
let id=r.join(",")+";"+f.join(",");let old=groups.get(id);if(old&&old!==w.join(","))throw Error("group");groups.set(id,w.join(","));mesh++;
}let universal=true;for(let Q=p;Q<=k;Q*=p)if(d*(k%Q)<(n-1)*(Q-1))universal=false;
if(all!==universal)throw Error("full");cases++}
return {cases,monomials,elig,mesh}}
console.log(JSON.stringify(run()),"PASS");
