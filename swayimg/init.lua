-- swayimg v5 Lua configuration (Gruvbox Dark Hard)

swayimg.text.set_font("Hack Nerd Font")
swayimg.text.set_size(12)
swayimg.text.set_foreground(0xFFEBDBB2)
swayimg.text.set_background(0xCC1D2021)

-- Viewer mode
swayimg.viewer.set_window_background(0xFF1D2021)
swayimg.viewer.set_image_background(0xFF1D2021)
swayimg.viewer.enable_loop(true)

swayimg.viewer.on_key("n", function()
    swayimg.viewer.switch_image("next")
end)
swayimg.viewer.on_key("p", function()
    swayimg.viewer.switch_image("prev")
end)
swayimg.viewer.on_key("q", function()
    swayimg.exit()
end)
swayimg.viewer.on_key("Escape", function()
    swayimg.exit()
end)

-- Gallery mode
swayimg.gallery.set_window_color(0xFF1D2021)
swayimg.gallery.set_unselected_color(0xFF282828)
swayimg.gallery.set_selected_color(0xFF458588)
swayimg.gallery.set_border_color(0xFF83A598)

swayimg.gallery.on_key("h", function()
    swayimg.gallery.switch_image("left")
end)
swayimg.gallery.on_key("l", function()
    swayimg.gallery.switch_image("right")
end)
swayimg.gallery.on_key("k", function()
    swayimg.gallery.switch_image("up")
end)
swayimg.gallery.on_key("j", function()
    swayimg.gallery.switch_image("down")
end)
swayimg.gallery.on_key("q", function()
    swayimg.exit()
end)
swayimg.gallery.on_key("Escape", function()
    swayimg.exit()
end)

-- Toggle overlay info text with 'i'
local function toggle_text()
    if swayimg.text.visible() then
        swayimg.text.hide()
    else
        swayimg.text.show()
    end
end

swayimg.viewer.on_key("i", toggle_text)
swayimg.gallery.on_key("i", toggle_text)
