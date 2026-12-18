import type { CollectionEntry } from 'astro:content';

type Post = CollectionEntry<'blog'>;

// Posts with a redirect target (published as project) link straight there
export const postUrl = (post: Post) =>
  post.data.redirect ?? `/blog/${post.data.date.getFullYear()}/${post.id}/`;

// Redirect to another site (absolute URL) rather than a page of this one
export const isExternal = (url: string) => /^https?:\/\//.test(url);

// ponytail: 200 wpm over the raw markdown; frontmatter read_time overrides when it's off
export const readTime = (post: Post) =>
  post.data.read_time ?? Math.max(1, Math.round((post.body ?? '').split(/\s+/).length / 200));

export const longDate = (d: Date) =>
  d.toLocaleDateString('de-DE', { year: 'numeric', month: 'long', day: 'numeric' });
