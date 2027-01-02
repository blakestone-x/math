// Exact finite integer diagnostic; regression only, not the theorem proof.
// All integer operations here have magnitude well below 2^53.
let checked=0,local=0;
function val(x,p){let a=0;while(x%p===0){x/=p;a++}return a}
for(let k=2;k<=45;k++){
 const ps=[];for(let p=2;p<=k;p++){
  if(Array.from({length:p-2},(_,j)=>j+2).every(d=>p%d))ps.push(p)
 }
 for(const p of ps){let A=0,P=1;while(P*p<=k){P*=p;A++}
 const Bs=Array.from({length:k},(_,E)=>Math.max(...Array.from({length:k},(_,i)=>i===E?0:val(Math.abs(E-i),p))))
 for(let n=2*k;n<2*k+2*P*P;n++){
 let v=0;for(let q=p;q<=n;q*=p)if(n%q<k%q)v++;
 let s=0;for(let q=p;q<=P;q*=p)if(n%q<k%q)s++;
 const bad=[];for(let i=0;i<k;i++)if(val(n-i,p)>v)bad.push(i);
 const S=[];if(s<A)for(let i=0;i<k;i++)if((n-i)%p**(s+1)===0)S.push(i);
 for(let E=0;E<k;E++){
 let pred=s===A||(S.length===1&&S[0]===E)||(S.length>=2&&S.includes(E)&&(n-E)%p**(A+Bs[E]-s)===0);
 if(pred!==bad.every(i=>i===E))throw Error(JSON.stringify([k,p,n,E,A,s,S,bad,Bs[E]]));
 checked++
 }local++
 }
 }
}
console.log({checked,local});
// Expected: { checked: 10296640, local: 290014 }
