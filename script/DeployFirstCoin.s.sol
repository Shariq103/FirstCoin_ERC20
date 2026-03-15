// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import {Script} from "forge-std/Script.sol";
import {FirstCoin} from "../src/FirstCoin.sol";

contract DeployFirstCoin is Script {
    FirstCoin public coin;

    function run() public {
        vm.startBroadcast();
        coin = new FirstCoin();
        vm.stopBroadcast();
    }
}
