// SPDX-License-Identifier: MIT
//Fund
//withdraw
pragma solidity ^0.8.18;

import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {Script, console} from "forge-std/Script.sol";
import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {FundFundMe,WithdrawFundMe} from "../script/Interactions.s.sol";
import {DeployFundMe} from "../script/DeployFundMe.s.sol";

contract InteractionsTest is Test {
    FundMe fundMe;
    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;
    function setUp() external {
//        fundMe = new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER,STARTING_BALANCE);
    }
    function testUsercanFundInteractions() public {
        FundFundMe fundFundMe = new FundFundMe();
        fundFundMe.fundFundMe(address(fundMe));
        WithdrawFundMe withdrwaFundMe = new WithdrawFundMe();
        withdrwaFundMe.withdrawFundMe(address(fundMe));
        assert(address(fundMe).balance == 0);
    }

}
