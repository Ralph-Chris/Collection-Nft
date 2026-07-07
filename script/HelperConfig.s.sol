//SPDX-License-Identifier:MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "@chainlink/contracts/src/v0.8/tests/MockV3Aggregator.sol";

contract HelperConfig is Script {
    /**
     *@dev the Purpose of helper config is to
     *  1. Check for the chainid the contract is been deployed to
     *  2. pass the corrresponding values of that particular blockchain to the
     *  deployment script.
     *
     */
    /**
     * @dev Thrown when the chainId been inputed in the getConfig doe not match
     * with any chain in this contract.
     */
    error HelperConfig__ChainIdNotSupported();

    uint8 private constant DECIMAL = 8;
    int256 private constant ANSWER = 2000e8;
    uint256 private constant SEPOLIA_CHAIN = 11155111;
    uint256 private constant ANVIL_CHAIN = 31337;

    /**
     * @dev storing ChainId to their corresponding NetworkConfig struct.
     */
    mapping(uint256 chainId => NetworkConfig) private chainIdToNetworkConfig;

    constructor() {
        chainIdToNetworkConfig[SEPOLIA_CHAIN] = getSepoliaConfig();
    }

    struct NetworkConfig {
        address priceFeed;
        address account;
    }

    function getSepoliaConfig() internal pure returns (NetworkConfig memory) {
        return NetworkConfig({
            priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306, account: 0x550C6209A27ac49f6867ad833f6b358DFFa38F0E
        });
    }

    function getAnvilConfig() internal returns (NetworkConfig memory) {
        vm.startBroadcast();
        MockV3Aggregator mockAnvil = new MockV3Aggregator(DECIMAL, ANSWER);
        vm.stopBroadcast();
        return NetworkConfig({priceFeed: address(mockAnvil), account: 0x1804c8AB1F12E6bbf3894d4083f33e07309d1f38});
    }

    function getConfigByChainId(uint256 chainId) internal returns (NetworkConfig memory) {
        if (chainId == SEPOLIA_CHAIN) {
            return chainIdToNetworkConfig[chainId];
        } else if (chainId == ANVIL_CHAIN) {
            return getAnvilConfig();
        } else {
            revert HelperConfig__ChainIdNotSupported();
        }
    }

    function getConfig() external returns (NetworkConfig memory) {
        return getConfigByChainId(block.chainid);
    }

    function getAnvil() external returns (NetworkConfig memory) {
        return getAnvilConfig();
    }

    function getSepolia() external pure returns (NetworkConfig memory) {
        return getSepoliaConfig();
    }
}
