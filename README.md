# UUPS Proxy Learning Project

This project is meant to help you learn how UUPS proxies work in Solidity using Foundry and OpenZeppelin.

## What This Project Covers

- deploying `ContractA` as the initial implementation
- deploying `ERC1967Proxy` that points to `ContractA`
- initializing the proxy via `abi.encodeCall(...)` in the constructor
- upgrading the proxy to a new implementation (`ContractB`) with `upgradeToAndCall`
- testing behavior before and after the upgrade

## Project Structure

- `src/ContractA.sol` - first logic version (V1)
- `src/ContractB.sol` - second logic version (V2)
- `script/DeployContract.s.sol` - deploys implementation + proxy
- `script/UpgradeContract.s.sol` - upgrades proxy to a new implementation
- `test/DeployAndUpgradeContractTest.t.sol` - deploy/upgrade scenario tests

## Requirements

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- a `.env` file with network and script variables (for example, Sepolia)

Example `.env`:

```bash
SEPOLIA_RPC_URL=<your_rpc_url>
ETHERSCAN_API_KEY=<your_etherscan_key>
ACCOUNT=<foundry_keystore_account_name>
PROXY_ADDRESS=<deployed_proxy_address>
CONTRACT_ADDRESS=<new_implementation_address>
```

## Local Usage

Build:

```bash
forge build
```

Test:

```bash
forge test -vv
```

## Deploy and Upgrade with Makefile

Deploy to Sepolia:

```bash
make deploy ARGS="--network sepolia"
```

Upgrade on Sepolia:

```bash
make upgrade ARGS="--network sepolia"
```

## Useful `cast` Checks

Read version through proxy:

```bash
cast call <PROXY_ADDRESS> "version()(uint256)" --rpc-url $SEPOLIA_RPC_URL
```

Read current implementation from the EIP-1967 slot:

```bash
cast storage <PROXY_ADDRESS> 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc --rpc-url $SEPOLIA_RPC_URL
```
