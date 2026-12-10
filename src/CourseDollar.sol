// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Math} from "@openzeppelin/contracts/utils/math/Math.sol";

interface PriceFeed {
    function decimals() external view returns (uint8);
    function latestRoundData() external view returns (uint80,int256,uint256,uint256,uint80);
}
contract CourseDollar is ERC20 {
    PriceFeed public immutable feed;
    uint256 public immutable maxAge;
    mapping(address => uint256) public collateral;
    mapping(address => uint256) public debt;

    constructor(PriceFeed oracle, uint256 freshness) ERC20("Course Dollar", "CUSD") {
        require(oracle.decimals() == 8 && freshness > 0, "Use an 8-decimal feed");
        feed = oracle;
        maxAge = freshness;
    }
    function price() public view returns (uint256) {
        (,int256 answer,,uint256 updated,) = feed.latestRoundData();
        require(answer > 0 && updated > 0 && updated <= block.timestamp && block.timestamp - updated <= maxAge, "Invalid price");
        return uint256(answer);
    }
    function capacity(address user) public view returns (uint256) {
        return Math.mulDiv(collateral[user], price(), 2e8);
    }
    function deposit() external payable { collateral[msg.sender] += msg.value; }
    function borrow(uint256 amount) external {
        debt[msg.sender] += amount;
        require(debt[msg.sender] <= capacity(msg.sender), "Insufficient collateral");
        _mint(msg.sender, amount);
    }
    function repay(uint256 amount) external {
        debt[msg.sender] -= amount;
        _burn(msg.sender, amount);
    }
    function withdraw(uint256 amount) external {
        collateral[msg.sender] -= amount;
        require(debt[msg.sender] == 0 || debt[msg.sender] <= capacity(msg.sender), "Outstanding debt");
        pay(msg.sender, amount);
    }
    function liquidate(address borrower, uint256 cover) external {
        uint256 currentPrice = price();
        require(debt[borrower] > Math.mulDiv(collateral[borrower],currentPrice,2e8), "Healthy position");
        uint256 seized = Math.mulDiv(cover, 110000000, currentPrice);
        require(seized > 0 && seized <= collateral[borrower], "Invalid amount");
        debt[borrower] -= cover;
        collateral[borrower] -= seized;
        _burn(msg.sender,cover);
        pay(msg.sender,seized);
    }
    function pay(address recipient, uint256 amount) private {
        (bool sent,) = payable(recipient).call{value:amount}("");
        require(sent, "ETH payment failed");
    }
}
