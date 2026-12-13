# Astro Sprout ($SPROUT)

Planting the first garden on the Moon. A simple, trust-minimised ERC-20 meme coin.

| | |
|---|---|
| Name / ticker | Astro Sprout / SPROUT |
| Supply | 420,690,000,000 (fixed, 18 decimals) |
| Tax | 0% |
| Owner / admin | None |
| Extras | Burnable, EIP-2612 permit |

Built on OpenZeppelin v5.1.0 with Foundry. The whole supply is minted once to the deployer.

## Develop

```sh
forge build
forge test
```

## Deploy

Test on Sepolia first, then mainnet. Use a keystore instead of pasting a private key:

```sh
cast wallet import sprout-deployer --interactive
forge script script/Deploy.s.sol \
  --rpc-url $RPC_URL --account sprout-deployer --broadcast \
  --verify --etherscan-api-key $ETHERSCAN_API_KEY
```

## After deploying

1. Add liquidity on Uniswap (SPROUT/ETH).
2. Burn or lock the LP tokens so buyers can trust the liquidity.
3. Put the contract address, X and Telegram links into `site/index.html` and host it (GitHub Pages, Netlify, Vercel).
4. Submit the logo (`site/logo.svg`) and info to Etherscan, CoinGecko and CoinMarketCap.

## Website

Open `site/index.html` in a browser. No build step.
