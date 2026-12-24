local controls = require("controls")

local registerBuiltinControls = {}

function registerBuiltinControls.run()
        controls:registerCarControl({
                id = "APP_TEST_CONTROL",
                bind = "APP_TEST_CONTROL",

                name = "应用测试控制项",
                tab = "Testing",
                order = 10,

                luaControlled = true,

                activation = {
                        label = "激活",
                },
        })
end

return registerBuiltinControls
