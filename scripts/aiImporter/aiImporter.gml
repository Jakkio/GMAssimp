// @author		Giacomo Marton
// @version		1.0.0


/**
 * Assimp importer
 */
function aiImporter() constructor {
	
	mErrorString = "";
	
	/// @ignore
	static _extension_list = "";
	/// @ignore
	static _dll_working = false;
	
	/// @ignore
	static _initialized = false;
	// First call initialization
	if (!_initialized) {
		_initialized = true;
		
		_dll_working = ASSIMP_IsWorking() == 1;
		if (_dll_working) {
			var _importer = ASSIMP_CreateImporter();
			ASSIMP_BindImporter(_importer);
			_extension_list = ASSIMP_GetImporterExtensionList();
			ASSIMP_DeleteImporter(_importer);
		}
	}
	
	//Resets all properties to default values
	static ResetProperties = function() {
		/// @ignore
		_properties_bool = {};
		_properties_integer = {};
		_properties_float = {};
		_properties_string = {};
		_properties_matrix = {};
	}
	ResetProperties();
	
	
	
	// Returns if the GMAssimp dll is working
	static IsWorking = function() {
		return _dll_working;
	}
	
	static GetExtensionList = function() {
		return _extension_list;
	}
	
	/// Use one of the AI_CONFIG_### macro for property name
	static SetPropertyBool = function(_szName, value) {
		_properties_bool[$ _szName] = value;
	}
	
	/// Use one of the AI_CONFIG_### macro for property name
	static SetPropertyInteger = function(_szName, value) {
		_properties_integer[$ _szName] = value;
	}
	
	/// Use one of the AI_CONFIG_### macro for property name
	static SetPropertyFloat = function(_szName, value) {
		_properties_float[$ _szName] = value;
	}
	
	/// Use one of the AI_CONFIG_### macro for property name
	static SetPropertyString = function(_szName, value) {
		_properties_string[$ _szName] = value;
	}
	
	/// Use one of the AI_CONFIG_### macro for property name
	static SetPropertyMatrix = function(_szName, value) {
		_properties_matrix[$ _szName] = value;
	}
	
	
	/**
	 * Reads a file and returns the loaded scene
	 * @returns	{Struct.aiScene}
	 */
	static ReadFile = function(_pFile, _pFlags) {
		if (_dll_working) {
			var _importer = ASSIMP_CreateImporter();
			ASSIMP_BindImporter(_importer);
			struct_foreach(_properties_bool, function(_name, _value) {
				ASSIMP_SetImporterPropertyBool(_name, _value);
			});
			struct_foreach(_properties_integer, function(_name, _value) {
				ASSIMP_SetImporterPropertyInteger(_name, _value);
			});
			struct_foreach(_properties_float, function(_name, _value) {
				ASSIMP_SetImporterPropertyFloat(_name, _value);
			});
			struct_foreach(_properties_string, function(_name, _value) {
				ASSIMP_SetImporterPropertyString(_name, _value);
			});
			struct_foreach(_properties_matrix, function(_name, _value) {
				ASSIMP_SetImporterPropertyMatrixPrepare(_value[0], _value[1], _value[2], _value[3],
														_value[4], _value[5], _value[6], _value[7],
														_value[8], _value[9], _value[10], _value[11],
														_value[12], _value[13], _value[14], _value[15]);
				ASSIMP_SetImporterPropertyMatrix(_name);
			});
			var _check = ASSIMP_ReadFile(_pFile, _pFlags);
			mErrorString = ASSIMP_GetImporterErrorString();
			if (_check) {
				ASSIMP_BindScene();
				var _scene =  new aiScene();
				_scene.__read_bound();
				ASSIMP_DeleteImporter(_importer);
				return _scene;
			}
			
			ASSIMP_DeleteImporter(_importer);
		} else {
			mErrorString = "DLL not working";
		}
		return undefined;
	}
	
	
	/**
	 * Imports a scene exported from GM
	 * @returns	{Struct.aiScene}
	 */
	static import_scene = function(filename) {
		var _bfc = buffer_load(filename);
		if (_bfc == -1) {
			return undefined;	
		}
		var _bf = buffer_decompress(_bfc);
		var _js_encoded = buffer_read(_bf, buffer_string);
		buffer_delete(_bfc);
		buffer_delete(_bf);
		var _scene = json_parse(_js_encoded);
		
		//Re-enable static functions
		static_set(_scene,static_get(aiScene));
		
		//embedded texture reload
		var _num_textures = array_length(_scene.mTextures);
		for (var _i = 0 ; _i < _num_textures; _i++) {
			var _tex = _scene.mTextures[_i];
			static_set(_tex,static_get(aiTexture));
			if (_tex.mCompressedData != "") {
				_tex.__load_compressed_data();
			}
		}
		
		return _scene;
	}
}