//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {console} from "forge-std/console.sol";
import {HelperConfig} from "script/HelperConfig.s.sol";

contract HelperConfigTest is Test {
    HelperConfig helperConfig;

    function setUp() public {
        helperConfig = new HelperConfig();
    }

    function testGetAnvilConfig() public returns (address) {
        HelperConfig.NetworkConfig memory anvilConfig = helperConfig.getAnvil();
        address gotten = anvilConfig.priceFeed;
        return gotten;
    }

    function testGetSepoliaConfig() public view returns (address) {
        HelperConfig.NetworkConfig memory sepoliaConfig = helperConfig.getSepolia();
        address gotten = sepoliaConfig.priceFeed;
        return gotten;
    }

    function testGetConfig() public returns (address) {
        HelperConfig.NetworkConfig memory activeConfig = helperConfig.getConfig();
        address gottenAddress = activeConfig.priceFeed;
        return gottenAddress;
    }
}
