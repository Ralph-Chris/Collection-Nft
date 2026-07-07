//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {DeployNftCollection, HelperConfig} from "script/DeployNftCollection.s.sol";
import {NftCollection} from "src/NftCollection.sol";
import {console} from "forge-std/console.sol";

contract NftCollectionTest is Test {
    DeployNftCollection deployer;
    NftCollection nftCollection;
    HelperConfig helperConfig;
    address public user = makeAddr("user");
    address public defaultAccount;
    uint256 public balance = 50 ether;

    function setUp() public {
        deployer = new DeployNftCollection();
        (nftCollection, helperConfig) = deployer.run();
        HelperConfig.NetworkConfig memory config = helperConfig.getConfig();
        defaultAccount = config.account;
        vm.deal(defaultAccount, balance);
    }

    function testMintRevertWithoutEnoughEth() public {
        vm.prank(defaultAccount);
        vm.expectRevert(NftCollection.Collection__AmountTooSmallToPurchaseNft.selector);
        nftCollection.mintNft(4);
    }

    function testMintIsWorking() public {
        vm.prank(defaultAccount);
        nftCollection.mintNft{value: 0.01 ether}(5);
        address owner = nftCollection.ownerOf(0);
        uint256 ownerBalance = nftCollection.balanceOf(defaultAccount);
        assert(ownerBalance == 1);
        assert(owner == defaultAccount);
    }

    function testMintWithInvalidNftId() public {
        vm.prank(defaultAccount);
        vm.expectRevert();
        nftCollection.mintNft(8);
    }

    function test_s_nftUriGetsUpdated() public view {
        uint160 startingIndex = 0;
        uint160 endingIndex = 7;
        for (uint160 i = startingIndex; i < endingIndex; i++) {
            string memory uri = nftCollection.getNftUri(i);
            console.log(uri);
        }
    }

    function test_s_nftPricesGetsUpdated() public view {
        uint160 startingIndex = 0;
        uint160 endingIndex = 7;
        for (uint160 i = startingIndex; i < endingIndex; i++) {
            uint256 nftPrices = nftCollection.getNftPrices(i);
            console.log(nftPrices);
        }
    }

    function testWithdrawFailsIfNotOwner() public {
        vm.prank(defaultAccount);
        nftCollection.mintNft{value: 0.1 ether}(2);
        address owner = nftCollection.getOwner();
        vm.startPrank(user);
        vm.expectRevert(abi.encodeWithSelector(NftCollection.Not_Owner.selector, owner, user));
        nftCollection.withdraw(0.05 ether);
        vm.stopPrank();
    }

    function testWithdrawWhenContractDoesntHaveFunds() public {
        vm.prank(defaultAccount);
        nftCollection.mintNft{value: 0.03 ether}(2);

        uint256 contractBal = address(nftCollection).balance;
        uint256 sending = 0.1 ether;

        vm.startPrank(defaultAccount);
        vm.expectRevert(abi.encodeWithSelector(NftCollection.Insufficient_Balance.selector, contractBal, sending));
        nftCollection.withdraw(sending);
        vm.stopPrank();
    }

    function testWithdrawal() public {
        vm.prank(defaultAccount);
        uint256 contractStartingBal = address(nftCollection).balance;

        nftCollection.mintNft{value: 1 ether}(2);

        uint256 ownerEndingBal = address(defaultAccount).balance;
        uint256 contractEndingBal = address(nftCollection).balance;

        vm.prank(defaultAccount);
        nftCollection.withdraw(1 ether);
        console.log(msg.sender);

        uint256 ownerBalAfterWithdraw = address(defaultAccount).balance;

        assert(contractEndingBal == contractStartingBal + 1 ether);
        assert(ownerBalAfterWithdraw == ownerEndingBal + 1 ether);
    }

    function testGetOwner() public returns (address) {
        vm.prank(defaultAccount);
        address owner = nftCollection.getOwner();
        return owner;
    }
}
