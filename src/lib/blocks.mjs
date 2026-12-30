// Fenced code blocks that are not code: ```poem and ```big-numbers (syntax: README, "Markdown features")
const el = (tagName, className, children) => ({
  type: 'element', tagName, properties: className ? { className: [className] } : {}, children,
});
const text = (value) => ({ type: 'text', value });
const lines = (s) => s.split('\n').map((l) => l.trim()).filter(Boolean);

const blocks = {
  // Blank line = new stanza. One span per line, so wrapped lines can hang-indent.
  poem: (value) => el('div', 'poem', value.trim().split(/\n\s*\n/).map((stanza) =>
    el('p', null, lines(stanza).flatMap((l) => [el('span', null, [text(l)]), text('\n')])))),

  // One "<value> <label>" per line, split at the first space
  'big-numbers': (value) => el('dl', 'big-numbers', lines(value).map((l) => {
    const [, number, label] = l.match(/^(\S+)\s*(.*)$/);
    return el('div', null, [el('dt', null, [text(label)]), el('dd', null, [text(number)])]);
  })),
};

export const remarkBlocks = () => (tree) => {
  (function walk(n) {
    n.children?.forEach((c, i) => {
      if (c.type !== 'code' || !Object.hasOwn(blocks, c.lang ?? '')) return walk(c);
      const { tagName, properties, children } = blocks[c.lang](c.value);
      n.children[i] = { type: 'block', data: { hName: tagName, hProperties: properties, hChildren: children } };
    });
  })(tree);
};
