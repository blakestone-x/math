
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(x,n)=>(x%n+n)%n;
let tests=0,checked=0;
for(let g=1;g<=36;g++)for(let n=1;n<=40;n++){
 const L=g*n/gcd(g,n), primes=[];
 for(let q=2;q<=n;q++)if(n%q===0&&g%q!==0 && Array.from({length:Math.floor(Math.sqrt(q))-1},(_,i)=>i+2).every(d=>q%d!==0))primes.push(q);
 for(let r=0;r<g;r++){
 let total=0;for(let j=0;j<L;j++)if(j%g===r&&gcd(j,n)===1)total++;
 let num=L/g,den=1;
 for(const p of primes){num*=p-1;den*=p;}
 if(gcd(gcd(r,g),n)!==1)num=0;
 if(total*den!==num)throw Error(JSON.stringify({n,g,L,r,total,num,den}));
 tests++;checked+=L;
 }
}
console.log({tests,checked});
