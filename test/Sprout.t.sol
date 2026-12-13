// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Sprout} from "../src/Sprout.sol";

contract SproutTest is Test {
    Sprout sprout;
    address deployer = makeAddr("deployer");
    address alice = makeAddr("alice");

    function setUp() public {
        sprout = new Sprout(deployer);
    }

    function test_Metadata() public view {
        assertEq(sprout.name(), "Astro Sprout");
        assertEq(sprout.symbol(), "SPROUT");
        assertEq(sprout.decimals(), 18);
    }

    function test_FullSupplyToRecipient() public view {
        assertEq(sprout.totalSupply(), 420_690_000_000 ether);
        assertEq(sprout.balanceOf(deployer), sprout.totalSupply());
    }

    function test_Transfer() public {
        vm.prank(deployer);
        sprout.transfer(alice, 1_000 ether);
        assertEq(sprout.balanceOf(alice), 1_000 ether);
    }

    function test_Burn() public {
        vm.prank(deployer);
        sprout.burn(69 ether);
        assertEq(sprout.totalSupply(), 420_690_000_000 ether - 69 ether);
    }

    function testFuzz_TransferNoTax(uint256 amount) public {
        amount = bound(amount, 0, sprout.totalSupply());
        vm.prank(deployer);
        sprout.transfer(alice, amount);
        assertEq(sprout.balanceOf(alice), amount);
    }
}
