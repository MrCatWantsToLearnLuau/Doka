-- ========================================================
-- MOD: Agarrar e Arremessar Objetos/Players
-- Suporte a Gametype Personalizado e Singleplayer
-- ========================================================

-- 1. ESTADO GLOBAL
rawset(_G, "grabmode", {
    active = true,              -- Ativado por padrão
    reach = 96 * FRACUNIT,      -- Alcance aumentado
    throw_speed = 80 * FRACUNIT -- Força do arremesso
})

-- 2. REGISTRO DO GAMETYPE PARA MULTIPLAYER
G_AddGametype({
    name = "Grab Mode",
    identifier = "grabmode",
    typeoflevel = TOL_CTF|TOL_COOP|TOL_MATCH,
    rules = GTR_SPECTATORS | GTR_NOSPECTATORSPAWN | GTR_NOTITLECARD,
    intermissiontype = int_none,
    headercolor = 120,
    description = "BATTLE."
})

-- COMANDO DE CONSOLE ("batata on" / "batata off")
COM_AddCommand("batata", function(player, arg)
    if not arg then
        CONS_Printf(player, "Uso: batata <on/off> - Estado: " .. (grabmode.active and "ON" or "OFF"))
        return
    end

    local status = string.lower(arg)
    if status == "on" or status == "1" or status == "true" then
        grabmode.active = true
        CONS_Printf(player, "\x82[Grab Mode]\x80 Mecanica ativada!")
    elseif status == "off" or status == "0" or status == "false" then
        grabmode.active = false
        for p in players.iterate do
            if p.carrying and p.carrying.valid then
                p.carrying.flags = $ & ~MF_NOCLIPHEIGHT
            end
            p.carrying = nil
        end
        CONS_Printf(player, "\x82[Grab Mode]\x80 Mecanica desativada!")
    else
        CONS_Printf(player, "Opcao invalida! Use 'batata on' ou 'batata off'.")
    end
end)

-- 3. VERIFICA SE O OBJETO É INTERATIVO/PEGÁVEL
local function IsGrabable(me, target)
    if not target or not target.valid or target == me then return false end
    
    -- Ignora efeitos de poeira/partículas invisíveis ou nulas
    if target.type == MT_THOK or target.type == MT_NULL then return false end

    -- Pode pegar: Outros Players
    if target.player and not target.player.spectator then return true end

    -- Pode pegar: Inimigos, Monitores, Molas, Anéis, Lixo, Objetos Sólidos ou Trocáveis
    local flags = target.flags
    if (flags & (MF_SPECIAL | MF_SOLID | MF_SHOOTABLE | MF_PUSHABLE | MF_ENEMY)) then
        return true
    end

    return false
end

-- 4. LÓGICA PRINCIPAL (PlayerThink)
addHook("PlayerThink", function(p)
    -- Funciona se o gametype for "Grab Mode" OU se 'grabmode.active' estiver ativado no console
    if not (gametype == GT_GRABMODE or grabmode.active) then return end
    if not p.realmo or not p.realmo.valid then return end

    local me = p.realmo
    p.lastbuttons = $ or 0

    -- Botão de Ataque / Spin (BT_ATTACK)
    if (p.cmd.buttons & BT_TOSSFLAG) and not (p.lastbuttons & BT_TOSSFLAG) then

        -- SE JÁ ESTÁ SEGURANDO ALGO: ARREMESSA
        if p.carrying and p.carrying.valid then
            local obj = p.carrying
            p.carrying = nil

            -- Restaura colisão do objeto
            obj.flags = $ & ~MF_NOCLIPHEIGHT

            -- Aplica velocidade de arremesso na direção do olhar do jogador
            obj.momx = FixedMul(cos(p.drawangle), grabmode.throw_speed)
            obj.momy = FixedMul(sin(p.drawangle), grabmode.throw_speed)
            obj.momz = 12 * FRACUNIT

            S_StartSound(me, sfx_mswing)

        -- SE NÃO ESTÁ SEGURANDO: PROCURA QUALQUER MOBJ PRÓXIMO
        else
            local box = grabmode.reach
            searchBlockmap("objects", function(me, target)
                if IsGrabable(me, target) then
                    -- Checa distância 3D (X, Y e Z)
                    local dist = R_PointToDist2(me.x, me.y, target.x, target.y)
                    local zdist = abs(me.z - target.z)

                    if dist <= box and zdist <= box then
                        p.carrying = target
                        target.flags = $ | MF_NOCLIPHEIGHT -- Tira colisão vertical temporária
                        S_StartSound(me, sfx_pop)
                        return true -- Pega o primeiro e encerra a busca
                    end
                end
            end, me, me.x - box, me.x + box, me.y - box, me.y + box)
        end
    end

    -- MANTÉM O OBJETO/PLAYER CARREGADO ACIMA DA CABEÇA
    if p.carrying and p.carrying.valid then
        local obj = p.carrying
        P_TeleportMove(obj, me.x, me.y, me.z + me.height + 10 * FRACUNIT)
        obj.momx, obj.momy, obj.momz = 0, 0, 0
    end

    p.lastbuttons = p.cmd.buttons
end)
