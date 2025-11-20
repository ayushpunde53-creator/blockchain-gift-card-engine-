// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BlockChainGiftCardEngine
 * @dev A simple gift card engine allowing users to create, redeem, and check balances of gift cards.
 */
contract BlockChainGiftCardEngine {

    struct GiftCard {
        uint256 balance;
        bool active;
        address creator;
    }

    mapping(bytes32 => GiftCard) private giftCards;

    event GiftCardCreated(bytes32 indexed cardId, uint256 amount, address indexed creator);
    event GiftCardRedeemed(bytes32 indexed cardId, uint256 amount, address indexed redeemer);
    event GiftCardDeactivated(bytes32 indexed cardId);

    /**
     * @dev Create a new gift card with an initial balance.
     */
    function createGiftCard(bytes32 cardId) external payable {
        require(msg.value > 0, "Initial balance required");
        require(!giftCards[cardId].active, "Card already exists");

        giftCards[cardId] = GiftCard({
            balance: msg.value,
            active: true,
            creator: msg.sender
        });

        emit GiftCardCreated(cardId, msg.value, msg.sender);
    }

    /**
     * @dev Redeem part or full balance from an existing gift card.
     */
    function redeem(bytes32 cardId, uint256 amount) external {
        require(giftCards[cardId].active, "Invalid or inactive card");
        require(giftCards[cardId].balance >= amount, "Insufficient card balance");

        giftCards[cardId].balance -= amount;
        payable(msg.sender).transfer(amount);

        emit GiftCardRedeemed(cardId, amount, msg.sender);
    }

    /**
     * @dev Get the current balance of a gift card.
     */
    function getBalance(bytes32 cardId) external view returns (uint256) {
        return giftCards[cardId].balance;
    }
}
