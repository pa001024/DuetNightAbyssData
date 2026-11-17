require("UnLua")
local M = Class("BluePrints.UI.WBP.DNASeasonRift.View.WBP_Season_Abyss_Base_C")
M._components = {
  "BluePrints.UI.WBP.DNASeasonRift.View.WBP_Season_Abyss_P_C_GamepadComp"
}

function M:OnLoaded(Params)
  DebugPrint("[SeasonAbyss][KeyImg] PC OnLoaded 进入")
  M.Super.OnLoaded(self, Params)
  DebugPrint("[SeasonAbyss][KeyImg] Base OnLoaded 完成，开始 InitListenEvent")
  self:InitListenEvent()
  DebugPrint("[SeasonAbyss][KeyImg] InitListenEvent 完成，开始 InitGamepadKeyImg")
  self:InitGamepadKeyImg()
  self:RefreshControllerVisible()
  DebugPrint("[SeasonAbyss][KeyImg] PC OnLoaded 结束")
end

function M:IsPcPlatform()
  return true
end

function M:LogGamepadKeyWidget(Tag, Widget)
  if not IsValid(Widget) then
    DebugPrint("[SeasonAbyss][KeyImg]", Tag, "Widget 无效")
    return
  end
  local KeyInfo = Widget.KeyInfoList and Widget.KeyInfoList[1]
  local ShortPath = KeyInfo and KeyInfo.ImgShortPath
  DebugPrint("[SeasonAbyss][KeyImg]", Tag, "Class:", Widget:GetClass():GetName(), "Visibility:", Widget:GetVisibility(), "ShortPath:", tostring(ShortPath), "ImgPath:", tostring(Widget.ImgPath), "ImgValid:", IsValid(Widget.Img))
end

function M:InitGamepadKeyImg()
  DebugPrint("[SeasonAbyss][KeyImg] InitGamepadKeyImg 开始, IsMobile:", ModController:IsMobile())
  if ModController:IsMobile() then
    return
  end
  DebugPrint("[SeasonAbyss][KeyImg] 图标路径 LB:", tostring(UIUtils.UtilsGetKeyIconPathInGamepad(UIConst.GamePadImgKey.LeftShoulder, nil)), "RB:", tostring(UIUtils.UtilsGetKeyIconPathInGamepad(UIConst.GamePadImgKey.RightShoulder, nil)), "A:", tostring(UIUtils.UtilsGetKeyIconPathInGamepad(UIConst.GamePadImgKey.FaceButtonBottom, nil)))
  if IsValid(self.Btn_Ranking) and self.Btn_Ranking.SetGamePadImg then
    self.Btn_Ranking:SetGamePadImg("X")
    DebugPrint("[SeasonAbyss][KeyImg] Btn_Ranking SetGamePadImg(X) 已调用")
  end
  if IsValid(self.SwitchTab) and self.SwitchTab.InitGamepadKey then
    self.SwitchTab:InitGamepadKey()
  end
  if IsValid(self.Controller_SwitchTab_L) and self.Controller_SwitchTab_L.CreateCommonKey then
    self:LogGamepadKeyWidget("Before/SwitchTab_L", self.Controller_SwitchTab_L)
    self.Controller_SwitchTab_L:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftShoulder
        }
      }
    })
    self:LogGamepadKeyWidget("After/SwitchTab_L", self.Controller_SwitchTab_L)
  else
    DebugPrint("[SeasonAbyss][KeyImg] SwitchTab_L 不可用，跳过创建")
  end
  if IsValid(self.Controller_SwitchTab_R) and self.Controller_SwitchTab_R.CreateCommonKey then
    self:LogGamepadKeyWidget("Before/SwitchTab_R", self.Controller_SwitchTab_R)
    self.Controller_SwitchTab_R:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.RightShoulder
        }
      }
    })
    self:LogGamepadKeyWidget("After/SwitchTab_R", self.Controller_SwitchTab_R)
  else
    DebugPrint("[SeasonAbyss][KeyImg] SwitchTab_R 不可用，跳过创建")
  end
  if IsValid(self.Controller_Ranking) and self.Controller_Ranking.CreateCommonKey then
    self:LogGamepadKeyWidget("Before/Ranking", self.Controller_Ranking)
    self.Controller_Ranking:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
        }
      }
    })
    self:LogGamepadKeyWidget("After/Ranking", self.Controller_Ranking)
  else
    DebugPrint("[SeasonAbyss][KeyImg] Ranking 不可用，跳过创建")
  end
  if IsValid(self.Controller_Trial) and self.Controller_Trial.CreateCommonKey then
    self.Controller_Trial:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      }
    })
  end
  if IsValid(self.Controller_Prop) and self.Controller_Prop.CreateCommonKey then
    self:LogGamepadKeyWidget("Before/Prop", self.Controller_Prop)
    self.Controller_Prop:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      }
    })
    self:LogGamepadKeyWidget("After/Prop", self.Controller_Prop)
  end
  DebugPrint("[SeasonAbyss][KeyImg] InitGamepadKeyImg 结束")
end

AssembleComponents(M)
return M
