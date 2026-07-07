//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {NftCollection} from "src/NftCollection.sol";
import {HelperConfig} from "script/HelperConfig.s.sol";

contract DeployNftCollection is Script {
    function run() external returns (NftCollection, HelperConfig) {
        HelperConfig helperConfig = new HelperConfig();
        HelperConfig.NetworkConfig memory netConfig = helperConfig.getConfig();
        address configAddress = netConfig.priceFeed;

        string[] memory list = new string[](7);
        uint256[] memory nftPrices = new uint256[](7);

        nftPrices[0] = 6e18;
        nftPrices[1] = 4e18;
        nftPrices[2] = 5e18;
        nftPrices[3] = 7e18;
        nftPrices[4] = 3e18;
        nftPrices[5] = 10e18;
        nftPrices[6] = 6e18;

        list[0] = "https://gateway.pinata.cloud/ipfs/bafkreihajycaciqjhpuilsei2cu5suvbm62es6gutzmfaaicqx23s2z7ua";
        list[1] = "https://gateway.pinata.cloud/ipfs/bafkreicg4pwqkpjwkfa7otmobl4qok6tljpil76sw4i7kc23lnytrpjosu";
        list[2] = "https://gateway.pinata.cloud/ipfs/bafkreifheceld3wlny54gxqc5edw6k6tcbrriaflkul2dsz2pngllznzzy";
        list[3] = "https://gateway.pinata.cloud/ipfs/bafkreidn3vsf5257u4l6qh4ctbkabn7s66dychyw4o3zfiurve4aeqsgmu";
        list[4] = "https://gateway.pinata.cloud/ipfs/bafkreihx3v32r6b2ukua7jxhlljgvluoyqluzouonhjieodsm6yf6thtgi";
        list[5] = "https://gateway.pinata.cloud/ipfs/bafkreicdjntgx353kzy7puu3pkainkj35qbzzexnivym7kgr526oc2svty";
        list[6] = "https://gateway.pinata.cloud/ipfs/bafkreibc46vwbkxaw2ru2rsqywfkfyttbzrkuozzonhdcb6meylwwqqjqy";
        vm.startBroadcast();
        NftCollection nftCollection = new NftCollection(list, nftPrices, configAddress);
        vm.stopBroadcast();
        return (nftCollection, helperConfig);
    }
}
