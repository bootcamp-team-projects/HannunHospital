// Public directory search; not a diagnostic model.
const data = require('../data/hospitals.json');
const source = '팀 저장소 data/final.json · 수집일 미확인';
const normalize = s => String(s||'').normalize('NFKC').toLowerCase().replace(/\s+/g,'');
function grams(s){s=normalize(s);const out=new Set();for(let i=0;i<s.length-1;i++)out.add(s.slice(i,i+2));if(s.length===1)out.add(s);return out}
const docs = data.map(r=>({r,text:normalize([r.name,r.city,r.district,r.type,r.address].join(' ')),grams:grams([r.name,r.city,r.district,r.type,r.address].join(' '))}));
const df=new Map();for(const d of docs)for(const t of d.grams)df.set(t,(df.get(t)||0)+1);
const idf=t=>Math.log((docs.length+1)/((df.get(t)||0)+1))+1;
function search(q,limit=20,offset=0){const terms=String(q||'').trim().split(/\s+/).filter(Boolean).map(normalize);if(!terms.length)return {total:docs.length,items:docs.slice(offset,offset+limit).map(d=>d.r)};const qgrams=grams(terms.join(''));const results=[];for(const d of docs){let score=terms.filter(t=>d.text.includes(t)).length*12;let sim=0;for(const g of qgrams)if(d.grams.has(g))sim+=idf(g);score+=sim/Math.sqrt(Math.max(1,d.grams.size)*Math.max(1,qgrams.size));if(terms.every(t=>d.text.includes(t))||score>1.2)results.push({r:d.r,score})}results.sort((a,b)=>b.score-a.score||a.r.name.localeCompare(b.r.name,'ko'));return {total:results.length,items:results.slice(offset,offset+limit).map(x=>x.r)}}
module.exports=(req,res)=>{if(req.method!=='GET')return res.status(405).json({error:'GET required'});const q=String(req.query.q||'').slice(0,100),limit=Math.min(50,Math.max(1,+req.query.limit||20)),offset=Math.max(0,Math.min(5000,+req.query.offset||0));res.setHeader('Cache-Control','public, max-age=60');res.status(200).json({...search(q,limit,offset),source,mode:'archive',directorySize:data.length,model:'TF-IDF character-bigram retrieval with exact-match priority; not clinical prediction'})};
module.exports.search=search;
