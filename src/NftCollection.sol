//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {PriceConverter} from "src/PriceConverter.sol";
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract NftCollection is ERC721 {
    /**
     * @title NftCollection with 7 different types of Nfts ready for minting
     * @author Ralph-Chris
     * @notice This contract has 7 different Nft and each is given an Identifier from 0 to 6.
     * The contract lets users Mint Nfts between this values and any value above it is considered **Invalid**.
     * Each Nfts comes with different prices and would revert is a lower amount is been used to mint.
     *@dev implement openzeppelin ERC721 standard.
     */
    /* Types Deceleration */
    using PriceConverter for uint256;

    /* Errors */
    error Collection__InvalidNft();
    error Collection__AmountTooSmallToPurchaseNft();
    error Not_Owner(address owner, address sender);
    error Insufficient_Balance(uint256 contractBalance, uint256 amount);
    error Withdrawal_Failed();

    /**
     *@dev s_tokenCounter is set to be zero(0) at deployment. when mintNft function is called,
     * the newly minted Nft ID is set to 0(the old value the s_tokenCounter) and s_tokenCounter is been updated
     * by adding 1 to its previous value(s_tokenCounter++). when mintNft is been called again, the updated s_tokenCounter
     * would be the newly minted Nft tokenId. and it goes like that.
     *@dev i_nftUri is the string array that stores the metadata for each Nft
     *@dev i_nftPrice is the string array that stores different price for each Nfts
     **Take Note** s_tokenCounter is same for all NFTs[0-6]. Assuming alice minted Nft at i_nftUri[2],
     * and bob minted NFT at i_nftUri[4], alice tokenId would be 0 and bob tokenId 1. this is because they both
     * share thesame token counter and therfore get their tokenId from thesame tokenCounter.
     * @dev i_priceFeed is the chainlink priceFeed address that provides our contract with latest priceFeed.
     */

    /* State Variables */
    address private immutable i_owner;
    uint256 private s_tokenCounter;
    string[] private i_nftUri;
    uint256[] private i_nftPrice;
    AggregatorV3Interface private immutable i_priceFeed;
    mapping(uint256 tokenId => uint256 nftIndex) private s_tokenToUri;

    /**
     * @dev the constructor gets the nfturi, nftPrices, and PriceFeed address from
     * the deploy Script and pass them to i_nftUri, i_nftPrices, and i_priceFeed.
     */
    constructor(string[] memory nftUri, uint256[] memory nftPrices, address priceFeed) ERC721("NftCollection", "NCLT") {
        i_nftUri = nftUri;
        i_nftPrice = nftPrices;
        i_priceFeed = AggregatorV3Interface(priceFeed);
        i_owner = msg.sender;
        s_tokenCounter = 0;
    }

    /**
     *
     * @param nftId is the NftIndex(0-6) to be minted. for this contract, there are only
     *  7 NFT with the number 0,1,2,3,4,5,6, any number above 6 would be cosidered Invalid
     * since it doesn't exist as a valid Nft index(0-6);
     * @dev 2 conditions must be met for minting to take place
     * @dev 1. msg.value(amount to be sent) must be greater or equal to, but not less that
     * the Nft price that is to be minted.
     * @dev 2. nftId(index of Nfts available for minting) sould not be less than six(6)
     * @dev if either of this returns true, the transaction reverts immediately.
     */

    /* Functions */
    function mintNft(uint8 nftId) external payable returns (string memory) {
        if (msg.value.convertedPrice(i_priceFeed) < i_nftPrice[nftId]) {
            revert Collection__AmountTooSmallToPurchaseNft();
        }
        if (nftId > 6) {
            revert Collection__InvalidNft();
        }

        s_tokenToUri[s_tokenCounter] = nftId;
        _mint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
        return tokenURI(s_tokenCounter);
    }

    /**
     * @param amount is the value to be withdrawaned.
     * @dev the withdraw function first check to see if the person sending the message
     *  is not owner and if the amount to be withdrawn is greater than the contract balance.
     *  if any should return true, the transaction would revert.
     */
    function withdraw(uint256 amount) public {
        if (msg.sender != i_owner) {
            revert Not_Owner(i_owner, msg.sender);
        }
        if (amount > address(this).balance) {
            revert Insufficient_Balance(address(this).balance, amount);
        }
        (bool success,) = payable(i_owner).call{value: amount}("");

        if (!success) {
            revert Withdrawal_Failed();
        }
    }

    /**
     * @param tokenId the Id of an already minted token.
     */
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        uint256 index = s_tokenToUri[tokenId];
        return i_nftUri[index];
    }

    /**
     * @param priceIndex index of Nft price on price index array.
     */
    function getNftPrices(uint256 priceIndex) public view returns (uint256) {
        return i_nftPrice[priceIndex];
    }

    /**
     *
     * @param uriIndex this is for Test only. it is been used to test that the string array
     * storing tokenURI is been updated properly.
     */
    function getNftUri(uint256 uriIndex) public view returns (string memory) {
        return i_nftUri[uriIndex];
    }

    /**
     * @dev A getter function to confirm that i_owner is set as the deployer address.
     */
    function getOwner() external view returns (address) {
        return i_owner;
    }
}
