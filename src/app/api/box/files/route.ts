import { getBoxServiceClient, ROOT_FOLDER_ID } from '@/lib/box';
import { NextResponse } from 'next/server';

export async function GET() {
  const client = getBoxServiceClient();
  const items = await client.folders.getItems(ROOT_FOLDER_ID, {
    fields: 'name,type,size,modified_at',
  });
  return NextResponse.json(items);
}
