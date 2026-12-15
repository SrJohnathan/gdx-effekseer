// Compatibility constants for ParameterRendererCommon (old UVTypes enum values)
%typemap(javacode) Effekseer::ParameterRendererCommon %{
  public final static int UV_DEFAULT = 0;
  public final static int UV_FIXED = 1;
  public final static int UV_ANIMATION = 2;
  public final static int UV_SCROLL = 3;
  public final static int UV_FCURVE = 4;
  public final static int UV_DWORD = 0x7fffffff;
  public final static int FADEOUT_ON = 1;
  public final static int FADEOUT_OFF = 0;
%}

// AllTypeColorParameter (also used as StandardColorParameterCore / RibbonAllColorParameterCore / RingColorParameterCore)
%extend Effekseer::AllTypeColorParameter {
    Effekseer::Color getFixed() { return self->fixed.all; }
    void setFixed(Effekseer::Color value) { self->fixed.all = value; }
    Effekseer::random_color getRandom() { return self->random.all; }
    void setRandom(Effekseer::random_color value) { self->random.all = value; }
    Effekseer::easing_color getEasing() { return self->easing.all; }
    void setEasing(Effekseer::easing_color value) { self->easing.all = value; }
    Effekseer::FCurveVectorColor* getFCurveRGBA() { return self->fcurve_rgba.FCurve; }
    void setFCurveRGBA(Effekseer::FCurveVectorColor* value) { self->fcurve_rgba.FCurve = value; }

    // RibbonAllColorParameter compatibility
    Effekseer::Color getFixedAllColor() { return self->fixed.all; }
    void setFixedAllColor(Effekseer::Color value) { self->fixed.all = value; }
    Effekseer::random_color getRandomAllColor() { return self->random.all; }
    void setRandomAllColor(Effekseer::random_color value) { self->random.all = value; }
    Effekseer::easing_color getEasingAllColor() { return self->easing.all; }
    void setEasingAllColor(Effekseer::easing_color value) { self->easing.all = value; }
};

// ParameterRendererCommon
%extend Effekseer::ParameterRendererCommon {
    // Legacy individual texture index accessors (mapped to TextureIndexes array)
    int getColorTextureIndex() { return self->TextureIndexes[0]; }
    void setColorTextureIndex(int value) { self->TextureIndexes[0] = value; }
    int getTexture2Index() { return self->TextureIndexes[1]; }
    void setTexture2Index(int value) { self->TextureIndexes[1] = value; }
    int getAlphaTextureIndex() { return self->TextureIndexes[2]; }
    void setAlphaTextureIndex(int value) { self->TextureIndexes[2] = value; }
    int getUVDistortionTextureIndex() { return self->TextureIndexes[3]; }
    void setUVDistortionTextureIndex(int value) { self->TextureIndexes[3] = value; }
    int getBlendTextureIndex() { return self->TextureIndexes[4]; }
    void setBlendTextureIndex(int value) { self->TextureIndexes[4] = value; }
    int getBlendAlphaTextureIndex() { return self->TextureIndexes[5]; }
    void setBlendAlphaTextureIndex(int value) { self->TextureIndexes[5] = value; }
    int getBlendUVDistortionTextureIndex() { return self->TextureIndexes[6]; }
    void setBlendUVDistortionTextureIndex(int value) { self->TextureIndexes[6] = value; }

    // Legacy filter/wrap accessors
    std::array<Effekseer::TextureFilterType, Effekseer::TextureSlotMax> getFilterTypes() { return self->TextureFilters; }
    void setFilterTypes(std::array<Effekseer::TextureFilterType, Effekseer::TextureSlotMax> value) { self->TextureFilters = value; }
    std::array<Effekseer::TextureWrapType, Effekseer::TextureSlotMax> getWrapTypes() { return self->TextureWraps; }
    void setWrapTypes(std::array<Effekseer::TextureWrapType, Effekseer::TextureSlotMax> value) { self->TextureWraps = value; }

    // Legacy UV types accessors (mapped to UVs array)
    int getUVTypes(int index) { return static_cast<int>(self->UVs[index].Type); }
    void setUVTypes(int index, int value) {
        if (value >= 0 && value <= 4) {
            self->UVs[index].Type = static_cast<Effekseer::UVAnimationType>(value);
        }
        else {
            self->UVs[index].Type = Effekseer::UVAnimationType::Default;
        }
    }
};

// ParameterCommonValues compatibility
%extend Effekseer::ParameterCommonValues {
    Effekseer::RefMinMax* getRefEqGenerationTime() { return &self->Generation.RefEqInterval; }
    void setRefEqGenerationTime(Effekseer::RefMinMax* value) { self->Generation.RefEqInterval = *value; }
    Effekseer::RefMinMax* getRefEqGenerationTimeOffset() { return &self->Generation.RefEqOffset; }
    void setRefEqGenerationTimeOffset(Effekseer::RefMinMax* value) { self->Generation.RefEqOffset = *value; }
    Effekseer::random_float* getGenerationTime() { return &self->Generation.Interval; }
    void setGenerationTime(Effekseer::random_float* value) { self->Generation.Interval = *value; }
    Effekseer::random_float* getGenerationTimeOffset() { return &self->Generation.Offset; }
    void setGenerationTimeOffset(Effekseer::random_float* value) { self->Generation.Offset = *value; }

    int getRemoveWhenLifeIsExtinct() {
        return (static_cast<int32_t>(self->Removal.Flags) & static_cast<int32_t>(Effekseer::RemovalTiming::WhenLifeIsExtinct)) != 0 ? 1 : 0;
    }
    void setRemoveWhenLifeIsExtinct(int value) {
        int32_t flags = static_cast<int32_t>(self->Removal.Flags);
        if (value > 0) flags |= static_cast<int32_t>(Effekseer::RemovalTiming::WhenLifeIsExtinct);
        else flags &= ~static_cast<int32_t>(Effekseer::RemovalTiming::WhenLifeIsExtinct);
        self->Removal.Flags = static_cast<Effekseer::RemovalTiming>(flags);
    }
    int getRemoveWhenParentIsRemoved() {
        return (static_cast<int32_t>(self->Removal.Flags) & static_cast<int32_t>(Effekseer::RemovalTiming::WhenParentIsRemoved)) != 0 ? 1 : 0;
    }
    void setRemoveWhenParentIsRemoved(int value) {
        int32_t flags = static_cast<int32_t>(self->Removal.Flags);
        if (value > 0) flags |= static_cast<int32_t>(Effekseer::RemovalTiming::WhenParentIsRemoved);
        else flags &= ~static_cast<int32_t>(Effekseer::RemovalTiming::WhenParentIsRemoved);
        self->Removal.Flags = static_cast<Effekseer::RemovalTiming>(flags);
    }
    int getRemoveWhenChildrenIsExtinct() {
        return (static_cast<int32_t>(self->Removal.Flags) & static_cast<int32_t>(Effekseer::RemovalTiming::WhenChildrenIsExtinct)) != 0 ? 1 : 0;
    }
    void setRemoveWhenChildrenIsExtinct(int value) {
        int32_t flags = static_cast<int32_t>(self->Removal.Flags);
        if (value > 0) flags |= static_cast<int32_t>(Effekseer::RemovalTiming::WhenChildrenIsExtinct);
        else flags &= ~static_cast<int32_t>(Effekseer::RemovalTiming::WhenChildrenIsExtinct);
        self->Removal.Flags = static_cast<Effekseer::RemovalTiming>(flags);
    }
};

// ParameterGenerationLocation
%extend Effekseer::ParameterGenerationLocation {
    // Point
    random_vector3d getPointLocation() { return self->point.location; }
    void setPointLocation(random_vector3d value) { self->point.location = value; }

    // Sphere
    random_float getSphereRadius() { return self->sphere.radius; }
    void setSphereRadius(random_float value) { self->sphere.radius = value; }
    random_float getSphereRotationX() { return self->sphere.rotation_x; }
    void setSphereRotationX(random_float value) { self->sphere.rotation_x = value; }
    random_float getSphereRotationY() { return self->sphere.rotation_y; }
    void setSphereRotationY(random_float value) { self->sphere.rotation_y = value; }

    // Model
    ModelReferenceType getModelReferenceType() { return self->model.Reference; }
    void setModelReferenceType(ModelReferenceType value) { self->model.Reference = value; }
    int32_t getModelIndex() { return self->model.index; }
    void setModelIndex(int32_t value) { self->model.index = value; }
    eModelType getModelType() { return self->model.type; }
    void setModelType(eModelType value) { self->model.type = value; }

    // Circle
    int32_t getCircleDivision() { return self->circle.division; }
    void setCircleDivision(int32_t value) { self->circle.division = value; }
    random_float getCircleRadius() { return self->circle.radius; }
    void setCircleRadius(random_float value) { self->circle.radius = value; }
    random_float getCircleAngleStart() { return self->circle.angle_start; }
    void setCircleAngleStart(random_float value) { self->circle.angle_start = value; }
    random_float getCircleAngleEnd() { return self->circle.angle_end; }
    void setCircleAngleEnd(random_float value) { self->circle.angle_end = value; }
    eCircleType getCircleType() { return self->circle.type; }
    void setCircleType(eCircleType value) { self->circle.type = value; }
    AxisType getCircleAxisDirection() { return self->circle.axisDirection; }
    void setCircleAxisDirection(AxisType value) { self->circle.axisDirection = value; }
    random_float getCircleAngleNoise() { return self->circle.angle_noize; }
    void setCircleAngleNoise(random_float value) { self->circle.angle_noize = value; }

    // Line
    int32_t getLineDivision() { return self->line.division; }
    void setLineDivision(int32_t value) { self->line.division = value; }
    random_vector3d getLinePositionStart() { return self->line.position_start; }
    void setLinePositionStart(random_vector3d value) { self->line.position_start = value; }
    random_vector3d getLinePositionEnd() { return self->line.position_end; }
    void setLinePositionEnd(random_vector3d value) { self->line.position_end = value; }
    random_float getLinePositionNoise() { return self->line.position_noize; }
    void setLinePositionNoise(random_float value) { self->line.position_noize = value; }
    LineType getLineType() { return self->line.type; }
    void setLineType(LineType value) { self->line.type = value; }
};

// EffectNode
%extend Effekseer::EffectNode {
    Effekseer::EffectNodeImplemented* getChild(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeImplemented*>(self->GetChild(index));
    }

    Effekseer::EffectNodeSprite* getChildAsSprite(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeSprite*>(self->GetChild(index));
    }

    Effekseer::EffectNodeRibbon* getChildAsRibbon(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeRibbon*>(self->GetChild(index));
    }

    Effekseer::EffectNodeTrack* getChildAsTrack(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeTrack*>(self->GetChild(index));
    }

    Effekseer::EffectNodeRing* getChildAsRing(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeRing*>(self->GetChild(index));
    }

    Effekseer::EffectNodeModel* getChildAsModel(int index) {
        if (index >= self->GetChildrenCount())
            return nullptr;
        return static_cast<Effekseer::EffectNodeModel*>(self->GetChild(index));
    }
};

// EffectNodeImplemented
%extend Effekseer::EffectNodeImplemented {
    // Translation parameter compatibility accessors (now stored in TranslationParam)
    Effekseer::ParameterTranslationType getTranslationType() { return self->TranslationParam.TranslationType; }
    void setTranslationType(Effekseer::ParameterTranslationType value) { self->TranslationParam.TranslationType = value; }
    Effekseer::ParameterTranslationFixed* getTranslationFixed() { return &self->TranslationParam.TranslationFixed; }
    void setTranslationFixed(Effekseer::ParameterTranslationFixed* value) { self->TranslationParam.TranslationFixed = *value; }
    Effekseer::ParameterTranslationPVA* getTranslationPVA() { return &self->TranslationParam.TranslationPVA; }
    void setTranslationPVA(Effekseer::ParameterTranslationPVA* value) { self->TranslationParam.TranslationPVA = *value; }
    Effekseer::ParameterEasingSIMDVec3* getTranslationEasing() { return &self->TranslationParam.TranslationEasing; }
    void setTranslationEasing(Effekseer::ParameterEasingSIMDVec3* value) { self->TranslationParam.TranslationEasing = *value; }
    Effekseer::FCurveVector3D* getTranslationFCurve() { return self->TranslationParam.TranslationFCurve.get(); }
    void setTranslationFCurve(Effekseer::FCurveVector3D* value) { self->TranslationParam.TranslationFCurve.reset(value); }
    Effekseer::ParameterTranslationNurbsCurve* getTranslationNurbsCurve() { return &self->TranslationParam.TranslationNurbsCurve; }
    void setTranslationNurbsCurve(Effekseer::ParameterTranslationNurbsCurve* value) { self->TranslationParam.TranslationNurbsCurve = *value; }
    Effekseer::ParameterTranslationViewOffset* getTranslationViewOffset() { return &self->TranslationParam.TranslationViewOffset; }
    void setTranslationViewOffset(Effekseer::ParameterTranslationViewOffset* value) { self->TranslationParam.TranslationViewOffset = *value; }

    // Rotation parameter compatibility accessors (now stored in RotationParam)
    Effekseer::ParameterRotationType getRotationType() { return self->RotationParam.RotationType; }
    void setRotationType(Effekseer::ParameterRotationType value) { self->RotationParam.RotationType = value; }
    Effekseer::ParameterRotationFixed* getRotationFixed() { return &self->RotationParam.RotationFixed; }
    void setRotationFixed(Effekseer::ParameterRotationFixed* value) { self->RotationParam.RotationFixed = *value; }
    Effekseer::ParameterRotationPVA* getRotationPVA() { return &self->RotationParam.RotationPVA; }
    void setRotationPVA(Effekseer::ParameterRotationPVA* value) { self->RotationParam.RotationPVA = *value; }
    Effekseer::ParameterEasingSIMDVec3* getRotationEasing() { return &self->RotationParam.RotationEasing; }
    void setRotationEasing(Effekseer::ParameterEasingSIMDVec3* value) { self->RotationParam.RotationEasing = *value; }
    Effekseer::FCurveVector3D* getRotationFCurve() { return self->RotationParam.RotationFCurve.get(); }
    void setRotationFCurve(Effekseer::FCurveVector3D* value) { self->RotationParam.RotationFCurve.reset(value); }
    Effekseer::ParameterRotationAxisPVA* getRotationAxisPVA() { return &self->RotationParam.RotationAxisPVA; }
    void setRotationAxisPVA(Effekseer::ParameterRotationAxisPVA* value) { self->RotationParam.RotationAxisPVA = *value; }
    Effekseer::ParameterRotationAxisEasing* getRotationAxisEasing() { return &self->RotationParam.RotationAxisEasing; }
    void setRotationAxisEasing(Effekseer::ParameterRotationAxisEasing* value) { self->RotationParam.RotationAxisEasing = *value; }

    // Scaling parameter compatibility accessors (now stored in ScalingParam)
    Effekseer::ParameterScalingType getScalingType() { return self->ScalingParam.ScalingType; }
    void setScalingType(Effekseer::ParameterScalingType value) { self->ScalingParam.ScalingType = value; }
    Effekseer::ParameterScalingFixed* getScalingFixed() { return &self->ScalingParam.ScalingFixed; }
    void setScalingFixed(Effekseer::ParameterScalingFixed* value) { self->ScalingParam.ScalingFixed = *value; }
    Effekseer::ParameterScalingPVA* getScalingPVA() { return &self->ScalingParam.ScalingPVA; }
    void setScalingPVA(Effekseer::ParameterScalingPVA* value) { self->ScalingParam.ScalingPVA = *value; }
    Effekseer::ParameterEasingSIMDVec3* getScalingEasing() { return &self->ScalingParam.ScalingEasing; }
    void setScalingEasing(Effekseer::ParameterEasingSIMDVec3* value) { self->ScalingParam.ScalingEasing = *value; }
    Effekseer::ParameterScalingSinglePVA* getScalingSinglePVA() { return &self->ScalingParam.ScalingSinglePVA; }
    void setScalingSinglePVA(Effekseer::ParameterScalingSinglePVA* value) { self->ScalingParam.ScalingSinglePVA = *value; }
    Effekseer::ParameterEasingFloat* getScalingSingleEasing() { return &self->ScalingParam.ScalingSingleEasing; }
    void setScalingSingleEasing(Effekseer::ParameterEasingFloat* value) { self->ScalingParam.ScalingSingleEasing = *value; }
    Effekseer::FCurveVector3D* getScalingFCurve() { return self->ScalingParam.ScalingFCurve.get(); }
    void setScalingFCurve(Effekseer::FCurveVector3D* value) { self->ScalingParam.ScalingFCurve.reset(value); }
    Effekseer::FCurveScalar* getScalingSingleFCurve() { return self->ScalingParam.ScalingSingleFCurve.get(); }
    void setScalingSingleFCurve(Effekseer::FCurveScalar* value) { self->ScalingParam.ScalingSingleFCurve.reset(value); }

    // Sound type is now part of ParameterSound
    Effekseer::ParameterSoundType getSoundType() { return self->Sound.SoundType; }
    void setSoundType(Effekseer::ParameterSoundType value) { self->Sound.SoundType = value; }

    // Local force fields
    bool getLocalForceFieldHasValue() {
        return self->LocalForceField.HasValue;
    }

    void setLocalForceFieldHasValue(bool value) {
        self->LocalForceField.HasValue = value;
    }

    bool getLocalForceFieldIsGlobalEnabled() {
        return self->LocalForceField.IsGlobalEnabled;
    }

    void setLocalForceFieldIsGlobalEnabled(bool value) {
        self->LocalForceField.IsGlobalEnabled = value;
    }

    int getNumberOfLocalForceFields() {
        return self->LocalForceField.LocalForceFields.size();
    }

    bool getLocalForceFieldHasValueAtIndex(int index) {
        return self->LocalForceField.LocalForceFields[index].HasValue;
    }

    void setLocalForceFieldHasValueAtIndex(int index, bool value) {
        self->LocalForceField.LocalForceFields[index].HasValue = value;
    }

    Vector3D getLocalForceFieldPositionAtIndex(int index) {
        return self->LocalForceField.LocalForceFields[index].Position;
    }

    void setLocalForceFieldPositionAtIndex(int index, Vector3D value) {
        self->LocalForceField.LocalForceFields[index].Position = value;
    }

    SIMD::Mat44f getLocalForceFieldRotationAtIndex(int index) {
        return self->LocalForceField.LocalForceFields[index].Rotation;
    }

    void setLocalForceFieldRotationAtIndex(int index, SIMD::Mat44f value) {
        self->LocalForceField.LocalForceFields[index].Rotation = value;
    }

    bool getLocalForceFieldIsRotatedAtIndex(int index) {
        return self->LocalForceField.LocalForceFields[index].IsRotated;
    }

    void setLocalForceFieldIsRotatedAtIndex(int index, bool value) {
        self->LocalForceField.LocalForceFields[index].IsRotated = value;
    }

    bool getLocalForceFieldIsGlobalAtIndex(int index) {
        return self->LocalForceField.LocalForceFields[index].IsGlobal;
    }

    void setLocalForceFieldIsGlobalAtIndex(int index, bool value) {
        self->LocalForceField.LocalForceFields[index].IsGlobal = value;
    }
};

// EffectBasicRenderParameter compatibility accessors (textures are now stored in arrays)
%extend Effekseer::EffectBasicRenderParameter {
    int getColorTextureIndex() { return self->TextureIndexes[0]; }
    void setColorTextureIndex(int value) { self->TextureIndexes[0] = value; }
    int getAlphaTextureIndex() { return self->TextureIndexes[2]; }
    void setAlphaTextureIndex(int value) { self->TextureIndexes[2] = value; }
    Effekseer::TextureWrapType getAlphaTexWrapType() { return self->TextureWraps[2]; }
    void setAlphaTexWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[2] = value; }
    int getUVDistortionIndex() { return self->TextureIndexes[3]; }
    void setUVDistortionIndex(int value) { self->TextureIndexes[3] = value; }
    Effekseer::TextureWrapType getUVDistortionTexWrapType() { return self->TextureWraps[3]; }
    void setUVDistortionTexWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[3] = value; }
    int getBlendTextureIndex() { return self->TextureIndexes[4]; }
    void setBlendTextureIndex(int value) { self->TextureIndexes[4] = value; }
    Effekseer::TextureWrapType getBlendTexWrapType() { return self->TextureWraps[4]; }
    void setBlendTexWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[4] = value; }
    int getBlendAlphaTextureIndex() { return self->TextureIndexes[5]; }
    void setBlendAlphaTextureIndex(int value) { self->TextureIndexes[5] = value; }
    Effekseer::TextureWrapType getBlendAlphaTexWrapType() { return self->TextureWraps[5]; }
    void setBlendAlphaTexWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[5] = value; }
    int getBlendUVDistortionTextureIndex() { return self->TextureIndexes[6]; }
    void setBlendUVDistortionTextureIndex(int value) { self->TextureIndexes[6] = value; }
    Effekseer::TextureWrapType getBlendUVDistortionTexWrapType() { return self->TextureWraps[6]; }
    void setBlendUVDistortionTexWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[6] = value; }
    Effekseer::TextureFilterType getFilterType() { return self->TextureFilters[0]; }
    void setFilterType(Effekseer::TextureFilterType value) { self->TextureFilters[0] = value; }
    Effekseer::TextureWrapType getWrapType() { return self->TextureWraps[0]; }
    void setWrapType(Effekseer::TextureWrapType value) { self->TextureWraps[0] = value; }
};

// NodeRendererFlipbookParameter compatibility (old EffectBasicRenderParameter::FlipbookParameters)
%extend Effekseer::NodeRendererFlipbookParameter {
    bool getEnable() { return self->EnableInterpolation; }
    void setEnable(bool value) { self->EnableInterpolation = value; }
    int getLoopType() { return self->UVLoopType; }
    void setLoopType(int value) { self->UVLoopType = value; }
    int getDivideX() { return self->FlipbookDivideX; }
    void setDivideX(int value) { self->FlipbookDivideX = value; }
    int getDivideY() { return self->FlipbookDivideY; }
    void setDivideY(int value) { self->FlipbookDivideY = value; }
};

// NodeRendererBasicParameter compatibility (flipbook fields moved into Flipbook struct)
%extend Effekseer::NodeRendererBasicParameter {
    bool getEnableInterpolation() { return self->Flipbook.EnableInterpolation; }
    void setEnableInterpolation(bool value) { self->Flipbook.EnableInterpolation = value; }
    int getUVLoopType() { return self->Flipbook.UVLoopType; }
    void setUVLoopType(int value) { self->Flipbook.UVLoopType = value; }
    int getInterpolationType() { return self->Flipbook.InterpolationType; }
    void setInterpolationType(int value) { self->Flipbook.InterpolationType = value; }
    int getFlipbookDivideX() { return self->Flipbook.FlipbookDivideX; }
    void setFlipbookDivideX(int value) { self->Flipbook.FlipbookDivideX = value; }
    int getFlipbookDivideY() { return self->Flipbook.FlipbookDivideY; }
    void setFlipbookDivideY(int value) { self->Flipbook.FlipbookDivideY = value; }
};

// SpriteColorParameter
%extend Effekseer::SpriteColorParameter {
    Effekseer::Color getFixedLowerLeftColor() { return self->fixed.ll; }
    void setFixedLowerLeftColor(Effekseer::Color value) { self->fixed.ll = value; }
    Effekseer::Color getFixedLowerRightColor() { return self->fixed.lr; }
    void setFixedLowerRightColor(Effekseer::Color value) { self->fixed.lr = value; }
    Effekseer::Color getFixedUpperLeftColor() { return self->fixed.ul; }
    void setFixedUpperLeftColor(Effekseer::Color value) { self->fixed.ul = value; }
    Effekseer::Color getFixedUpperRightColor() { return self->fixed.ur; }
    void setFixedUpperRightColor(Effekseer::Color value) { self->fixed.ur = value; }
};
// SpritePositionParameter
%extend Effekseer::SpritePositionParameter {
    Effekseer::SIMD::Vec2f getFixedLowerLeftPos() { return self->fixed.ll; }
    void setFixedLowerLeftPos(Effekseer::SIMD::Vec2f value) { self->fixed.ll = value; }
    Effekseer::SIMD::Vec2f getFixedLowerRightPos() { return self->fixed.lr; }
    void setFixedLowerRightPos(Effekseer::SIMD::Vec2f value) { self->fixed.lr = value; }
    Effekseer::SIMD::Vec2f getFixedUpperLeftPos() { return self->fixed.ul; }
    void setFixedUpperLeftPos(Effekseer::SIMD::Vec2f value) { self->fixed.ul = value; }
    Effekseer::SIMD::Vec2f getFixedUpperRightPos() { return self->fixed.ur; }
    void setFixedUpperRightPos(Effekseer::SIMD::Vec2f value) { self->fixed.ur = value; }
};

// EffectNodeSprite compatibility (texture moved to RendererCommon.TextureIndexes[0])
%extend Effekseer::EffectNodeSprite {
    int getSpriteTexture() { return self->RendererCommon.TextureIndexes[0]; }
    void setSpriteTexture(int value) { self->RendererCommon.TextureIndexes[0] = value; }
};

// RibbonColorParameter
%extend Effekseer::RibbonColorParameter {
    Effekseer::Color getFixedLeftColor() { return self->fixed.l; }
    void setFixedLeftColor(Effekseer::Color value) { self->fixed.l = value; }
    Effekseer::Color getFixedRightColor() { return self->fixed.r; }
    void setFixedRightColor(Effekseer::Color value) { self->fixed.r = value; }
};
// RibbonPositionParameter
%extend Effekseer::RibbonPositionParameter {
    float getFixedLeftCoord() { return self->fixed.l; }
    void setFixedLeftCoord(float value) { self->fixed.l = value; }
    float getFixedRightCoord() { return self->fixed.r; }
    void setFixedRightCoord(float value) { self->fixed.r = value; }
};

// EffectNodeRibbon compatibility (alpha blend and texture moved to RendererCommon)
%extend Effekseer::EffectNodeRibbon {
    Effekseer::AlphaBlendType getAlphaBlend() { return self->RendererCommon.AlphaBlend; }
    void setAlphaBlend(Effekseer::AlphaBlendType value) { self->RendererCommon.AlphaBlend = value; }
    int getRibbonTexture() { return self->RendererCommon.TextureIndexes[0]; }
    void setRibbonTexture(int value) { self->RendererCommon.TextureIndexes[0] = value; }
};

// TrackSizeParameter
%extend Effekseer::TrackSizeParameter {
    float getFixedSize() { return self->fixed.size; }
    void setFixedSize(float value) { self->fixed.size = value; }
};

// EffectNodeTrack compatibility (alpha blend and texture moved to RendererCommon)
%extend Effekseer::EffectNodeTrack {
    Effekseer::AlphaBlendType getAlphaBlend() { return self->RendererCommon.AlphaBlend; }
    void setAlphaBlend(Effekseer::AlphaBlendType value) { self->RendererCommon.AlphaBlend = value; }
    int getTrackTexture() { return self->RendererCommon.TextureIndexes[0]; }
    void setTrackTexture(int value) { self->RendererCommon.TextureIndexes[0] = value; }
};

// EffectNodeRing compatibility (texture moved to RendererCommon; nodeParameter_ is private now)
%extend Effekseer::EffectNodeRing {
    int getRingTexture() { return self->RendererCommon.TextureIndexes[0]; }
    void setRingTexture(int value) { self->RendererCommon.TextureIndexes[0] = value; }
    Effekseer::RingRenderer::NodeParameter* getNodeParameter() { return nullptr; }
    void setNodeParameter(Effekseer::RingRenderer::NodeParameter* value) {}
};

// EffectNodeModel compatibility (normal texture index and lighting flag moved to RendererCommon)
%extend Effekseer::EffectNodeModel {
    int getNormalTextureIndex() { return self->RendererCommon.TextureIndexes[1]; }
    void setNormalTextureIndex(int value) { self->RendererCommon.TextureIndexes[1] = value; }
    bool getLighting() { return self->RendererCommon.MaterialType == Effekseer::RendererMaterialType::Lighting; }
    void setLighting(bool value) {
        if (value) {
            self->RendererCommon.MaterialType = Effekseer::RendererMaterialType::Lighting;
        }
        else if (self->RendererCommon.MaterialType == Effekseer::RendererMaterialType::Lighting) {
            self->RendererCommon.MaterialType = Effekseer::RendererMaterialType::Default;
        }
    }
};

// EffectModelParameter compatibility (Lighting flag was removed from the C++ struct in Effekseer 1.80)
%extend Effekseer::EffectModelParameter {
    bool getLighting() const { return false; }
    void setLighting(bool value) {}
};
