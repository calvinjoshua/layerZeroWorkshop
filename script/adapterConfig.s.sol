// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";
import { ILayerZeroEndpointV2 } from "@layerzerolabs/lz-evm-protocol-v2/contracts/interfaces/ILayerZeroEndpointV2.sol";

/// @title LayerZero Library Configuration Script
/// @notice Sets up send and receive libraries for OApp messaging
contract SetLibraries is Script {
    function run() external {
        // Load environment variables
        address endpoint = 0x6EDCE65403992e310A62460808c4b910D972f10f;    // LayerZero Endpoint address
        address oapp = 0xd96C87dA760E02E01E1755d52Ab557Bf744B18e8;           // Your OApp contract address
        // address signer = """;               // Address with permissions to configure

        // Library addresses
        address sendLib = 0x1d186C560281B8F1AF831957ED5047fD3AB902F9;//0x55f16c442907e86D764AFdc2a07C2de3BdAc8BB7;    // SendUln302 address
        address receiveLib = 0x53fd4C4fBBd53F6bC58CaE6704b92dB1f360A648;//0x188d4bbCeD671A7aA2b5055937F79510A32e9683; // ReceiveUln302 address

        // Chain configurations
        uint32 dstEid = uint32(40102);         // Destination chain EID // note when deploying the EID was different so careful
        uint32 srcEid = uint32(40102);         // Source chain EID
        uint32 gracePeriod = uint32(0); // Grace period for library switch

        vm.startBroadcast();

        // Set send library for outbound messages
        ILayerZeroEndpointV2(endpoint).setSendLibrary(
            oapp,    // OApp address
            dstEid,  // Destination chain EID
            sendLib  // SendUln302 address
        );

        // Set receive library for inbound messages
        ILayerZeroEndpointV2(endpoint).setReceiveLibrary(
            oapp,        // OApp address
            srcEid,      // Source chain EID
            receiveLib,  // ReceiveUln302 address
            gracePeriod  // Grace period for library switch
        );

        vm.stopBroadcast();
    }
}

