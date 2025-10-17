// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event UserRegistered(address indexed user, string name);
    event Transfer(address indexed from, address indexed to, uint amount);

    uint public value;
    mapping(address => uint) public balances;

    constructor() {
        value = 0;
    }

    // Function that triggers ValueChanged event
    function setValue(uint _newValue) public {
        uint oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // Function that triggers UserRegistered event
    function registerUser(string memory _name) public {
        emit UserRegistered(msg.sender, _name);
    }

    // Function that triggers Transfer event
    function transfer(address _to, uint _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        emit Transfer(msg.sender, _to, _amount);
    }

    // Function to add funds for testing
    function addFunds() public payable {
        balances[msg.sender] += msg.value;
    }
}