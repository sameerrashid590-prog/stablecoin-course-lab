# Patrick Collins stablecoin study

## Course contracts

[Open the stablecoin token, collateral engine and oracle library](./course/src/). These Solidity files and the Foundry configuration come from Patrick Collins’ Cyfrin course at [revision f04bb04](https://github.com/Cyfrin/foundry-defi-stablecoin-cu/tree/f04bb04a77e4aa4390e6df38b0dc0c214c5a7c6a). The course folder contains the contract sources. For the course’s tests, scripts and matching dependencies, run:

```bash
git clone https://github.com/Cyfrin/foundry-defi-stablecoin-cu.git
cd foundry-defi-stablecoin-cu
git checkout f04bb04a77e4aa4390e6df38b0dc0c214c5a7c6a
git submodule update --init --recursive
forge test
```

## Recovered assignment

The course discussion identifies the exact upstream repository and clone instructions. The original local revision and local edits remain unverified.

[Open the recovered files](./original/)

## Earlier upload and practice files

The notes below accompanied the earlier upload. Files elsewhere in this repository include reconstructed practice examples.

## Exercise recorded in Foundry

The earlier testLiquidationPayoutIsCorrect trace recorded 10 mock WETH deposited against 100 DSC debt. After the mock price fell to $18, the health factor reached 0.9. The liquidator covered 100 DSC and received about 6.111 WETH. That test exercised an ERC-20 collateral engine.

## Separate practice implementation

The later CourseDollar example below instead takes native ETH. A passing test from the earlier course project does not establish a passing test for this implementation.

Independent, single-collateral exercise based on the overcollateralization and health-factor lessons in Patrick Collins’ [Foundry DeFi course project](https://github.com/Cyfrin/foundry-defi-stablecoin-cu). It uses native ETH and a Chainlink-compatible ETH/USD feed. Each dollar of debt requires at least two dollars of collateral. A liquidator burns their own dollars to cover another position’s debt and receives collateral with a 10% bonus. The included local test supplies a fixed-price feed. Severe price gaps can leave bad debt; this teaching model has no insolvency backstop. Run `forge test`.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
