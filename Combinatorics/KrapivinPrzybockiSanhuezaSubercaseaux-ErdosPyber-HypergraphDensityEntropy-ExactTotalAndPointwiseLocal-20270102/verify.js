"use strict";
const assert=(x,m)=>{if(!x)throw Error(m||"assert");};
let seed=20270102;function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;}
function* comb(arr,k,start=0,p=[]){if(k===0){yield p;return;}for(let i=start;i<=arr.length-k;i++)yield* comb(arr,k-1,i+1,p.concat(arr[i]));}
const key=a=>a.slice().sort((x,y)=>x-y).join(",");
function binom(n,k){k=Math.min(k,n-k);let a=1n;for(let j=1;j<=k;j++)a=a*BigInt(n-k+j)/BigInt(j);return a;}
let cases=0,positions=0,edges=0,slices=0,guests=0,receiverBounds=0;
for(let d=2;d<=4;d++)for(let n=2*d;n<=14;n++)for(let R=2;R<=4;R++)for(let rep=0;rep<5;rep++){
  const V=Array.from({length:n},(_,i)=>i),q=Math.ceil(n/R);
  const P=Array.from({length:q},(_,j)=>V.filter(v=>Math.floor(v/R)===j)),g=v=>Math.floor(v/R);
  const B=BigInt(R+1+rep);const role=new Map();
  for(let U of comb(Array.from({length:q},(_,i)=>i),d)){
    let i=U[rng()%d],j=U.find(x=>x!==i);role.set(key(U),[i,j]);}
  const E=new Set(),nontr=[],expect=new Map(),Ptail=Array(n).fill(0),Etail=Array(n).fill(0);
  for(let a of comb(V,d)){
    const e=key(a),yes=(rng()%7)<(rep+1);if(yes)E.add(e);
    let U=a.map(g);if(new Set(U).size<d){if(yes)nontr.push(a);continue;}
    let [i,j]=role.get(key(U)),v=a.find(x=>g(x)===i),u=a.find(x=>g(x)===j),A=a.filter(x=>x!==u&&x!==v);
    assert(!expect.has(e));expect.set(e,[j,key(A),v,u]);Ptail[v]++;Etail[v]+=+yes;positions++;
  }
  let actual=new Map(),covered=new Map(),tail=Array(n).fill(0),head=Array(n).fill(0),anchor=Array(n).fill(0),products=Array(n).fill(1n);
  for(let j=0;j<q;j++)for(let A of comb(V,d-2)){
    let AG=A.map(g);if(new Set(AG).size!==d-2||AG.includes(j))continue;
    let T=V.filter(v=>!AG.includes(g(v))&&g(v)!==j&&(()=>{let x=role.get(key(AG.concat(j,g(v))));return x&&x[0]===g(v)&&x[1]===j;})());
    let groups=new Map();
    for(let v of T){
      let bits=P[j].map(u=>+E.has(key(A.concat(v,u))));
      for(let u of P[j]){let e=key(A.concat(v,u));assert(!actual.has(e),"duplicate potential");actual.set(e,[j,key(A),v,u]);}
      for(let a=0;a<bits.length;){
        let b=a,w=0;while(b<bits.length&&binom(b-a+1,w+bits[b])<=B){w+=bits[b];b++;}
        assert(b>a);let c=binom(b-a,w);products[v]*=c;slices++;
        if(b<bits.length){assert(binom(b-a+1,w+bits[b])>B);assert(c*BigInt(R)>B);}
        if(w){let S=P[j].slice(a,b).filter((u,i)=>bits[a+i]);let k=a+":"+b+":"+S.join(",");if(!groups.has(k))groups.set(k,{S,T:[]});groups.get(k).T.push(v);tail[v]++;}
        a=b;
      }
    }
    assert(BigInt(groups.size)<=BigInt(R*R*(R+1))*B);
    for(let z of groups.values()){
      guests++;for(let u of z.S)head[u]++;for(let a of A)anchor[a]++;
      for(let u of z.S)for(let v of z.T){let e=key(A.concat(u,v));assert(E.has(e));covered.set(e,(covered.get(e)||0)+1);}
    }
  }
  assert(actual.size===expect.size);
  for(let [e,info] of expect)assert(JSON.stringify(info)===JSON.stringify(actual.get(e)),"role mismatch");
  for(let a of nontr){guests++;let e=key(a);covered.set(e,(covered.get(e)||0)+1);}
  assert(covered.size===E.size);for(let e of E){assert(covered.get(e)===1,"not partition");edges++;}
  for(let v of V){assert(products[v]<=binom(Ptail[v],Etail[v]),"entropy product");receiverBounds++;}
  cases++;
}
console.log("PASS cases="+cases+" potential_positions="+positions+" present_edges="+edges+" slices="+slices+" guests="+guests+" entropy_products="+receiverBounds);
