const casesP=[2,3,5,7],failures=[];let cases=0,ranks=0,patterns=0,labelChecks=0,positiveEnd=0;
for(const p of casesP)for(let e=1;e<=7;e++){const q=p**e;if(q>450)break;
 for(let t=1;t<=Math.floor((q+1)/2);t++){if((q+1)%t)continue;const N=q*q-1,obs=Array(e+1).fill(0),pat=new Map();
  for(let Y=t;Y<N;Y+=t){const h=Math.floor(Y/q),l=Y%q;if(h===l)continue;let z=Y,s="";for(let j=0;j<e;j++){s+=Math.floor(z/q)<z%q?"+":"-";z=(z*p)%N;}labelChecks++;pat.set(s,(pat.get(s)||0)+1);if(s[0]==="+"){for(let k=0;k<e&&s[k]==="+";k++)obs[k]++;}}
  for(let k=0;k<e;k++){const P=p**(e-k);let a=Array(t).fill(0n);a[0]=1n;for(let i=0;i<k;i++){let b=Array(t).fill(0n),pw=p**(e-1-i);for(let r=0;r<t;r++)for(let c=0;c<p;c++)b[(r+c*pw)%t]+=a[r]*BigInt(p-c);a=b;}let v=0n;for(let d=1;d<P;d++)v+=a[(t-d%t)%t]*BigInt(P-d);if(v!==BigInt(obs[k]))failures.push({p,e,t,k,actual:obs[k],calc:String(v)});if(k===e-1){if(v>0n)positiveEnd++;else failures.push("nilpotence");}ranks++;}
  for(let mask=0;mask<2**e;mask++){let s="";for(let i=0;i<e;i++)s+=(mask>>i)&1?"+":"-";let a=Array(t).fill(0n);a[0]=1n;for(let i=0;i<e;i++){let sign=s[i]==="+"?1:-1,next=i===e-1?(s[0]==="+"?"-":"+") :s[i+1],start=s[i]!==next?1:0,pw=p**(e-1-i),b=Array(t).fill(0n);for(let r=0;r<t;r++)for(let c=start;c<p;c++)b[((r+sign*c*pw)%t+t)%t]+=a[r]*BigInt(p-c);a=b;}if(a[0]!==BigInt(pat.get(s)||0))failures.push({p,e,t,s,actual:pat.get(s)||0,calc:String(a[0])});patterns++;}
 cases++;
 }}
if(failures.length)throw Error(JSON.stringify(failures.slice(0,3)));console.log(JSON.stringify({cases,ranks,patterns,labelChecks,positiveEnd,failures:failures.length}));