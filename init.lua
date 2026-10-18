-- Basic Config
require("core.configs")
require("core.mappings")
require("core.lazy")

-- Менеджер тем (применяет сохранённую тему и регистрирует :Theme / <leader>th).
-- Подключается после lazy, чтобы плагины тем уже были загружены.
require("core.theme").setup()
