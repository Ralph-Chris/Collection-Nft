//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

library PriceConverter {
    /**
     * @dev getPriceFeed takes in the priceFeed address, It request for the latest price from the address
     * and convert it to 1e18 by multiplying it my 1e10.
     * @param PriceFeed It is the address of the chainlink priceFeed our contract will be requesting latest
     * ETH/USD price form.
     */
    function getPrice(AggregatorV3Interface PriceFeed) internal view returns (uint256) {
        (, int256 price,,,) = PriceFeed.latestRoundData();
        return uint256(price) * 1e10;
    }

    /**
     * @dev convertedPrice gets the value and the gotten price from chainlink priceFeed and it converts it
     * to USD in Eth values
     * @param amount is the value sent when purchasing an NFT
     * @param priceFeed chainlink Data priceFEed
     */
    function convertedPrice(uint256 amount, AggregatorV3Interface priceFeed) internal view returns (uint256) {
        uint256 ethPrice = getPrice(priceFeed);
        uint256 ethPriceInUsd = (ethPrice * amount) / 1e18;
        return ethPriceInUsd;
    }
}
