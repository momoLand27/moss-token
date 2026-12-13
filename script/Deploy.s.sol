// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {Sprout} from "../src/Sprout.sol";

contract Deploy is Script {
    function run() external returns (Sprout sprout) {
        vm.startBroadcast();
        sprout = new Sprout(msg.sender);
        vm.stopBroadcast();
        console.log("SPROUT deployed at:", address(sprout));
    }
}
