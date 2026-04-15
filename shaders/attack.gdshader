shader_type canvas_item;
render_mode unshaded;

void fragment() {
    // This just passes the texture through exactly as it is, 
    // but the 'unshaded' mode ignores the darkness.
    COLOR = texture(TEXTURE, UV);
}