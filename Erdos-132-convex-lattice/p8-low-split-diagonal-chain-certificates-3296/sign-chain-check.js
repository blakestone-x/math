// Exact integer roster check; mathematical sign necessity is in the proof note.
const tuples=(A,k)=>k?tuples(A,k-1).flatMap(t=>A.map(x=>[...t,x])):[[]];
const W5=tuples([-2,-1,0,1,2],5), W3=tuples([-1,0,1],5);
const indices=[0,1,2,3,4,5], ends=(w,i)=>(i>0?[-w[i-1]]:[]).concat(i<5?[w[i]]:[]);
const count={}, patterns=new Set(), final={};
for(let mask=0;mask<64;mask++){
 const S=indices.filter(i=>mask>>i&1);
 if(S.length!==3)continue;
 for(let a=0;a<6;a++)for(let b=a;b<6;b++){
 const A=i=>i===a||i===b, picked=i=>S.includes(i);
 const ts=[-1,0,1].filter(t=>{
    if(t<0&&S.some(i=>picked(i+1)))return false;
    return W5.some(w=>indices.every(i=>{
       const v=ends(w,i);
       return A(i)?(!picked(i)||v.every(x=>x<t)):
          (v.every(x=>x===v[0])&&(!picked(i)||v[0]===t));
    }));
 });
 if(!ts.includes(0))continue;
 let survives=false;
 for(const w of W3){
    const choices=indices.map(i=>{
      const v=ends(w,i), high=v.some(x=>x>=0);
      return A(i)?(picked(i)?(high?[]:[0]):high?[1]:[-1,0,1]):
        ((v.every(x=>x===v[0])&&(!picked(i)||v[0]===0))?[v[0]]:[]);
    });
    for(const x of choices[0])for(const y of choices[1])for(const z of choices[2])
    for(const v of choices[3])for(const w of choices[4])for(const r of choices[5]){
       const row=[x,y,z,v,w,r];
       if(row.some((k,i)=>i<5&&((k<0&&row[i+1]<=0)||(k===0&&row[i+1]<0))))continue;
       if((x<=0&&z<=0&&w<=0&&y>=0&&v>=0)
          ||(y<=0&&v<=0&&r<=0&&z>=0&&w>=0))continue;
       survives=true;
       if(a===b)patterns.add(`${a}:${row.join(',')}`);
    }
 }
 if(survives && a!==b){
   const lens=[a+1,b-a+1,6-b];
   const anchors=new Set(S.filter(i=>!A(i)).map(i=>i<a?0:i<b?1:2));
   const odd=lens.filter((n,i)=>n%2&&!anchors.has(i)).length;
   if(odd>=2){
     const left=a+1,right=b+1;
     const isA=left===1&&right===6;
     const isB=(left===4&&right===6)||(left===1&&right===3);
     if(!isA&&!isB)throw Error("new profile");
     if(isA&&S.some(i=>i===a||i===b))throw Error("selected outer in A");
     if(isB){const s=(left===4?[0,1,2,5]:[0,3,4,5]);if(S.some(i=>!s.includes(i)))throw Error("selected support outside template B");}
     const key=(ts.length===1?"only":"ambiguous")+":"+(isA?"A":"B");
     final[key]=(final[key]||0)+1;
   }
 }
 const k=[ts.join(","),a===b?"same":"split",survives?"keep":"exclude"].join(":");
 count[k]=(count[k]||0)+1;
 }
}
const expected={
 "0:same:keep":10,"0:split:keep":46,"0:same:exclude":40,"0:split:exclude":24,
 "-1,0,1:split:exclude":14,"-1,0,1:same:exclude":10,"-1,0,1:split:keep":6
};
for(const k of new Set([...Object.keys(expected),...Object.keys(count)]))
 if(count[k]!==expected[k])throw Error(k);
const want=["3:0,0,0,1,1,-1","2:-1,1,1,0,0,0","4:0,0,0,0,1,1","1:1,1,0,0,0,0"];
if(patterns.size!==want.length||want.some(s=>!patterns.has(s)))throw Error('same-fan profiles');
const wantFinal={"only:A":4,"only:B":6,"ambiguous:B":2};
for(const k of new Set([...Object.keys(wantFinal),...Object.keys(final)]))if(final[k]!==wantFinal[k])throw Error(k);
console.log("PASS original sign and chain parity: exactly twelve remaining diagram rosters in templates A or B");
