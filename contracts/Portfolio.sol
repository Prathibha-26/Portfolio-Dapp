// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Portfolio {
    address public owner;

    string public name;
    string public bio;
    string public skills;
    string public projects;

    constructor(
        string memory _name,
        string memory _bio,
        string memory _skills,
        string memory _projects
    ) {
        owner = msg.sender;
        name = _name;
        bio = _bio;
        skills = _skills;
        projects = _projects;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function updateProfile(
        string memory _name,
        string memory _bio,
        string memory _skills,
        string memory _projects
    ) public onlyOwner {
        name = _name;
        bio = _bio;
        skills = _skills;
        projects = _projects;
    }

    function getProfile()
        public
        view
        returns (
            string memory,
            string memory,
            string memory,
            string memory
        )
    {
        return (name, bio, skills, projects);
    }
}
