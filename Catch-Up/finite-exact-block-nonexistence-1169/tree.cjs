function run(n, payoff, allReplies){
 const size=1<<(n-1), val=Array.from({length:n-1},(_,i)=>i+2), sum=payoff?new Uint16Array(size):null, D=n+1;
 if(payoff)for(let m=1;m<size;m++){let x=m&-m;sum[m]=sum[m^x]+val[31-Math.clz32(x)];}
 const memo=payoff?new Int8Array(size*D):null, exact=new Map(), visiting={moves:0,ex:0};
 function game(mask,g){
  if(sum[mask]<=g)return sum[mask]===g?0:-1;
  const idx=mask*D+g, old=memo[idx];if(old)return old-2;
  let best=-1;
  for(let t=mask;t;t&=t-1){const x=t&-t,k=val[31-Math.clz32(x)],next=mask^x;
   const ret=k<g?game(next,g-k):-game(next,k-g);
   if(ret>best)best=ret;if(best===1)break;
  }
  visiting.moves++;memo[idx]=best+2;return best;
 }
 function tree(mask,g){
  if(g<=0)return false;
  const idx=mask*D+g, old=exact.get(idx);if(old)return old===2;
  function ok(rest,chosen,rem,hi){
   if(!rem){
    for(let x=rest&~((hi<<1)-1);x;x&=x-1){const w=x&-x;if(!tree(rest^w,val[31-Math.clz32(w)]))return false;}
    return true;
   }
   let t=chosen;while(t){
    const w=1<<(31-Math.clz32(t)), k=val[31-Math.clz32(w)];t^=w;
    if(k<=rem&&ok(rest^w,t,rem-k,hi||w))return true;
   }
   return false;
  }
  visiting.ex++;const ans=ok(mask,mask,g,0);exact.set(idx,ans?2:1);return ans;
 }
 let rs=[];
 for(let t=6;t<=(allReplies?n-2:Math.min(12,n-3));t++){const b=n-t,mask=(size-1)^(1<<(b-2)); const g=payoff?game(mask,b-1):null,p=tree(mask,b-1);if(p&&g<0)throw Error('unsound');rs.push({t,b,g,p});}
 return {n,rs,visiting};
}

const forSmall=(N,b)=>{
 const S=Array.from({length:N-1},(_,i)=>i+2).filter(x=>x!==b);
 const gm=new Map(),pm=new Map();
 function game(A,d){const k=A.join()+":"+d;if(gm.has(k))return gm.get(k);
  if(!A.length)return d===0?0:-1;
  let out=-1;A.forEach((x,i)=>{const B=A.filter((_,j)=>j!==i);out=Math.max(out,x<d?game(B,d-x):-game(B,x-d))});gm.set(k,out);return out;
 }
 function cert(A,d){const k=A.join()+":"+d;if(pm.has(k))return pm.get(k);
  let ok=false;for(let m=1;m<(1<<A.length)&&!ok;m++){
   const X=A.filter((_,i)=>m>>i&1);if(X.reduce((a,x)=>a+x,0)!==d)continue;
   const Y=A.filter((_,i)=>!(m>>i&1));
   ok=Y.filter(x=>x>X.at(-1)).every(w=>cert(Y.filter(y=>y!==w),w));
  }pm.set(k,ok);return ok;
 }return [game(S,b-1),cert(S,b-1)];
};
const gameRows=[], syntaxRows=[];
for(let n=9;n<=19;n++)gameRows.push(run(n,true,false));
for(let n=8;n<=31;n++)syntaxRows.push(run(n,false,true));
const modes={"-1":0,"0":0,"1":0};
let independent=0;
for(const row of gameRows)for(const v of row.rs){
 modes[v.g]++;
 if(row.n<=12){const x=forSmall(row.n,v.b);if(x[0]!==v.g||x[1]!==v.p)throw Error("literal replay disagrees");independent++;}
}
if(syntaxRows.some(r=>r.rs.some(v=>v.p)))throw Error("unexpected exact-block proof");
if(modes[-1]!==1||modes[0]!==28||modes[1]!==27||independent!==10)throw Error("wrong census");
console.log(JSON.stringify({gameRows,syntaxRows,modes,independent},null,2));
