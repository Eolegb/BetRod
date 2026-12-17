/** @type {import('next').NextConfig} */
const nextConfig = {
  // Sortie autonome uniquement pour le build Docker (le déploiement Vercel
  // reste inchangé puisque la variable n'y est pas définie).
  ...(process.env.NEXT_OUTPUT_STANDALONE ? { output: "standalone" } : {}),
  typescript: {
    ignoreBuildErrors: true,
  },
  images: {
    unoptimized: true,
  },
}

export default nextConfig
