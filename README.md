# PsychSwap

PsychSwap is an onchain personality-aware trading mini-app built on Base. It maps MBTI archetypes to trading behaviors, helping users make more mindful and less impulsive decisions in crypto. The smart contract backend is developed using **Foundry**, enabling secure, modular, and testable Ethereum-compatible contracts.

---

Live Mainnet Contract: 0xE60EceE25CEC5deA5283BC00B31f7EAb102320f4

---

## Problem

In the fast-moving world of crypto, social apps, and trends, people often make rushed decisions out of fear of missing out (FOMO).  
This leads to impulsive trades, wasted time, and regret over choices that weren’t aligned with their real personality or goals.  
There’s no fun, interactive way for people to explore their decision-making style while learning to resist FOMO.

---

## Solution

Personality Swap turns decision-making into a self-aware, gamified experience.  
Instead of following hype, users can:

- Discover their MBTI archetype and how it relates to risk behavior
- Save their personality onchain as an NFT — a permanent reminder of who they are
- Share their identity socially in a transparent way, instead of chasing trends
- Use personality insights as a tool to slow down, reflect, and avoid FOMO

This creates a playful but powerful method for making choices safer, more intentional, and less reactive.

---

## Features

- MBTI-to-archetype mapping with icons, images, and risk levels
- Save personality NFTs with onchain confirmation
- Share directly to Farcaster via Coinbase MiniKit
- IPFS storage for metadata and assets
- Carousel and dashboard UI built with Next.js and Tailwind

---

Here’s a continuation and completion of your **Architecture** section and the rest of the README to make it fully detailed and professional:

````markdown
---

## Getting Started

### Prerequisites

- [Foundry](https://github.com/foundry-rs/foundry) installed
- [Node.js](https://nodejs.org/) >= 18
- [Next.js](https://nextjs.org/) for the frontend
- [TailwindCSS](https://tailwindcss.com/) for UI styling

### Install Dependencies

```bash
forge install
npm install
```
````

---

## Deployment

1. Create a `.env` file with your RPC URL and private key:

```env
RPC_URL=https://mainnet.base.org
PRIVATE_KEY=your_private_key_here
```

2. Deploy the contracts to Base:

```bash
forge script script/Deploy.s.sol --broadcast --rpc-url $RPC_URL --private-key $PRIVATE_KEY
```

---

## Testing

Run unit tests with Foundry:

```bash
forge test
```

Run tests with gas reporting:

```bash
forge test --gas-report
```

---

## Contributing

Contributions are welcome! Steps to contribute:

```bash
git clone https://github.com/yourusername/psychswap.git
cd psychswap
forge install
npm install
```

- Add new features, archetypes, or frontend enhancements
- Improve unit test coverage
- Submit pull requests for review

---

## License

MIT License © 2025 PsychSwap Team

```

---

If you want, I can **also add a visual diagram and example NFT metadata snippet** to make this README extremely clear and attractive for potential users and judges in the Onchain Summer Awards.

Do you want me to add that?
```
