// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {Chonk} from "../src/Chonk.sol";

contract Deploy is Script {
    function run() external returns (Chonk chonk) {
        vm.startBroadcast();
        chonk = new Chonk(msg.sender);
        vm.stopBroadcast();
        console.log("CHONK deployed at:", address(chonk));
    }
}
