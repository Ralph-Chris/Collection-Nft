include .env
.PHONY: 

deploy-anvil:
	@forge script script/DeployNftCollection.s.sol:DeployNftCollection --rpc-url http://127.0.0.1:8545 --account <YOUR_PRIVATE_KEY> --broadcast

test:
	@forge test

clean:
	@forge clean 

deploy-sepolia:
	@forge script script/DeployNftCollection.s.sol:DeployNftCollection --rpc-url $(SEPOLIA_RPC_URL) --account <YOUR_PRIVATE_KEY> --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY)

mint:
	@cast send <DEPLOYED_CONTRACT_ADDRESS> "mintNft(uint256)" <MINTING_VALUE> --value 0.1ether --rpc-url http://127.0.0.1:8545 --account <YOUR_PRIVATE_KEY>


withdraw:
	@cast send <DEPLOYED_CONTRACT_ADDRESS> "withdraw()" <AMOUNT> --rpc-url http://127.0.0.1:8545 --account chris1

uri:
	@cast send <DEPLOYED_CONTRACT_ADDRESS> "tokenURI()" 0 --rpc-url http://127.0.0.1:8545 --account <YOUR_PRIVATE_KEY>