//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {ContractA} from "../src/ContractA.sol";
import {ContractB} from "../src/ContractB.sol";

contract UpgradeContract is Script {
    function run() external returns (address) {
        address mostRecentlyDeployed = vm.envAddress("PROXY_ADDRESS");
        address newImplementation = vm.envAddress("CONTRACT_ADDRESS");

        return upgradeContract(mostRecentlyDeployed, address(newImplementation));
    }

    function upgradeContract(address proxyAddress, address newContract) public returns (address) {
        vm.startBroadcast();
        ContractA proxy = ContractA(proxyAddress);
        proxy.upgradeToAndCall(newContract, "");
        vm.stopBroadcast();
        return proxyAddress;
    }
}