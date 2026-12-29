const gcd=(a,b)=>b?gcd(b,a%b):a;
function isqrt(n){if(n<0n)return -1n;if(n<2n)return n;let x=1n<<BigInt((n.toString(2).length+1)>>1);for(;;){let y=(x+n/x)>>1n;if(y>=x)return x;x=y}}
function upper(k,T){let K=BigInt(k),z=2n*(T/K)-K*K;if(z<0n)return 0;let U=(isqrt(z)-K)/2n;return Math.max(0,Number(U));}
function spf(n){let s=new Int32Array(n+1);for(let i=2;i<=n;i++)if(!s[i]){s[i]=i;if(i*i<=n)for(let j=i*i;j<=n;j+=i)if(!s[j])s[j]=i}return s}
function coprime(k,U,S){let factors=[];while(k>1){let p=S[k];factors.push(p);while(k%p===0)k/=p;}let ans=0;function rec(i,d,sgn){if(i===factors.length){ans+=sgn*Math.floor(U/d);return}rec(i+1,d,sgn);rec(i+1,d*factors[i],-sgn)}rec(0,1,1);return ans}
function gk(k){return k%2?1:2}
function v2(k){let v=0;while(k%2===0){v++;k/=2}return v}
function count(X,B){let cap=B===1?2n*X:8n*X,lim=Math.ceil(Math.cbrt(Number(cap)))+2,S=spf(lim);
 let odd=0,even=0,Kchecks=0;for(let k=1;k<=lim;k++){let g=gk(k),h=1;if(B===2){let v=v2(k);h=v===2?4:v>=3?2:1;}let U=upper(k,BigInt(g*h)*X),n=coprime(k,U,S);if(k%2)odd+=n;else if(B===2&&v2(k)===2)odd+=n;else even+=n;Kchecks++;}
 return {odd,even,total:odd+even,Kchecks}}
let tables=[],boundaryChecks=0,smallCounts=0,periodicChecks=0;
for(let X of [10000n,235855985n,1000000000n,1000000000000n,10000000000000n,1000000000000000n]){let a=count(X,1),b=count(X,2);tables.push({X:String(X),AP:a,B2:b});}
if(tables[1].AP.total!==300459||tables[4].AP.odd!==208154340||tables[4].AP.even!==164694880)throw Error("source count");
for(let B=2;B<=8;B++){let M=4*B*(2*B-1),H=2*B*(2*B-1);for(let k=1;k<=60;k++)for(let u=1;u<=60;u++)if(gcd(k,u)===1){let g=gk(k),Q=(k*k+2*k*u+2*u*u)/g,D=k*Q,a0=u*(k*k+2*u*u)/g,w=k*u*u/g;let h=gcd(k,B+k/g)*gcd(Q,2*B-1);if(h!==gcd(B*a0+w,D)||H%h!==0)throw Error("h");let k0=k%M,u0=u%M,g0=gk(k0),Q0=(k0*k0+2*k0*u0+2*u0*u0)/g0;let h0=gcd(gcd(k0,2*B),B+k0/g0)*gcd(Q0,2*B-1);if(h!==h0)throw Error("periodic");periodicChecks++;
 for(let X of [1,5,30,100,300,1000]){let U=upper(k,BigInt(g*h*X));if((u<=U)!==(D/h<=X))throw Error("cutoff");boundaryChecks++}
 }}
// Direct coprime pair enumeration independently against summed exact upper bounds
for(let X of [10,30,100,300,1000,5000,10000])for(let B of [1,2]){let brute=0;for(let k=1;k<=Math.cbrt(X*8)+1;k++)for(let u=1;u<=Math.sqrt(X*8)+1;u++)if(gcd(k,u)===1){let g=gk(k),Q=(k*k+2*k*u+2*u*u)/g,D=k*Q,h=B===1?1:gcd(B*u*(k*k+2*u*u)/g+k*u*u/g,D);if(D/h<=X)brute++;}if(brute!==count(BigInt(X),B).total)throw Error("direct brute");smallCounts++;}
console.log({tables,periodicChecks,boundaryChecks,smallCounts});