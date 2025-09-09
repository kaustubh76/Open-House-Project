#!/bin/bash

echo "🚀 Starting Arbitrum Sepolia Deployment..."

# Load environment variables from .env only (clean file)
if [ -f .env ]; then
    source .env
fi

# Check if required variables are set
if [ -z "$PRIVATE_KEY" ]; then
    echo "❌ PRIVATE_KEY not found in environment variables"
    exit 1
fi

if [ -z "$SEPOLIA_RPC_URL" ]; then
    echo "❌ SEPOLIA_RPC_URL not found in environment variables"
    exit 1
fi

echo "📋 Using deployment address: $(cast wallet address --private-key $PRIVATE_KEY)"

# Deploy contracts with optimized gas settings
echo "📦 Deploying contracts to Arbitrum Sepolia..."

forge script script/DeployRann.s.sol:DeployRann \
    --rpc-url $SEPOLIA_RPC_URL \
    --private-key $PRIVATE_KEY \
    --broadcast \
    --verify \
    --etherscan-api-key $ETHERSCAN_API_KEY \
    --verifier-url https://api-sepolia.arbiscan.io/api \
    --gas-limit 30000000 \
    --priority-gas-price 1 \
    --with-gas-price 1000000000 \
    -vvvv

echo "✅ Deployment completed!"
echo "📝 Check the broadcast folder for deployed addresses"