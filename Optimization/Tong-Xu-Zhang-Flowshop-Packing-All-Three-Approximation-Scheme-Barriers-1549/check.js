// Exact integer replay: guard lemma, repairs, and sized-subset-sum reduction.
let seed=18723;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function cmax(jobs){let a=0,b=0;for(let z of jobs){a+=z[0];b=Math.max(a,b)+z[1]}return b}
function johnson(jobs){return cmax([...jobs.filter(z=>z[0]<=z[1]).sort((a,b)=>a[0]-b[0]),...jobs.filter(z=>z[0]>z[1]).sort((a,b)=>b[1]-a[1])])}
function perms(a){if(!a.length)return [[]];let r=[];for(let i=0;i<a.length;i++)for(let q of perms(a.slice(0,i).concat(a.slice(i+1))))r.push([a[i],...q]);return r}
let subsetChecks=0,permutationChecks=0,repairChecks=0,assignmentChecks=0;
for(let rep=0;rep<150;rep++){let C=1+rnd(12),n=1+rnd(5),v=Array.from({length:n},()=>[rnd(C+1),rnd(C+1)]),A=[0,3*C],B=[3*C,0];for(let m=0;m<1<<n;m++){let q=v.filter((z,j)=>m>>j&1),vector=q.reduce((s,z)=>[s[0]+z[0],s[1]+z[1]],[0,0]);let ok=vector.every(x=>x<=C),got=johnson([A,B,...q])<=4*C;if(ok!==got)throw Error("guard equivalence");subsetChecks++;
 if(rep<20&&q.length<=4){let brute=Math.min(...perms([A,B,...q]).map(cmax));if(brute!==johnson([A,B,...q]))throw Error("Johnson");permutationChecks++}
}}
for(let rep=0;rep<80;rep++){
 let C=1+rnd(6),n=1+rnd(5),m=1+rnd(3),v=Array.from({length:n},()=>[rnd(C+1),rnd(C+1)]),A=[0,3*C],B=[3*C,0],G=8*C+1;
 let bestV=0,bestF=0;
 for(let a=0;a<(m+1)**n;a++){
  let shops=Array.from({length:m},()=>[]),vsum=0,x=a;for(let j=0;j<n;j++){let t=x%(m+1);x=Math.floor(x/(m+1));if(t<m){shops[t].push(v[j]);vsum+=v[j][0]+v[j][1]}}
  if(shops.every(q=>q.reduce((s,z)=>[s[0]+z[0],s[1]+z[1]],[0,0]).every(z=>z<=C)))bestV=Math.max(bestV,vsum);
  for(let mask=0;mask<1<<(2*m);mask++){
   let profit=0,repaired=2*m*G,feasible=true;
   for(let j=0;j<m;j++){let a=mask>>(2*j)&1,b=mask>>(2*j+1)&1,q=shops[j],value=q.reduce((s,z)=>s+z[0]+z[1],0);if(johnson([...q,...(a?[A]:[]),...(b?[B]:[])])>4*C){feasible=false;break}
   profit+=value+(a+b)*G;if(a&&b)repaired+=value; }
   if(feasible){if(repaired<profit)throw Error("repair");bestF=Math.max(bestF,profit);repairChecks++}
   assignmentChecks++;
  }
 }
 if(bestF!==2*m*G+bestV)throw Error("opt equality");
}
let sizedChecks=0,yes=0;
for(let rep=0;rep<300;rep++){let n=2+rnd(9),k=1+rnd(n),a=Array.from({length:n},()=>1+rnd(30)),S=1+rnd(100),d=a.map(x=>k*x-S),M=1+Math.max(...d.map(Math.abs)),C=k*M,G=4*k+1,opt=0,ans=false;for(let mask=0;mask<1<<n;mask++){let q=a.filter((x,j)=>mask>>j&1),dd=d.filter((x,j)=>mask>>j&1);if(q.length===k&&q.reduce((s,x)=>s+x,0)===S)ans=true;let jobs=dd.map(x=>[M+x,M-x]);if(johnson([[0,3*C],[3*C,0],...jobs])<=4*C)opt=Math.max(opt,jobs.length)}
 if(opt>k||(opt===k)!==ans)throw Error("subset sum reduction");yes+=ans?1:0;sizedChecks++}
console.log(JSON.stringify({subsetChecks,permutationChecks,assignmentChecks,repairChecks,sizedChecks,yes}));
