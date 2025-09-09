local QBCore = exports['qb-core']:GetCoreObject()

lib.callback.register('police:server:callbackchecknomor', function(source, nomor)
	local result = MySQL.query.await('SELECT owner_id FROM phone_phones WHERE phone_number = ?', {
		nomor
	})

	if result[1] then
        local result2 = QBCore.Functions.GetPlayerByCitizenId(result[1].owner_id) or QBCore.Functions.GetOfflinePlayerByCitizenId(result[1].owner_id)
        if not result2 then return false end

        local namadepan = result2.PlayerData.charinfo.firstname
        local namabelakang = result2.PlayerData.charinfo.lastname
        local tanggallahir = result2.PlayerData.charinfo.birthdate
        local nomorhp = nomor
        return true, namadepan, namabelakang, tanggallahir, nomorhp
	else
		return false
	end
end)