// Exact certificate replayer for fixed slices, no floating-point approximation.
function gcd(a,b){return b===0n?a:gcd(b,a%b)}
function lcm(a,b){return a/gcd(a,b)*b}
function partner(row,b){
 if(b<row.list.length)return row.list[b];
 const r=(b-row.start)%row.period;
 return row.list[row.start+r]+b-row.start-r;
}
function certify(maxA){
 const rows=[];
 for(let a=0;a<=maxA;a++){
   const M=a+1; let B=1n;while(B<=BigInt(a))B*=2n;
   let driver=B, start=0;
   for(const R of rows){start=Math.max(start,R.start);driver=lcm(driver,BigInt(R.period));}
   // At b=0 negative values are marked unavailable; last (+M) bit always zero.
   let bits=(1n<<BigInt(M))-1n, b=0;
   const seen=new Map(), list=[];
   for(;;b++){
     if(b>=Math.max(1,M,start)){
       const key=(BigInt(b)%driver).toString()+":"+bits.toString();
       if(seen.has(key)){
         const T=seen.get(key),P=b-T;
         rows.push({start:T,period:P,list});
         break;
       }
       seen.set(key,b);
     }
     const forbidden=new Set(rows.map(R=>partner(R,b)));
     if(a!==0||b!==0)forbidden.add(Number(BigInt(a)^BigInt(b)));
     let c=-1;
     for(let i=0;i<=2*M;i++){
       let v=b-M+i;
       if(v>=0&&(bits&(1n<<BigInt(i)))===0n&&!forbidden.has(v)){
         c=v;bits|=1n<<BigInt(i);break;
       }
     }
     if(c<0)throw Error("no mex");
     if(!Number.isSafeInteger(c))throw Error("index exceeds exact safe integer");
     list.push(c);
     bits>>=1n;
   }
 }
 return rows;
}
const rows=certify(18);
const expected=[[1,2],[3,2],[9,4],[10,4],[10,8],[20,8],[20,8],[20,8],[22,16],[22,80],[22,160],[336,160],[669,160],[703,160],[867,160],[1024,160],[1083,160],[1204,160],[1409,160]];
for(let a=0;a<rows.length;a++){
 const R=rows[a];
 if(R.start!==expected[a][0]||R.period!==expected[a][1])throw Error("unexpected certificate "+a);
}
// Independent literal game recurrence on finite boxes: k=2,3,4, multiple passes.
// Every game move stays in the box, so each value is exact.
function checkBox(k,n,pmax){
 const side=n+1, size=side**k;
 const strides=Array.from({length:k},(_,i)=>side**i);
 const states=Array.from({length:pmax+1},()=>new Uint8Array(size));
 for(let p=0;p<=pmax;p++){
   for(let idx=0;idx<size;idx++){
     if(idx===0){states[p][idx]=1;continue}
     let win= p>0&&states[p-1][idx]===1;
     for(let i=0;!win&&i<k;i++){
       let x=Math.floor(idx/strides[i])%side;
       for(let j=1;j<=x&&!win;j++)if(states[p][idx-j*strides[i]])win=true;
     }
     states[p][idx]=win?0:1;
   }
 }
 // Independent direct finite mex table for all fixed vectors and b up to n;
 // values c may exceed n but the greedy recurrence for a,b needs no cap on c.
 const A=side**(k-2), tab=Array.from({length:pmax+1},()=>Array.from({length:A},()=>[]));
 const vect=(j)=>Array.from({length:k-2},(_,i)=>Math.floor(j/strides[i])%side);
 let checks=0;
 for(let p=0;p<=pmax;p++)for(let a=0;a<A;a++){
   const orig=vect(a);
   if(p===0){
     let x=orig.reduce((u,v)=>u^BigInt(v),0n);
     for(let b=0;b<=n;b++)tab[p][a][b]=Number(x^BigInt(b));
   } else {
     const used=new Set();
     for(let b=0;b<=n;b++){
       let c=0;
       if(a!==0||b!==0){
         const F=new Set(used);F.add(tab[p-1][a][b]);
         for(let i=0;i<orig.length;i++)for(let d=1;d<=orig[i];d++)F.add(tab[p][a-d*strides[i]][b]);
         while(F.has(c))c++;
       }
       tab[p][a][b]=c; used.add(c);
     }
   }
   for(let b=0;b<=n;b++)for(let c=0;c<=n;c++){
     const i=a+b*strides[k-2]+c*strides[k-1];
     if(Boolean(states[p][i])!==(c===tab[p][a][b]))throw Error("literal mismatch");
     checks++;
   }
 }
 if(k===3&&pmax>=1)for(let a=0;a<=Math.min(n,18);a++)for(let b=0;b<=n;b++){
   if(partner(rows[a],b)!==tab[1][a][b])throw Error("period table mismatch");
 }
 return checks;
}
const checks=checkBox(2,40,4)+checkBox(3,20,3)+checkBox(4,10,2);
console.log(JSON.stringify({status:"PASS",literalChecks:checks,rows:rows.map(R=>[R.start,R.period])}));
