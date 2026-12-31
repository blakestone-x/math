function wt(x){let w=0;while(x){x&=x-1;w++}return w}
let instances=0,candidates=0,maxChecks=0;
for(let n=1;n<=18;n++){
 let N=2**(n-1),G=new Int32Array(N+1);for(let r=0;r<N;r++)G[r+1]=G[r]+n-2*wt(r);
 let best=Infinity, list=[],max=0,maxAt=[];
 for(let m=N;m>=1;m--){
  if(G[m]<best){best=G[m];list=[m]}else if(G[m]===best){list=[m,...list]}
  let seen=new Set();for(let j=0;j<n;j++)seen.add(Math.ceil(m/2**j)*2**j);
  let cb=Infinity,cl=[];for(let r of seen){if(G[r]<cb){cb=G[r];cl=[r]}else if(G[r]===cb)cl.push(r);candidates++}
  if(best!==cb||list.join(',')!==cl.join(','))throw Error(n+','+m);
  if(list.length>max){max=list.length;maxAt=[m]}else if(list.length===max)maxAt.push(m);
  instances++;
 }
 let M=Math.ceil(N/3);
 if(max!==Math.floor(n/2)+1||maxAt.length!==1||maxAt[0]!==M)throw Error('tie '+n);
 let exact=[];for(let r=M;r<=N;r++)if(G[r]===N)exact.push(r);
 let expected=[...new Set(Array.from({length:n},(_,j)=>Math.ceil(M/2**j)*2**j))];
 if(exact.join(',')!==expected.join(','))throw Error('sat '+n);
 maxChecks++;
}
console.log(JSON.stringify({instances,candidates,maxChecks}))
