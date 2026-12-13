// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Moss} from "../src/Moss.sol";

contract MossTest is Test {
    Moss moss;
    address deployer = makeAddr("deployer");
    address alice = makeAddr("alice");

    function setUp() public {
        moss = new Moss(deployer);
    }

    function test_Metadata() public view {
        assertEq(moss.name(), "Moss");
        assertEq(moss.symbol(), "MOSS");
        assertEq(moss.decimals(), 18);
    }

    function test_FullSupplyToRecipient() public view {
        assertEq(moss.totalSupply(), 420_690_000_000 ether);
        assertEq(moss.balanceOf(deployer), moss.totalSupply());
    }

    function test_Transfer() public {
        vm.prank(deployer);
        moss.transfer(alice, 1_000 ether);
        assertEq(moss.balanceOf(alice), 1_000 ether);
    }

    function test_Burn() public {
        vm.prank(deployer);
        moss.burn(69 ether);
        assertEq(moss.totalSupply(), 420_690_000_000 ether - 69 ether);
    }

    function testFuzz_TransferNoTax(uint256 amount) public {
        amount = bound(amount, 0, moss.totalSupply());
        vm.prank(deployer);
        moss.transfer(alice, amount);
        assertEq(moss.balanceOf(alice), amount);
    }
}
