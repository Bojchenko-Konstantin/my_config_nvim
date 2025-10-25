-- Leader
vim.g.mapleader = " "

-- Buffers
vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = 'Сохранить файл' })
vim.keymap.set('n', '<leader>ww', ':wq<CR>', { desc = 'Сохранить и закрыть файл' })
vim.keymap.set('n', '<leader>q', ':q<CR>', { desc = 'Закрыть без сохранения файл' })
vim.keymap.set('n', '<leader>wa', ':wa<CR>', { desc = 'Сохранить все файлы' })
vim.keymap.set('n', '<leader>qq', ':qa!<CR>', { desc = 'Выйти без сохранения' })
vim.keymap.set('n', '<leader>wq', ':xa<CR>', { desc = 'Сохранить все и выйти' })

-- Insert
vim.keymap.set('i', 'jj', '<Esc>', { desc = 'Завершить ввод и выйти в нормальный режим' })

-- Navigation
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>', { desc = 'Перейти к окну выше' })
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>', { desc = 'Перейти к окну ниже' })
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>', { desc = 'Перейти к окну слева' })
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>', { desc = 'Перейти к окну справа' })

-- Splits
vim.keymap.set('n', '|', ':vsplit<CR>', { desc = 'Разделить окно вертикально' })
vim.keymap.set('n', '\\', ':split<CR>', { desc = 'Разделить окно горизонтально' })

-- Neo-tree
vim.keymap.set('n', '<leader>E', ':Neotree left toggle reveal<CR>', { desc = 'Боковая панель файлов' })
vim.keymap.set('n', '<leader>e', ':Neotree float toggle reveal<CR>', { desc = 'Плавающая панель файлов' })

-- BufferLine
vim.keymap.set('n', '<Tab>', ':BufferLineCycleNext<CR>', { desc = 'Переключиться на следующий буфер' })
vim.keymap.set('n', '<s-Tab>', ':BufferLineCyclePrev<CR>', { desc = 'Переключиться на предыдущий буфер' })
vim.keymap.set('n', '<leader>x', ':BufferLinePickClose<CR>', { desc = 'Выбрать вкладку для закрытия' })
vim.keymap.set('n', '<c-x>', ':BufferLineCloseOthers<CR>', { desc = 'Закрыть все вкладки кроме текущей' })

-- Базовый маппинг для go-to-definition
vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', { noremap = true, silent = true, desc = 'Перейти к определению' })

-- Переименование символа через LSP с использованием dressing.nvim
vim.keymap.set('n', '<leader>cr', '<cmd>lua vim.lsp.buf.rename()<CR>', { desc = 'Переименовать символ (LSP)' })
