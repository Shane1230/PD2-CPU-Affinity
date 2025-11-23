Hooks:PostHook(Setup, "start_boot_loading_screen", "set_cpu_affinity", function(self)
    if SystemInfo:platform() == Idstring("WIN32") then
		local CPU_Affinity = 15
		-- 15 = CPU 0,1,2,3 (Convert binary sequence to HEX value)

		-- Payday series use only 4 threads so
		-- recommend using a thread count of 4 or less, for avoid freezing issues.
		-- Specific user may get better performance by set to 85 (0,2,4,6 this is one thread by each one core)
		local powershell = 'start /min powershell -Command "Get-Process payday2_win32_release | ForEach-Object { $_.ProcessorAffinity = ' .. CPU_Affinity .. ' }"'
		os.execute(powershell)
    end
end)