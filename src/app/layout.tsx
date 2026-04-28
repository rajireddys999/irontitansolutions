import type { Metadata } from 'next';
import { validateEnv } from '@/lib/env';

validateEnv();

export const metadata: Metadata = {
  title: 'Company SaaS',
  description: 'Built with Next.js, Supabase, and Box',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
