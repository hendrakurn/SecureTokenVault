// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {TokenVault} from "../src/Vault.sol";

contract DeployVault is Script {
    function run() external {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);
        //MockERC20 token = MockERC20(0xfbf60c43D7B1b88B7D20E30330b08e4a3F4b012D); // Replace with actual deployed token address
        TokenVault vault = new TokenVault(0xfbf60c43D7B1b88B7D20E30330b08e4a3F4b012D);
        vm.stopBroadcast();
        
    }
}

