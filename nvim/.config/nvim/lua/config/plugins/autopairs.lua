return{

    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,  
    config1 = function()
        require("nvim-autopairs").setup {}

    end
    -- use opts = {} for passing setup options
    -- this is equivalent to setup({}) function

}
