import { S3Client, PutObjectCommand } from "@aws-sdk/client-s3";

const accountId = import.meta.env.VITE_R2_ENDPOINT?.split('https://')[1]?.split('.')[0] || '';

export const r2Client = new S3Client({
  region: "auto",
  endpoint: import.meta.env.VITE_R2_ENDPOINT || '',
  forcePathStyle: true,
  credentials: {
    accessKeyId: import.meta.env.VITE_R2_ACCESS_KEY_ID || '',
    secretAccessKey: import.meta.env.VITE_R2_SECRET_ACCESS_KEY || '',
  },
});

export const bucketName = import.meta.env.VITE_R2_BUCKET_NAME || '';
export const publicUrl = import.meta.env.VITE_R2_PUBLIC_URL || '';

/**
 * Uploads a file to Cloudflare R2 and returns its public URL
 */
export async function uploadFileToR2(file: File, folder: string = 'places'): Promise<string> {
  if (!bucketName || !import.meta.env.VITE_R2_ACCESS_KEY_ID) {
    console.warn("R2 credentials not set. Simulating upload...");
    return URL.createObjectURL(file); // Dummy URL for testing if not configured
  }

  const extension = file.name.split('.').pop();
  const filename = `${folder}/${Date.now()}_${Math.random().toString(36).substring(7)}.${extension}`;

  // Convert File to Uint8Array to fix AWS SDK browser stream issues
  const arrayBuffer = await file.arrayBuffer();
  const uint8Array = new Uint8Array(arrayBuffer);

  const command = new PutObjectCommand({
    Bucket: bucketName,
    Key: filename,
    Body: uint8Array,
    ContentType: file.type,
    // Note: ACL is typically disabled in Cloudflare R2, using public buckets instead
  });

  try {
    await r2Client.send(command);
    return `${publicUrl}/${filename}`;
  } catch (error) {
    console.error("Error uploading to R2:", error);
    throw error;
  }
}
