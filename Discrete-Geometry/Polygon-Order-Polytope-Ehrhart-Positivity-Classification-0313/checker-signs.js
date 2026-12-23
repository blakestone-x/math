const abs=a=>a<0n?-a:a;
const gcd=(a,b)=>b?gcd(b,a%b):abs(a);
const Q=(a,b=1n)=>{if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};
const add=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const neg=x=>[-x[0],x[1]];
const mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]);
const scale=(x,a,b=1n)=>mul(x,Q(a,b));
let N=99;
let fac=[1n]; for(let j=1;j<=2*N+1;j++)fac.push(fac[j-1]*BigInt(j));
const bin=(n,k)=>fac[n]/fac[k]/fac[n-k];
let B=[Q(1n)];
for(let k=1;k<=2*N;k++){
 let s=Q(0n);
 for(let j=0;j<k;j++)s=add(s,scale(B[j],bin(k+1,j)));
 B.push(scale(neg(s),1n,BigInt(k+1)));
}
let D=[Q(0n)],E=[Q(0n)],T=[0n];
for(let j=1;j<=N;j++){
 const k=2*j,p=2n**BigInt(k);
 // 4^j B_{2j}(1/2)=(2-4^j) B_{2j}
 D.push(add(add(scale(B[k],5n*(2n-p),2n),Q(BigInt(16*j-5),2n)),Q(BigInt(4*j)*9n**BigInt(j),3n)));
 E.push(add(add(scale(B[k],BigInt(1-k)*(2n-p),2n),Q(BigInt(k*(k-1))*(4n+2n*3n**BigInt(k-2)))),Q(-1n,2n)));
// tangent numbers from signed Bernoulli: T_{2j-1}=(-1)^{j-1} 2^{2j}(2^{2j}-1) B_{2j}/(2j)
 const t=scale(B[k],(j%2?1n:-1n)*p*(p-1n),BigInt(k));
 if(t[1]!==1n||t[0]<=0n)throw Error("T");
 T.push(t[0]);
}
let a=[1n];let out=[],out2=[];
for(let n=1;n<=N;n++){
 a=Array.from({length:n+1},(_,j)=>4n*BigInt(n-1)**2n*(a[j]??0n)+(a[j-1]??0n));
 let s=Q(0n);for(let j=1;j<=n;j++)s=add(s,scale(D[j],a[j]*T[j]));
 let c=scale(s,BigInt(n),4n**BigInt(n)*fac[2*n]);
 let s2=Q(0n);for(let j=1;j<=n;j++)s2=add(s2,scale(E[j],a[j]*T[j]));
 let c2=scale(s2,BigInt(n),4n**BigInt(n)*fac[2*n]);
 if(n>=3){
 const expected=n>=13&&n%2===1?-1:1;
 if(c[0]*BigInt(expected)<=0n)throw Error("unexpected sign "+n);
 out.push([n,String(c[0])+"/"+String(c[1])]);
 const exp2=n>=14&&n%2===0?-1:1;
 if(c2[0]*BigInt(exp2)<=0n)throw Error("unexpected quadratic sign "+n);
 out2.push([n,String(c2[0])+"/"+String(c2[1])]);
 }
}
console.log("All n=3..99 exact signs PASS. n13:",out.find(x=>x[0]===13)[1]);
console.log("All even positive, odd n>=13 negative, odd n<=11 positive.");
for(let j=1;j<=13;j++){if((24n*BigInt(j)+4n*BigInt(j)*9n**BigInt(j))*10n**BigInt(j)>=3n*19990n*fac[2*j])throw Error("small j bound "+j)}
if((24n*14n+4n*14n*9n**14n)*10n**14n>=3n*fac[28]/5n)throw Error("j14 bound");
console.log("All finite magnitude inequalities PASS.");
console.log("Quadratic n=3..99 signs PASS. n14:",out2.find(x=>x[0]===14)[1]);
