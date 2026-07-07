# NFT Collection (NCLT)

A Foundry smart contract implementing the OpenZeppelin ERC721 token standard, featuring **seven (7) unique NFTs** available for minting. Each NFT has its own individual mint price, and minting will revert if the required payment is not sent.

## About

This project explores a multi-tier NFT collection where each token has a distinct identity, price point, and minting index. Rather than a single uniform mint price, users select which NFT they want to mint via an index parameter, and the contract enforces the correct payment for that specific NFT.

## Features

- ERC721-compliant NFT collection built on OpenZeppelin contracts
- Seven unique NFTs, each with its own price and minting index
- On-chain validation — minting reverts if payment is insufficient or the index is invalid
- IPFS-hosted metadata and images (via Pinata)

## Collection Gallery

Click the links below to view the metadata and images for each NFT available for minting.

| NFT | Metadata | Image |
|---|---|---|
| PANDA | [metadata](https://gateway.pinata.cloud/ipfs/bafkreihajycaciqjhpuilsei2cu5suvbm62es6gutzmfaaicqx23s2z7ua) | [image](https://gateway.pinata.cloud/ipfs/bafkreigffffvnmht4rs3qjns4ac25urwg3ztahyhgbcqdc7u5fefuw7bum) |
| FOX | [metadata](https://gateway.pinata.cloud/ipfs/bafkreicg4pwqkpjwkfa7otmobl4qok6tljpil76sw4i7kc23lnytrpjosu) | [image](https://gateway.pinata.cloud/ipfs/bafkreig6ptxyjivpx7g6k2h4efuxpg3ngtsac2phxurfnnicqlje6tqnfq) |
| JAPANESE DOG | [metadata](https://gateway.pinata.cloud/ipfs/bafkreifheceld3wlny54gxqc5edw6k6tcbrriaflkul2dsz2pngllznzzy) | [image](https://gateway.pinata.cloud/ipfs/bafkreicm24sqwc5j7jseppwrz5xkqh2d4lzwmr242tzi3jh7jpafisvqaq) |
| PANDA01 | [metadata](https://gateway.pinata.cloud/ipfs/bafkreidn3vsf5257u4l6qh4ctbkabn7s66dychyw4o3zfiurve4aeqsgmu) | [image](https://gateway.pinata.cloud/ipfs/bafkreihudokq5pqhb4dusk4trisprx4wegsmkumx6je5ugqhljfjchzk4a) |
| WOLF | [metadata](https://gateway.pinata.cloud/ipfs/bafkreiairfmizlojbfrd5amegegumrvv7lihznnsmcbuqesx237nvgjlfm) | [image](https://gateway.pinata.cloud/ipfs/bafkreichz4t3i62oytjy73wchy7ijhrddcggef2leyppwip4usmdv4z5qq) |
| POLAR BEAR | [metadata](https://gateway.pinata.cloud/ipfs/bafkreicdjntgx353kzy7puu3pkainkj35qbzzexnivym7kgr526oc2svty) | [image](https://gateway.pinata.cloud/ipfs/bafkreifqdpulp4ievqndpxtdlepj6fvkaaz6wterhyndpvnn77kafx4kza) |
| LION | [metadata](https://gateway.pinata.cloud/ipfs/bafkreibc46vwbkxaw2ru2rsqywfkfyttbzrkuozzonhdcb6meylwwqqjqy) | [image](https://gateway.pinata.cloud/ipfs/bafkreih5mgozwi7ukb2ykbtga33xtrfndsnkn2i2zvsovof6vhz75vg74e) |

## Pricing & Minting Index

Minting requires a single input: the **minting index** of the NFT you want. The index determines exactly which NFT gets minted, and the correct payment for that NFT's price must be sent, or the transaction reverts.

| Name | Symbol | Starting Price | Minting Index |
|---|---|---|---|
| PANDA | PDA | $6.00 | 0 |
| FOX | FX | $4.00 | 1 |
| JAPANESE DOG | DOG | $5.00 | 2 |
| PANDA01 | PDA | $7.00 | 3 |
| WOLF | WF | $3.00 | 4 |
| POLAR BEAR | PB | $10.00 | 5 |
| LION | LN | $6.00 | 6 |

> **Note:** The minting index must be between `0` and `6`. Any index greater than `6` will cause the transaction to revert.

## Getting Started

### Requirements

- [git](https://git-scm.com/)
- [foundry](https://getfoundry.sh/)
- [OpenZeppelin Contracts](https://github.com/OpenZeppelin/openzeppelin-contracts) (installed automatically as a submodule — see below)

### Installation

Clone the repo including its submodules (OpenZeppelin is pulled in as a git submodule, so `--recurse-submodules` is required):

```bash
git clone --recurse-submodules https://github.com/Ralph-Chris/Collection-Nft.git
cd CollectionNft
```

If you already cloned without `--recurse-submodules`, run:

```bash
git submodule update --init --recursive
```

Then install dependencies and build:

```bash
forge install
forge build
```

### Testing

```bash
forge test
```

## Usage

### Minting

Minting requires the NFT's minting index and the exact ETH value matching that NFT's price:

```bash
cast send <CONTRACT_ADDRESS> "mintNft(uint8)" <MINTING_INDEX> --value <PRICE_IN_ETH> --rpc-url $RPC_URL --account <YOUR_ACCOUNT>
```

### Viewing Token Metadata (`tokenURI`)

Returns the on-chain metadata URI for a given token ID:

```bash
cast call <CONTRACT_ADDRESS> "tokenURI(uint256)" <TOKEN_ID> --rpc-url $RPC_URL
```

### Checking Token Ownership (`ownerOf`)

Returns the address that owns a given token ID:

```bash
cast call <CONTRACT_ADDRESS> "ownerOf(uint256)" <TOKEN_ID> --rpc-url $RPC_URL
```

### Withdrawing Funds (withdraw)

Withdraws the contract's accumulated ETH balance to the owner. Restricted to the contract owner:

```bash
cast send <CONTRACT_ADDRESS> "withdraw(uint256)" <AMOUNT_IN_WEI> --rpc-url $RPC_URL --account <YOUR_ACCOUNT>
```

## Acknowledgements

- Built using [Foundry](https://getfoundry.sh/)
- Implements [OpenZeppelin](https://www.openzeppelin.com/) ERC721 contracts
- NFT metadata and images hosted via [Pinata](https://www.pinata.cloud/)

## License

This project is licensed under the MIT License.
