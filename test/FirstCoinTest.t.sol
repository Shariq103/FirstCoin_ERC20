// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import {Test} from "forge-std/Test.sol";
import {FirstCoin} from "../src/FirstCoin.sol";

contract FirstCoinTest is Test {
    FirstCoin public coin;

    address public owner;
    address public user1;
    address public user2;

    function setUp() public {
        owner = address(this);
        user1 = address(1);
        user2 = address(2);

        coin = new FirstCoin();
    }

    /*//////////////////////////////////////////////////////////////
                        CONSTRUCTOR TEST
    //////////////////////////////////////////////////////////////*/

    function testInitialSupply() public {
        uint256 expectedSupply = 10000 * 10 ** 18;

        assertEq(coin.totalSupply(), expectedSupply);
        assertEq(coin.balanceOf(owner), expectedSupply);
    }

    function testOwnerIsDeployer() public {
        assertEq(coin.owner(), owner);
    }

    /*//////////////////////////////////////////////////////////////
                        TRANSFER TESTS
    //////////////////////////////////////////////////////////////*/

    function testTransfer() public {
        uint256 amount = 100 * 1e18;

        coin.transfer(user1, amount);

        assertEq(coin.balanceOf(user1), amount);
        assertEq(coin.balanceOf(owner), coin.totalSupply() - amount);
    }

    function testTransferRevertsIfInsufficientBalance() public {
        vm.prank(user1);
        vm.expectRevert("Insufficient balance");
        coin.transfer(user2, 100);
    }

    function testTransferRevertsIfZeroAddress() public {
        vm.expectRevert("Invalid recipient");
        coin.transfer(address(0), 100);
    }

    /*//////////////////////////////////////////////////////////////
                        APPROVE TEST
    //////////////////////////////////////////////////////////////*/

    function testApprove() public {
        uint256 amount = 200 * 1e18;

        coin.approve(user1, amount);

        assertEq(coin.allowance(owner, user1), amount);
    }

    function testApproveRevertsIfZeroAddress() public {
        vm.expectRevert("Invalid spender");
        coin.approve(address(0), 100);
    }

    /*//////////////////////////////////////////////////////////////
                    TRANSFER FROM TEST
    //////////////////////////////////////////////////////////////*/

    function testTransferFrom() public {
        uint256 amount = 500 * 1e18;

        coin.approve(user1, amount);
        vm.prank(user1);
        coin.transferFrom(owner, user2, amount);

        assertEq(coin.balanceOf(user2), amount);
        assertEq(coin.allowance(owner, user1), 0);
    }

    function testTransferFromRevertsIfAllowanceExceeded() public {
        vm.prank(user1);
        vm.expectRevert("Allowance exceeded");
        coin.transferFrom(owner, user2, 100);
    }

    function testTransferFromRevertsIfZeroAddress() public {
        uint256 amount = 100 * 1e18;

        coin.approve(user1, amount);
        vm.prank(user1);
        vm.expectRevert("Invalid recipient");
        coin.transferFrom(owner, address(0), amount);
    }

    function testTransferFromRevertsIfInsufficientBalance() public {
        uint256 allowanceAmount = 20000 * 1e18;

        coin.approve(user1, allowanceAmount);
        coin.transfer(user2, coin.balanceOf(owner) - 50);
        vm.prank(user1);
        vm.expectRevert("Insufficient balance");
        coin.transferFrom(owner, user2, 100);
    }

    /*//////////////////////////////////////////////////////////////
                        MINT TESTS
    //////////////////////////////////////////////////////////////*/

    function testMint() public {
        uint256 mintAmount = 1000 * 1e18;

        coin.mint(user1, mintAmount);
        assertEq(coin.balanceOf(user1), mintAmount);
    }

    function testMintRevertsIfNotOwner() public {
        vm.prank(user1);
        vm.expectRevert("Only owner can mint");
        coin.mint(user1, 100);
    }

    function testMintRevertsIfMaxSupplyExceeded() public {
        uint256 max = coin.MAX_SUPPLY();
        uint256 amountTooMuch = (max - coin.totalSupply()) + 1;

        vm.expectRevert("Exceeds max supply");
        coin.mint(user1, amountTooMuch);
    }

    /*//////////////////////////////////////////////////////////////
                        BURN TESTS
    //////////////////////////////////////////////////////////////*/

    function testBurn() public {
        uint256 burnAmount = 200 * 1e18;
        uint256 oldTotalSupply = coin.totalSupply();
        uint256 newTotalSupply = oldTotalSupply - burnAmount;

        coin.burn(burnAmount);
        assertEq(coin.totalSupply(), newTotalSupply);
    }

    function testBurnRevertsIfInsufficientBalance() public {
        vm.prank(user1);
        vm.expectRevert("Insufficient balance");
        coin.burn(100);
    }
}
