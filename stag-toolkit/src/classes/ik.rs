use godot::classes::ChainIk3d;
use godot::prelude::*;

#[derive(GodotClass)]
#[class(init,base=ChainIk3d,tool,rename=StagStrechySplineIK)]
pub struct StretchySplineIK {
    base: Base<ChainIk3d>,
}

// #[godot_api]
// impl IChainIk3d for StretchySplineIK {}
