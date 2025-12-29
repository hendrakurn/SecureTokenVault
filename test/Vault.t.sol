// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Vault.sol";
import "../src/MockERC20.sol";

contract VaultTest is Test {
    TokenVault vault;
    MockERC20 token;
    address user = address(0xBEEF);

    function setUp() public {
        token = new MockERC20();
        vault = new TokenVault(address(token));

        token.mint(user, 100 ether);
    }

    function testPauseVault() public {
        vault.pause();
        assertTrue(vault.paused());
    }

    function testDepositAndWithdraw() public {
        //vault.pause();
        //vault.unpause();
        vm.startPrank(user);

        token.approve(address(vault), 110 ether);
        vault.deposit(50 ether);

        (uint256 amount, ) = vault.deposits(user);
        assertEq(amount, 50 ether);

        vault.withdraw(20 ether);

        //(uint256 amountAfter, ) = vault.deposits(user);
        //assertEq(amountAfter, 30 ether);

        vault.deposit(40 ether);
        vault.deposit(20 ether);
        vault.withdraw(20 ether);
        (uint256 amountAfter, ) = vault.deposits(user);
        assertEq(amountAfter, 70 ether);
        //assertEq(vault.deposits(user).amount, 50 ether);

        //vault.withdraw(20 ether);
        //assertEq(vault.deposits(user).amount, 30 ether);

        vm.stopPrank();
    }

    
}
