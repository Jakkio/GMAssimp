/**
 * Data structure for a material.
 * Each material can have as many properties they want,
 * that means that all variables can be undefined and you always need to check them before use.
 * Texture list are arrays that can be empty but never undefined, and they contain aiTextureProperty structs.
 * Each struct inside this arrays follow the same rule as material: all values can be undefined.
 */
function aiMaterial() constructor {
		
	/// @ignore
	static __read_bound = function() {
		
		
		/// @ignore
		var _get_texture_property = function(_tex_type, _i) {
			
			var _property_from_array = function(_tex_array, _j) {
				// Fill array with new needed texture properties
				var _len = array_length(_tex_array);
				for (var _t = _len; _t <= _j; _t++) {
					_tex_array[_t] = new aiTextureProperty();
				}
				//Returns texure property
				return _tex_array[_j];
			}
			
			switch (_tex_type) {
				// Legacy
				case aiTextureType.NONE:					if (!struct_exists(self, "texture_none"))			{texture_none = [];			};	return _property_from_array(texture_none, _i);
				case aiTextureType.DIFFUSE:					if (!struct_exists(self, "texture_diffuse"))		{texture_diffuse = [];		};	return _property_from_array(texture_diffuse, _i);
				case aiTextureType.SPECULAR:				if (!struct_exists(self, "texture_specular"))		{texture_specular = [];		};	return _property_from_array(texture_specular, _i);
				case aiTextureType.AMBIENT:					if (!struct_exists(self, "texture_ambient"))		{texture_ambient = [];		};	return _property_from_array(texture_ambient, _i);
				case aiTextureType.EMISSIVE:				if (!struct_exists(self, "texture_emissive"))		{texture_emissive = [];		};	return _property_from_array(texture_emissive, _i);
				case aiTextureType.HEIGHT:					if (!struct_exists(self, "texture_height"))			{texture_height = [];		};	return _property_from_array(texture_height, _i);
				case aiTextureType.NORMALS:					if (!struct_exists(self, "texture_normals"))		{texture_normals = [];		};	return _property_from_array(texture_normals, _i);
				case aiTextureType.SHININESS:				if (!struct_exists(self, "texture_shininess"))		{texture_shininess = [];	};	return _property_from_array(texture_shininess, _i);
				case aiTextureType.OPACITY:					if (!struct_exists(self, "texture_opacity"))		{texture_opacity = [];		};	return _property_from_array(texture_opacity, _i);
				case aiTextureType.DISPLACEMENT:			if (!struct_exists(self, "texture_displacement"))	{texture_displacement = [];	};	return _property_from_array(texture_displacement, _i);
				case aiTextureType.LIGHTMAP:				if (!struct_exists(self, "texture_lightmap"))		{texture_lightmap = [];		};	return _property_from_array(texture_lightmap, _i);
				case aiTextureType.REFLECTION:				if (!struct_exists(self, "texture_reflection"))		{texture_reflection = [];	};	return _property_from_array(texture_reflection, _i);
				case aiTextureType.UNKNOWN:					if (!struct_exists(self, "texture_unknown"))		{texture_unknown = [];		};	return _property_from_array(texture_unknown, _i);
				// PBR
				case aiTextureType.BASE_COLOR:				if (!struct_exists(self, "texture_base_color"))					{texture_base_color = new aiTextureProperty()};					return texture_base_color;
				case aiTextureType.NORMAL_CAMERA:			if (!struct_exists(self, "texture_normal_camera"))				{texture_normal_camera = new aiTextureProperty()};				return texture_normal_camera;
				case aiTextureType.EMISSION_COLOR:			if (!struct_exists(self, "texture_emission_color"))				{texture_emission_color = new aiTextureProperty()};				return texture_emission_color;
				case aiTextureType.METALNESS:				if (!struct_exists(self, "texture_metalness"))					{texture_metalness = new aiTextureProperty()};					return texture_metalness;
				case aiTextureType.DIFFUSE_ROUGHNESS:		if (!struct_exists(self, "texture_diffuse_roughness"))			{texture_diffuse_roughness = new aiTextureProperty()};			return texture_diffuse_roughness;
				case aiTextureType.AMBIENT_OCCLUSION:		if (!struct_exists(self, "texture_ambient_occlusion"))			{texture_ambient_occlusion = new aiTextureProperty()};			return texture_ambient_occlusion;
				case aiTextureType.SHEEN:					if (!struct_exists(self, "texture_sheen"))						{texture_sheen = new aiTextureProperty()};						return texture_sheen;
				case aiTextureType.CLEARCOAT:				if (!struct_exists(self, "texture_clearcoat"))					{texture_clearcoat = new aiTextureProperty()};					return texture_clearcoat;
				case aiTextureType.TRANSMISSION:			if (!struct_exists(self, "texture_transmission"))				{texture_transmission = new aiTextureProperty()};				return texture_transmission;
				case aiTextureType.MAYA_BASE:				if (!struct_exists(self, "texture_maya_base"))					{texture_maya_base = new aiTextureProperty()};					return texture_maya_base;
				case aiTextureType.MAYA_SPECULAR:			if (!struct_exists(self, "texture_maya_specular"))				{texture_maya_specular = new aiTextureProperty()};				return texture_maya_specular;
				case aiTextureType.MAYA_SPECULAR_COLOR:		if (!struct_exists(self, "texture_maya_specular_color"))		{texture_maya_specular_color = new aiTextureProperty()};		return texture_maya_specular_color;
				case aiTextureType.MAYA_SPECULAR_ROUGHNESS:	if (!struct_exists(self, "texture_maya_specular_roughness"))	{texture_maya_specular_roughness = new aiTextureProperty()};	return texture_maya_specular_roughness;
				case aiTextureType.ANISOTROPY:				if (!struct_exists(self, "texture_anisotropy"))					{texture_anisotropy = new aiTextureProperty()};					return texture_anisotropy;
				case aiTextureType.GLTF_METALLIC_ROUGHNESS:	if (!struct_exists(self, "texture_gltf_metallic_roughness"))	{texture_gltf_metallic_roughness = new aiTextureProperty()};	return texture_gltf_metallic_roughness;
				//Void property to avoid errors
				default: return new aiTextureProperty();
			}
		}
		
		#endregion
		
		
		
		var _prop_num = ASSIMP_GetMaterialPropertyNum();
		for (var _i = 0; _i < _prop_num; _i++) {
			
			var _prop_name = ASSIMP_GetMaterialPropertyName(_i);
			var _prop_tex_type = ASSIMP_GetMaterialPropertyTextureType(_i);
			var _prop_tex_index = ASSIMP_GetMaterialPropertyTextureIndex(_i);
			var _texture_property;
			
			switch (_prop_name) {
				case "?mat.name":
					name = ASSIMP_GetMaterialName();	//String
					break;
				case "$mat.twosided":
					twosided = ASSIMP_CheckMaterialTwoSided() == true;	//Bool
					break;
				case "$mat.shadingm":
					shading_model = ASSIMP_GetMaterialShadingModel();	//enum aiShadingMode
					break;
				case "$mat.wireframe":
					enable_wireframe = ASSIMP_CheckMaterialEnableWireframe() == true;	//Bool
					break;
				case "$mat.blend":
					blend_func = ASSIMP_GetMaterialBlendFunc();	//enum aiBlendMode
					break;
				case "$mat.opacity":
					opacity = ASSIMP_GetMaterialOpacity();
					break;
				case "$mat.transparencyfactor":
					transparency_factor = ASSIMP_GetMaterialTransparencyFactor();
					break;
				case "$mat.bumpscaling":
					bump_scaling = ASSIMP_GetMaterialBumpScaling();
					break;
				case "$mat.shininess":
					shininess = ASSIMP_GetMaterialShininess();
					break;
				case "$mat.reflectivity":
					reflectivity = ASSIMP_GetMaterialReflectivity();
					break;
				case "$mat.shinpercent":
					shininess_strength = ASSIMP_GetMaterialShininessStrength();
					break;
				case "$mat.refracti":
					refracti = ASSIMP_GetMaterialRefracti();
					break;
				case "$clr.diffuse":
					color_diffuse = new aiColor3D(	ASSIMP_GetMaterialDiffuseColorR(),
													ASSIMP_GetMaterialDiffuseColorG(),
													ASSIMP_GetMaterialDiffuseColorB() );
					break;
				case "$clr.ambient":
					color_ambient = new aiColor3D(	ASSIMP_GetMaterialAmbientColorR(),
													ASSIMP_GetMaterialAmbientColorG(),
													ASSIMP_GetMaterialAmbientColorB() );
					break;
				case "$clr.specular":
					color_specular = new aiColor3D(	ASSIMP_GetMaterialSpecularColorR(),
													ASSIMP_GetMaterialSpecularColorG(),
													ASSIMP_GetMaterialSpecularColorB() );
					break;
				case "$clr.emissive":
					color_emissive = new aiColor3D(	ASSIMP_GetMaterialEmissiveColorR(),
													ASSIMP_GetMaterialEmissiveColorG(),
													ASSIMP_GetMaterialEmissiveColorB() );
					break;
				case "$clr.transparent":
					color_transparent = new aiColor3D(	ASSIMP_GetMaterialTransparentColorR(),
														ASSIMP_GetMaterialTransparentColorG(),
														ASSIMP_GetMaterialTransparentColorB() );
					break;
				case "$clr.reflective":
					color_reflective = new aiColor3D(	ASSIMP_GetMaterialReflectiveColorR(),
														ASSIMP_GetMaterialReflectiveColorG(),
														ASSIMP_GetMaterialReflectiveColorB() );
					break;
				case "?bg.global":
					global_background_image = ASSIMP_GetMaterialGlobalBackgroundImage();
					break;
				case "?sh.lang":
					global_shader_language = ASSIMP_GetMaterialGlobalShaderLanguage();
					break;
				case "?sh.vs":
					shader_vertex = ASSIMP_GetMaterialShaderVertex();
					break;
				case "?sh.fs":
					shader_fragment = ASSIMP_GetMaterialShaderFragment();
					break;
				case "?sh.gs":
					shader_geo = ASSIMP_GetMaterialShaderGeo();
					break;
				case "?sh.ts":
					shader_tessellation = ASSIMP_GetMaterialShaderTessellation();
					break;
				case "?sh.ps":
					shader_primitive = ASSIMP_GetMaterialShaderPrimitive();
					break;
				case "?sh.cs":
					shader_compute = ASSIMP_GetMaterialShaderCompute();
					break;
				
				// PBR material support
				case "$mat.useColorMap":
					use_color_map = ASSIMP_GetMaterialUseColorMap() == true;
					break;
				
				// Metallic/Roughness Workflow
				case "$clr.base":
					base_color = new aiColor3D(	ASSIMP_GetMaterialBaseColorR(),
												ASSIMP_GetMaterialBaseColorG(),
												ASSIMP_GetMaterialBaseColorB() );
					break;
				case "$mat.useMetallicMap":
					use_metallic_map = ASSIMP_GetMaterialUseMetallicMap() == true;
					break;
				case "$mat.metallicFactor":
					metallic_factor = ASSIMP_GetMaterialMetallicFactor();
					break;
				case "$mat.useRoughnessMap":
					use_roughness_map = ASSIMP_GetMaterialUseRoughnessMap() == true;
					break;
				case "$mat.roughnessFactor":
					roughness_factor = ASSIMP_GetMaterialRoughnessFactor();
					break;
				case "$mat.anisotropyFactor":
					anisotropy_factor = ASSIMP_GetMaterialAnisotropyFactor();
					break;
					
				// Specular/Glossiness Workflow
				case "$mat.specularFactor":
					specular_factor = ASSIMP_GetMaterialSpecularFactor();
					break;
				case "$mat.glossinessFactor":
					glossiness_factor = ASSIMP_GetMaterialGlossinessFactor();
					break;
					
				// Sheen
				case "$clr.sheen.factor":
					sheen_color_factor = new aiColor3D(	ASSIMP_GetMaterialSheenColorFactorR(),
														ASSIMP_GetMaterialSheenColorFactorG(),
														ASSIMP_GetMaterialSheenColorFactorB() );
					break;
				case "$mat.sheen.roughnessFactor":
					sheen_roughness_factor = ASSIMP_GetMaterialSheenRoughnessFactor();
					break;
					
				// Clearcoat
				case "$mat.clearcoat.factor":
					clearcoat_factor = ASSIMP_GetMaterialClearcoatFactor();
					break;
				case "$mat.clearcoat.roughnessFactor":
					clearcoat_roughness_factor = ASSIMP_GetMaterialClearcoatRoughnessFactor();
					break;
					
				// Transmission
				case "$mat.transmission.factor":
					transmission_factor = ASSIMP_GetMaterialTransmissionFactor();
					break;
					
				// Volume
				case "$mat.volume.thicknessFactor":
					volume_thickness_factor = ASSIMP_GetMaterialVolumeThicknessFactor();
					break;
				case "$mat.volume.attenuationDistance":
					volume_attenuation_distance = ASSIMP_GetMaterialVolumeAttenuationDistance();
					break;
				case "$mat.volume.attenuationColor":
					volume_attenuation_color = new aiColor3D(	ASSIMP_GetMaterialVolumeAttenuationColorR(),
																ASSIMP_GetMaterialVolumeAttenuationColorG(),
																ASSIMP_GetMaterialVolumeAttenuationColorB() );
					break;
					
				// Emissive
				case "$mat.useEmissiveMap":
					use_emissive_map = ASSIMP_GetMaterialUseEmissiveMap();
					break;
				case "$mat.emissiveIntensity":
					emissive_intensity = ASSIMP_GetMaterialEmissiveIntensity();
					break;
				case "$mat.useAOMap":
					use_ao_map = ASSIMP_GetMaterialUseAOMap() == true;
					break;
					
				// Anisotropy
				case "$mat.anisotropyRotation":
					ansiotropy_rotation = ASSIMP_GetMaterialAnisotropyRotation();
					break;
					
					
					
					
					
					
					
				#region Texture properties
				
				case "$tex.file":
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.path = ASSIMP_GetMaterialTextureName(_prop_tex_type, _prop_tex_index);
					//String that starts with * and a number after, its considered as index in importer array
					if (string_starts_with(_texture_property.path, "*")) {
						_texture_property.path = real(string_copy(_texture_property.path, 2, 9999999));
					}
					break;
				case "$tex.uvwsrc":
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.uvw_source = ASSIMP_GetMaterialUVWSource(_prop_tex_type, _prop_tex_index);
					break;
				case "$tex.op":	//enum aiTextureOp
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.operation = ASSIMP_GetMaterialTextureOperation(_prop_tex_type, _prop_tex_index);
					break;
				case "$tex.mapping":	//enum aiTextureMapping
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.mapping = ASSIMP_GetMaterialMapping(_prop_tex_type, _prop_tex_index);
					break;
				case "$tex.blend":
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.blend = ASSIMP_GetMaterialTextureBlend(_prop_tex_type, _prop_tex_index);
					break;
				case "$tex.mapmodeu":	//enum aiTextureMapMode
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.mapping_mode_u = ASSIMP_GetMaterialMappingModeU(_prop_tex_type, _i);
					break;
				case "$tex.mapmodev":	//enum aiTextureMapMode
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.mapping_mode_v = ASSIMP_GetMaterialMappingModeV(_prop_tex_type, _i);
					break;
				case "$tex.mapaxis":
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.mapping_axis = new aiVector3D(ASSIMP_GetMaterialTextureMapAxisX(_prop_tex_type, _i),
																	ASSIMP_GetMaterialTextureMapAxisY(_prop_tex_type, _i),
																	ASSIMP_GetMaterialTextureMapAxisZ(_prop_tex_type, _i) );
					break;
				case "$tex.uvtrafo":
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					var _transform = new aiUVTransform();
					_transform.mTranslation = new aiVector2D(	ASSIMP_GetMaterialTextureUVTransformTranslationX(_prop_tex_type, _prop_tex_index),
																ASSIMP_GetMaterialTextureUVTransformTranslationY(_prop_tex_type, _prop_tex_index) );
					_transform.mScaling = new aiVector2D(	ASSIMP_GetMaterialTextureUVTransformScalingX(_prop_tex_type, _prop_tex_index),
															ASSIMP_GetMaterialTextureUVTransformScalingY(_prop_tex_type, _prop_tex_index) );
					_transform.mRotation = ASSIMP_GetMaterialTextureUVTransformRotation(_prop_tex_type, _prop_tex_index);
					_texture_property.uv_transform = _transform;
					break;
				case "$tex.flags":	//enum aiTextureFlags
					_texture_property = _get_texture_property(_prop_tex_type, _prop_tex_index);
					_texture_property.flags = ASSIMP_GetMaterialTextureFlags(_prop_tex_type, _prop_tex_index);
					break;
				
				#endregion
			}
		}
		
		
	}
		
}