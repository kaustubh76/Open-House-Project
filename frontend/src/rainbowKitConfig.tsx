"use client"

import {getDefaultConfig} from "@rainbow-me/rainbowkit"
import {anvil, arbitrumSepolia} from "wagmi/chains"

export const rainbowKitConfig = getDefaultConfig({
    appName: "Rann",
    projectId: process.env.NEXT_PUBLIC_WALLET_CONNECT_PROJECT_ID!,
    chains: [anvil, arbitrumSepolia],
    ssr: false
})

export default rainbowKitConfig

// Export chain objects for use in readContract calls
export { arbitrumSepolia }