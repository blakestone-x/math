console.log((function(){
let cases=0;
for(let m=2;m<=9;m++){
 let n=5*m,d=n-3,as=[Math.floor(n/3),Math.floor((n+1)/3),Math.floor((n+2)/3)];
 let PN=91n*BigInt(m)**5n*BigInt(n)**BigInt(d-2),PD=BigInt(d)**BigInt(d);
 let RN=1n,RD=1n;for(let a of as){RN*=BigInt(a)**BigInt(a);RD*=BigInt(a-1)**BigInt(a-1)}
 if(PN*RD>=RN*PD)throw Error("balanced comparator failed "+m);cases++;
}
 if(108n*50n**5n>=125n*47n**2n*(50n**3n-3n*50n-2n))throw Error("tail");
 if(56n**2n<=5n*25n**2n)throw Error("sin bound");
return {cases,tail:1,sinBound:1};
})());
