// Parameter headers (Effekseer 1.80.x splits node parameters into individual headers)

// AllTypeColor.h
%rename("StandardColorParameterCore", fullname=1) "Effekseer::AllTypeColorParameter";
%rename($ignore, fullname=1) "Effekseer::AllTypeColorParameter::gradient";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.AllTypeColor.h"
%typemap(memberin) Effekseer::AllTypeColorParameter {
    EffekseerCopyAllTypeColor($1, $input);
}

// AlphaCutoff.h
%rename("ParameterAlphaCutoff", fullname=1) "Effekseer::ParameterAlphaCutoff";
%rename($ignore, fullname=1) "Effekseer::ParameterAlphaCutoff::Fixed";
%rename($ignore, fullname=1) "Effekseer::ParameterAlphaCutoff::FourPointInterpolation";
%rename($ignore, fullname=1) "Effekseer::ParameterAlphaCutoff::FCurve";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.AlphaCutoff.h"
%typemap(memberin) Effekseer::ParameterAlphaCutoff {
    EffekseerCopyAlphaCutoff($1, $input);
}

// Trigger.h
%rename("TriggerValues", fullname=1) "Effekseer::TriggerValues";
%rename("TriggerParameter", fullname=1) "Effekseer::TriggerParameter";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Trigger.h"

// BasicSettings.h
%rename("ParameterCommonValues_8", fullname=1) "Effekseer::ParameterCommonValues_BackCompatibility_8";
%rename("ParameterCommonValues", fullname=1) "Effekseer::ParameterCommonValues";
%rename("GenerationParameter", fullname=1) "Effekseer::GenerationParameter";
%rename("RemovalParameter", fullname=1) "Effekseer::RemovalParameter";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.BasicSettings.h"

// Collisions.h
%rename("CollisionsParameter", fullname=1) "Effekseer::CollisionsParameter";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Collisions.h"

// CustomData.h
%rename("ParameterCustomDataFixed", fullname=1) "Effekseer::ParameterCustomDataFixed";
%rename("ParameterCustomDataRandom", fullname=1) "Effekseer::ParameterCustomDataRandom";
%rename("ParameterCustomDataEasing", fullname=1) "Effekseer::ParameterCustomDataEasing";
%rename("ParameterCustomDataFCurve", fullname=1) "Effekseer::ParameterCustomDataFCurve";
%rename("ParameterCustomDataFCurveColor", fullname=1) "Effekseer::ParameterCustomDataFCurveColor";
%rename("ParameterCustomData", fullname=1) "Effekseer::ParameterCustomData";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.CustomData.h"

// DepthParameter.h
%rename("ParameterDepthValues", fullname=1) "Effekseer::ParameterDepthValues";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.DepthParameter.h"

// KillRules.h
%rename("KillRulesParameter", fullname=1) "Effekseer::KillRulesParameter";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.KillRules.h"

// LOD.h
%rename("ParameterLODs", fullname=1) "Effekseer::ParameterLODs";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.LOD.h"

// Rotation.h
%rename("ParameterRotationFixed", fullname=1) "Effekseer::ParameterRotationFixed";
%rename("ParameterRotationPVA", fullname=1) "Effekseer::ParameterRotationPVA";
%rename("ParameterRotationEasing", fullname=1) "Effekseer::ParameterRotationEasing";
%rename("ParameterRotationAxisPVA", fullname=1) "Effekseer::ParameterRotationAxisPVA";
%rename("ParameterRotationAxisEasing", fullname=1) "Effekseer::ParameterRotationAxisEasing";
%rename("ParameterRotationVelocity", fullname=1) "Effekseer::ParameterRotationVelocity";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Rotation.h"

// Scaling.h
%rename("ParameterScalingFixed", fullname=1) "Effekseer::ParameterScalingFixed";
%rename("ParameterScalingPVA", fullname=1) "Effekseer::ParameterScalingPVA";
%rename("ParameterScalingEasing", fullname=1) "Effekseer::ParameterScalingEasing";
%rename("ParameterScalingSinglePVA", fullname=1) "Effekseer::ParameterScalingSinglePVA";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Scaling.h"

// Sound.h
%rename("ParameterSound", fullname=1) "Effekseer::ParameterSound";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Sound.h"

// SpawnMethod.h
%rename("ParameterGenerationLocation", fullname=1) "Effekseer::ParameterGenerationLocation";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.SpawnMethod.h"

// Translation.h
%rename("ParameterTranslationType", fullname=1) "Effekseer::ParameterTranslationType";
%rename("ParameterTranslationFixed", fullname=1) "Effekseer::ParameterTranslationFixed";
%rename("ParameterTranslationPVA", fullname=1) "Effekseer::ParameterTranslationPVA";
%rename("ParameterTranslationEasing", fullname=1) "Effekseer::ParameterTranslationEasing";
%rename("ParameterTranslationNurbsCurve", fullname=1) "Effekseer::ParameterTranslationNurbsCurve";
%rename("ParameterTranslationViewOffset", fullname=1) "Effekseer::ParameterTranslationViewOffset";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.Translation.h"

// UV.h
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Parameter/Effekseer.UV.h"

// All needed enum classes and structs in Effekseer.EffectNode.h
%rename("SteeringBehaviorParameter", fullname=1) "Effekseer::SteeringBehaviorParameter";
%rename("ParameterRendererCommon", fullname=1) "Effekseer::ParameterRendererCommon";
// UV parameters are accessed via UVs array with an index, ignore the raw array
%rename($ignore, fullname=1) "Effekseer::ParameterRendererCommon::UVs";
%rename("EffectNodeImplemented", fullname=1) "Effekseer::EffectNodeImplemented";
%rename("getType", fullname=1) "Effekseer::EffectNodeImplemented::GetType";
// Ignore members that are accessed through extension methods
%rename($ignore, fullname=1) "Effekseer::EffectNodeImplemented::LocalForceField";
%rename($ignore, fullname=1) "Effekseer::EffectNodeImplemented::TranslationParam";
%rename($ignore, fullname=1) "Effekseer::EffectNodeImplemented::RotationParam";
%rename($ignore, fullname=1) "Effekseer::EffectNodeImplemented::ScalingParam";
%rename($ignore, fullname=1) "Effekseer::EffectNodeImplemented::GpuParticlesResource";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNode.h"

// Root node
%rename("EffectNodeRoot", fullname=1) "Effekseer::EffectNodeRoot";
// Constructors take an internal BinaryReader reference and are not usable from Java
%ignore Effekseer::EffectNodeRoot::EffectNodeRoot;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeRoot.h"

// Sprite node
%rename("SpriteColorParameterCore", fullname=1) "Effekseer::SpriteColorParameter";
%rename("SpritePositionParameterCore", fullname=1) "Effekseer::SpritePositionParameter";
%rename("EffectNodeSprite", fullname=1) "Effekseer::EffectNodeSprite";
%rename($ignore, fullname=1) "Effekseer::EffectNodeSprite::nodeParam_";
%ignore Effekseer::EffectNodeSprite::EffectNodeSprite;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeSprite.h"

// Ribbon node
// Don't know why NodeParameter and InstanceParameter are not being wrapped
%rename("RibbonRendererNodeParameter", fullname=1) "Effekseer::RibbonRenderer::NodeParameter";
%rename("RibbonRendererInstanceParameter", fullname=1) "Effekseer::RibbonRenderer::InstanceParameter";
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Renderer/Effekseer.RibbonRenderer.h"
%rename("RibbonColorParameterCore", fullname=1) "Effekseer::RibbonColorParameter";
%rename("RibbonPositionParameterCore", fullname=1) "Effekseer::RibbonPositionParameter";
%rename("EffectNodeRibbon", fullname=1) "Effekseer::EffectNodeRibbon";
%ignore Effekseer::EffectNodeRibbon::EffectNodeRibbon;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeRibbon.h"

// Track node
%rename("TrackSizeParameterCore", fullname=1) "Effekseer::TrackSizeParameter";
%rename("EffectNodeTrack", fullname=1) "Effekseer::EffectNodeTrack";
%ignore Effekseer::EffectNodeTrack::EffectNodeTrack;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeTrack.h"

// Ring node
%rename("RingSingleParameterCore", fullname=1) "Effekseer::RingSingleParameter";
%rename("RingLocationParameterCore", fullname=1) "Effekseer::RingLocationParameter";
%rename("RingSingleValuesCore", fullname=1) "Effekseer::RingSingleValues";
%rename("RingLocationValuesCore", fullname=1) "Effekseer::RingLocationValues";
%rename("RingColorValuesCore", fullname=1) "Effekseer::RingColorValues";
%rename("RingShapeParameterCore", fullname=1) "Effekseer::RingShapeParameter";
%rename("EffectNodeRing", fullname=1) "Effekseer::EffectNodeRing";
%ignore Effekseer::EffectNodeRing::EffectNodeRing;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeRing.h"

// Model node
%rename("EffectNodeModel", fullname=1) "Effekseer::EffectNodeModel";
%rename($ignore, fullname=1) "Effekseer::EffectNodeModel::nodeParam_";
%ignore Effekseer::EffectNodeModel::EffectNodeModel;
%include "/cpp/Effekseer/Dev/Cpp/Effekseer/Effekseer/Effekseer.EffectNodeModel.h"
