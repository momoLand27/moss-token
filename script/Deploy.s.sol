// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {Moss} from "../src/Moss.sol";

contract Deploy is Script {
    function run() external returns (Moss moss) {
        vm.startBroadcast();
        moss = new Moss(msg.sender);
        vm.stopBroadcast();
        console.log("MOSS deployed at:", address(moss));
    }
}
