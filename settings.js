module.exports = {
    adminAuth: {
        type: "credentials",
        users: [{
            username: "admin",
            password: "$2b$08$/yO8wic4.ySwCIjOvhy2CeNlDvq4ByLF6t1xn9QKlu3.RGevKmmTa",
            permissions: "*"
        }]
    },
    ui: { path: "ui" },
    functionGlobalContext: {
        fs: require('fs')
    }
};
