import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

// Keep filename case/umlauts as-is: old-site URLs like /blog/2026/Mobilität-in-Mailand/
// are case-sensitive on GitHub Pages; the default id generator lowercases.
const keepFilename = ({ entry }: { entry: string }) => entry.replace(/\.md$/, '');

const blog = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/blog', generateId: keepFilename }),
  schema: ({ image }) =>
    z.object({
      title: z.string(),
      date: z.coerce.date(),
      description: z.string().optional(),
      tags: z.array(z.string()).default([]),
      categories: z.array(z.string()).default([]),
      thumbnail: image().optional(),
      redirect: z.string().optional(),
      math: z.boolean().default(false),
      read_time: z.number().optional(),
    }),
});

const books = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/books', generateId: keepFilename }),
  schema: ({ image }) =>
    z.object({
      title: z.string(),
      author: z.string().optional(),
      cover: image().optional(),
      started: z.coerce.date().optional(),
      finished: z.coerce.date().optional(),
      date: z.coerce.date().optional(),
      released: z.number().optional(),
      stars: z.number().optional(),
      status: z.string().optional(),
      categories: z.array(z.string()).default([]),
      tags: z.array(z.string()).default([]),
      publisher: z.string().optional(),
    }),
});

const projects = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/projects', generateId: keepFilename }),
  schema: ({ image }) =>
    z.object({
      title: z.string(),
      description: z.string().optional(),
      thumbnail: image().optional(),
      date: z.coerce.date().optional(),
      tags: z.array(z.string()).default([]),
      categories: z.array(z.string()).default([]),
      importance: z.number().optional(),
      redirect: z.string().optional(),
    }),
});

const pages = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/pages', generateId: keepFilename }),
  schema: z.object({
    title: z.string(),
  }),
});

export const collections = { blog, books, projects, pages };
