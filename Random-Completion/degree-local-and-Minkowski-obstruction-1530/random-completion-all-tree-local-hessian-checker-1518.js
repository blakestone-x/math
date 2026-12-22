const text = console.log;
// Universal local Hessian finite guard, m=4,...,80, integer only.
const assert=(v,s)=>{if(!v)throw Error(s)};
const D=1000000n;
for(let m0=4;m0<=80;m0++){let m=BigInt(m0),lo=0n,hi=D;while(hi-lo>1n){let k=(lo+hi)/2n;if(m*k**m<=D**m)lo=k;else hi=k}assert(m*lo**m<=D**m,"lower root");let N=m*lo-D,H=m*(D-lo);assert(N>0n&&H>0n,"R lower");
let a=1n;while(a*a<m)a++;let b=1n;if(4n*a>m-1n){a=m-1n;b=4n}
let n1=(m+1n)*a*H,d1=m*b*N;
let n2=(m**3n+m*m+m+1n)*(m-2n)*H**3n,d2=2n*m**3n*N**3n;
assert(n1*d2+n2*d1<d1*d2,"m="+m0);}
text({checked:77,allStrict:true});