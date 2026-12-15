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

## Exercise recorded in Foundry

The earlier testLiquidationPayoutIsCorrect trace recorded 10 mock WETH deposited against 100 DSC debt. After the mock price fell to $18, the health factor reached 0.9. The liquidator covered 100 DSC and received about 6.111 WETH. That test exercised an ERC-20 collateral engine.
