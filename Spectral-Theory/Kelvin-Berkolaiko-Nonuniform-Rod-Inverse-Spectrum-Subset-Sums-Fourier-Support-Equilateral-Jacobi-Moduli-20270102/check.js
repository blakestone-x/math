// Exact finite diagnostic, not proof. All arithmetic rational BigInt.
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b]}return a||1n};
const Q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};
const add=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]);
const div=(x,y)=>Q(x[0]*y[1],x[1]*y[0]);
const neg=x=>[-x[0],x[1]], eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
const zero=Q(0),one=Q(1);
const eye=[[one,zero],[zero,one]];
const mm=(a,b)=>[[add(mul(a[0][0],b[0][0]),mul(a[0][1],b[1][0])),add(mul(a[0][0],b[0][1]),mul(a[0][1],b[1][1]))],[add(mul(a[1][0],b[0][0]),mul(a[1][1],b[1][0])),add(mul(a[1][0],b[0][1]),mul(a[1][1],b[1][1]))]];
const coefTransfer=(w,mask,l,r)=>{
 let P=eye;
 for(let i=0;i<w.length;i++){
 let s=((mask>>i)&1)?one:Q(-1);
 P=mm([[one,div(s,w[i])],[mul(s,w[i]),one]],P);
 }
 return P[r==="D"?0:1][l==="D"?1:0];
};
const reflect=(w,l,r)=>[Q(l==="D"?1:-1),...w.slice(0,-1).map((x,i)=>div(add(x,neg(w[i+1])),add(x,w[i+1]))),Q(r==="D"?-1:1)];
const coefRun=(rs,mask,N)=>{let x=one;for(let i=0;i<N;){if(!(mask>>i&1)){i++;continue}const a=i;while(i<N&&(mask>>i&1))i++;x=mul(x,mul(rs[a],rs[i]))}return x};
let profiles=0,coeffs=0,pairs=0,revchecks=0,uniformchecks=0;
for(let N=1;N<=7;N++){
 const walk=(w)=>{
 if(w.length<N){for(let j=1;j<=3;j++)if(!w.length||w.at(-1)[0]!==BigInt(j))walk([...w,Q(j)]);return}
 for(const l of ["D","N"])for(const r of ["D","N"]){
 profiles++;
 const rs=reflect(w,l,r),c0=coefTransfer(w,0,l,r);
 const rw=w.slice().reverse().map(x=>l===r?x:div(one,x)),rr=reflect(rw,l,r);
 for(let mask=0;mask<1<<N;mask++){
 const c=coefRun(rs,mask,N),d=div(coefTransfer(w,mask,l,r),c0);
 if(!eq(c,d)||!c[0])throw Error("transfer mismatch");
 coeffs++;
 let rm=0;for(let j=0;j<N;j++)if(mask>>j&1)rm|=1<<(N-1-j);
 if(!eq(c,coefRun(rr,rm,N)))throw Error("reversal mismatch");
 revchecks++;
 }
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++){
 const x=coefRun(rs,(1<<i)|(1<<j),N),y=mul(coefRun(rs,1<<i,N),coefRun(rs,1<<j,N));
 if(eq(x,y)!==(j!==i+1))throw Error("adjacency mismatch");
 pairs++;
 }
 }
 };walk([]);
}
for(let N=2;N<=40;N++)for(let a=1;a<=7;a++)for(let step=1;step<=5;step++){
 const u=Array.from({length:N+1},(_,i)=>Q(a+i*step));
 const w=Array.from({length:N},(_,i)=>div(mul(u[i],u[i+1]),Q(2)));
 for(let i=1;i<N;i++){if(!eq(add(w[i-1],w[i]),mul(u[i],u[i]))||eq(w[i-1],w[i]))throw Error("degree mismatch");uniformchecks++;}
 for(let i=1;i<N-1;i++){const b2=div(mul(w[i],w[i]),mul(add(w[i-1],w[i]),add(w[i],w[i+1])));if(!eq(b2,Q(1,4)))throw Error("normalized offdiag mismatch");uniformchecks++;}
}
console.log(JSON.stringify({profiles,coeffs,pairs,revchecks,uniformchecks,status:"PASS"}));
