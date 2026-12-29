let vectors=0,subsetStates=0,zeroFamilies=0,intersections=0,extremizers=0,signStabilizers=0,phaseChecks=0;
function choose(n,k){if(k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x;}
function N(n){if(n===1)return 1n;if(n%2===0)return choose(n,n/2);let k=(n-1)/2;return 2n*choose(2*k,k-1);}
const pop=x=>{let p=0;for(;x;x&=x-1)p++;return p;};
for(let m=2;m<=10;m++){
 function recur(a,min){if(a.length===m){vectors++;let sum=a.reduce((x,y)=>x+y,0);if(sum%2)return;let W=Array(sum+1).fill(0n);W[0]=1n;for(let b of a)for(let j=sum;j>=b;j--)W[j]+=W[j-b];let total=W[sum/2];if(total>N(m))throw [m,a,String(total)];if(total>0n)zeroFamilies++;
 let compact=[];for(let s=0;s<(1<<m);s++){let w=0;for(let j=0;j<m;j++)if(s>>j&1)w+=a[j];subsetStates++;if(w===sum/2&&pop(s)<=Math.floor(m/2))compact.push(s);}
 if(m%2){if(BigInt(compact.length)*2n!==total)throw "halve";for(let i=0;i<compact.length;i++)for(let j=i+1;j<compact.length;j++){if(!(compact[i]&compact[j]))throw "intersection";intersections++;}}
 return;}for(let b=min;b<=6;b++)recur([...a,b],b);}
 recur([],1);
}
for(let m=2;m<=21;m++){let a=Array(m).fill(1);if(m%2)a[m-1]=2;let sum=a.reduce((x,y)=>x+y,0),W=Array(sum+1).fill(0n);W[0]=1n;for(let b of a)for(let s=sum;s>=b;s--)W[s]+=W[s-b];if(W[sum/2]!==N(m))throw "sharp";extremizers++;if(m>2){for(let s=0;s<(1<<m);s++){let stable=true;for(let i=1;i<m;i++){// evaluate signed normal on spanning vector a_i e_0 - a_0 e_i
 let val=(s&1?1:-1)*a[0]*a[i]-(s>>i&1?1:-1)*a[i]*a[0];if(val!==0){stable=false;break;}
 }if(stable!==(s===0||s===(1<<m)-1))throw "normal";signStabilizers++;if(stable){let aPhase=s===0?5:1;if(aPhase===1&&s===0)throw "phase";phaseChecks++;}}}}
function dot(a,b){return a.reduce((s,x,i)=>s+x*b[i],0);}
const V=[[0,0,35],[0,0,-35],[35,0,0],[0,21,28],[10,15,30]];let cen=[0,0,0];for(let v of V){if(dot(v,v)!==1225)throw "unit";for(let j=0;j<3;j++)cen[j]+=v[j];}const dots=V.map(v=>dot(v,cen));if(dots.join(",")!==[2030,-2030,1575,2380,2730].join(","))throw dots;
console.log({vectors,subsetStates,zeroFamilies,intersections,extremizers,signStabilizers,phaseChecks,dots});