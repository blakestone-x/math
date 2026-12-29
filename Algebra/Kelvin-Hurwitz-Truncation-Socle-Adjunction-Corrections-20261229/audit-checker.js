console.log((function(){
function bin(n,k){let a=1n;for(let j=1;j<=Math.min(k,n-k);j++)a=a*BigInt(n-j+1)/BigInt(j);return a}
let cases=0,socleCoefficients=0,products=0,pairChecks=0;
for(let p of [2,3,5,7])for(let a=1;a<=3;a++){
 let mod=BigInt(p)**BigInt(a), soc=mod/BigInt(p);
 for(let n=1;n<=35;n++){cases++;
 let digits=[];for(let q=1;q<=n;q*=p)if(Math.floor(n/q)%p)digits.push(q*Math.floor(n/q)-1);
 for(let i=0;i<n;i++){
 // Test annihilation for every coefficient in socle of R=Z/(p^a), independently using exact integral binomials.
 for(let z=1n;z<BigInt(p);z++){let v=z*soc, killed=true;for(let j=1;j<n-i;j++){let annih=(bin(i+j,j)*v)%mod===0n;products++;if(!annih)killed=false;}
 if(killed!==digits.includes(i))throw Error("socle");socleCoefficients++;}
 }
 let perf=true;for(let i=0;i<n;i++){if(bin(n-1,i)%BigInt(p)===0n)perf=false;pairChecks++}
 if(perf!==(digits.length===1))throw Error("pair");
 }}
return {cases,socleCoefficients,products,pairChecks};
})());
