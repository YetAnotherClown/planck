--!nonstrict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = script.Parent.Parent

local utils = require(root.utils)

local JestGlobals = require(ReplicatedStorage.DevPackages.JestGlobals)

local describe = JestGlobals.describe
local expect = JestGlobals.expect
local test = JestGlobals.test

describe("getSystemName", function()
	test("uses the function name", function()
		local function mySystem() end

		expect(utils.getSystemName(mySystem)).toBe("mySystem")
	end)

	test("uses the name given in a system table", function()
		local systemTable = {
			name = "MySystem",
			system = function() end,
		}

		expect(utils.getSystemName(systemTable)).toBe("MySystem")
	end)

	test("falls back to source and line for systems named system", function()
		local module = {
			system = function() end,
		}

		local source, line = debug.info(module.system, "sl")
		local expected = `{source}:{line}`

		expect(utils.getSystemName(module.system)).toBe(expected)
		expect(utils.getSystemName(module)).toBe(expected)
	end)
end)