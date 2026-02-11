// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {Owner} from "../src/Owner.sol";

contract DeployOwnerScript is Script {
    Owner public owner;

    function setUp() public {}

    function run() public {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        owner = new Owner();

        vm.stopBroadcast();
    }
}
