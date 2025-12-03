-- Configuración segura de none-ls
local status_ok, null_ls = pcall(require, "none-ls")
if not status_ok then
    print("none-ls no está disponible")
    return
end

print("none-ls cargado exitosamente")

-- Configuración básica
null_ls.setup({
    sources = {
        -- Formatters básicos
        null_ls.builtins.formatting.prettier,
        null_ls.builtins.formatting.stylua,
    },
})

print("none-ls configurado exitosamente")
