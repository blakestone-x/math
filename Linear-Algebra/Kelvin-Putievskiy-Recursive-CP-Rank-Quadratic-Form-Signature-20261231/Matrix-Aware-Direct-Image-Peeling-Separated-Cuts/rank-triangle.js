// Exact rank <=2 and <=3 reachability for binary 3x3x3 tensors.
// All 343 nonzero rationally irrelevant F2 simple tensors are enumerated.
const gens=[];
for(let a=1;a<8;a++)for(let b=1;b<8;b++)for(let c=1;c<8;c++){
 let v=0;
 for(let i=0;i<3;i++)if(a>>i&1)for(let j=0;j<3;j++)if(b>>j&1)for(let k=0;k<3;k++)if(c>>k&1)v|=1<<(i+3*j+9*k);
 gens.push(v);
}
const pair=new Set([0,...gens]);
for(let i=0;i<gens.length;i++)for(let j=0;j<i;j++)pair.add(gens[i]^gens[j]);
const bit=(i,j,k)=>1<<(i+3*j+9*k);
// Triangle edge port labels: (1,1,0), (2,0,1), (0,2,2).
const edge=bit(1,1,0)|bit(2,0,1)|bit(0,2,2);
let matches=0,mismatches=0;
for(let a=0;a<64;a++)for(let c=0;c<2;c++){
 const x=Array.from({length:6},(_,i)=>a>>i&1);
 const k=(x[0]&x[2])^(x[1]&x[4])^(x[3]&x[5]);
 let T=edge|c;
 for(let i=0;i<2;i++){T|=x[i]*bit(i+1,0,0);T|=x[i+2]*bit(0,i+1,0);T|=x[i+4]*bit(0,0,i+1);}
 if(pair.has(T))throw Error('rank <=2');
 const rank3=gens.some(g=>pair.has(T^g));
 if(rank3!==(k===c))throw Error(JSON.stringify({a,c,k,rank3}));
 if(rank3)matches++;else mismatches++;
 // For mismatches, four actual terms supplied by three edge-share extensions + anchor.
 let reconstruct=c^k;
 const term=(aa,bb,cc)=>{let z=0;for(let i=0;i<3;i++)if(aa>>i&1)for(let j=0;j<3;j++)if(bb>>j&1)for(let l=0;l<3;l++)if(cc>>l&1)z|=bit(i,j,l);return z};
 reconstruct ^=term(2|x[2],2|x[0],1);
 reconstruct ^=term(4|x[4],1,2|x[1]);
 reconstruct ^=term(1,4|x[5],4|x[3]);
 if(reconstruct!==T)throw Error('explicit decomposition mismatch');
}
console.log(JSON.stringify({rankOne:gens.length,reachableRankAtMostTwo:pair.size,profiles:128,rankThree:matches,rankFour:mismatches,failures:0}));
