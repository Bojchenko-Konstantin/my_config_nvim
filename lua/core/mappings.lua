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

