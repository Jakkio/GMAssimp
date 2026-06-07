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
	/** Texture data for re-loading in a second moment. Only valid when data is compressed */
	mCompressedData = "";
	
	/// @ignore
	static __read_from_index = function(idx) {
		mFilename = ASSIMP_GetTextureFilename(idx);
		
		// Compressed data import
		if (ASSIMP_GetTextureHeight(idx) == 0) {
			mCompressedData ="data:image/png;base64," + ASSIMP_GetTextureDataBase64(idx);
			__load_compressed_data();
		} else {
			//Raw data reading (maybe in the future)
			//var format = ASSIMP_GetTextureFormatHint(idx);
		}
	}
	
	/// @ignore
	static __load_compressed_data = function() {
			mSprite = sprite_add(mCompressedData, 1, false, false, 0, 0);
			mTexture = sprite_get_texture(mSprite, 0);
			mWidth = sprite_get_width(mSprite);
			mHeight = sprite_get_height(mSprite);
	}
}
