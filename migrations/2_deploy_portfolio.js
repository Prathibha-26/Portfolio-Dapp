const Portfolio = artifacts.require("Portfolio");

module.exports = function (deployer) {
  const name = "Your Name";
  const bio = "Short bio about you";
  const skills = "Solidity, React, Web3";
  const projects = "WSN Trust Routing, Insurance DApp";

  deployer.deploy(Portfolio, name, bio, skills, projects);
};
