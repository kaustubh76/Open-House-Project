// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "../lib/forge-std/src/Script.sol";
import {console} from "../lib/forge-std/src/console.sol";

contract HelperConfig is Script {
    error HelperConfig__ChainIdNotSupported();

    struct NetworkConfig {
        address gameMasterPublicKey;
        uint256 initialNumberOfQuestions;
        uint256[] initialQuestionsToOptions;
        uint256 costToInfluence;
        uint256 costToDefluence;
        uint256 betAmount;
        string initialIpfsCid;
    }

    address public constant GAME_MASTER_PUBLIC_KEY = 0x5c6E63E3681D4EB7dEeaA0B4e6C552C636d28263; // need to set this to the actual game master public key once the backend is ready
    uint256 public constant INITIAL_NUMBER_OF_QUESTIONS = 5;
    uint256[] public s_initialQuestionsToOptions;
    uint256 public constant COST_TO_INFLUENCE = 0.00001 ether;
    uint256 public constant COST_TO_DEFLUENCE = 0.0001 ether;
    uint256 public constant BET_AMOUNT = 0.001 ether;
    string public constant INITIAL_IPFS_CID = "INITIAL_IPFS_CID"; // need to set this to the actual IPFS CID once the backend is ready

    NetworkConfig public activeNetworkConfig;

    constructor() {
        s_initialQuestionsToOptions = [4, 4, 4, 4, 4];

        if (block.chainid == 421614) {
            activeNetworkConfig = getArbitrumSepoliaNetworkConfig();
        } else if (block.chainid == 31337) {
            activeNetworkConfig = getAnvilNetworkConfig();
        } else {
            // Add debugging - let's see what chain ID we're actually getting
            console.log("Unsupported chain ID:", block.chainid);
            revert HelperConfig__ChainIdNotSupported();
        }
    }

    /**
     *  @notice Returns the active network configuration.
     */
    function getConfig() external view returns (NetworkConfig memory) {
        return activeNetworkConfig;
    }

    /**
     *  @notice Returns the network configuration for Arbitrum Sepolia.
     */
    function getArbitrumSepoliaNetworkConfig() internal view returns (NetworkConfig memory _arbitrumSepoliaNetworkConfig) {
        _arbitrumSepoliaNetworkConfig = NetworkConfig({
            gameMasterPublicKey: GAME_MASTER_PUBLIC_KEY,
            initialNumberOfQuestions: INITIAL_NUMBER_OF_QUESTIONS,
            initialQuestionsToOptions: s_initialQuestionsToOptions,
            costToInfluence: COST_TO_INFLUENCE,
            costToDefluence: COST_TO_DEFLUENCE,
            betAmount: BET_AMOUNT,
            initialIpfsCid: INITIAL_IPFS_CID
        });
    }

    /**
     *   @notice Returns the network configuration for Anvil (local).
     */
    function getAnvilNetworkConfig() internal view returns (NetworkConfig memory _anvilNetworkConfig) {
        _anvilNetworkConfig = NetworkConfig({
            gameMasterPublicKey: GAME_MASTER_PUBLIC_KEY,
            initialNumberOfQuestions: INITIAL_NUMBER_OF_QUESTIONS,
            initialQuestionsToOptions: s_initialQuestionsToOptions,
            costToInfluence: COST_TO_INFLUENCE,
            costToDefluence: COST_TO_DEFLUENCE,
            betAmount: BET_AMOUNT,
            initialIpfsCid: INITIAL_IPFS_CID
        });
    }
}
