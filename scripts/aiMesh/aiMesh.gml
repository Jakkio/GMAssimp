/// Constants defined in the dll, it must be recompiled and update this script if you wanto to change them
#macro AI_MAX_BONE_WEIGHTS				0x7fffffff
#macro AI_MAX_FACE_INDICES				0x7fff
#macro AI_MAX_FACES						0x7fffffff
#macro AI_MAX_NUMBER_OF_COLOR_SETS		0x8
#macro AI_MAX_NUMBER_OF_TEXTURECOORDS	0x8
#macro AI_MAX_VERTICES					0x7fffffff


enum aiPrimitiveType
{
	POINT		= 0x1,
	LINE		= 0x2,
	TRIANGLE	= 0x4,
	POLYGON		= 0x8
}


/**
 * A mesh represents a geometry or model with a single material.
 * It usually consists of a number of vertices and a series of primitives/faces referencing the vertices.
 * In addition there might be a series of bones, each of them addressing a number of vertices with a certain weight.
 */
function aiMesh() constructor {
	///Fake function just to force feather recognize the right type
	
	///@returns {Array<Struct.aiVector3D>}
	var _feather_force_array_vec3 = function() {return []}
	///@returns {Array<Struct.aiFace>}
	var _feather_force_array_face = function() {return []}
	///@returns {Array<Struct.aiBone>}
	var _feather_force_array_bone = function() {return []}
	///@returns {Array<Struct.aiAnimMesh>}
	var _feather_force_array_animmesh = function() {return []}
	///@returns {Array<Struct.aiUVChannel>}
	var _feather_force_array_uvchannel = function() {return []}
	///@returns {Array<Struct.aiColorChannel>}
	var _feather_force_array_colorchannel = function() {return []}
	
	/** The name of the mesh. Meshes can be named, but this is not a requirement. */
	mName = "";
	
	/** The material used by this mesh. A mesh uses only a single material. */
	mMaterialIndex = 0;
	
	/** The types of primitives contained in this mesh. This is a bitwise combination of aiPrimitiveType flags. */
	mPrimitiveTypes = 0;
	
	/** The number of vertices in this mesh. This is also the size of all of the per-vertex data arrays. */
	mNumVertices = 0;
	
	/** Vertex positions. This array is always present in a mesh. */
	mVertices = _feather_force_array_vec3();
	
	/** Vertex normals. The array contains normalized vectors, NULL if not present. */
	mNormals = _feather_force_array_vec3();
	
	/** Vertex tangents. The tangent of a vertex points in the direction of the positive X texture axis. */
	mTangents = _feather_force_array_vec3();
	
	/** Vertex bitangents. The bitangent of a vertex points in the direction of the positive Y texture axis. */
	mBitangents = _feather_force_array_vec3();
	
	/** Vertex color sets. A mesh may contain 0 to AI_MAX_NUMBER_OF_COLOR_SETS vertex colors per vertex. */
	mColorChannels = _feather_force_array_colorchannel();
	
	/** Vertex texture coords, also known as UV channels. A mesh may contain 0 to AI_MAX_NUMBER_OF_TEXTURECOORDS per vertex. */
	mUVChannels = _feather_force_array_uvchannel();
	
	/** The faces the mesh is constructed from. Each face refers to a number of vertices by their indices. */
	mFaces = _feather_force_array_face();
	
	/** The bones of this mesh. A bone consists of a name by which it can be found in the frame hierarchy and a set of vertex weights. */
	mBones = _feather_force_array_bone();
	
	/** The animation meshes attached to this mesh. */
	mAnimMeshes = _feather_force_array_animmesh();
	/**
	 *  Method of morphing when anim-meshes are specified.
	 *  @see aiMorphingMethod to learn more about the provided morphing targets.
	 */
	mMethod = aiMorphingMethod.UNKNOWN;
	mAABB = new aiAABB();
	
	
	/// @ignore
	static __read_bound = function() {		
		ASSIMP_GetMeshFacesNum()
		
		mName = ASSIMP_GetMeshName();
		
		mPrimitiveTypes = ASSIMP_GetMeshPrimitiveTypes();
		
		mMaterialIndex = ASSIMP_GetMeshMaterialIndex();
		
		var _mNumFaces = ASSIMP_GetMeshFacesNum();
		mFaces = array_create(_mNumFaces, 0);	//Preallocation
		for (var _f = 0; _f < _mNumFaces; _f++) {
			var _face = new aiFace();
			_face.mNumIndices = ASSIMP_GetMeshFaceVerticesNum(_f);
			for (var _i = 0; _i < _face.mNumIndices; _i++) {
				array_push(_face.mIndices, ASSIMP_GetMeshFaceVertexIndex(_f, _i))
			}
			mFaces[_f] = _face;
		}
		
		mNumVertices = ASSIMP_GetMeshVerticesNum();
		mVertices = array_create(mNumVertices, 0);	//Preallocation
		for (var _i = 0; _i < mNumVertices; _i++) {
			var _v = new aiVector3D();
			_v.x = ASSIMP_GetMeshVertexX(_i);
			_v.y = ASSIMP_GetMeshVertexY(_i);
			_v.z = ASSIMP_GetMeshVertexZ(_i);
			mVertices[_i] = _v;
		}
		
		// Normals
		if (ASSIMP_MeshHasNormals()) {
			mNormals = array_create(mNumVertices, 0);	//Preallocation
			for (var _i = 0; _i < mNumVertices; _i++) {
				var _v = new aiVector3D();
				_v.x = ASSIMP_GetMeshNormalX(_i);
				_v.y = ASSIMP_GetMeshNormalY(_i);
				_v.z = ASSIMP_GetMeshNormalZ(_i);
				mNormals[_i] = _v;
			}
		}
		
		// Tangents
		if (ASSIMP_MeshHasTangents()) {
			mTangents = array_create(mNumVertices, 0);	//Preallocation
			for (var _i = 0; _i < mNumVertices; _i++) {
				var _v = new aiVector3D();
				_v.x = ASSIMP_GetMeshTangentX(_i);
				_v.y = ASSIMP_GetMeshTangentY(_i);
				_v.z = ASSIMP_GetMeshTangentZ(_i);
				mTangents[_i] = _v;
			}
			mBitangents = array_create(mNumVertices, 0);	//Preallocation
			for (var _i = 0; _i < mNumVertices; _i++) {
				var _v = new aiVector3D();
				_v.x = ASSIMP_GetMeshBitangentX(_i);
				_v.y = ASSIMP_GetMeshBitangentY(_i);
				_v.z = ASSIMP_GetMeshBitangentZ(_i);
				mBitangents[_i] = _v;
			}
		}
		
		var _mNumBones = ASSIMP_GetMeshBonesNum();
			for (var _i = 0; _i < _mNumBones; _i++) {
				ASSIMP_BindMeshBone(_i);
				
				var _bone = new aiBone();
				_bone.mName = ASSIMP_GetBoneName();
				ASSIMP_BindBoneOffsetMatrix();
				_bone.mOffsetMatrix = [
					ASSIMP_GetMatrixA1(),
					ASSIMP_GetMatrixB1(),
					ASSIMP_GetMatrixC1(),
					ASSIMP_GetMatrixD1(),
					ASSIMP_GetMatrixA2(),
					ASSIMP_GetMatrixB2(),
					ASSIMP_GetMatrixC2(),
					ASSIMP_GetMatrixD2(),
					ASSIMP_GetMatrixA3(),
					ASSIMP_GetMatrixB3(),
					ASSIMP_GetMatrixC3(),
					ASSIMP_GetMatrixD3(),
					ASSIMP_GetMatrixA4(),
					ASSIMP_GetMatrixB4(),
					ASSIMP_GetMatrixC4(),
					ASSIMP_GetMatrixD4()
				];
				var _mNumWeights = ASSIMP_GetBoneNumWeights();
				_bone.mWeights = array_create(_mNumWeights, 0);
				for (var _w = 0; _w < _mNumWeights; _w++) {
					_bone.mWeights[_w] = new aiVertexWeight(
						ASSIMP_GetBoneVertexIndex(_w),
						ASSIMP_GetBoneVertexWeight(_w)
					);
				}
				
				array_push(mBones, _bone);
			}
		
		var _mNumColorChannels = ASSIMP_GetMeshColorChannelsNum();
			for (var _ch = 0; _ch < _mNumColorChannels; _ch++) {
				var _color_ch = new aiColorChannel();
				var _colors = array_create(mNumVertices, 0);	//Preallocation
				for (var _i = 0; _i < mNumVertices; _i++) {
					_colors[_i] = new aiColor4D(
						ASSIMP_GetMeshVertexColorR(_i, _ch),
						ASSIMP_GetMeshVertexColorG(_i, _ch),
						ASSIMP_GetMeshVertexColorB(_i, _ch),
						ASSIMP_GetMeshVertexAlpha(_i, _ch)
					);
				}
				_color_ch.mColors = _colors;
				array_push(mColorChannels, _color_ch);
			}
		
		var _numUVChannels = ASSIMP_GetMeshUVChannelsNum();
			for (var _ch = 0; _ch < _numUVChannels; _ch++) {
				var _uv_ch = new aiUVChannel();
				_uv_ch.mName = ASSIMP_GetMeshTextureCoordsName(_ch);
				_uv_ch.mNumComponents = ASSIMP_GetMeshNumUVComponents(_ch);
				var _tex_coords = array_create(mNumVertices, 0);	//Preallocation
				for (var _i = 0; _i < mNumVertices; _i++) {
					_tex_coords[_i] = new aiVector3D(
						ASSIMP_GetMeshTexCoordU(_i, _ch),
						ASSIMP_GetMeshTexCoordV(_i, _ch),
						ASSIMP_GetMeshTexCoordW(_i, _ch)
					);
				}
				_uv_ch.mTextureCoords = _tex_coords;
				array_push(mUVChannels, _uv_ch);
			}
			
		var _mNumAnimMeshes = ASSIMP_GetMeshAnimMeshNum();
			for (var _i = 0; _i < _mNumAnimMeshes; _i++) {
				var _anim_mesh = new aiAnimMesh();
				_anim_mesh.mName = ASSIMP_GetMeshAnimMeshName(_i);
				
				if (ASSIMP_GetMeshAnimMeshHasPositions(_i)) {
					for (var _j = 0; _j < mNumVertices; _j++) {
						var _v = new aiVector3D();
						_v.x = ASSIMP_GetMeshAnimMeshVertexX(_i, _j);
						_v.y = ASSIMP_GetMeshAnimMeshVertexY(_i, _j);
						_v.z = ASSIMP_GetMeshAnimMeshVertexZ(_i, _j);
						array_push(_anim_mesh.mVertices, _v);
					}
				}
				
				if (ASSIMP_GetMeshAnimMeshHasNormals(_i)) {
					for (var _j = 0; _j < mNumVertices; _j++) {
						var _v = new aiVector3D();
						_v.x = ASSIMP_GetMeshAnimMeshNormalX(_i, _j);
						_v.y = ASSIMP_GetMeshAnimMeshNormalY(_i, _j);
						_v.z = ASSIMP_GetMeshAnimMeshNormalZ(_i, _j);
						array_push(_anim_mesh.mNormals, _v);
					}
				}
				
				if (ASSIMP_GetMeshAnimMeshHasTangents(_i)) {
					for (var _j = 0; _j < mNumVertices; _j++) {
						var _v = new aiVector3D();
						_v.x = ASSIMP_GetMeshAnimMeshTangentX(_i, _j);
						_v.y = ASSIMP_GetMeshAnimMeshTangentY(_i, _j);
						_v.z = ASSIMP_GetMeshAnimMeshTangentZ(_i, _j);
						array_push(_anim_mesh.mTangents, _v);
					}
				}
				
				if (ASSIMP_GetMeshAnimMeshHasBitangents(_i)) {
					for (var _j = 0; _j < mNumVertices; _j++) {
						var _v = new aiVector3D();
						_v.x = ASSIMP_GetMeshAnimMeshBitangentX(_i, _j);
						_v.y = ASSIMP_GetMeshAnimMeshBitangentY(_i, _j);
						_v.z = ASSIMP_GetMeshAnimMeshBitangentZ(_i, _j);
						array_push(_anim_mesh.mBitangents, _v);
					}
				}
		
				_mNumColorChannels = ASSIMP_GetMeshColorChannelsNum();
					for (var _ch = 0; _ch < _mNumColorChannels; _ch++) {
						if (ASSIMP_GetMeshAnimMeshHasColors(_i, _ch)) {
							var _color_ch = new aiColorChannel();
							var _colors = array_create(mNumVertices, 0);	//Preallocation
							for (var _j = 0; _j < mNumVertices; _j++) {
								_colors[_i] = new aiColor4D(
									ASSIMP_GetMeshAnimMeshVertexColorR(_i, _ch, _j),
									ASSIMP_GetMeshAnimMeshVertexColorG(_i, _ch, _j),
									ASSIMP_GetMeshAnimMeshVertexColorB(_i, _ch, _j),
									ASSIMP_GetMeshAnimMeshVertexColorA(_i, _ch, _j)
								);
				
							}
							_color_ch.mColors = _colors;
							array_push(_anim_mesh.mColorChannels, _color_ch);
						}
					}
		
				_numUVChannels = ASSIMP_GetMeshUVChannelsNum();
					for (var _ch = 0; _ch < _numUVChannels; _ch++) {
						if (ASSIMP_GetMeshAnimMeshHasTexCoords(_i, _ch)) {
							var _uv_ch = new aiUVChannel();
							_uv_ch.mName = ASSIMP_GetMeshTextureCoordsName(_ch);
							_uv_ch.mNumComponents = ASSIMP_GetMeshNumUVComponents(_ch);
							var _tex_coords = array_create(mNumVertices, 0);	//Preallocation
							for (var _j = 0; _j < mNumVertices; _j++) {
								_tex_coords[_i] = new aiVector3D(
									ASSIMP_GetMeshAnimMeshTexCoordU(_i, _ch, _j),
									ASSIMP_GetMeshAnimMeshTexCoordV(_i, _ch, _j),
									ASSIMP_GetMeshAnimMeshTexCoordW(_i, _ch, _j)
								);
							}
							_uv_ch.mTextureCoords = _tex_coords;
							array_push(_anim_mesh.mUVChannels, _uv_ch);
						}
					}
				
				array_push(mAnimMeshes, _anim_mesh);
			}
		
		mMethod = ASSIMP_GetMeshMorphMethod();
		
		mAABB.mMin.x = ASSIMP_GetMeshAABBMinX();
		mAABB.mMin.y = ASSIMP_GetMeshAABBMinY();
		mAABB.mMin.z = ASSIMP_GetMeshAABBMinZ();
		mAABB.mMax.x = ASSIMP_GetMeshAABBMaxX();
		mAABB.mMax.y = ASSIMP_GetMeshAABBMaxY();
		mAABB.mMax.z = ASSIMP_GetMeshAABBMaxZ();
	}
}
