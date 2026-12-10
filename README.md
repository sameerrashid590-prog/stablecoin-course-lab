# Patrick Collins stablecoin study

Independent, single-collateral exercise based on the overcollateralization and health-factor lessons in Patrick Collins’ [Foundry DeFi course project](https://github.com/Cyfrin/foundry-defi-stablecoin-cu). It uses native ETH and a Chainlink-compatible ETH/USD feed. Each dollar of debt requires at least two dollars of collateral. A liquidator burns their own dollars to cover another position’s debt and receives collateral with a 10% bonus. The included local test supplies a fixed-price feed. Severe price gaps can leave bad debt; this teaching model has no insolvency backstop. Run `forge test`.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
