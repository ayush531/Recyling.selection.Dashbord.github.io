// Run: node generate_candidates.js > sql/seed.sql
// Generates SQL inserts for 40 candidates and evaluations

const { faker } = require('@faker-js/faker');

const SKILLS = [
  'recycling processes','supply chain','safety','team leadership','sustainability compliance','process optimization','maintenance','quality control','logistics','data analysis','automation'
];

function pickSkills() {
  const shuffled = SKILLS.sort(() => 0.5 - Math.random());
  return shuffled.slice(0,3);
}

function randScore() {
  return Math.floor(Math.random() * 61) + 40; // 40-100
}

console.log("-- Auto-generated seed SQL (40 candidates + evaluations)");
console.log("START TRANSACTION;");
console.log("SET FOREIGN_KEY_CHECKS = 0;");
console.log("TRUNCATE TABLE rankings;");
console.log("TRUNCATE TABLE evaluations;");
console.log("TRUNCATE TABLE candidates;");

for (let i=1;i<=40;i++){
  const name = faker.person.firstName() + ' ' + faker.person.lastName();
  const exp = Math.floor(Math.random()*19)+2; // 2-20 years
  const skills = pickSkills().join(', ');
  console.log(`INSERT INTO candidates (id, name, experience_years, skills) VALUES (${i}, '${name.replace(/'/g,"\\'")}', ${exp}, '${skills}');`);
}

for (let i=1;i<=40;i++){
  const c = randScore();
  const s = randScore();
  const m = randScore();
  const avg = ((c + s + m)/3).toFixed(2);
  console.log(`INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (${i}, ${c}, ${s}, ${m}, ${avg});`);
}

console.log("CALL recompute_rankings();");
console.log("SET FOREIGN_KEY_CHECKS = 1;");
console.log("COMMIT;");

console.log("-- End of seed");
