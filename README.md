## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```

This setup to trasfer asset(ERC20) from binance smart chain to polygon amoy testnet. vise versa

1️⃣ Setup

Before running scripts, ensure:

Foundry is installed (forge command available)

RPC URLs for BSC Testnet and Polygon Testnet are ready

You have a funded test wallet for broadcasting transactions

Note: Remove or avoid exposing private keys and API keys in scripts.

2️⃣ Deploying the Adapter Contract

These commands deploy the OFTAdapter contract to the target chain.

BSC Testnet Deployment

forge script script/adapter.s.sol:DeployOApp \
  --rpc-url https://bsc-testnet-rpc.publicnode.com \
  --broadcast -vvvv


Polygon Testnet Deployment

forge script script/OFTbscD.s.sol:DeployOApp \
  --rpc-url https://rpc-amoy.polygon.technology \
  --broadcast -vvvv


Purpose: Deploys the adapter smart contract to the specified chain.

3️⃣ Setting Libraries

Some contracts require libraries to be linked before deployment.

Commands

# BSC
forge script script/adapterConfig.s.s.sol:SetLibraries \
  --rpc-url https://bsc-testnet-rpc.publicnode.com \
  --broadcast --verify

# Polygon
forge script script/adapterConfig.s.s.sol:SetLibraries \
  --rpc-url https://rpc-amoy.polygon.technology \
  --broadcast --verify


Purpose:
Links necessary libraries for the adapter contract and optionally verifies them on the chain explorer.

4️⃣ Configuring Chains

Each chain requires send configuration for cross-chain communication.

Commands

# Chain A (BSC)
forge script script/chainAConfig.s.s.sol:SetSendConfig \
  --rpc-url https://bsc-testnet-rpc.publicnode.com \
  --broadcast -vvvv

# Chain B (Polygon)
forge script script/chainBConfig.s.s.sol:SetSendConfig \
  --rpc-url https://rpc-amoy.polygon.technology \
  --broadcast -vvvv


Purpose:
Sets chain-specific configurations for cross-chain messaging.

5️⃣ Setting Peers

Each adapter needs to know its peers on other chains for cross-chain communication.

Commands

# Set BSC peers
forge script script/setPeers.s.sol:SetPeersBSC \
  --rpc-url https://bsc-testnet-rpc.publicnode.com \
  --broadcast -vvvv

# Set Polygon peers
forge script script/setPeers.s.sol:SetPeersPolygon \
  --rpc-url https://rpc-amoy.polygon.technology \
  --broadcast -vvvv


Purpose:
Registers peer contracts on each chain to enable cross-chain transactions.

6️⃣ Verifying Contracts

After deployment, contracts can be verified on the chain explorers.
Important: Do not expose API keys in scripts.

BSC Verification Example

forge verify-contract \
  --verifier etherscan \
  --verifier-url https://api-testnet.bscscan.com/api \
  src/OFTbsc.sol:MyOFTAdapter \
  --constructor-args <constructor-arguments>


Polygon Verification Example

forge verify-contract \
  --verifier etherscan \
  --verifier-url https://api-testnet.polygonscan.com/api \
  src/OFTbsc.sol:MyOFTAdapter \
  --constructor-args <constructor-arguments>

