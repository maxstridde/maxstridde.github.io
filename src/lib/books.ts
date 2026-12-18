import { getCollection } from 'astro:content';

// Newest read first; books without a date sink to the end
export async function getSortedBooks() {
  const when = (b: { data: { finished?: Date; date?: Date } }) => (b.data.finished ?? b.data.date ?? new Date(0)).valueOf();
  return (await getCollection('books')).sort((a, b) => when(b) - when(a));
}
