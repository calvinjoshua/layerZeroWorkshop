
// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";

// Interface for OFT contracts
interface IOFT {
    function setPeer(uint32 _eid, bytes32 _peer) external;
}

/// @title Set Peers for BSC (Chain A)
/// @notice Tells BSC OFTAdapter about Polygon OFT
contract SetPeersBSC is Script {
    function run() external {
        // BSC Configuration
        address bscOapp = 0xB9947FFC11Ee38835bcD78188CBA81067cC52585;      // Your BSC OFTAdapter
        address polygonPeer = 0xd96C87dA760E02E01E1755d52Ab557Bf744B18e8;  // Your Polygon OFT
        uint32 polygonEid = 40267;                                        // Polygon Amoy EID
        
        // Convert Polygon address to bytes32 format
        bytes32 polygonPeerBytes32 = bytes32(uint256(uint160(polygonPeer)));
        
        console.log("=== SETTING PEER ON BSC ===");
        console.log("BSC OFTAdapter:", bscOapp);
        console.log("Setting Polygon peer (EID 40109):", polygonPeer);
        console.log("Polygon peer (bytes32):", vm.toString(polygonPeerBytes32));
        
        vm.startBroadcast(0xdbdf902aa9cfdc006b6cf9971c9bc7f89ca09eaab707bae62f0f368d496c909c);
        
        // Tell BSC about Polygon
        IOFT(bscOapp).setPeer(polygonEid, polygonPeerBytes32);
        
        vm.stopBroadcast();
        
        console.log(" BSC peer set successfully!");
        console.log("BSC now knows: EID 40109  0xd96C87...");
    }
}

/// @title Set Peers for Polygon (Chain B)  
/// @notice Tells Polygon OFT about BSC OFTAdapter
contract SetPeersPolygon is Script {
    function run() external {
        // Polygon Configuration
        address polygonOapp = 0xd96C87dA760E02E01E1755d52Ab557Bf744B18e8;   // Your Polygon OFT
        address bscPeer = 0xB9947FFC11Ee38835bcD78188CBA81067cC52585;       // Your BSC OFTAdapter
        uint32 bscEid = 40102;                                             // BSC Testnet EID
        
        // Convert BSC address to bytes32 format
        bytes32 bscPeerBytes32 = bytes32(uint256(uint160(bscPeer)));
        
        console.log("=== SETTING PEER ON POLYGON ===");
        console.log("Polygon OFT:", polygonOapp);
        console.log("Setting BSC peer (EID 40102):", bscPeer);
        console.log("BSC peer (bytes32):", vm.toString(bscPeerBytes32));
        
        vm.startBroadcast();
        
        // Tell Polygon about BSC
        IOFT(polygonOapp).setPeer(bscEid, bscPeerBytes32);
        
        vm.stopBroadcast();
        
        console.log(" Polygon peer set successfully!");
        console.log("Polygon now knows: EID 40102  0xB9947F...");
    }
}


