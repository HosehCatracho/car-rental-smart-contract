// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

contract CarRental {
    // state variables
    address payable public owner;
    address public renter;
    bool public available;
    uint public ratePerDay;

    // events
    event CarBooked(address indexed renter, uint numDay, uint amountPaid);
    event CarMadeAvailable();
    event OwnershipTransferred(address indexed oldOwner, address indexed newOwner);

    // modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only for the owner, sorry!");
        _;
    }

    modifier carIsAvailable() {
        require(available, "My vehicle is not available");
        _;
    }

    constructor() {
        owner = payable(msg.sender);
        available = true;
        ratePerDay = 2 ether;
    }

    function bookCar(uint numDay) public payable carIsAvailable {
        // Check payment amount
        uint minOffer = ratePerDay * numDay;
        require(msg.value >= minOffer, "Insufficient payment");

        // Receive payment
        (bool sent, ) = owner.call{value: msg.value}("");
        require(sent, "Failed to send Ether");

        renter = msg.sender;
        available = false;

        emit CarBooked(msg.sender, numDay, msg.value);
    }

    function makeCarAvailable() public onlyOwner {
        available = true;
        renter = address(0);

        emit CarMadeAvailable();
    }

    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid address");

        address oldOwner = owner;
        owner = payable(newOwner);

        emit OwnershipTransferred(oldOwner, newOwner);
    }
}
















































