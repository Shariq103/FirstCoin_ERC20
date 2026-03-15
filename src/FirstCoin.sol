// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

/**
 * @title FirstCoin
 * @author Mohd Shariq
 * @notice A simple ERC20-like token built for learning and practice.
 * @dev This contract was created as part of my journey learning Smart Contract
 * Engineering using Solidity and Foundry.
 */

contract FirstCoin {
    uint256 public constant MAX_SUPPLY = 30000 * 10 ** 18;
    uint256 public totalSupply;

    address public owner;
    string public name = "First Coin";
    string public symbol = "FTC";
    uint8 public decimals = 18;

    event Transfer(address indexed from, address indexed to, uint256 amount);
    event Approval(address indexed owner, address indexed to, uint256 amount);
    event Burned(address indexed from, address indexed to, uint256 amount);
    event Minted(address indexed from, address indexed to, uint256 amount);

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    constructor() {
        owner = msg.sender;
        totalSupply = 10000 * (10 ** uint256(decimals));
        balanceOf[owner] = totalSupply;
    }

    function transfer(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "Invalid recipient");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function approve(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "Invalid spender");
        allowance[msg.sender][to] = amount;
        emit Approval(msg.sender, to, amount);
        return true;
    }

    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) public returns (bool) {
        require(to != address(0), "Invalid recipient");
        require(balanceOf[from] >= amount, "Insufficient balance");
        require(allowance[from][msg.sender] >= amount, "Allowance exceeded");
        allowance[from][msg.sender] -= amount;
        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        emit Transfer(from, to, amount);
        emit Approval(from, msg.sender, allowance[from][msg.sender]);
        return true;
    }

    function mint(address to, uint256 amount) public returns (bool) {
        require(msg.sender == owner, "Only owner can mint");
        require(totalSupply + amount <= MAX_SUPPLY, "Exceeds max supply");
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Minted(address(0), to, amount);
        emit Transfer(address(0), to, amount);
        return true;
    }

    function burn(uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;
        emit Burned(msg.sender, address(0), amount);
        emit Transfer(msg.sender, address(0), amount);
        return true;
    }
}
