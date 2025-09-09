local QBCore = exports['qb-core']:GetCoreObject()

-- Threads
CreateThread(function()
    for k,v in ipairs(Config.Locations['carinomortelfon']) do
		exports.ox_target:addBoxZone({
			name = "carinomortelfon" .. k,
			radius = v.radius,
			coords = v.coords,
			size = v.size,
			debug = v.debug,
			rotation = v.rotation,
			options = {
				{
					icon = "fas fa-shield",
					groups = v.groups,
					label = "Cari Nomor Telfon",
					distance = 2.0,
					event = 'police:client:CheckNumberPhone'
				},
			},
		})
	end
end)

-- Events
RegisterNetEvent('police:client:CheckNumberPhone', function()
    local input = lib.inputDialog('Cari Nomor Telfon', {
		{type = 'number', label = 'Number', description = 'Masukkan Nomor Telfon', required = true, icon = 'clipboard'},
	})
	if not input or not tonumber(input[1]) then return end

	lib.callback('police:server:callbackchecknomor', false, function(data, namadepan, namabelakang, tanggallahir, nomor)
		if data then
            print(nomor)
			local datanya = {
				{
					title = namadepan .. ' ' .. namabelakang,
					description = 'Nama Pemilik',
					icon = 'person'
				},
				{
					title = tanggallahir,
					description = 'Tanggal Lahir',
					icon = 'person'
				},
				{
					title = tostring(nomor),
					description = 'Nomor Telfon',
					icon = 'person'
				}
			}

			lib.registerContext({
				id = 'searchnumberphone',
				title = 'Data',
				options = datanya
			})
			
			lib.showContext('searchnumberphone')
		else
			QBCore.Functions.Notify('Data tidak ditemukan', 'error')
		end

	end, tonumber(input[1]))
end)