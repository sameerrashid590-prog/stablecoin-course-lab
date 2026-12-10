// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {CourseDollar, PriceFeed} from "../src/CourseDollar.sol";

contract LocalFeed is PriceFeed {
    function decimals() external pure returns (uint8) { return 8; }
    function latestRoundData() external view returns (uint80,int256,uint256,uint256,uint80) {
        return (1,2000e8,block.timestamp,block.timestamp,1);
    }
}
contract CourseDollarTest {
    receive() external payable {}
    function testBorrowRepayWithdraw() public {
        CourseDollar dollar = new CourseDollar(new LocalFeed(), 1 hours);
        dollar.deposit{value:1 ether}();
        dollar.borrow(1000 ether);
        require(dollar.capacity(address(this)) == 1000 ether);
        dollar.repay(1000 ether);
        dollar.withdraw(1 ether);
        require(dollar.debt(address(this)) == 0 && dollar.collateral(address(this)) == 0);
    }
}
