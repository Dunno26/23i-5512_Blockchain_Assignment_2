// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title EventTicketRegistry
 * @dev A decentralized event ticket booking system
 *      Users can book a ticket (write) and view their ticket details (read)
 */
contract EventTicketRegistry {
    // Struct to store ticket details
    struct Ticket {
        string eventName;
        string holderName;
        uint256 seatNumber;
        bool isBooked;
    }

    // Mapping: ticketId => Ticket
    mapping(uint256 => Ticket) public tickets;

    // Event emitted when a ticket is booked
    event TicketBooked(
        uint256 indexed ticketId,
        string eventName,
        string holderName,
        uint256 seatNumber
    );

    // Total number of booked tickets
    uint256 public totalBookedTickets;

    /**
     * @dev Book a ticket for an event
     * @param ticketId Unique ticket ID
     * @param eventName Name of the event
     * @param holderName Name of the ticket holder
     * @param seatNumber Seat number (1-1000)
     */
    function bookTicket(
        uint256 ticketId,
        string memory eventName,
        string memory holderName,
        uint256 seatNumber
    ) public {
        require(seatNumber >= 1 && seatNumber <= 1000, "Seat must be 1-1000");
        require(bytes(eventName).length > 0, "Event name required");
        require(bytes(holderName).length > 0, "Holder name required");
        require(!tickets[ticketId].isBooked, "Ticket already booked");

        tickets[ticketId] = Ticket(eventName, holderName, seatNumber, true);
        totalBookedTickets++;

        emit TicketBooked(ticketId, eventName, holderName, seatNumber);
    }

    /**
     * @dev Get ticket details by ID
     * @param ticketId The ticket ID to lookup
     * @return eventName, holderName, seatNumber
     */
    function getTicket(uint256 ticketId)
        public
        view
        returns (
            string memory,
            string memory,
            uint256
        )
    {
        require(tickets[ticketId].isBooked, "Ticket not booked");
        Ticket memory t = tickets[ticketId];
        return (t.eventName, t.holderName, t.seatNumber);
    }

    /**
     * @dev Check if a ticket is booked
     * @param ticketId The ticket ID
     * @return bool
     */
    function isTicketBooked(uint256 ticketId) public view returns (bool) {
        return tickets[ticketId].isBooked;
    }

    /**
     * @dev Get total number of booked tickets (read-only)
     * @return uint256
     */
    function getTotalBooked() public view returns (uint256) {
        return totalBookedTickets;
    }
}