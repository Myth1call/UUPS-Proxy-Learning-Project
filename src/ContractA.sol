//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {UUPSUpgradeable} from "@openzeppelin/contracts/proxy/utils/UUPSUpgradeable.sol";
import {Initializable} from "@openzeppelin/contracts/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract ContractA is Initializable, UUPSUpgradeable, OwnableUpgradeable {
    uint256 internal value;

    
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize() external initializer {
        __Ownable_init(msg.sender);
    }

    function getValue() external view returns(uint256) {
        return value;
    }

    function version() external pure returns(uint256) {
        return 1;
    }
    function _authorizeUpgrade(address newImplementation) internal virtual override {
        // No authorization required
    }

}