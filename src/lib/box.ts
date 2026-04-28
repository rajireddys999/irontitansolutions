import BoxSDK from 'box-node-sdk';

// Server-side only. The JWT private key is stored base64-encoded in the env var
// to avoid newline issues across CI/Netlify. Decoded here at runtime.
const sdk = new BoxSDK({
  clientID: process.env.BOX_CLIENT_ID!,
  clientSecret: process.env.BOX_CLIENT_SECRET!,
  appAuth: {
    keyID: process.env.BOX_JWT_KEY_ID!,
    privateKey: Buffer.from(process.env.BOX_JWT_PRIVATE_KEY!, 'base64').toString('utf-8'),
    passphrase: process.env.BOX_JWT_PASSPHRASE!,
  },
});

export function getBoxServiceClient() {
  return sdk.getAppAuthClient('enterprise', process.env.BOX_ENTERPRISE_ID!);
}

export const ROOT_FOLDER_ID = process.env.BOX_ROOT_FOLDER_ID ?? '0';
