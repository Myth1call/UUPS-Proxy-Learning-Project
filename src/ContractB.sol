//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {UUPSUpgradeable} from "@openzeppelin/contracts/proxy/utils/UUPSUpgradeable.sol";
import {Initializable} from "@openzeppelin/contracts/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract ContractB is Initializable, UUPSUpgradeable, OwnableUpgradeable {

    uint256 internal value;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize() external initializer {
        __Ownable_init(msg.sender);
    }

    function setValue(uint256 newValue) external {
        value = newValue;
    }

    function getValue() external view returns(uint256) {
        return value;
    }

    function version() external pure returns(uint256) {
        return 2;
    }
    function _authorizeUpgrade(address newImplementation) internal virtual override {
        // No authorization required
    }
}