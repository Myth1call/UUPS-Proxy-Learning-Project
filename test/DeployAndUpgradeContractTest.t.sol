//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployContract} from "../script/DeployContract.s.sol";
import {UpgradeContract} from "../script/UpgradeContract.s.sol";

import {ContractA} from "../src/ContractA.sol";
import {ContractB} from "../src/ContractB.sol";

contract DeployAndUpgradeContractTest is Test {
    DeployContract public deployer;
    UpgradeContract public upgrader;
    address public OWNER = makeAddr("owner");

    address public proxy;
    

    function setUp() public {
        deployer = new DeployContract();
        upgrader = new UpgradeContract();
        proxy=deployer.run(); //Proxy is ContractA
    }
    function testContractAWorks() public {
        uint256 expectedValue = 1;
        assertEq(expectedValue, ContractA(proxy).version());
    }

    function testInitialValueIsZero() public {
        assertEq(ContractA(proxy).getValue(), 0);
    }

    function testProxyStartsAsContractA() public {
        vm.expectRevert();
        ContractB(proxy).setValue(3);
    }

    function testUpgradeContract() public {
        ContractB contractB = new ContractB();
        address newProxy = upgrader.upgradeContract(proxy, address(contractB));
        
        uint256 expectedVersion = 2;
        assertEq(ContractB(newProxy).version(), expectedVersion);

        ContractB(newProxy).setValue(3);
        assertEq(ContractB(newProxy).getValue(), 3);
    }

    function testUpgradeKeepsSameProxyAddress() public {
        ContractB contractB = new ContractB();
        address newProxy = upgrader.upgradeContract(proxy, address(contractB));

        assertEq(newProxy, proxy);
    }

    function testValueIsZeroRightAfterUpgrade() public {
        ContractB contractB = new ContractB();
        address newProxy = upgrader.upgradeContract(proxy, address(contractB));

        assertEq(ContractB(newProxy).getValue(), 0);
    }

    function testUpgradeToNonContractReverts() public {
        vm.expectRevert();
        upgrader.upgradeContract(proxy, makeAddr("notContract"));
    }

}