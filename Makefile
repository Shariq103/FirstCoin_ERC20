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
	--account Hidden_key \
	--broadcast \
	--verify \
	-vvvv

clean:
	forge clean