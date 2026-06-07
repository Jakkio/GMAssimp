/**
 * The root structure of the imported data.
 * Everything that was imported from the given file can be accessed from here.
 * Objects of this class are generally maintained and owned by Assimp, not by the caller.
 */
function aiScene() constructor {
	
	/** The name of the scene itself. */
	mName = "";
	
	//mFlags = 0;
	
	/** The root node of the hierarchy. There will always be at least the root node if the import was successful. */
	mRootNode = new aiNode();
	
	/** The array of meshes. May be empty if the file contained no meshes. */
	mMeshes = [];
	
	/** The array of materials. May be empty if the file contained no materials. */
	mMaterials = [];
	
	/** The array of animations. May be empty if the file contained no animations. */
	mAnimations = [];
	
	/** The array of embedded textures. May be empty if the file contained no embedded textures. */
	mTextures = [];
	
	/** The array of light sources. May be empty if the file contained no lights. */
	mLights = [];
	
	/** The array of cameras. May be empty if the file contained no cameras. */
	mCameras = [];
	//mMetaData = {};
	
	
	/// @ignore
	static __read_bound = function() {
		mName = ASSIMP_GetSceneName();
		
		var _num_textures = ASSIMP_GetTexturesNum();
		for (var _i = 0; _i < _num_textures; _i++) {
			mTextures[_i] = new aiTexture();
			mTextures[_i].__read_from_index(_i);
		}
		
		ASSIMP_BindSceneNode();
		mRootNode = new aiNode();
		mRootNode.__read_bound();
		
		var _num_meshes = ASSIMP_GetMeshNum();
		for (var _i = 0; _i < _num_meshes; _i++) {
			var _mesh = new aiMesh();
			ASSIMP_BindMesh(_i);
			_mesh.__read_bound();
			array_push(mMeshes, _mesh);
		}
		
		var _num_materials = ASSIMP_GetMaterialNum();
		for (var _i = 0; _i < _num_materials; _i++) {
			var _material = new aiMaterial();
			ASSIMP_BindMaterial(_i);
			_material.__read_bound();
			array_push(mMaterials, _material);
		}
		
		var _num_animations = ASSIMP_GetAnimationNum();
		for (var _i = 0; _i < _num_animations; _i++) {
			var _animation = new aiAnimation();
			ASSIMP_BindAnimation(_i);
			_animation.__read_bound();
			array_push(mAnimations, _animation);
		}
		
		var _num_lights = ASSIMP_GetLightNum();
		for (var _i = 0; _i < _num_lights; _i++) {
			var _light = new aiLight();
			ASSIMP_BindLight(_i);
			_light.__read_bound();
			array_push(mLights, _light);
		}
		
		var _num_cameras = ASSIMP_GetCameraNum();
		for (var _i = 0; _i < _num_cameras; _i++) {
			var _camera = new aiCamera();
			ASSIMP_BindCamera(_i);
			_camera.__read_bound();
			array_push(mCameras, _camera);
		}
	}
	
	//
	static export = function(filename) {
		var _js_encoded = json_stringify(self);
		var _bf = buffer_create(string_byte_length(_js_encoded)+1, buffer_fixed, 1);
		buffer_write(_bf, buffer_string, _js_encoded);
		var _bfc = buffer_compress(_bf, 0, buffer_get_size(_bf));
		buffer_save(_bfc, filename);
		buffer_delete(_bfc);
		buffer_delete(_bf);
	}
	
}
