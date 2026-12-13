import { defineConfig } from 'vite'
import { resolve } from 'node:path'

// https://vite.dev/config/
export default defineConfig({
  devtools: {
    // Remove this `apply` property to enable devtools for build as well
    apply: 'serve',
  },
  build: {
    rollupOptions: {
      // Every page of the site. Add a line here when you add a new case study page.
      input: {
        main: resolve(import.meta.dirname, 'index.html'),
        apocia: resolve(import.meta.dirname, 'projects/apocia.html'),
        airbnb: resolve(import.meta.dirname, 'projects/airbnb.html'),
        trustShield: resolve(import.meta.dirname, 'projects/trust-shield.html'),
        supplyChain: resolve(import.meta.dirname, 'projects/supply-chain.html'),
    nutrinova: resolve(import.meta.dirname, 'projects/nutrinova.html'),
      },
    },
  },
})
