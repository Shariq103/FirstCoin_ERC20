-include .env

install:
	forge install

build:
	forge build

test:
	forge test

deploy:
	forge script script/DeployFirstCoin.s.sol \
	--rpc-url $(BASE_SEPOLIA_RPC_URL) \
	--account <your-keystore-account> \
	--broadcast \
	--verify \
	-vvvv

clean:
	forge clean
