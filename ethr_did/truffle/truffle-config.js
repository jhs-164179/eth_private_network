module.exports = {
  rpc: {
    host:"localhost",
    port:8545
  },
  networks: {
    development: {
      host: "127.0.0.1",
      port: 8545,
      network_id: "1343", // 
      from: "0xd9c15EDFa1b1E1CE93581435935A6FC351b0Fb07",
      gas: 5000000
    }
  },
  compilers: {
    solc: {
      version: "0.8.6"
    }
  }
};