// Compiles an .ink file to ink JSON with the pinned inkjs compiler.
// Usage: node compile.js <story.ink> <out.json>
const { Compiler, CompilerOptions } = require('inkjs/full');
const fs = require('fs');
const [, , src, out] = process.argv;
const options = new CompilerOptions(null, [], false,
  (message, type) => console.error('ink ' + type + ': ' + message), null);
try {
  const story = new Compiler(fs.readFileSync(src, 'utf8'), options).Compile();
  fs.writeFileSync(out, story.ToJson());
} catch (e) {
  console.error('compilation failed: ' + String(e.message || e).slice(0, 300));
  process.exit(1);
}
