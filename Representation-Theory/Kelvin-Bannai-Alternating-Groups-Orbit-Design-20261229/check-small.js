function choose(n,k){if(n<k)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a}
function fact(n){let z=1n;for(let j=1;j<=n;j++)z*=BigInt(j);return z}
function partitions(n,max,p,cb){if(!n){cb(p);return}for(let a=Math.min(n,max);a>0;a--)partitions(n-a,a,[...p,a],cb)}
let count=0, minSlack=null, realSplit=[];
for(let d=2;d<=9;d++){
 let N=choose(d,2);
 partitions(d,d,[],p=>{
  let q=Array.from({length:p[0]},(_,i)=>p.filter(x=>x>i).length), R=0n,C=0n,hook=1n;
  for(let i=0;i<p.length;i++)for(let j=0;j<p[i];j++)hook*=BigInt(p[i]-j+q[j]-i-1);
  for(let a of p)R+=choose(a,2);for(let a of q)C+=choose(a,2);
  let F=fact(d);if(F%hook)throw Error("hook");let f=F/hook;if(f<3n)return;
  let B=R>C?R:C,slack=B*N*(f+2n)-2n*N*N-f*(R-C)**2n;
  if(slack<=0n)throw Error("transposition average fails "+p);
  count++;if(minSlack===null||slack<minSlack)minSlack=slack;
  let diag=p.filter((m,i)=>m>i).length;
  if(p.toString()===q.toString()&&(d-diag)%4===0)realSplit.push([d,p,String(f/2n)]);
 });
}
console.log({count,minSlack:String(minSlack),realSplit});

