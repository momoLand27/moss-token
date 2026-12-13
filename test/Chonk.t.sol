// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Chonk} from "../src/Chonk.sol";

contract ChonkTest is Test {
    Chonk chonk;
    address deployer = makeAddr("deployer");
    address alice = makeAddr("alice");

    function setUp() public {
        chonk = new Chonk(deployer);
    }

    function test_Metadata() public view {
        assertEq(chonk.name(), "Chonky Cat");
        assertEq(chonk.symbol(), "CHONK");
        assertEq(chonk.decimals(), 18);
    }

    function test_FullSupplyToRecipient() public view {
        assertEq(chonk.totalSupply(), 420_690_000_000 ether);
        assertEq(chonk.balanceOf(deployer), chonk.totalSupply());
    }

    function test_Transfer() public {
        vm.prank(deployer);
        chonk.transfer(alice, 1_000 ether);
        assertEq(chonk.balanceOf(alice), 1_000 ether);
    }

    function test_Burn() public {
        vm.prank(deployer);
        chonk.burn(69 ether);
        assertEq(chonk.totalSupply(), 420_690_000_000 ether - 69 ether);
    }

    function testFuzz_TransferNoTax(uint256 amount) public {
        amount = bound(amount, 0, chonk.totalSupply());
        vm.prank(deployer);
        chonk.transfer(alice, amount);
        assertEq(chonk.balanceOf(alice), amount);
    }
}
