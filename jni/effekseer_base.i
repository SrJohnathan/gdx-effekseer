// All needed enum classes and structs in Effekseer.Base.Pre.h
%rename("MaterialTextureParameter", fullname=1) "Effekseer::MaterialTextureParameter";
%rename("MaterialRenderData", fullname=1) "Effekseer::MaterialRenderData";
// Ignore std::shared_ptr based gradient list
%rename($ignore, fullname=1) "Effekseer::MaterialRenderData::MaterialGradients";
// std wrappers
namespace std {
   %template(VectorMaterialTextureParameter) vector<Effekseer::MaterialTextureParameter>;
};
%rename("NodeRendererDepthParameter", fullname=1) "Effekseer::NodeRendererDepthParameter";
%rename("NodeRendererBasicParameter", fullname=1) "Effekseer::NodeRendererBasicParameter";
%rename("FlipbookParameters", fullname=1) "Effekseer::NodeRendererFlipbookParameter";

// EffectNodeType (kept under its old Java name/constants)
%rename("eEffectNodeType", fullname=1) "Effekseer::EffectNodeType";
%rename("EFFECT_NODE_TYPE_ROOT", fullname=1) "Effekseer::EffectNodeType::Root";
%rename("EFFECT_NODE_TYPE_NONE", fullname=1) "Effekseer::EffectNodeType::NoneType";
%rename("EFFECT_NODE_TYPE_SPRITE", fullname=1) "Effekseer::EffectNodeType::Sprite";
%rename("EFFECT_NODE_TYPE_RIBBON", fullname=1) "Effekseer::EffectNodeType::Ribbon";
%rename("EFFECT_NODE_TYPE_RING", fullname=1) "Effekseer::EffectNodeType::Ring";
%rename("EFFECT_NODE_TYPE_MODEL", fullname=1) "Effekseer::EffectNodeType::Model";
%rename("EFFECT_NODE_TYPE_TRACK", fullname=1) "Effekseer::EffectNodeType::Track";

%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.Base.Pre.h"

// All enum classes in Effekseer.Base.h
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.Base.h"

// All structs in Effekseer.Internal.h
%rename("InternalStructRandomFloat", fullname=1) "Effekseer::random_float";
%rename("InternalStructRandomInt", fullname=1) "Effekseer::random_int";
%rename("InternalStructVector2D", fullname=1) "Effekseer::vector2d";
%rename("InternalStructRectF", fullname=1) "Effekseer::rectf";
%rename("InternalStructRandomVector2D", fullname=1) "Effekseer::random_vector2d";
%rename("InternalStructFloatWithoutRandom", fullname=1) "Effekseer::easing_float_without_random";
%rename("InternalStructEasingFloat", fullname=1) "Effekseer::easing_float";
%rename("InternalStructEasingVector2D", fullname=1) "Effekseer::easing_vector2d";
%rename("InternalStructVector3D", fullname=1) "Effekseer::vector3d";
%rename("InternalStructRandomVector3D", fullname=1) "Effekseer::random_vector3d";
%rename("InternalStructEasingVector3D", fullname=1) "Effekseer::easing_vector3d";
%rename("InternalStructRandomColor", fullname=1) "Effekseer::random_color";
%rename("InternalStructEasingColor", fullname=1) "Effekseer::easing_color";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.InternalStruct.h"
