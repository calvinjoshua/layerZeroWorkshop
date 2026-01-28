// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

import "forge-std/Script.sol";
import { MyOFTAdapter } from "../src/OFTbsc.sol";

contract DeployOApp is Script {
    function run() external {
        // Replace these env vars with your own values
        address token = 0xb1679310B845A807B91C708E3d7Ef2FCB5A8D7A7;//vm.envAddress("ENDPOINT_ADDRESS");
        address owner    = 0x3866B3fea4A63F1357ac34b83F3C08697193fFD2;//vm.envAddress("OWNER_ADDRESS");

        vm.startBroadcast(0xdbdf902aa9cfdc006b6cf9971c9bc7f89ca09eaab707bae62f0f368d496c909c);
        MyOFTAdapter oapp = new MyOFTAdapter(token, 0x6EDCE65403992e310A62460808c4b910D972f10f, owner);
        vm.stopBroadcast();

        console.log("MyOApp deployed to:", address(oapp));
    }
}

