/**
 * Helper structure to describe an embedded texture.
 * It is automatically imported inside GM ad a sprite, so you can just read it using mSprite or mTexture properteis.
 * Embedded textures are referenced from materials using numbers as the texture paths instead of strings.
 * The number is the ID in the scene array.
 */
function aiTexture() constructor {
	
	/** Original texture name */
	mFilename = "";
	
	mWidth = 0;
	mHeight = 0;
	
	/** Sprite index */
	mSprite = -1;
	/** Texture pointer */
	mTexture = undefined;
	
	/// @ignore
	static __read_from_index = function(idx) {
		mFilename = ASSIMP_GetTextureFilename(idx);
		
		// Compressed data import
		if (ASSIMP_GetTextureHeight(idx) == 0) {
			var _embed_texture = "data:image/png;base64," + ASSIMP_GetTextureDataBase64(idx);
			mSprite = sprite_add(_embed_texture, 1, false, false, 0, 0);
			mTexture = sprite_get_texture(mSprite, 0);
			mWidth = sprite_get_width(mSprite);
			mHeight = sprite_get_height(mSprite);
		} else {
			//Raw data reading (maybe in the future)
			//var format = ASSIMP_GetTextureFormatHint(idx);
		}
	}
}
