# Meme Coin Creation — Session Summary

**Date:** 2026-12-13
**Final project location:** `~/repos/moss-coin` (local only, not yet on GitHub)

---

## 1. Goal

Seamus asked for a meme coin on the Ethereum blockchain with a strong name and brand ("presents"). Over the session the direction evolved from a cat coin, to a space/eco theme, to a final full rebuild optimized for virality and honest monetization.

## 2. Brand evolution

| Iteration | Brand | Theme | Outcome |
|---|---|---|---|
| 1 | Chonky Cat ($CHONK) — "the thiccest cat on Ethereum" | Cartoon orange cat, playful | Rejected: too many cat coins already |
| 2 | Astro Sprout ($SPROUT) — "planting the first garden on the Moon" | Space + eco seedling | Made more professional on request, then fully replaced |
| 3 | **MOSS ($MOSS) — final** | Moss as first colonizer organism, cyber style | Current brand |

## 3. Final brand: MOSS

**Why moss:** meme coins spread through one repeatable, remixable idea. Moss was Earth's first colonizer — it spreads everywhere before anything else grows — which is the perfect metaphor for viral community growth.

- **Tagline:** "A rolling stone gathers no moss. Holders gather it all."
- **Meme lines:** "Moss doesn't chase the rock. Moss becomes the rock." / "First plant on Mars? Probably moss. First meme coin on Mars? Also moss."
- **Logo:** neon-green moss-covered planet with a lime orbit ring on black.
- **Palette:** Cyber — black + neon green (chosen by the user over eco cream and twilight violet alternatives).

## 4. Token design

| Property | Value |
|---|---|
| Name / ticker | Moss / MOSS |
| Standard | ERC-20, built on OpenZeppelin Contracts v5 |
| Supply | 420,690,000,000 (fixed, 18 decimals) |
| Buy/sell tax | 0%, enforced in code forever |
| Owner/admin keys | None — no mint, no blacklist, no upgrade |
| Extras | Burnable, EIP-2612 gasless approvals |
| Deployment gas | ~1.78M gas measured locally |

**Allocation (displayed publicly on the site, not enforced by the contract — all tokens initially go to the launch wallet):**

- 90% → liquidity pool, locked for 1 year
- 6% → community growth & rewards (public multisig)
- 4% → founder, disclosed

**Monetization model:** the founder profits from trading fees on the locked liquidity position plus the disclosed 4% allocation — earning only when the community grows, never by taxing or dumping. Zero hidden mechanisms, because verifiable trust is what makes meme coin communities form and trend.

## 5. What exists now

- `src/Moss.sol` — the token contract
- `test/Moss.t.sol` — 5 tests, all passing (metadata, supply, transfer, burn, fuzz no-tax)
- `script/Deploy.s.sol` — deployment script (deployed successfully on a local test chain; name/supply verified)
- `site/index.html` — full landing page: hero, stats, "Why Moss", tokenomics table + allocation bars, roadmap, how-to-buy, FAQ, legal disclaimer
- `site/logo.svg` — the cyber-palette logo
- `README.md` — deploy and launch instructions

## 6. Roadmap phases (as designed)

1. **Seeded (launch):** deploy + verify source, lock 90% liquidity, website/X/Telegram live, first meme kit
2. **Spreading:** CoinGecko/CoinMarketCap listings, 1,000 holders, meme contests paid in MOSS
3. **Everywhere:** 10,000 holders, influencer/partnership campaigns, merch
4. **Evergreen:** community governance via Snapshot, treasury managed by holders

## 7. Costs and requirements for launch

| Step | Cost |
|---|---|
| Sepolia test launch | Free (faucet ETH) |
| Mainnet deployment | ~1.78M gas; at 5 gwei ≈ 0.009 ETH |
| Liquidity | Founder's choice — more ETH = more stable trading |
| Liquidity lock (UNCX/Team Finance or burn) | Small fee or free |
| Domain | ~€10–20/year |
| Listings (CoinGecko/CMC) | Free, but need live trading + community |

## 8. Key decisions still needed before mainnet

- Final token split confirmation (90/6/4 as designed?)
- Launch budget: ETH for liquidity + marketing spend
- **Legal (MiCA):** user is in Ireland; EU MiCA rules may require a white paper for public crypto offers. Exemptions exist for small offers — get legal advice before mainnet.

## 9. Risks noted

- Roadmap honesty: every published promise (locked liquidity, no owner) must actually happen or the community treats it as a scam
- Copycat tokens with the same name/ticker are common — the site must always show the official contract address
- No contract design guarantees profit; trends are driven by community and marketing, not code

## 10. Pending action

A throwaway Sepolia test wallet was created. The next step is for Seamus to send free faucet test ETH to:

```
0xe0605e44e2a49236E844b1685A4F77a318b41BFF
```

Faucets: [Google Cloud Sepolia faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia) (Google sign-in) or [pk910 PoW faucet](https://sepolia-faucet.pk910.de/) (no login, browser mining).

After funding: deploy MOSS on Sepolia, verify the source, hand over the Etherscan link — then decide on GitHub hosting and mainnet.
