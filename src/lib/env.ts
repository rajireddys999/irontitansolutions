const required = [
  'BOX_CLIENT_ID',
  'BOX_CLIENT_SECRET',
  'BOX_JWT_KEY_ID',
  'BOX_JWT_PRIVATE_KEY',
  'BOX_JWT_PASSPHRASE',
  'BOX_ENTERPRISE_ID',
  'NEXT_PUBLIC_SUPABASE_URL',
  'NEXT_PUBLIC_SUPABASE_ANON_KEY',
  'SUPABASE_SERVICE_ROLE_KEY',
] as const;

export function validateEnv() {
  const missing = required.filter((key) => !process.env[key]);
  if (missing.length > 0) {
    throw new Error(`Missing required environment variables: ${missing.join(', ')}`);
  }
}
