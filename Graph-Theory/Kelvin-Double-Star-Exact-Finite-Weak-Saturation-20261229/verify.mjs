function check(a,b){
 const n=a+b,V=Array.from({length:n},(_,i)=>i),edges=[],lookup=new Map();for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){lookup.set(i*n+j,1n<<BigInt(edges.length));edges.push([i,j])}
 const bit=(i,j)=>lookup.get(Math.min(i,j)*n+Math.max(i,j));
 function* comb(arr,k,from=0,chosen=[]){if(k===0){yield chosen;return}for(let i=from;i<=arr.length-k;i++)yield* comb(arr,k-1,i+1,[...chosen,arr[i]])}
 const copies=new Set();
 for(let u of V)for(let v of V)if(u!==v){const rest=V.filter(i=>i!==u&&i!==v);for(let A of comb(rest,b-1)){let B=rest.filter(x=>!A.includes(x)),mask=bit(u,v);for(let x of A)mask|=bit(u,x);for(let x of B)mask|=bit(v,x);copies.add(mask)}}
 const full=(1n<<BigInt(edges.length))-1n;
 function closure(mask){let rounds=0;while(true){let added=0n;for(let c of copies){let d=c&~mask;if(d&&(d&(d-1n))===0n)added|=d}if(!added)return {mask,rounds};mask|=added;rounds++}}
 const u=0,v=1,A=V.slice(2,b+1),B=V.slice(b+1),Q=V.slice(2,a);
 let C=bit(u,v);for(let x of A)C|=bit(u,x);for(let x of B)C|=bit(v,x);
 const R=n-2+(a-2)*(a-3)/2;let seed=(C^bit(u,v))|bit(u,B[0]);
 for(let i=0;i<Q.length;i++)for(let j=i+1;j<Q.length;j++)seed|=bit(Q[i],Q[j]);
 const count=x=>x.toString(2).replace(/0/g,"").length;
 if(count(seed)!==R+1||closure(seed).mask!==full)throw Error("upper mismatch");
 let trial=0,fully=0,maxClosure=0;
 if(a===4)for(let [i,j] of edges){let f=bit(i,j);if(C&f)continue;let z=closure(C|f).mask;trial++;fully+=Number(z===full);maxClosure=Math.max(maxClosure,count(z))}
 if(a===4&&b!==a+1&&fully)throw Error("nonadjacent lower contradiction");
 if(a===4&&b===a+1&&!fully)throw Error("adjacent positive control");
 return {a,b,n,copies:copies.size,upper:R+1,upper_rounds:closure(seed).rounds,first_completed_plus_one_trials:trial,full_trials:fully,maxClosure};
}
const results=[[4,4],[4,5],[4,6],[5,5],[5,7]].map(x=>check(...x));
console.log(JSON.stringify(results,null,2));
