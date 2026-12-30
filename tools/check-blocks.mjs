// Run: node tools/check-blocks.mjs
import assert from 'node:assert/strict';
import { remarkBlocks } from '../src/lib/blocks.mjs';

const run = (lang, value) => {
  const tree = { children: [{ type: 'code', lang, value }] };
  remarkBlocks()(tree);
  return tree.children[0];
};
const str = (n) => n.value ?? n.children.map(str).join('');

const poem = run('poem', 'a\nb\n\nc\n').data;
assert.deepEqual(poem.hChildren.map(str), ['a\nb\n', 'c\n']);

const nums = run('big-numbers', '1/4 Um die Welt\n\n24').data;
assert.deepEqual(nums.hChildren.map((d) => d.children.map(str)), [['Um die Welt', '1/4'], ['', '24']]);

assert.equal(run('js', 'x').type, 'code');
assert.equal(run(null, 'x').type, 'code');
console.log('ok');
