# Patrick Collins stablecoin study

## Recovered assignment

The course discussion identifies the exact upstream repository and clone instructions. The original local revision and local edits remain unverified.

[Open the recovered files](./original/)

## Exercise recorded in Foundry

The earlier testLiquidationPayoutIsCorrect trace recorded 10 mock WETH deposited against 100 DSC debt. After the mock price fell to $18, the health factor reached 0.9. The liquidator covered 100 DSC and received about 6.111 WETH. That test exercised an ERC-20 collateral engine.
