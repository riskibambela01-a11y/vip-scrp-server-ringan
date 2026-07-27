local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1
L0_1 = {}
L1_1 = {}
L0_1.ServerRPC = L1_1
L1_1 = {}
L0_1.ClientRPC = L1_1
L1_1 = {}
L0_1.MulticastRPC = L1_1
L1_1 = L0_1.ServerRPC
L2_1 = {}
L2_1.Reliable = true
L3_1 = {}
L2_1.Params = L3_1
L1_1.ServerRPC_NearDeathGiveupRescue = L2_1
L1_1 = L0_1.ServerRPC
L2_1 = {}
L2_1.Reliable = true
L3_1 = {}
L4_1 = UEnums
L4_1 = L4_1.EPropertyClass
L4_1 = L4_1.Object
L3_1[1] = L4_1
L2_1.Params = L3_1
L1_1.ServerRPC_CarryDeadBox = L2_1
L1_1 = L0_1.ServerRPC
L2_1 = {}
L2_1.Reliable = true
L3_1 = {}
L4_1 = UEnums
L4_1 = L4_1.EPropertyClass
L4_1 = L4_1.Int
L3_1[1] = L4_1
L2_1.Params = L3_1
L1_1.RPC_Server_GmPlayAction = L2_1
L1_1 = L0_1.MulticastRPC
L2_1 = {}
L2_1.Reliable = true
L3_1 = {}
L4_1 = UEnums
L4_1 = L4_1.EPropertyClass
L4_1 = L4_1.Int
L3_1[1] = L4_1
L2_1.Params = L3_1
L1_1.MulticastRPC_GmPlayAction = L2_1
L1_1 = L0_1.ClientRPC
L2_1 = {}
L2_1.Reliable = true
L3_1 = {}
L4_1 = UEnums
L4_1 = L4_1.EPropertyClass
L4_1 = L4_1.Bool
L3_1[1] = L4_1
L2_1.Params = L3_1
L1_1.RPC_Client_SetShouldCheckPassWall = L2_1
L1_1 = import
L2_1 = "ENetRole"
L1_1 = L1_1(L2_1)
L2_1 = import
L3_1 = "EPawnState"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "GameLua.GameCore.Data.GameplayData"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "GameLua.Mod.BaseMod.Common.GamePlayTools"
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
  local L1_2
end

L0_1.ctor = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.__super
  L1_2 = L1_2._PostConstruct
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.InitAddSpecialMoveInfo
  L1_2(L2_2)
  A0_2.bCanNearDeathGiveup = true
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:_PostConstruct bCanNearDeathGiveup true"
  end
  L1_2(L2_2)
end

L0_1._PostConstruct = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.__super
  L1_2 = L1_2.ReceiveBeginPlay
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddControlEvent
  L3_2 = A0_2
  L4_2 = "MovementModeChangedDelegate"
  L5_2 = A0_2.HandleOnMovementModeChangedNew
  L6_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.HasAuthority
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.CheckAddCheckFallingDistanceComponent
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = import
      L2_2 = "CheckFallingDistanceComponent"
      L1_2 = L1_2(L2_2)
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = slua
        L2_2 = L2_2.isValid
        L4_2 = A0_2
        L3_2 = A0_2.GetComponentByClass
        L5_2 = L1_2
        L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
        L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
        if not L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:ReceiveBeginPlay Add CheckFallingDistanceComponent"
          end
          L2_2(L3_2)
          L2_2 = Game
          L3_2 = L2_2
          L2_2 = L2_2.AddComponent
          L4_2 = L1_2
          L5_2 = A0_2
          L6_2 = "CheckFallingDistanceComponent"
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
      end
    end
  end
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2.bPositiveBlowUp = true
  end
  L1_2 = A0_2.Role
  L2_2 = L1_1.ROLE_AutonomousProxy
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateDisabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateEnabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEventConditionOnly
    L3_2 = A0_2
    L4_2 = "OnAttrChangeEventDelegate"
    L5_2 = {}
    L6_2 = {}
    L7_2 = "bCanSelfRescue"
    L6_2[1] = L7_2
    L5_2.AttrName = L6_2
    L6_2 = A0_2.CharacterAttrChangeEvent
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = Client
  if L1_2 then
    L1_2 = printf
    L2_2 = bWriteLog
    if L2_2 then
      L2_2 = "BRPlayerCharacterBase:ReceiveBeginPlay, PlayerKey:%u "
    end
    L3_2 = A0_2.PlayerKey
    L1_2(L2_2, L3_2)
    L1_2 = L3_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnAttachedToVehicle"
    L5_2 = A0_2.HandleOnAttachedToVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnDetachedFromVehicle"
    L5_2 = A0_2.HandleOnDetachedFromVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.AddCommonEventWithConditions
    L3_2 = EVENTTYPE_INGAME_NORMAL
    L4_2 = EVENTID_GAME_MODE_STATE_CHANGE
    L5_2 = {}
    L5_2[1] = "FinishedState"
    L6_2 = A0_2.HandleFinishedState
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L0_1.ReceiveBeginPlay = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "BRPlayerCharacterBase:HandleOnAttachedToVehicle"
    L5_2 = Game
    L6_2 = L5_2
    L5_2 = L5_2.GetObjName
    L7_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L2_2(L3_2)
  L2_2 = A0_2.Role
  L3_2 = L1_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 5
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.UpdatePlayerAttachToVehicle
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 3
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.FixMeshContainerOffsetIfNeeded
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nFixMeshContainerTimer = L2_2
  end
end

L0_1.HandleOnAttachedToVehicle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "BRPlayerCharacterBase:HandleOnDetachedFromVehicle"
  end
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.Role
  L3_2 = L1_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L0_1.HandleOnDetachedFromVehicle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.CapsuleComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A0_2.Mesh
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = A0_2.MeshContainer
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_33
      end
    end
  end
  do return end
  ::lbl_33::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if not L2_2 then
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L2_2 = import
  L3_2 = "ESTEPoseState"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.PoseState
  L4_2 = L2_2.Stand
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.CapsuleComponent
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.Mesh
  L6_2 = L5_2
  L5_2 = L5_2.GetRelativeTransform
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.GetLocation
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.MeshContainer
  L7_2 = L6_2
  L6_2 = L6_2.GetRelativeTransform
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.GetLocation
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.Z
  L7_2 = A0_2.CapsuleComponent
  L8_2 = L7_2
  L7_2 = L7_2.GetScaledCapsuleRadius
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.CapsuleComponent
  L9_2 = L8_2
  L8_2 = L8_2.GetScaledCapsuleHalfHeight
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.StandHalfHeight
  L9_2 = -1 * L9_2
  L10_2 = A0_2.StandRadius
  L11_2 = A0_2.StandHalfHeight
  L12_2 = FVector
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = FVector
  L14_2 = 0
  L15_2 = 0
  L16_2 = A0_2.StandHalfHeight
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = 1.0
  L16_2 = L4_2
  L15_2 = L4_2.Equals
  L17_2 = L13_2
  L18_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L17_2 = L5_2
  L16_2 = L5_2.Equals
  L18_2 = L12_2
  L19_2 = L14_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = math
  L17_2 = L17_2.abs
  L18_2 = L6_2 - L9_2
  L17_2 = L17_2(L18_2)
  L17_2 = L14_2 > L17_2
  L18_2 = math
  L18_2 = L18_2.abs
  L19_2 = L7_2 - L10_2
  L18_2 = L18_2(L19_2)
  L18_2 = L14_2 > L18_2
  L19_2 = math
  L19_2 = L19_2.abs
  L20_2 = L8_2 - L11_2
  L19_2 = L19_2(L20_2)
  L19_2 = L14_2 > L19_2
  L20_2 = L3_2 or L20_2
  L20_2 = L15_2 or L20_2
  L20_2 = L16_2 or L20_2
  L20_2 = L17_2 or L20_2
  L20_2 = L18_2 or L20_2
  if L3_2 and L15_2 and L16_2 and L17_2 and L18_2 then
    L20_2 = L19_2
  end
  if not L20_2 then
    L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
    L21_2 = L21_2 + 1
    A0_2.nUpdatePlayerAttachToVehicleCount = L21_2
  else
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L21_2 = print
  L22_2 = bWriteLog
  if L22_2 then
    L22_2 = string
    L22_2 = L22_2.format
    L23_2 = "BRPlayerCharacterBase:UpdatePlayerAttachToVehicle PlayerKey:%s. bAllCorrect=%s Check Result:%d %d %d %d %d %d, Count:%d"
    L24_2 = tostring
    L25_2 = A0_2.PlayerKey
    L24_2 = L24_2(L25_2)
    L25_2 = tostring
    L26_2 = L20_2
    L25_2 = L25_2(L26_2)
    if L3_2 then
      L26_2 = 1
      if L26_2 then
        goto lbl_167
      end
    end
    L26_2 = 0
    ::lbl_167::
    if L15_2 then
      L27_2 = 1
      if L27_2 then
        goto lbl_173
      end
    end
    L27_2 = 0
    ::lbl_173::
    if L16_2 then
      L28_2 = 1
      if L28_2 then
        goto lbl_179
      end
    end
    L28_2 = 0
    ::lbl_179::
    if L17_2 then
      L29_2 = 1
      if L29_2 then
        goto lbl_185
      end
    end
    L29_2 = 0
    ::lbl_185::
    if L18_2 then
      L30_2 = 1
      if L30_2 then
        goto lbl_191
      end
    end
    L30_2 = 0
    ::lbl_191::
    if L19_2 then
      L31_2 = 1
      if L31_2 then
        goto lbl_197
      end
    end
    L31_2 = 0
    ::lbl_197::
    L32_2 = A0_2.nUpdatePlayerAttachToVehicleCount
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
  end
  L21_2(L22_2)
  L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if 3 <= L21_2 and not L20_2 then
    L21_2 = require
    L22_2 = "GameLua.GameCore.Data.GameplayData"
    L21_2 = L21_2(L22_2)
    L22_2 = L21_2.GetPlayerController
    L22_2 = L22_2()
    L23_2 = L22_2.ReportCrashKitFeature
    if L23_2 then
      L23_2 = L22_2.ReportCrashKitFeature
      L23_2 = L23_2.ReportCharacterAttachedOnVehicleException
      if L23_2 then
        L23_2 = string
        L23_2 = L23_2.format
        L24_2 = "VehicleShapeType:%s PlayerKey:%s. Check Result:%d %d %d %d %d %d. Capsule.RelativeLoc:%s Capsule.Radius:%s Capsule.HalfHeight:%s Mesh.RelativeLoc:%s MeshContainer.RelativeLocZ:%s"
        L25_2 = tostring
        L26_2 = A1_2.VehicleShapeType
        L25_2 = L25_2(L26_2)
        L26_2 = tostring
        L27_2 = A0_2.PlayerKey
        L26_2 = L26_2(L27_2)
        if L3_2 then
          L27_2 = 1
          if L27_2 then
            goto lbl_232
          end
        end
        L27_2 = 0
        ::lbl_232::
        if L15_2 then
          L28_2 = 1
          if L28_2 then
            goto lbl_238
          end
        end
        L28_2 = 0
        ::lbl_238::
        if L16_2 then
          L29_2 = 1
          if L29_2 then
            goto lbl_244
          end
        end
        L29_2 = 0
        ::lbl_244::
        if L17_2 then
          L30_2 = 1
          if L30_2 then
            goto lbl_250
          end
        end
        L30_2 = 0
        ::lbl_250::
        if L18_2 then
          L31_2 = 1
          if L31_2 then
            goto lbl_256
          end
        end
        L31_2 = 0
        ::lbl_256::
        if L19_2 then
          L32_2 = 1
          if L32_2 then
            goto lbl_262
          end
        end
        L32_2 = 0
        ::lbl_262::
        L34_2 = L4_2
        L33_2 = L4_2.ToString
        L33_2 = L33_2(L34_2)
        L34_2 = tostring
        L35_2 = L7_2
        L34_2 = L34_2(L35_2)
        L35_2 = tostring
        L36_2 = L8_2
        L35_2 = L35_2(L36_2)
        L37_2 = L5_2
        L36_2 = L5_2.ToString
        L36_2 = L36_2(L37_2)
        L37_2 = tostring
        L38_2 = L6_2
        L37_2, L38_2 = L37_2(L38_2)
        L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
        L24_2 = L22_2.ReportCrashKitFeature
        L25_2 = L24_2
        L24_2 = L24_2.ReportCharacterAttachedOnVehicleException
        L26_2 = L23_2
        L24_2(L25_2, L26_2)
      end
    end
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L0_1.UpdatePlayerAttachToVehicle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.MeshContainer
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = 1.0
  L3_2 = A0_2.StandHalfHeight
  L3_2 = -1 * L3_2
  L4_2 = A0_2.MeshContainer
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.Z
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = L4_2 - L3_2
  L5_2 = L5_2(L6_2)
  if L2_2 <= L5_2 then
    L5_2 = print
    L6_2 = bWriteLog
    if L6_2 then
      L6_2 = string
      L6_2 = L6_2.format
      L7_2 = "BRPlayerCharacterBase:FixMeshContainerOffsetIfNeeded PlayerKey:%s. SetMeshContainerOffsetZ from:%s to:%s"
      L8_2 = tostring
      L9_2 = A0_2.PlayerKey
      L8_2 = L8_2(L9_2)
      L9_2 = tostring
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L10_2 = tostring
      L11_2 = L3_2
      L10_2, L11_2 = L10_2(L11_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.SetMeshContainerOffsetZ
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  end
end

L0_1.FixMeshContainerOffsetIfNeeded = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
    L1_2(L2_2, L3_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = nil
  end
  L1_2 = A0_2.nFixMeshContainerTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nFixMeshContainerTimer
    L1_2(L2_2, L3_2)
    A0_2.nFixMeshContainerTimer = nil
  end
end

L0_1.ClearAttachToVehicleTimer = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L0_1.__super
  L4_2 = L4_2.CharacterAttrChangeEvent
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.Object
  if L4_2 ~= A1_2 then
    return
  end
  L4_2 = A0_2.Role
  L5_2 = L1_1.ROLE_AutonomousProxy
  if L4_2 == L5_2 and A2_2 == "bCanSelfRescue" then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.BroadcastUIMessage
      L7_2 = "UIMsg_CanSelfRescue"
      L8_2 = 0
      L9_2 = ""
      L10_2 = ""
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L0_1.CharacterAttrChangeEvent = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = print
  L3_2 = "BRPlayerCharacterBase:OnPawnStateChange:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = import
  L3_2 = "EPawnState"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.SwitchPP
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetPlayerControllerSafety
    L3_2 = L3_2(L4_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.BroadcastUIMessage
      L6_2 = "UIMsg_FPPModeChange"
      L7_2 = 0
      L8_2 = ""
      L9_2 = ""
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L0_1.OnPawnStateChange = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:HandleFinishedState"
  end
  L3_2 = A0_2.STCharacterMovement
  L1_2(L2_2, L3_2)
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2 = L1_2.SetDynamicSimpleQueryConfig
    if L1_2 then
      L1_2 = A0_2.STCharacterMovement
      L2_2 = L1_2
      L1_2 = L1_2.SetDynamicSimpleQueryConfig
      L3_2 = false
      L1_2(L2_2, L3_2)
    end
  end
end

L0_1.HandleFinishedState = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = CGameMode
  if L1_2 then
    L1_2 = CGameMode
    L1_2 = L1_2.GameModeType
    if L1_2 then
      L1_2 = CGameState
      if L1_2 then
        L1_2 = CGameState
        L1_2 = L1_2.GameModeID
        if L1_2 then
          L1_2 = import
          L2_2 = "EGameModeType"
          L1_2 = L1_2(L2_2)
          L2_2 = require
          L3_2 = "GameLua.Mod.BaseMod.GamePlay.Config.MatchModeIdsConfig"
          L2_2 = L2_2(L3_2)
          L3_2 = CGameMode
          L3_2 = L3_2.GameModeType
          L4_2 = tonumber
          L5_2 = CGameState
          L5_2 = L5_2.GameModeID
          L4_2 = L4_2(L5_2)
          L5_2 = L1_2.ETypicalGameMode
          L5_2 = L3_2 == L5_2
          L6_2 = L2_2[L4_2]
          L6_2 = not L6_2
          L7_2 = print
          L8_2 = bWriteLog
          if L8_2 then
            L8_2 = bWriteLog
            if L8_2 then
              L8_2 = "BRPlayerCharacterBase:CheckAddCheckFallingDistanceComponent:"
            end
          end
          L9_2 = L3_2
          L10_2 = L4_2
          L11_2 = L5_2
          L12_2 = L6_2
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
          L7_2 = L5_2 or L7_2
          if L5_2 then
            L7_2 = L6_2
          end
          return L7_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

L0_1.CheckAddCheckFallingDistanceComponent = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.__super
  L3_2 = L3_2.LuaHandleParachuteStateChanged
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = import
  L4_2 = "EParachuteState"
  L3_2 = L3_2(L4_2)
  L4_2 = Client
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L4_2.CheckParachuteOpenFeature
      if L5_2 then
        L5_2 = L3_2.PS_Opening
        if A2_2 == L5_2 then
          L5_2 = L4_2.CheckParachuteOpenFeature
          L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
          if L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L6_2 = L5_2
            L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
            L5_2(L6_2)
          end
        else
          L5_2 = L3_2.PS_None
          if A2_2 == L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.RecoverParachuteOpenParam
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.RecoverParachuteOpenParam
              L5_2(L6_2)
            end
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.ClearTimerAndState
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.ClearTimerAndState
              L5_2(L6_2)
            end
          end
        end
      end
    end
  end
end

L0_1.LuaHandleParachuteStateChanged = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = printf
  L2_2 = "BRPlayerCharacterBase:OnLanded PlayerKey:%d"
  L3_2 = A0_2.PlayerKey
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.HandleOnLanded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.HandleOnLanded
    L3_2 = -1
    L1_2(L2_2, L3_2)
  end
  L1_2 = Client
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.GetPlayerControllerSafety
    L1_2 = L1_2(L2_2)
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.CheckParachuteOpenFeature
      if L2_2 then
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ClearTimerAndState
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ClearTimerAndState
          L2_2(L3_2)
        end
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ResetCheckShowUI
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ResetCheckShowUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L0_1.OnLanded = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.__super
  L2_2 = L2_2.ReceiveEndPlay
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Client
  if L2_2 then
    L2_2 = L3_1.RemoveCharacter
    L3_2 = A0_2.Object
    L2_2(L3_2)
  end
end

L0_1.ReceiveEndPlay = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = require
  L2_2 = "GameLua.GameCore.Data.GameplayData"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.GetGameState
  L2_2 = L2_2(L3_2)
  L3_2 = import
  L4_2 = "STExtraGameStateBase"
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.IsClassOf
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = import
      L5_2 = "EGameModeType"
      L4_2 = L4_2(L5_2)
      L5_2 = L2_2.GameModeType
      L6_2 = L4_2.EWarGameMode
      L5_2 = L5_2 == L6_2
      return L5_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L0_1.IsWarGameMode = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s BPOnRecycled()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L0_1.BPOnRecycled = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s BPOnRespawned()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L0_1.BPOnRespawned = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s IReusable:ReceiveOnRecycle()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L3_1.RemoveCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L0_1.ReceiveOnRecycle = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s IReusable:ReceiveOnSpawn()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L3_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L0_1.ReceiveOnSpawn = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = Game
  L2_2 = L1_2
  L1_2 = L1_2.IsValid
  L3_2 = A0_2.Object
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = Game
    L2_2 = L1_2
    L1_2 = L1_2.IsValid
    L3_2 = A0_2.Mesh
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = FRotator
      L2_2 = 0
      L3_2 = -90
      L4_2 = 0
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      L2_2 = FVector
      L3_2 = 0
      L4_2 = 0
      L5_2 = 0
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L3_2 = A0_2.Mesh
      L3_2 = L3_2.K2_SetRelativeRotation
      if L3_2 then
        L3_2 = A0_2.Mesh
        L4_2 = L3_2
        L3_2 = L3_2.K2_SetRelativeRotation
        L5_2 = L1_2
        L6_2 = false
        L7_2 = nil
        L8_2 = false
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      end
      L4_2 = A0_2
      L3_2 = A0_2.CacheInitialMeshOffset
      L5_2 = L2_2
      L6_2 = L1_2
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = A0_2.Mesh
      L3_2 = L3_2.RelativeRotation
      L4_2 = A0_2.BaseRotationOffset
      L5_2 = Game
      L6_2 = L5_2
      L5_2 = L5_2.QuatToRotator
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = print
      L7_2 = bWriteLog
      if L7_2 then
        L7_2 = bWriteLog
        if L7_2 then
          L7_2 = string
          L7_2 = L7_2.format
          L8_2 = "%s ResetMeshRelativeLocationAndRotation() Mesh.RelativeRotation: %s %s %s   Pawn.BaseRotationOffset:%s %s %s "
          L9_2 = Game
          L10_2 = L9_2
          L9_2 = L9_2.GetPlainName
          L11_2 = A0_2.Object
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = tostring
          L11_2 = L3_2.Pitch
          L10_2 = L10_2(L11_2)
          L11_2 = tostring
          L12_2 = L3_2.Yaw
          L11_2 = L11_2(L12_2)
          L12_2 = tostring
          L13_2 = L3_2.Roll
          L12_2 = L12_2(L13_2)
          L13_2 = tostring
          L14_2 = L5_2.Pitch
          L13_2 = L13_2(L14_2)
          L14_2 = tostring
          L15_2 = L5_2.Yaw
          L14_2 = L14_2(L15_2)
          L15_2 = tostring
          L16_2 = L5_2.Roll
          L15_2, L16_2 = L15_2(L16_2)
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        end
      end
      L6_2(L7_2)
    end
  end
end

L0_1.ResetMeshRelativeLocationAndRotation = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged11"
  end
  L1_2(L2_2)
  L1_2 = import
  L2_2 = "EMovementMode"
  L1_2 = L1_2(L2_2)
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsValid
  L4_2 = A0_2.STCharacterMovement
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.STCharacterMovement
    L2_2 = L2_2.MovementMode
    L3_2 = L1_2.MOVE_Swimming
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.CheckBaseIsMoveable
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = print
        L3_2 = bWriteLog
        if L3_2 then
          L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged22"
        end
        L2_2(L3_2)
        L2_2 = A0_2.CharacterMovement
        L3_2 = L2_2
        L2_2 = L2_2.SetBase
        L4_2 = nil
        L5_2 = ""
        L6_2 = true
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
    end
  end
  L2_2 = A0_2.Role
  L3_2 = L1_1.ROLE_AutonomousProxy
  if L2_2 == L3_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsValid
    L4_2 = A0_2.STCharacterMovement
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.STCharacterMovement
      L2_2 = L2_2.MovementMode
      L3_2 = L1_2.MOVE_Walking
      if L2_2 == L3_2 then
        L2_2 = UIManager
        L2_2 = L2_2.UI_Config_InGame
        L2_2 = L2_2.ParachuteOpenUI
        if L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChangedNew CloseUI"
          end
          L2_2(L3_2)
          L2_2 = UIManager
          L2_2 = L2_2.CloseUI
          L3_2 = UIManager
          L3_2 = L3_2.UI_Config_InGame
          L3_2 = L3_2.ParachuteOpenUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L0_1.HandleOnMovementModeChangedNew = L5_1

function L5_1(A0_2)
  local L1_2
end

L0_1.BPOnMissPlayerDamageRecord = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = import
  L2_2 = "KismetSystemLibrary"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.IsDedicatedServer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.GetPlayerControllerSafety
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.CharacterAvatarComp2_BP
  L5_2 = slua
  L5_2 = L5_2.isValid
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = require
  L6_2 = "GameLua.Activity.Commercialize.GamePlay.CommerAvatarDataUtil"
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.ChangeVehicleSkinByClothes
  L8_2 = L3_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = import
  L8_2 = "ESTExtraVehicleShapeType"
  L7_2 = L7_2(L8_2)
  if L6_2 then
    L8_2 = import
    L9_2 = "AvatarUtils"
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.GetVehicleShapeBySkinID
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L10_2 = L7_2.VST_Horse
    if L9_2 == L10_2 then
      L10_2 = A0_2
      L9_2 = A0_2.GetPlayerStateSafety
      L9_2 = L9_2(L10_2)
      L10_2 = slua
      L10_2 = L10_2.isValid
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = print
        L11_2 = bWriteLog
        if L11_2 then
          L11_2 = "  BRPlayerCharacterBase:PreAttachedToVehicle. changedVehicleId: "
          L12_2 = tostring
          L13_2 = L6_2
          L12_2 = L12_2(L13_2)
          L11_2 = L11_2 .. L12_2
        end
        L10_2(L11_2)
        L11_2 = L9_2
        L10_2 = L9_2.AddGeneralCount
        L12_2 = 468
        L13_2 = 1
        L14_2 = false
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    end
  end
end

L0_1.PreAttachedToVehicle = L5_1
L5_1 = L0_1.ClientRPC
L6_1 = {}
L6_1.Reliable = true
L7_1 = {}
L8_1 = UEnums
L8_1 = L8_1.EPropertyClass
L8_1 = L8_1.UInt32
L9_1 = UEnums
L9_1 = L9_1.EPropertyClass
L9_1 = L9_1.UInt32
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.Params = L7_1
L5_1.ClientRPC_TriggerHighlightMoment = L6_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = print
  L4_2 = bWriteLog
  if L4_2 then
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "BRPlayerCharacterBase:ClientRPC_TriggerHighlightMoment Type = %d, Param = %s"
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
  end
  L3_2(L4_2)
  L3_2 = EventSystem
  L4_2 = L3_2
  L3_2 = L3_2.postEvent
  L5_2 = EVENTTYPE_INGAME
  L6_2 = EVENTID_INGAME_TRIGGER_HIGHLIGHT_MOMENT
  L7_2 = A1_2
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L0_1.ClientRPC_TriggerHighlightMoment = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.GetControllerSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.GetEnsure
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = import
      L3_2 = "EStateType"
      L2_2 = L2_2(L3_2)
      L4_2 = L1_2
      L3_2 = L1_2.GetCurrentStateType
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.State_ParachuteJump
      if L3_2 ~= L4_2 then
        L4_2 = L1_2
        L3_2 = L1_2.GetCurrentStateType
        L3_2 = L3_2(L4_2)
        L4_2 = L2_2.State_ParachuteOpen
        if L3_2 ~= L4_2 then
          L3_2 = import
          L4_2 = "ESTEPoseState"
          L3_2 = L3_2(L4_2)
          L5_2 = A0_2
          L4_2 = A0_2.SwitchPoseState
          L6_2 = L3_2.Stand
          L7_2 = true
          L8_2 = true
          L9_2 = true
          L10_2 = false
          L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
          L5_2 = L1_2
          L4_2 = L1_2.ReInitParachuteItem
          L4_2(L5_2)
          L5_2 = L1_2
          L4_2 = L1_2.ServerChangeStatePC
          L6_2 = L2_2.State_ParachuteJump
          L4_2(L5_2, L6_2)
        end
      end
      L3_2 = print
      L4_2 = bWriteLog
      if L4_2 then
        L4_2 = "BRPlayerCharacterBase:ParachuteJump over"
      end
      L3_2(L4_2)
    else
      L2_2 = EventSystem
      L3_2 = L2_2
      L2_2 = L2_2.postEvent
      L4_2 = EVENTTYPE_INGAME_NORMAL
      L5_2 = EVENTID_AI_CALL_PARACHUTE_JUMP
      L6_2 = A0_2.Object
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = print
      L3_2 = bWriteLog
      if L3_2 then
        L3_2 = "BRPlayerCharacterBase:ParachuteJump AI JUMP over, Loc="
      end
      L4_2 = tostring
      L6_2 = A0_2
      L5_2 = A0_2.K2_GetActorLocation
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L5_2 = L5_2.ToString
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L0_1.ParachuteJump = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.Object
  if A1_2 ~= L4_2 then
    return
  end
  L4_2 = print
  L5_2 = bWriteLog
  if L5_2 then
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "BRPlayerCharacterBase:OnMovementBaseChangedEvent %s, Base: %s -> %s"
    L7_2 = A1_2
    L8_2 = A3_2
    L9_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.GetMedievalCraneFromBase
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.AddCharacter
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.AddCharacter
      L7_2 = A0_2.Object
      L5_2(L6_2, L7_2)
  end
  else
    L6_2 = A0_2
    L5_2 = A0_2.GetMedievalCraneFromBase
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    if L4_2 then
      L5_2 = L4_2.RemoveCharacter
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.RemoveCharacter
        L7_2 = A0_2.Object
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L0_1.OnMovementBaseChangedEvent = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.GetOwner
    if L2_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L3_2 = A1_2
  L2_2 = A1_2.GetOwner
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.AddCharacter
  if not L3_2 then
    return
  end
  return L2_2
end

L0_1.GetMedievalCraneFromBase = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerStateSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.CanUseFlaregun
  if L2_2 == false then
    L3_2 = A0_2
    L2_2 = A0_2.IsLocallyControlled
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.GetPlayerControllerSafety
      L2_2 = L2_2(L3_2)
      L3_2 = slua
      L3_2 = L3_2.isValid
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.DisplayGameTipWithMsgID
        L5_2 = 48532
        L3_2(L4_2, L5_2)
      end
    end
  end
  L2_2 = L1_2.CanUseFlaregun
  L2_2 = not L2_2
  return L2_2
end

L0_1.CheckForbidFlaregun = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.HandleNearDeathGiveupRescue
  L1_2(L2_2)
end

L0_1.ServerRPC_NearDeathGiveupRescue = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.NearDeatchComponent
  L3_2 = A0_2
  L2_2 = A0_2.IsNearDeath
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.bCanNearDeathGiveup
      if L2_2 == true then
        L3_2 = A0_2
        L2_2 = A0_2.GetPlayerStateSafety
        L2_2 = L2_2(L3_2)
        L3_2 = slua
        L3_2 = L3_2.isValid
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.AddGeneralCount
          L5_2 = 1613
          L6_2 = 1
          L7_2 = false
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
        L4_2 = L1_2
        L3_2 = L1_2.TriggerGotoDieExplictly
        L5_2 = A0_2.Object
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L0_1.HandleNearDeathGiveupRescue = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "  BRPlayerCharacterBase:RPC_Server_GmPlayAction.  actionId: "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L2_2 = import
  L3_2 = "STExtraBlueprintFunctionLibrary"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.IsDevelopment
  L3_2 = L3_2()
  if L3_2 then
    L3_2 = log
    L4_2 = bWriteLog
    if L4_2 then
      L4_2 = "  BRPlayerCharacterBase:RPC_Server_GmPlayAction. IsDevelopment actionId: "
      L5_2 = tostring
      L6_2 = A1_2
      L5_2 = L5_2(L6_2)
      L4_2 = L4_2 .. L5_2
    end
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.MulticastRPC_GmPlayAction
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L0_1.RPC_Server_GmPlayAction = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Client
  if not L2_2 then
    return
  end
  L2_2 = log
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "  BRPlayerCharacterBase:MulticastRPC_GmPlayAction.  actionId: "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.GetPlayEmoteComponent
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = require
  L4_2 = "common.log_filter"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.SetLogTreeEnable
  L5_2 = true
  L4_2(L5_2)
  L4_2 = CDataTable
  L4_2 = L4_2.GetTableData
  L5_2 = "EmoteBPTable"
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.Path
  L6_2 = slua
  L6_2 = L6_2.loadObject
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = slua
  L7_2 = L7_2.Array
  L8_2 = UEnums
  L8_2 = L8_2.EPropertyClass
  L8_2 = L8_2.Struct
  L9_2 = import
  L10_2 = "/Script/CoreUObject.SoftObjectPath"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = L6_2
  L8_2 = L8_2()
  L10_2 = L2_2
  L9_2 = L2_2.OnLoadEmoteAssetBegin
  L11_2 = L8_2
  L12_2 = A1_2
  L13_2 = L7_2
  L14_2 = ""
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = log
  L10_2 = bWriteLog
  if L10_2 then
    L10_2 = "  BRPlayerCharacterBase:MulticastRPC_GmPlayAction. assetsArray:Num(): "
    L11_2 = tostring
    L13_2 = L7_2
    L12_2 = L7_2.Num
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2 = L10_2 .. L11_2
  end
  L9_2(L10_2)
  L9_2 = FuncUtil
  L9_2 = L9_2.LuaArrayToTable
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  L10_2 = require
  L11_2 = "common.asset_util"
  L10_2 = L10_2(L11_2)
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.OnLoadEmoteAssetEnd
    L2_3 = L8_2
    L3_3 = A1_2
    L4_3 = 0
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L12_2 = L10_2.GetAssetsArrayAsyncParallel
  L13_2 = L9_2
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

L0_1.MulticastRPC_GmPlayAction = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "BRPlayerCharacterBase:RPC_Client_SetShouldCheckPassWall "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.ParachuteComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.ParachuteComponent
    L2_2.bServerSyncShouldCheckPassWall = A1_2
  end
end

L0_1.RPC_Client_SetShouldCheckPassWall = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.OnPlayerEnterCarryBoxState
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerNameSafety
  L1_2 = L1_2(L2_2)
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "DeadBoxLog BRPlayerCharacterBase:OnPlayerEnterCarryBoxState Role:%s PlayerKey:%s Name:%s"
    L5_2 = tostring
    L6_2 = A0_2.Role
    L5_2 = L5_2(L6_2)
    L6_2 = tostring
    L7_2 = A0_2.PlayerKey
    L6_2 = L6_2(L7_2)
    L7_2 = tostring
    L8_2 = L1_2
    L7_2, L8_2 = L7_2(L8_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L2_2(L3_2)
  L2_2 = A0_2.CarryDeadBoxFeature
  if L2_2 then
    L2_2 = A0_2.CarryDeadBoxFeature
    L3_2 = L2_2
    L2_2 = L2_2.OnPlayerEnterCarryBoxState
    L2_2(L3_2)
  end
end

L0_1.OnPlayerEnterCarryBoxState = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.Super
  L3_2 = L2_2
  L2_2 = L2_2.OnPlayerLeaveCarryBoxState
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.GetPlayerNameSafety
  L2_2 = L2_2(L3_2)
  L3_2 = print
  L4_2 = bWriteLog
  if L4_2 then
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "DeadBoxLog BRPlayerCharacterBase:OnPlayerLeaveCarryBoxState Role:%s PlayerKey:%s Name:%s bInIsInterrupt:%s"
    L6_2 = tostring
    L7_2 = A0_2.Role
    L6_2 = L6_2(L7_2)
    L7_2 = tostring
    L8_2 = A0_2.PlayerKey
    L7_2 = L7_2(L8_2)
    L8_2 = tostring
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L9_2 = tostring
    L10_2 = A1_2
    L9_2, L10_2 = L9_2(L10_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L3_2(L4_2)
  L3_2 = A0_2.CarryDeadBoxFeature
  if L3_2 then
    L3_2 = A0_2.CarryDeadBoxFeature
    L4_2 = L3_2
    L3_2 = L3_2.OnPlayerLeaveCarryBoxState
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L0_1.OnPlayerLeaveCarryBoxState = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsClassOf
    L4_2 = A1_2
    L5_2 = import
    L6_2 = "/Script/ShadowTrackerExtra.PlayerTombBox"
    L5_2, L6_2 = L5_2(L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L2_2 = A0_2.CarryDeadBoxFeature
      if L2_2 then
        L2_2 = A0_2.CarryDeadBoxFeature
        L3_2 = L2_2
        L2_2 = L2_2.CarryDeadBox
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L0_1.ServerRPC_CarryDeadBox = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.SetAttrValue
  L4_2 = "AreaID"
  L5_2 = A1_2
  L6_2 = -1
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L0_1.SetAreaID = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.floor
  L3_2 = A0_2
  L2_2 = A0_2.GetAttrValue
  L4_2 = "AreaID"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 + 0.5
  return L1_2(L2_2)
end

L0_1.GetAreaID = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:CannotChangeIntoPetSpectator"
  end
  L1_2(L2_2)
  L1_2 = A0_2.bCannotChangeIntoPetSpectator
  return L1_2
end

L0_1.CannotChangeIntoPetSpectator = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "BRPlayerCharacterBase:DoModChangeToBT, PlayerKey=%s"
    L4_2 = tostring
    L5_2 = A0_2.PlayerKey
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.HasState
  L3_2 = L2_1.SpecialSuit
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.TriggerEntrySkillWithID
    L3_2 = 4301101
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = print
    L2_2 = bWriteLog
    if L2_2 then
      L2_2 = string
      L2_2 = L2_2.format
      L3_2 = "BRPlayerCharacterBase:DoModChangeToBT, PlayerKey=%s, HasState(EPawnState.SpecialSuit)"
      L4_2 = tostring
      L5_2 = A0_2.PlayerKey
      L4_2, L5_2 = L4_2(L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2)
    end
    L1_2(L2_2)
  end
end

L0_1.DoModChangeToBT = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteOpening"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteOpening
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
        L1_2 = print
        L2_2 = bWriteLog
        if L2_2 then
          L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteOpening - Formation camera overlaid"
        end
        L1_2(L2_2)
      end
    end
  end
end

L0_1.SwitchCameraToParachuteOpening = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteFalling"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteFalling
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
        L1_2 = print
        L2_2 = bWriteLog
        if L2_2 then
          L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteFalling - Formation camera overlaid"
        end
        L1_2(L2_2)
      end
    end
  end
end

L0_1.SwitchCameraToParachuteFalling = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToNormal"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToNormal
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.OnLandingClearFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.OnLandingClearFormationCamera
      L1_2(L2_2)
    end
  end
end

L0_1.SwitchCameraToNormal = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.HasState
  L5_2 = L2_1.AttachToOther
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetWeaponBySlot
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.GetWeaponID
      L4_2 = L4_2(L5_2)
      L5_2 = L4_1.GetCurrentConfig
      L6_2 = "AttachToOtherConfig"
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.CheckIsWeaponInBlackList
        if L6_2 then
          L6_2 = L5_2.CheckIsWeaponInBlackList
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          if L6_2 then
            L6_2 = print
            L7_2 = bWriteLog
            if L7_2 then
              L7_2 = "BRPlayerCharacterBase:SwitchWeaponCheck not allow switch weapon in AttachToOther, WeaponID: "
              L8_2 = tostring
              L9_2 = L4_2
              L8_2 = L8_2(L9_2)
              L7_2 = L7_2 .. L8_2
            end
            L6_2(L7_2)
            L7_2 = A0_2
            L6_2 = A0_2.GetPlayerControllerSafety
            L6_2 = L6_2(L7_2)
            L7_2 = Client
            if L7_2 then
              L7_2 = slua
              L7_2 = L7_2.isValid
              L8_2 = L6_2
              L7_2 = L7_2(L8_2)
              if L7_2 then
                L7_2 = L6_2.Role
                L8_2 = L1_1.ROLE_AutonomousProxy
                if L7_2 == L8_2 then
                  L8_2 = L6_2
                  L7_2 = L6_2.DisplayGameTipWithMsgID
                  L9_2 = 47306
                  L7_2(L8_2, L9_2)
                end
              end
            end
            L7_2 = false
            return L7_2
          end
        end
      end
    end
  end
  L3_2 = A0_2.Super
  L4_2 = L3_2
  L3_2 = L3_2.SwitchWeaponCheck
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L0_1.SwitchWeaponCheck = L5_1
L5_1 = {}
L6_1 = {}
L5_1.ServerRPC = L6_1
L6_1 = {}
L5_1.ClientRPC = L6_1
L6_1 = {}
L5_1.MulticastRPC = L6_1
L6_1 = L5_1.ServerRPC
L7_1 = {}
L7_1.Reliable = true
L8_1 = {}
L7_1.Params = L8_1
L6_1.ServerRPC_NearDeathGiveupRescue = L7_1
L6_1 = L5_1.ServerRPC
L7_1 = {}
L7_1.Reliable = true
L8_1 = {}
L9_1 = UEnums
L9_1 = L9_1.EPropertyClass
L9_1 = L9_1.Object
L8_1[1] = L9_1
L7_1.Params = L8_1
L6_1.ServerRPC_CarryDeadBox = L7_1
L6_1 = L5_1.ServerRPC
L7_1 = {}
L7_1.Reliable = true
L8_1 = {}
L9_1 = UEnums
L9_1 = L9_1.EPropertyClass
L9_1 = L9_1.Int
L8_1[1] = L9_1
L7_1.Params = L8_1
L6_1.RPC_Server_GmPlayAction = L7_1
L6_1 = L5_1.MulticastRPC
L7_1 = {}
L7_1.Reliable = true
L8_1 = {}
L9_1 = UEnums
L9_1 = L9_1.EPropertyClass
L9_1 = L9_1.Int
L8_1[1] = L9_1
L7_1.Params = L8_1
L6_1.MulticastRPC_GmPlayAction = L7_1
L6_1 = L5_1.ClientRPC
L7_1 = {}
L7_1.Reliable = true
L8_1 = {}
L9_1 = UEnums
L9_1 = L9_1.EPropertyClass
L9_1 = L9_1.Bool
L8_1[1] = L9_1
L7_1.Params = L8_1
L6_1.RPC_Client_SetShouldCheckPassWall = L7_1
L6_1 = import
L7_1 = "ENetRole"
L6_1 = L6_1(L7_1)
L7_1 = import
L8_1 = "EPawnState"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "GameLua.GameCore.Data.GameplayData"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "GameLua.Mod.BaseMod.Common.GamePlayTools"
L9_1 = L9_1(L10_1)

function L10_1(A0_2)
  local L1_2
end

L5_1.ctor = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.__super
  L1_2 = L1_2._PostConstruct
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.InitAddSpecialMoveInfo
  L1_2(L2_2)
  A0_2.bCanNearDeathGiveup = true
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:_PostConstruct bCanNearDeathGiveup true"
  end
  L1_2(L2_2)
end

L5_1._PostConstruct = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.__super
  L1_2 = L1_2.ReceiveBeginPlay
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddControlEvent
  L3_2 = A0_2
  L4_2 = "MovementModeChangedDelegate"
  L5_2 = A0_2.HandleOnMovementModeChangedNew
  L6_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.HasAuthority
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.CheckAddCheckFallingDistanceComponent
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = import
      L2_2 = "CheckFallingDistanceComponent"
      L1_2 = L1_2(L2_2)
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = slua
        L2_2 = L2_2.isValid
        L4_2 = A0_2
        L3_2 = A0_2.GetComponentByClass
        L5_2 = L1_2
        L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
        L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
        if not L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:ReceiveBeginPlay Add CheckFallingDistanceComponent"
          end
          L2_2(L3_2)
          L2_2 = Game
          L3_2 = L2_2
          L2_2 = L2_2.AddComponent
          L4_2 = L1_2
          L5_2 = A0_2
          L6_2 = "CheckFallingDistanceComponent"
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
      end
    end
  end
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2.bPositiveBlowUp = true
  end
  L1_2 = A0_2.Role
  L2_2 = L6_1.ROLE_AutonomousProxy
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateDisabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateEnabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEventConditionOnly
    L3_2 = A0_2
    L4_2 = "OnAttrChangeEventDelegate"
    L5_2 = {}
    L6_2 = {}
    L7_2 = "bCanSelfRescue"
    L6_2[1] = L7_2
    L5_2.AttrName = L6_2
    L6_2 = A0_2.CharacterAttrChangeEvent
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = Client
  if L1_2 then
    L1_2 = printf
    L2_2 = bWriteLog
    if L2_2 then
      L2_2 = "BRPlayerCharacterBase:ReceiveBeginPlay, PlayerKey:%u "
    end
    L3_2 = A0_2.PlayerKey
    L1_2(L2_2, L3_2)
    L1_2 = L8_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnAttachedToVehicle"
    L5_2 = A0_2.HandleOnAttachedToVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnDetachedFromVehicle"
    L5_2 = A0_2.HandleOnDetachedFromVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.AddCommonEventWithConditions
    L3_2 = EVENTTYPE_INGAME_NORMAL
    L4_2 = EVENTID_GAME_MODE_STATE_CHANGE
    L5_2 = {}
    L5_2[1] = "FinishedState"
    L6_2 = A0_2.HandleFinishedState
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L5_1.ReceiveBeginPlay = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "BRPlayerCharacterBase:HandleOnAttachedToVehicle"
    L5_2 = Game
    L6_2 = L5_2
    L5_2 = L5_2.GetObjName
    L7_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L2_2(L3_2)
  L2_2 = A0_2.Role
  L3_2 = L6_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 5
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.UpdatePlayerAttachToVehicle
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 3
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.FixMeshContainerOffsetIfNeeded
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nFixMeshContainerTimer = L2_2
  end
end

L5_1.HandleOnAttachedToVehicle = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "BRPlayerCharacterBase:HandleOnDetachedFromVehicle"
  end
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.Role
  L3_2 = L6_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L5_1.HandleOnDetachedFromVehicle = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.CapsuleComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A0_2.Mesh
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = A0_2.MeshContainer
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_33
      end
    end
  end
  do return end
  ::lbl_33::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if not L2_2 then
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L2_2 = import
  L3_2 = "ESTEPoseState"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.PoseState
  L4_2 = L2_2.Stand
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.CapsuleComponent
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.Mesh
  L6_2 = L5_2
  L5_2 = L5_2.GetRelativeTransform
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.GetLocation
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.MeshContainer
  L7_2 = L6_2
  L6_2 = L6_2.GetRelativeTransform
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.GetLocation
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.Z
  L7_2 = A0_2.CapsuleComponent
  L8_2 = L7_2
  L7_2 = L7_2.GetScaledCapsuleRadius
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.CapsuleComponent
  L9_2 = L8_2
  L8_2 = L8_2.GetScaledCapsuleHalfHeight
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.StandHalfHeight
  L9_2 = -1 * L9_2
  L10_2 = A0_2.StandRadius
  L11_2 = A0_2.StandHalfHeight
  L12_2 = FVector
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = FVector
  L14_2 = 0
  L15_2 = 0
  L16_2 = A0_2.StandHalfHeight
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = 1.0
  L16_2 = L4_2
  L15_2 = L4_2.Equals
  L17_2 = L13_2
  L18_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L17_2 = L5_2
  L16_2 = L5_2.Equals
  L18_2 = L12_2
  L19_2 = L14_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = math
  L17_2 = L17_2.abs
  L18_2 = L6_2 - L9_2
  L17_2 = L17_2(L18_2)
  L17_2 = L14_2 > L17_2
  L18_2 = math
  L18_2 = L18_2.abs
  L19_2 = L7_2 - L10_2
  L18_2 = L18_2(L19_2)
  L18_2 = L14_2 > L18_2
  L19_2 = math
  L19_2 = L19_2.abs
  L20_2 = L8_2 - L11_2
  L19_2 = L19_2(L20_2)
  L19_2 = L14_2 > L19_2
  L20_2 = L3_2 or L20_2
  L20_2 = L15_2 or L20_2
  L20_2 = L16_2 or L20_2
  L20_2 = L17_2 or L20_2
  L20_2 = L18_2 or L20_2
  if L3_2 and L15_2 and L16_2 and L17_2 and L18_2 then
    L20_2 = L19_2
  end
  if not L20_2 then
    L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
    L21_2 = L21_2 + 1
    A0_2.nUpdatePlayerAttachToVehicleCount = L21_2
  else
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L21_2 = print
  L22_2 = bWriteLog
  if L22_2 then
    L22_2 = string
    L22_2 = L22_2.format
    L23_2 = "BRPlayerCharacterBase:UpdatePlayerAttachToVehicle PlayerKey:%s. bAllCorrect=%s Check Result:%d %d %d %d %d %d, Count:%d"
    L24_2 = tostring
    L25_2 = A0_2.PlayerKey
    L24_2 = L24_2(L25_2)
    L25_2 = tostring
    L26_2 = L20_2
    L25_2 = L25_2(L26_2)
    if L3_2 then
      L26_2 = 1
      if L26_2 then
        goto lbl_167
      end
    end
    L26_2 = 0
    ::lbl_167::
    if L15_2 then
      L27_2 = 1
      if L27_2 then
        goto lbl_173
      end
    end
    L27_2 = 0
    ::lbl_173::
    if L16_2 then
      L28_2 = 1
      if L28_2 then
        goto lbl_179
      end
    end
    L28_2 = 0
    ::lbl_179::
    if L17_2 then
      L29_2 = 1
      if L29_2 then
        goto lbl_185
      end
    end
    L29_2 = 0
    ::lbl_185::
    if L18_2 then
      L30_2 = 1
      if L30_2 then
        goto lbl_191
      end
    end
    L30_2 = 0
    ::lbl_191::
    if L19_2 then
      L31_2 = 1
      if L31_2 then
        goto lbl_197
      end
    end
    L31_2 = 0
    ::lbl_197::
    L32_2 = A0_2.nUpdatePlayerAttachToVehicleCount
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
  end
  L21_2(L22_2)
  L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if 3 <= L21_2 and not L20_2 then
    L21_2 = require
    L22_2 = "GameLua.GameCore.Data.GameplayData"
    L21_2 = L21_2(L22_2)
    L22_2 = L21_2.GetPlayerController
    L22_2 = L22_2()
    L23_2 = L22_2.ReportCrashKitFeature
    if L23_2 then
      L23_2 = L22_2.ReportCrashKitFeature
      L23_2 = L23_2.ReportCharacterAttachedOnVehicleException
      if L23_2 then
        L23_2 = string
        L23_2 = L23_2.format
        L24_2 = "VehicleShapeType:%s PlayerKey:%s. Check Result:%d %d %d %d %d %d. Capsule.RelativeLoc:%s Capsule.Radius:%s Capsule.HalfHeight:%s Mesh.RelativeLoc:%s MeshContainer.RelativeLocZ:%s"
        L25_2 = tostring
        L26_2 = A1_2.VehicleShapeType
        L25_2 = L25_2(L26_2)
        L26_2 = tostring
        L27_2 = A0_2.PlayerKey
        L26_2 = L26_2(L27_2)
        if L3_2 then
          L27_2 = 1
          if L27_2 then
            goto lbl_232
          end
        end
        L27_2 = 0
        ::lbl_232::
        if L15_2 then
          L28_2 = 1
          if L28_2 then
            goto lbl_238
          end
        end
        L28_2 = 0
        ::lbl_238::
        if L16_2 then
          L29_2 = 1
          if L29_2 then
            goto lbl_244
          end
        end
        L29_2 = 0
        ::lbl_244::
        if L17_2 then
          L30_2 = 1
          if L30_2 then
            goto lbl_250
          end
        end
        L30_2 = 0
        ::lbl_250::
        if L18_2 then
          L31_2 = 1
          if L31_2 then
            goto lbl_256
          end
        end
        L31_2 = 0
        ::lbl_256::
        if L19_2 then
          L32_2 = 1
          if L32_2 then
            goto lbl_262
          end
        end
        L32_2 = 0
        ::lbl_262::
        L34_2 = L4_2
        L33_2 = L4_2.ToString
        L33_2 = L33_2(L34_2)
        L34_2 = tostring
        L35_2 = L7_2
        L34_2 = L34_2(L35_2)
        L35_2 = tostring
        L36_2 = L8_2
        L35_2 = L35_2(L36_2)
        L37_2 = L5_2
        L36_2 = L5_2.ToString
        L36_2 = L36_2(L37_2)
        L37_2 = tostring
        L38_2 = L6_2
        L37_2, L38_2 = L37_2(L38_2)
        L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2)
        L24_2 = L22_2.ReportCrashKitFeature
        L25_2 = L24_2
        L24_2 = L24_2.ReportCharacterAttachedOnVehicleException
        L26_2 = L23_2
        L24_2(L25_2, L26_2)
      end
    end
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L5_1.UpdatePlayerAttachToVehicle = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.MeshContainer
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = 1.0
  L3_2 = A0_2.StandHalfHeight
  L3_2 = -1 * L3_2
  L4_2 = A0_2.MeshContainer
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.Z
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = L4_2 - L3_2
  L5_2 = L5_2(L6_2)
  if L2_2 <= L5_2 then
    L5_2 = print
    L6_2 = bWriteLog
    if L6_2 then
      L6_2 = string
      L6_2 = L6_2.format
      L7_2 = "BRPlayerCharacterBase:FixMeshContainerOffsetIfNeeded PlayerKey:%s. SetMeshContainerOffsetZ from:%s to:%s"
      L8_2 = tostring
      L9_2 = A0_2.PlayerKey
      L8_2 = L8_2(L9_2)
      L9_2 = tostring
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L10_2 = tostring
      L11_2 = L3_2
      L10_2, L11_2 = L10_2(L11_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.SetMeshContainerOffsetZ
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  end
end

L5_1.FixMeshContainerOffsetIfNeeded = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
    L1_2(L2_2, L3_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = nil
  end
  L1_2 = A0_2.nFixMeshContainerTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nFixMeshContainerTimer
    L1_2(L2_2, L3_2)
    A0_2.nFixMeshContainerTimer = nil
  end
end

L5_1.ClearAttachToVehicleTimer = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L5_1.__super
  L4_2 = L4_2.CharacterAttrChangeEvent
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.Object
  if L4_2 ~= A1_2 then
    return
  end
  L4_2 = A0_2.Role
  L5_2 = L6_1.ROLE_AutonomousProxy
  if L4_2 == L5_2 and A2_2 == "bCanSelfRescue" then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.BroadcastUIMessage
      L7_2 = "UIMsg_CanSelfRescue"
      L8_2 = 0
      L9_2 = ""
      L10_2 = ""
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L5_1.CharacterAttrChangeEvent = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = print
  L3_2 = "BRPlayerCharacterBase:OnPawnStateChange:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = import
  L3_2 = "EPawnState"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.SwitchPP
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetPlayerControllerSafety
    L3_2 = L3_2(L4_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.BroadcastUIMessage
      L6_2 = "UIMsg_FPPModeChange"
      L7_2 = 0
      L8_2 = ""
      L9_2 = ""
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L5_1.OnPawnStateChange = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:HandleFinishedState"
  end
  L3_2 = A0_2.STCharacterMovement
  L1_2(L2_2, L3_2)
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2 = L1_2.SetDynamicSimpleQueryConfig
    if L1_2 then
      L1_2 = A0_2.STCharacterMovement
      L2_2 = L1_2
      L1_2 = L1_2.SetDynamicSimpleQueryConfig
      L3_2 = false
      L1_2(L2_2, L3_2)
    end
  end
end

L5_1.HandleFinishedState = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = CGameMode
  if L1_2 then
    L1_2 = CGameMode
    L1_2 = L1_2.GameModeType
    if L1_2 then
      L1_2 = CGameState
      if L1_2 then
        L1_2 = CGameState
        L1_2 = L1_2.GameModeID
        if L1_2 then
          L1_2 = import
          L2_2 = "EGameModeType"
          L1_2 = L1_2(L2_2)
          L2_2 = require
          L3_2 = "GameLua.Mod.BaseMod.GamePlay.Config.MatchModeIdsConfig"
          L2_2 = L2_2(L3_2)
          L3_2 = CGameMode
          L3_2 = L3_2.GameModeType
          L4_2 = tonumber
          L5_2 = CGameState
          L5_2 = L5_2.GameModeID
          L4_2 = L4_2(L5_2)
          L5_2 = L1_2.ETypicalGameMode
          L5_2 = L3_2 == L5_2
          L6_2 = L2_2[L4_2]
          L6_2 = not L6_2
          L7_2 = print
          L8_2 = bWriteLog
          if L8_2 then
            L8_2 = bWriteLog
            if L8_2 then
              L8_2 = "BRPlayerCharacterBase:CheckAddCheckFallingDistanceComponent:"
            end
          end
          L9_2 = L3_2
          L10_2 = L4_2
          L11_2 = L5_2
          L12_2 = L6_2
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
          L7_2 = L5_2 or L7_2
          if L5_2 then
            L7_2 = L6_2
          end
          return L7_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

L5_1.CheckAddCheckFallingDistanceComponent = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.__super
  L3_2 = L3_2.LuaHandleParachuteStateChanged
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = import
  L4_2 = "EParachuteState"
  L3_2 = L3_2(L4_2)
  L4_2 = Client
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L4_2.CheckParachuteOpenFeature
      if L5_2 then
        L5_2 = L3_2.PS_Opening
        if A2_2 == L5_2 then
          L5_2 = L4_2.CheckParachuteOpenFeature
          L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
          if L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L6_2 = L5_2
            L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
            L5_2(L6_2)
          end
        else
          L5_2 = L3_2.PS_None
          if A2_2 == L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.RecoverParachuteOpenParam
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.RecoverParachuteOpenParam
              L5_2(L6_2)
            end
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.ClearTimerAndState
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.ClearTimerAndState
              L5_2(L6_2)
            end
          end
        end
      end
    end
  end
end

L5_1.LuaHandleParachuteStateChanged = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = printf
  L2_2 = "BRPlayerCharacterBase:OnLanded PlayerKey:%d"
  L3_2 = A0_2.PlayerKey
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.HandleOnLanded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.HandleOnLanded
    L3_2 = -1
    L1_2(L2_2, L3_2)
  end
  L1_2 = Client
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.GetPlayerControllerSafety
    L1_2 = L1_2(L2_2)
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.CheckParachuteOpenFeature
      if L2_2 then
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ClearTimerAndState
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ClearTimerAndState
          L2_2(L3_2)
        end
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ResetCheckShowUI
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ResetCheckShowUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L5_1.OnLanded = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.__super
  L2_2 = L2_2.ReceiveEndPlay
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Client
  if L2_2 then
    L2_2 = L8_1.RemoveCharacter
    L3_2 = A0_2.Object
    L2_2(L3_2)
  end
end

L5_1.ReceiveEndPlay = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = require
  L2_2 = "GameLua.GameCore.Data.GameplayData"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.GetGameState
  L2_2 = L2_2(L3_2)
  L3_2 = import
  L4_2 = "STExtraGameStateBase"
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.IsClassOf
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = import
      L5_2 = "EGameModeType"
      L4_2 = L4_2(L5_2)
      L5_2 = L2_2.GameModeType
      L6_2 = L4_2.EWarGameMode
      L5_2 = L5_2 == L6_2
      return L5_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L5_1.IsWarGameMode = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s BPOnRecycled()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L5_1.BPOnRecycled = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s BPOnRespawned()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L5_1.BPOnRespawned = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s IReusable:ReceiveOnRecycle()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L8_1.RemoveCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L5_1.ReceiveOnRecycle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "%s IReusable:ReceiveOnSpawn()"
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.GetPlainName
    L6_2 = A0_2.Object
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L1_2(L2_2)
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L8_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L5_1.ReceiveOnSpawn = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = Game
  L2_2 = L1_2
  L1_2 = L1_2.IsValid
  L3_2 = A0_2.Object
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = Game
    L2_2 = L1_2
    L1_2 = L1_2.IsValid
    L3_2 = A0_2.Mesh
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = FRotator
      L2_2 = 0
      L3_2 = -90
      L4_2 = 0
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      L2_2 = FVector
      L3_2 = 0
      L4_2 = 0
      L5_2 = 0
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L3_2 = A0_2.Mesh
      L3_2 = L3_2.K2_SetRelativeRotation
      if L3_2 then
        L3_2 = A0_2.Mesh
        L4_2 = L3_2
        L3_2 = L3_2.K2_SetRelativeRotation
        L5_2 = L1_2
        L6_2 = false
        L7_2 = nil
        L8_2 = false
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      end
      L4_2 = A0_2
      L3_2 = A0_2.CacheInitialMeshOffset
      L5_2 = L2_2
      L6_2 = L1_2
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = A0_2.Mesh
      L3_2 = L3_2.RelativeRotation
      L4_2 = A0_2.BaseRotationOffset
      L5_2 = Game
      L6_2 = L5_2
      L5_2 = L5_2.QuatToRotator
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = print
      L7_2 = bWriteLog
      if L7_2 then
        L7_2 = bWriteLog
        if L7_2 then
          L7_2 = string
          L7_2 = L7_2.format
          L8_2 = "%s ResetMeshRelativeLocationAndRotation() Mesh.RelativeRotation: %s %s %s   Pawn.BaseRotationOffset:%s %s %s "
          L9_2 = Game
          L10_2 = L9_2
          L9_2 = L9_2.GetPlainName
          L11_2 = A0_2.Object
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = tostring
          L11_2 = L3_2.Pitch
          L10_2 = L10_2(L11_2)
          L11_2 = tostring
          L12_2 = L3_2.Yaw
          L11_2 = L11_2(L12_2)
          L12_2 = tostring
          L13_2 = L3_2.Roll
          L12_2 = L12_2(L13_2)
          L13_2 = tostring
          L14_2 = L5_2.Pitch
          L13_2 = L13_2(L14_2)
          L14_2 = tostring
          L15_2 = L5_2.Yaw
          L14_2 = L14_2(L15_2)
          L15_2 = tostring
          L16_2 = L5_2.Roll
          L15_2, L16_2 = L15_2(L16_2)
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        end
      end
      L6_2(L7_2)
    end
  end
end

L5_1.ResetMeshRelativeLocationAndRotation = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged11"
  end
  L1_2(L2_2)
  L1_2 = import
  L2_2 = "EMovementMode"
  L1_2 = L1_2(L2_2)
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsValid
  L4_2 = A0_2.STCharacterMovement
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.STCharacterMovement
    L2_2 = L2_2.MovementMode
    L3_2 = L1_2.MOVE_Swimming
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.CheckBaseIsMoveable
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = print
        L3_2 = bWriteLog
        if L3_2 then
          L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged22"
        end
        L2_2(L3_2)
        L2_2 = A0_2.CharacterMovement
        L3_2 = L2_2
        L2_2 = L2_2.SetBase
        L4_2 = nil
        L5_2 = ""
        L6_2 = true
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
    end
  end
  L2_2 = A0_2.Role
  L3_2 = L6_1.ROLE_AutonomousProxy
  if L2_2 == L3_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsValid
    L4_2 = A0_2.STCharacterMovement
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.STCharacterMovement
      L2_2 = L2_2.MovementMode
      L3_2 = L1_2.MOVE_Walking
      if L2_2 == L3_2 then
        L2_2 = UIManager
        L2_2 = L2_2.UI_Config_InGame
        L2_2 = L2_2.ParachuteOpenUI
        if L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChangedNew CloseUI"
          end
          L2_2(L3_2)
          L2_2 = UIManager
          L2_2 = L2_2.CloseUI
          L3_2 = UIManager
          L3_2 = L3_2.UI_Config_InGame
          L3_2 = L3_2.ParachuteOpenUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L5_1.HandleOnMovementModeChangedNew = L10_1

function L10_1(A0_2)
  local L1_2
end

L5_1.BPOnMissPlayerDamageRecord = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = import
  L2_2 = "KismetSystemLibrary"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.IsDedicatedServer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.GetPlayerControllerSafety
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.CharacterAvatarComp2_BP
  L5_2 = slua
  L5_2 = L5_2.isValid
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = require
  L6_2 = "GameLua.Activity.Commercialize.GamePlay.CommerAvatarDataUtil"
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.ChangeVehicleSkinByClothes
  L8_2 = L3_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = import
  L8_2 = "ESTExtraVehicleShapeType"
  L7_2 = L7_2(L8_2)
  if L6_2 then
    L8_2 = import
    L9_2 = "AvatarUtils"
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.GetVehicleShapeBySkinID
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L10_2 = L7_2.VST_Horse
    if L9_2 == L10_2 then
      L10_2 = A0_2
      L9_2 = A0_2.GetPlayerStateSafety
      L9_2 = L9_2(L10_2)
      L10_2 = slua
      L10_2 = L10_2.isValid
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = print
        L11_2 = bWriteLog
        if L11_2 then
          L11_2 = "  BRPlayerCharacterBase:PreAttachedToVehicle. changedVehicleId: "
          L12_2 = tostring
          L13_2 = L6_2
          L12_2 = L12_2(L13_2)
          L11_2 = L11_2 .. L12_2
        end
        L10_2(L11_2)
        L11_2 = L9_2
        L10_2 = L9_2.AddGeneralCount
        L12_2 = 468
        L13_2 = 1
        L14_2 = false
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    end
  end
end

L5_1.PreAttachedToVehicle = L10_1
L10_1 = L5_1.ClientRPC
L11_1 = {}
L11_1.Reliable = true
L12_1 = {}
L13_1 = UEnums
L13_1 = L13_1.EPropertyClass
L13_1 = L13_1.UInt32
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.UInt32
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.Params = L12_1
L10_1.ClientRPC_TriggerHighlightMoment = L11_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = print
  L4_2 = bWriteLog
  if L4_2 then
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "BRPlayerCharacterBase:ClientRPC_TriggerHighlightMoment Type = %d, Param = %s"
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
  end
  L3_2(L4_2)
  L3_2 = EventSystem
  L4_2 = L3_2
  L3_2 = L3_2.postEvent
  L5_2 = EVENTTYPE_INGAME
  L6_2 = EVENTID_INGAME_TRIGGER_HIGHLIGHT_MOMENT
  L7_2 = A1_2
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L5_1.ClientRPC_TriggerHighlightMoment = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.GetControllerSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.GetEnsure
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = import
      L3_2 = "EStateType"
      L2_2 = L2_2(L3_2)
      L4_2 = L1_2
      L3_2 = L1_2.GetCurrentStateType
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.State_ParachuteJump
      if L3_2 ~= L4_2 then
        L4_2 = L1_2
        L3_2 = L1_2.GetCurrentStateType
        L3_2 = L3_2(L4_2)
        L4_2 = L2_2.State_ParachuteOpen
        if L3_2 ~= L4_2 then
          L3_2 = import
          L4_2 = "ESTEPoseState"
          L3_2 = L3_2(L4_2)
          L5_2 = A0_2
          L4_2 = A0_2.SwitchPoseState
          L6_2 = L3_2.Stand
          L7_2 = true
          L8_2 = true
          L9_2 = true
          L10_2 = false
          L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
          L5_2 = L1_2
          L4_2 = L1_2.ReInitParachuteItem
          L4_2(L5_2)
          L5_2 = L1_2
          L4_2 = L1_2.ServerChangeStatePC
          L6_2 = L2_2.State_ParachuteJump
          L4_2(L5_2, L6_2)
        end
      end
      L3_2 = print
      L4_2 = bWriteLog
      if L4_2 then
        L4_2 = "BRPlayerCharacterBase:ParachuteJump over"
      end
      L3_2(L4_2)
    else
      L2_2 = EventSystem
      L3_2 = L2_2
      L2_2 = L2_2.postEvent
      L4_2 = EVENTTYPE_INGAME_NORMAL
      L5_2 = EVENTID_AI_CALL_PARACHUTE_JUMP
      L6_2 = A0_2.Object
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = print
      L3_2 = bWriteLog
      if L3_2 then
        L3_2 = "BRPlayerCharacterBase:ParachuteJump AI JUMP over, Loc="
      end
      L4_2 = tostring
      L6_2 = A0_2
      L5_2 = A0_2.K2_GetActorLocation
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L5_2 = L5_2.ToString
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L5_1.ParachuteJump = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.Object
  if A1_2 ~= L4_2 then
    return
  end
  L4_2 = print
  L5_2 = bWriteLog
  if L5_2 then
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "BRPlayerCharacterBase:OnMovementBaseChangedEvent %s, Base: %s -> %s"
    L7_2 = A1_2
    L8_2 = A3_2
    L9_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.GetMedievalCraneFromBase
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.AddCharacter
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.AddCharacter
      L7_2 = A0_2.Object
      L5_2(L6_2, L7_2)
  end
  else
    L6_2 = A0_2
    L5_2 = A0_2.GetMedievalCraneFromBase
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    if L4_2 then
      L5_2 = L4_2.RemoveCharacter
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.RemoveCharacter
        L7_2 = A0_2.Object
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L5_1.OnMovementBaseChangedEvent = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.GetOwner
    if L2_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L3_2 = A1_2
  L2_2 = A1_2.GetOwner
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.AddCharacter
  if not L3_2 then
    return
  end
  return L2_2
end

L5_1.GetMedievalCraneFromBase = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerStateSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.CanUseFlaregun
  if L2_2 == false then
    L3_2 = A0_2
    L2_2 = A0_2.IsLocallyControlled
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.GetPlayerControllerSafety
      L2_2 = L2_2(L3_2)
      L3_2 = slua
      L3_2 = L3_2.isValid
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.DisplayGameTipWithMsgID
        L5_2 = 48532
        L3_2(L4_2, L5_2)
      end
    end
  end
  L2_2 = L1_2.CanUseFlaregun
  L2_2 = not L2_2
  return L2_2
end

L5_1.CheckForbidFlaregun = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.HandleNearDeathGiveupRescue
  L1_2(L2_2)
end

L5_1.ServerRPC_NearDeathGiveupRescue = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.NearDeatchComponent
  L3_2 = A0_2
  L2_2 = A0_2.IsNearDeath
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.bCanNearDeathGiveup
      if L2_2 == true then
        L3_2 = A0_2
        L2_2 = A0_2.GetPlayerStateSafety
        L2_2 = L2_2(L3_2)
        L3_2 = slua
        L3_2 = L3_2.isValid
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.AddGeneralCount
          L5_2 = 1613
          L6_2 = 1
          L7_2 = false
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
        L4_2 = L1_2
        L3_2 = L1_2.TriggerGotoDieExplictly
        L5_2 = A0_2.Object
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L5_1.HandleNearDeathGiveupRescue = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "  BRPlayerCharacterBase:RPC_Server_GmPlayAction.  actionId: "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L2_2 = import
  L3_2 = "STExtraBlueprintFunctionLibrary"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.IsDevelopment
  L3_2 = L3_2()
  if L3_2 then
    L3_2 = log
    L4_2 = bWriteLog
    if L4_2 then
      L4_2 = "  BRPlayerCharacterBase:RPC_Server_GmPlayAction. IsDevelopment actionId: "
      L5_2 = tostring
      L6_2 = A1_2
      L5_2 = L5_2(L6_2)
      L4_2 = L4_2 .. L5_2
    end
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.MulticastRPC_GmPlayAction
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L5_1.RPC_Server_GmPlayAction = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Client
  if not L2_2 then
    return
  end
  L2_2 = log
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "  BRPlayerCharacterBase:MulticastRPC_GmPlayAction.  actionId: "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.GetPlayEmoteComponent
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = require
  L4_2 = "common.log_filter"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.SetLogTreeEnable
  L5_2 = true
  L4_2(L5_2)
  L4_2 = CDataTable
  L4_2 = L4_2.GetTableData
  L5_2 = "EmoteBPTable"
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.Path
  L6_2 = slua
  L6_2 = L6_2.loadObject
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = slua
  L7_2 = L7_2.Array
  L8_2 = UEnums
  L8_2 = L8_2.EPropertyClass
  L8_2 = L8_2.Struct
  L9_2 = import
  L10_2 = "/Script/CoreUObject.SoftObjectPath"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = L6_2
  L8_2 = L8_2()
  L10_2 = L2_2
  L9_2 = L2_2.OnLoadEmoteAssetBegin
  L11_2 = L8_2
  L12_2 = A1_2
  L13_2 = L7_2
  L14_2 = ""
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = log
  L10_2 = bWriteLog
  if L10_2 then
    L10_2 = "  BRPlayerCharacterBase:MulticastRPC_GmPlayAction. assetsArray:Num(): "
    L11_2 = tostring
    L13_2 = L7_2
    L12_2 = L7_2.Num
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2 = L10_2 .. L11_2
  end
  L9_2(L10_2)
  L9_2 = FuncUtil
  L9_2 = L9_2.LuaArrayToTable
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  L10_2 = require
  L11_2 = "common.asset_util"
  L10_2 = L10_2(L11_2)
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.OnLoadEmoteAssetEnd
    L2_3 = L8_2
    L3_3 = A1_2
    L4_3 = 0
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L12_2 = L10_2.GetAssetsArrayAsyncParallel
  L13_2 = L9_2
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

L5_1.MulticastRPC_GmPlayAction = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "BRPlayerCharacterBase:RPC_Client_SetShouldCheckPassWall "
    L4_2 = tostring
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 .. L4_2
  end
  L2_2(L3_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.ParachuteComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.ParachuteComponent
    L2_2.bServerSyncShouldCheckPassWall = A1_2
  end
end

L5_1.RPC_Client_SetShouldCheckPassWall = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.OnPlayerEnterCarryBoxState
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerNameSafety
  L1_2 = L1_2(L2_2)
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "DeadBoxLog BRPlayerCharacterBase:OnPlayerEnterCarryBoxState Role:%s PlayerKey:%s Name:%s"
    L5_2 = tostring
    L6_2 = A0_2.Role
    L5_2 = L5_2(L6_2)
    L6_2 = tostring
    L7_2 = A0_2.PlayerKey
    L6_2 = L6_2(L7_2)
    L7_2 = tostring
    L8_2 = L1_2
    L7_2, L8_2 = L7_2(L8_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L2_2(L3_2)
  L2_2 = A0_2.CarryDeadBoxFeature
  if L2_2 then
    L2_2 = A0_2.CarryDeadBoxFeature
    L3_2 = L2_2
    L2_2 = L2_2.OnPlayerEnterCarryBoxState
    L2_2(L3_2)
  end
end

L5_1.OnPlayerEnterCarryBoxState = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.Super
  L3_2 = L2_2
  L2_2 = L2_2.OnPlayerLeaveCarryBoxState
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.GetPlayerNameSafety
  L2_2 = L2_2(L3_2)
  L3_2 = print
  L4_2 = bWriteLog
  if L4_2 then
    L4_2 = string
    L4_2 = L4_2.format
    L5_2 = "DeadBoxLog BRPlayerCharacterBase:OnPlayerLeaveCarryBoxState Role:%s PlayerKey:%s Name:%s bInIsInterrupt:%s"
    L6_2 = tostring
    L7_2 = A0_2.Role
    L6_2 = L6_2(L7_2)
    L7_2 = tostring
    L8_2 = A0_2.PlayerKey
    L7_2 = L7_2(L8_2)
    L8_2 = tostring
    L9_2 = L2_2
    L8_2 = L8_2(L9_2)
    L9_2 = tostring
    L10_2 = A1_2
    L9_2, L10_2 = L9_2(L10_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L3_2(L4_2)
  L3_2 = A0_2.CarryDeadBoxFeature
  if L3_2 then
    L3_2 = A0_2.CarryDeadBoxFeature
    L4_2 = L3_2
    L3_2 = L3_2.OnPlayerLeaveCarryBoxState
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L5_1.OnPlayerLeaveCarryBoxState = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsClassOf
    L4_2 = A1_2
    L5_2 = import
    L6_2 = "/Script/ShadowTrackerExtra.PlayerTombBox"
    L5_2, L6_2 = L5_2(L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L2_2 = A0_2.CarryDeadBoxFeature
      if L2_2 then
        L2_2 = A0_2.CarryDeadBoxFeature
        L3_2 = L2_2
        L2_2 = L2_2.CarryDeadBox
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L5_1.ServerRPC_CarryDeadBox = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.SetAttrValue
  L4_2 = "AreaID"
  L5_2 = A1_2
  L6_2 = -1
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L5_1.SetAreaID = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.floor
  L3_2 = A0_2
  L2_2 = A0_2.GetAttrValue
  L4_2 = "AreaID"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 + 0.5
  return L1_2(L2_2)
end

L5_1.GetAreaID = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:CannotChangeIntoPetSpectator"
  end
  L1_2(L2_2)
  L1_2 = A0_2.bCannotChangeIntoPetSpectator
  return L1_2
end

L5_1.CannotChangeIntoPetSpectator = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "BRPlayerCharacterBase:DoModChangeToBT, PlayerKey=%s"
    L4_2 = tostring
    L5_2 = A0_2.PlayerKey
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.HasState
  L3_2 = L7_1.SpecialSuit
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.TriggerEntrySkillWithID
    L3_2 = 4301101
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = print
    L2_2 = bWriteLog
    if L2_2 then
      L2_2 = string
      L2_2 = L2_2.format
      L3_2 = "BRPlayerCharacterBase:DoModChangeToBT, PlayerKey=%s, HasState(EPawnState.SpecialSuit)"
      L4_2 = tostring
      L5_2 = A0_2.PlayerKey
      L4_2, L5_2 = L4_2(L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2)
    end
    L1_2(L2_2)
  end
end

L5_1.DoModChangeToBT = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteOpening"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteOpening
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
        L1_2 = print
        L2_2 = bWriteLog
        if L2_2 then
          L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteOpening - Formation camera overlaid"
        end
        L1_2(L2_2)
      end
    end
  end
end

L5_1.SwitchCameraToParachuteOpening = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteFalling"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteFalling
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
        L1_2 = print
        L2_2 = bWriteLog
        if L2_2 then
          L2_2 = "BRPlayerCharacterBase:SwitchCameraToParachuteFalling - Formation camera overlaid"
        end
        L1_2(L2_2)
      end
    end
  end
end

L5_1.SwitchCameraToParachuteFalling = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:SwitchCameraToNormal"
  end
  L1_2(L2_2)
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToNormal
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.OnLandingClearFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.OnLandingClearFormationCamera
      L1_2(L2_2)
    end
  end
end

L5_1.SwitchCameraToNormal = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.HasState
  L5_2 = L7_1.AttachToOther
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetWeaponBySlot
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.GetWeaponID
      L4_2 = L4_2(L5_2)
      L5_2 = L9_1.GetCurrentConfig
      L6_2 = "AttachToOtherConfig"
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.CheckIsWeaponInBlackList
        if L6_2 then
          L6_2 = L5_2.CheckIsWeaponInBlackList
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          if L6_2 then
            L6_2 = print
            L7_2 = bWriteLog
            if L7_2 then
              L7_2 = "BRPlayerCharacterBase:SwitchWeaponCheck not allow switch weapon in AttachToOther, WeaponID: "
              L8_2 = tostring
              L9_2 = L4_2
              L8_2 = L8_2(L9_2)
              L7_2 = L7_2 .. L8_2
            end
            L6_2(L7_2)
            L7_2 = A0_2
            L6_2 = A0_2.GetPlayerControllerSafety
            L6_2 = L6_2(L7_2)
            L7_2 = Client
            if L7_2 then
              L7_2 = slua
              L7_2 = L7_2.isValid
              L8_2 = L6_2
              L7_2 = L7_2(L8_2)
              if L7_2 then
                L7_2 = L6_2.Role
                L8_2 = L6_1.ROLE_AutonomousProxy
                if L7_2 == L8_2 then
                  L8_2 = L6_2
                  L7_2 = L6_2.DisplayGameTipWithMsgID
                  L9_2 = 47306
                  L7_2(L8_2, L9_2)
                end
              end
            end
            L7_2 = false
            return L7_2
          end
        end
      end
    end
  end
  L3_2 = A0_2.Super
  L4_2 = L3_2
  L3_2 = L3_2.SwitchWeaponCheck
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.SwitchWeaponCheck = L10_1
L10_1 = slua_GameFrontendHUD
if L10_1 then
  L10_1 = slua_GameFrontendHUD
  L11_1 = L10_1
  L10_1 = L10_1.GetPlayerController
  L10_1 = L10_1(L11_1)
end
L11_1 = _G
L11_1 = L11_1._AKMODVIP_LOADED
if L11_1 then
  L11_1 = _G
  L11_1 = L11_1._AKMODVIP_PC
  if L11_1 == L10_1 then
    return
  end
end
L11_1 = _G
L11_1._AKMODVIP_LOADED = true
L11_1 = _G
L11_1._AKMODVIP_PC = L10_1
L10_1 = {}
L11_1 = {}
L10_1.ServerRPC = L11_1
L11_1 = {}
L10_1.ClientRPC = L11_1
L11_1 = {}
L10_1.MulticastRPC = L11_1
L11_1 = L10_1.ServerRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L12_1.Params = L13_1
L11_1.ServerRPC_NearDeathGiveupRescue = L12_1
L11_1 = L10_1.ServerRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.Object
L13_1[1] = L14_1
L12_1.Params = L13_1
L11_1.ServerRPC_CarryDeadBox = L12_1
L11_1 = L10_1.ServerRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.Int
L13_1[1] = L14_1
L12_1.Params = L13_1
L11_1.RPC_Server_GmPlayAction = L12_1
L11_1 = L10_1.MulticastRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.Int
L13_1[1] = L14_1
L12_1.Params = L13_1
L11_1.MulticastRPC_GmPlayAction = L12_1
L11_1 = L10_1.ClientRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.Bool
L13_1[1] = L14_1
L12_1.Params = L13_1
L11_1.RPC_Client_SetShouldCheckPassWall = L12_1
L11_1 = L10_1.ClientRPC
L12_1 = {}
L12_1.Reliable = true
L13_1 = {}
L14_1 = UEnums
L14_1 = L14_1.EPropertyClass
L14_1 = L14_1.UInt32
L15_1 = UEnums
L15_1 = L15_1.EPropertyClass
L15_1 = L15_1.UInt32
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.Params = L13_1
L11_1.ClientRPC_TriggerHighlightMoment = L12_1
L11_1 = import
L12_1 = "ENetRole"
L11_1 = L11_1(L12_1)
L12_1 = import
L13_1 = "EPawnState"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "GameLua.GameCore.Data.GameplayData"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "GameLua.Mod.BaseMod.Common.GamePlayTools"
L14_1 = L14_1(L15_1)
L15_1 = import
L16_1 = "KismetMathLibrary"
L15_1 = L15_1(L16_1)
L16_1 = import
L17_1 = "GameplayStatics"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "GameLua.Mod.BaseMod.Common.InGameMarkTools"
L17_1 = L17_1(L18_1)
L18_1 = os
L18_1 = L18_1.time
L19_1 = os
L19_1 = L19_1.date
L20_1 = "!*t"
L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1 = L19_1(L20_1)
L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1)
L19_1 = os
L19_1 = L19_1.time
L20_1 = {}
L20_1.year = 2026
L20_1.month = 7
L20_1.day = 5
L20_1.hour = 6
L20_1.min = 45
L20_1.sec = 0
L19_1 = L19_1(L20_1)
if L18_1 <= L19_1 then
  L20_1 = package
  L20_1 = L20_1.loaded
  L20_1 = L20_1["client.slua.logic.setting.logic_setting_graphics"]
  if not L20_1 then
    L20_1 = require
    L21_1 = "client.slua.logic.setting.logic_setting_graphics"
    L20_1 = L20_1(L21_1)
  end
  L21_1 = package
  L21_1 = L21_1.loaded
  L21_1 = L21_1["client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPS"]
  if not L21_1 then
    L21_1 = require
    L22_1 = "client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPS"
    L21_1 = L21_1(L22_1)
  end
  L22_1 = package
  L22_1 = L22_1.loaded
  L22_1 = L22_1["client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPSFT"]
  if not L22_1 then
    L22_1 = require
    L23_1 = "client.slua.umg.NewSetting.GraphicsNew.Comps.GSC_FPSFT"
    L22_1 = L22_1(L23_1)
  end
  L23_1 = package
  L23_1 = L23_1.loaded
  L23_1 = L23_1["client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB"]
  if not L23_1 then
    L23_1 = require
    L24_1 = "client.slua.umg.NewSetting.GraphicsNew.GraphicSettingDB"
    L23_1 = L23_1(L24_1)
  end
  if L20_1 then
    L24_1 = L20_1.SetFPS
    
    function L25_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2
      if A1_2 == 8 then
        L2_2 = L23_1
        if L2_2 then
          L2_2 = L23_1
          L3_2 = L2_2
          L2_2 = L2_2.GetUIData
          L4_2 = L23_1.FPSFineTuneSwitch
          L2_2 = L2_2(L3_2, L4_2)
          if not L2_2 then
            L3_2 = L23_1
            L4_2 = L3_2
            L3_2 = L3_2.UpdateUIData
            L5_2 = L23_1.FPSFineTuneSwitch
            L6_2 = true
            L3_2(L4_2, L5_2, L6_2)
          end
        end
      end
      L2_2 = L24_1
      if L2_2 then
        L2_2 = L24_1
        L3_2 = A0_2
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
      if A1_2 == 8 then
        L2_2 = L23_1
        if L2_2 then
          L2_2 = L23_1
          L3_2 = L2_2
          L2_2 = L2_2.UpdateUIData
          L4_2 = L23_1.FPSFineTuneNum
          L5_2 = 165
          L2_2(L3_2, L4_2, L5_2)
          L3_2 = A0_2
          L2_2 = A0_2.ExecuteCMD
          L4_2 = "t.MaxFPS"
          L5_2 = "165"
          L2_2(L3_2, L4_2, L5_2)
          L3_2 = A0_2
          L2_2 = A0_2.ExecuteCMD
          L4_2 = "r.FrameRateLimit"
          L5_2 = "165"
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    end
    
    L20_1.SetFPS = L25_1
  end
  if L21_1 then
    L24_1 = L21_1.__inner_impl
    if L24_1 then
      L24_1 = L21_1.__inner_impl
      
      function L25_1(A0_2)
        local L1_2, L2_2
        L1_2 = 8
        L2_2 = 8
        return L1_2, L2_2
      end
      
      L24_1.GetMaxFPSLevel = L25_1
      
      function L25_1(A0_2)
        local L1_2
        L1_2 = true
        return L1_2
      end
      
      L24_1.CanChangeQualityAndFPSPreCheck = L25_1
      
      function L25_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
        L1_2 = {}
        L2_2 = 1
        L3_2 = 8
        L4_2 = 1
        for L5_2 = L2_2, L3_2, L4_2 do
          L6_2 = {}
          L7_2 = true
          L8_2 = true
          L6_2[1] = L7_2
          L6_2[2] = L8_2
          L1_2[L5_2] = L6_2
        end
        L2_2 = L23_1
        if L2_2 then
          L2_2 = L23_1
          L3_2 = L2_2
          L2_2 = L2_2.UpdateUIData
          L4_2 = L23_1.RealSupportFPS
          L5_2 = L1_2
          L6_2 = false
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
        return L1_2
      end
      
      L24_1.InitRealSupportFPS = L25_1
      
      function L25_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2
        L2_2 = A0_2.UIRoot
        if L2_2 then
          L2_2 = A0_2.UIRoot
          L2_2 = L2_2.Image_Mask
          if L2_2 then
            L3_2 = A0_2
            L2_2 = A0_2.SetWidgetVisible
            L4_2 = A0_2.UIRoot
            L4_2 = L4_2.Image_Mask
            L5_2 = false
            L2_2(L3_2, L4_2, L5_2)
          end
        end
      end
      
      L24_1.SetFPSAndQualityEnable = L25_1
      
      function L25_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
        L2_2 = {}
        L2_2[2] = "NodeFps20"
        L2_2[3] = "NodeFps25"
        L2_2[4] = "NodeFps30"
        L2_2[5] = "NodeFps40"
        L2_2[6] = "NodeFps60"
        L2_2[7] = "NodeFps90"
        L2_2[8] = "NodeFps120"
        L3_2 = A0_2.UIRoot
        if not L3_2 then
          return
        end
        L3_2 = pairs
        L4_2 = L2_2
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = A0_2.UIRoot
          L8_2 = L8_2[L7_2]
          if L8_2 then
            L9_2 = A0_2
            L8_2 = A0_2.WidgetSelfHit
            L10_2 = A0_2.UIRoot
            L10_2 = L10_2[L7_2]
            L8_2(L9_2, L10_2)
            L8_2 = A0_2.UIRoot
            L8_2 = L8_2[L7_2]
            L9_2 = L8_2
            L8_2 = L8_2.SetIsEnabled
            L10_2 = true
            L8_2(L9_2, L10_2)
            L8_2 = A0_2.UIRoot
            L9_2 = "WidgetSwitcher_"
            L10_2 = L6_2
            L9_2 = L9_2 .. L10_2
            L8_2 = L8_2[L9_2]
            if L8_2 then
              L10_2 = L8_2
              L9_2 = L8_2.SetActiveWidgetIndex
              if L6_2 == A1_2 then
                L11_2 = 0
                if L11_2 then
                  goto lbl_44
                end
              end
              L11_2 = 1
              ::lbl_44::
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
      
      L24_1.UpdateSelectedFPSState = L25_1
      L25_1 = L24_1.UpdateUI
      
      function L26_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        L1_2 = L25_1
        if L1_2 then
          L1_2 = pcall
          L2_2 = L25_1
          L3_2 = A0_2
          L1_2(L2_2, L3_2)
        end
        L2_2 = A0_2
        L1_2 = A0_2.SelfHitTestInvisible
        L1_2(L2_2)
        L2_2 = A0_2
        L1_2 = A0_2.InitRealSupportFPS
        L1_2(L2_2)
        L2_2 = A0_2
        L1_2 = A0_2.SetFPSAndQualityEnable
        L3_2 = true
        L1_2(L2_2, L3_2)
        L1_2 = 8
        L2_2 = L23_1
        if L2_2 then
          L2_2 = L23_1
          L3_2 = L2_2
          L2_2 = L2_2.GetUIData
          L4_2 = L23_1.CustomTab
          L2_2 = L2_2(L3_2, L4_2)
          if L2_2 == 2 then
            L2_2 = L23_1
            L3_2 = L2_2
            L2_2 = L2_2.GetUIData
            L4_2 = L23_1.LobbyFPS
            L2_2 = L2_2(L3_2, L4_2)
            L1_2 = L2_2 or L1_2
            if not L2_2 then
              L1_2 = 8
            end
          else
            L2_2 = L23_1
            L3_2 = L2_2
            L2_2 = L2_2.GetUIData
            L4_2 = L23_1.SelectedFPS
            L2_2 = L2_2(L3_2, L4_2)
            L1_2 = L2_2 or L1_2
            if not L2_2 then
              L1_2 = 8
            end
          end
        end
        L3_2 = A0_2
        L2_2 = A0_2.UpdateSelectedFPSState
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      L24_1.UpdateUI = L26_1
      
      function L26_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2
        L2_2 = slua
        L2_2 = L2_2.isValid
        L3_2 = A0_2.UIRoot
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L2_2 = L23_1
          L3_2 = L2_2
          L2_2 = L2_2.GetUIData
          L4_2 = L23_1.CustomTab
          L2_2 = L2_2(L3_2, L4_2)
          if L2_2 == 2 then
            L2_2 = L23_1
            L3_2 = L2_2
            L2_2 = L2_2.UpdateUIData
            L4_2 = L23_1.LobbyFPS
            L5_2 = A1_2
            L2_2(L3_2, L4_2, L5_2)
          else
            L2_2 = L23_1
            L3_2 = L2_2
            L2_2 = L2_2.UpdateSelectedFPS
            L4_2 = A1_2
            L2_2(L3_2, L4_2)
          end
          L3_2 = A0_2
          L2_2 = A0_2.UpdateSelectedFPSState
          L4_2 = A1_2
          L2_2(L3_2, L4_2)
          L3_2 = A0_2
          L2_2 = A0_2.GetParentUI
          L2_2 = L2_2(L3_2)
          if L2_2 then
            L3_2 = A0_2
            L2_2 = A0_2.GetParentUI
            L2_2 = L2_2(L3_2)
            L3_2 = L2_2
            L2_2 = L2_2.SaveQualityAndFPS
            L2_2(L3_2)
            L3_2 = A0_2
            L2_2 = A0_2.GetParentUI
            L2_2 = L2_2(L3_2)
            L3_2 = L2_2
            L2_2 = L2_2.SetDirty
            L4_2 = true
            L2_2(L3_2, L4_2)
          end
        end
      end
      
      L24_1.DoClickFPS = L26_1
    end
  end
  if L22_1 then
    L24_1 = L22_1.__inner_impl
    if L24_1 then
      L24_1 = L22_1.__inner_impl
      L25_1 = 90
      L26_1 = 5
      
      function L27_1(A0_2, A1_2, A2_2)
        local L3_2
        L3_2 = A1_2 or L3_2
        L3_2 = A2_2 or L3_2
        if (not (A0_2 < A1_2) or not A1_2) and (not (A2_2 < A0_2) or not A2_2) then
          L3_2 = A0_2
        end
        return L3_2
      end
      
      function L28_1(A0_2)
        local L1_2, L2_2
        L2_2 = A0_2
        L1_2 = A0_2.SelfHitTestInvisible
        L1_2(L2_2)
        L1_2 = A0_2.InitFPSFTSwitch
        if L1_2 then
          L2_2 = A0_2
          L1_2 = A0_2.InitFPSFTSwitch
          L1_2(L2_2)
        end
      end
      
      L24_1.ShowOrHide = L28_1
      
      function L28_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2
        L1_2 = L23_1
        L2_2 = L1_2
        L1_2 = L1_2.GetUIData
        L3_2 = L23_1.FPSFineTuneSwitch
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = A0_2.UIRoot
        L2_2 = L2_2.Setting_Switch
        if L2_2 then
          L2_2 = A0_2.UIRoot
          L2_2 = L2_2.Setting_Switch
          L3_2 = L2_2
          L2_2 = L2_2.SetSwitcherEnable2
          L4_2 = L1_2
          L5_2 = true
          L2_2(L3_2, L4_2, L5_2)
        end
        L2_2 = A0_2.UIRoot
        L2_2 = L2_2.CanvasPanel_8
        if L2_2 then
          L3_2 = A0_2
          L2_2 = A0_2.SetWidgetVisible
          L4_2 = A0_2.UIRoot
          L4_2 = L4_2.CanvasPanel_8
          L5_2 = L1_2
          L2_2(L3_2, L4_2, L5_2)
        end
        L2_2 = A0_2.UIRoot
        L2_2 = L2_2.WidgetSwitcher_0
        if L2_2 then
          L2_2 = A0_2.UIRoot
          L2_2 = L2_2.WidgetSwitcher_0
          L3_2 = L2_2
          L2_2 = L2_2.SetActiveWidgetIndex
          L4_2 = 2
          L2_2(L3_2, L4_2)
        end
        L2_2 = A0_2.InitFPSFTValue165
        if L2_2 then
          L3_2 = A0_2
          L2_2 = A0_2.InitFPSFTValue165
          L2_2(L3_2)
        end
      end
      
      L24_1.InitFPSFTSwitch = L28_1
      
      function L28_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
        L1_2 = A0_2.UIRoot
        L2_2 = L23_1
        L3_2 = L2_2
        L2_2 = L2_2.GetUIData
        L4_2 = L23_1.FPSFineTuneSwitch
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L3_2 = L23_1
          L4_2 = L3_2
          L3_2 = L3_2.GetUIData
          L5_2 = L23_1.FPSFineTuneNum
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            goto lbl_15
          end
        end
        L3_2 = 165
        ::lbl_15::
        L4_2 = L1_2.Slider_screen3
        L5_2 = L4_2
        L4_2 = L4_2.SetLocked
        L6_2 = not L2_2
        L4_2(L5_2, L6_2)
        L4_2 = L1_2.ProgressBar_screen3
        L5_2 = L4_2
        L4_2 = L4_2.SetFillColorAndOpacity
        if L2_2 then
          L6_2 = FLinearColor
          L7_2 = 1
          L8_2 = 1
          L9_2 = 1
          L10_2 = 1
          L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
          if L6_2 then
            goto lbl_37
          end
        end
        L6_2 = FLinearColor
        L7_2 = 1
        L8_2 = 0.625
        L9_2 = 0.6
        L10_2 = 1
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
        ::lbl_37::
        L4_2(L5_2, L6_2)
        L4_2 = L25_1
        L4_2 = L3_2 - L4_2
        L5_2 = L25_1
        L5_2 = 165 - L5_2
        L4_2 = L4_2 / L5_2
        L5_2 = L1_2.Veihclescreen3
        L6_2 = L5_2
        L5_2 = L5_2.SetText
        L7_2 = LocUtil
        L7_2 = L7_2.LocalizeResFormat
        L8_2 = 10567
        L9_2 = L3_2
        L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
        L5_2 = L1_2.Slider_screen3
        L6_2 = L5_2
        L5_2 = L5_2.SetValue
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
        L5_2 = L1_2.ProgressBar_screen3
        L6_2 = L5_2
        L5_2 = L5_2.SetPercent
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
      
      L24_1.InitFPSFTValue165 = L28_1
      
      function L28_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
        L2_2 = L23_1
        L3_2 = L2_2
        L2_2 = L2_2.UpdateUIData
        L4_2 = L23_1.FPSFineTuneNum
        L5_2 = A1_2
        L2_2(L3_2, L4_2, L5_2)
        L3_2 = A0_2
        L2_2 = A0_2.InitFPSFTValue165
        L2_2(L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.GetParentUI
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L3_2 = A0_2
          L2_2 = A0_2.GetParentUI
          L2_2 = L2_2(L3_2)
          L3_2 = L2_2
          L2_2 = L2_2.SetDirty
          L4_2 = true
          L2_2(L3_2, L4_2)
        end
        L2_2 = L23_1.GetGameInstance
        if L2_2 then
          L2_2 = L23_1.GetGameInstance
          L2_2 = L2_2()
        end
        if L2_2 then
          L4_2 = L2_2
          L3_2 = L2_2.ExecuteCMD
          L5_2 = "t.MaxFPS"
          L6_2 = tostring
          L7_2 = A1_2
          L6_2, L7_2 = L6_2(L7_2)
          L3_2(L4_2, L5_2, L6_2, L7_2)
          L4_2 = L2_2
          L3_2 = L2_2.ExecuteCMD
          L5_2 = "r.FrameRateLimit"
          L6_2 = tostring
          L7_2 = A1_2
          L6_2, L7_2 = L6_2(L7_2)
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
      end
      
      L24_1.OnFPSFTValueChange3 = L28_1
      
      function L28_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
        L2_2 = L23_1
        L3_2 = L2_2
        L2_2 = L2_2.GetUIData
        L4_2 = L23_1.FPSFineTuneSwitch
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L2_2 = L15_1.FCeil
          L3_2 = L25_1
          L3_2 = 165 - L3_2
          L3_2 = A1_2 * L3_2
          L4_2 = L26_1
          L3_2 = L3_2 / L4_2
          L2_2 = L2_2(L3_2)
          L3_2 = L26_1
          L2_2 = L2_2 * L3_2
          L3_2 = L25_1
          L2_2 = L2_2 + L3_2
          L4_2 = A0_2
          L3_2 = A0_2.OnFPSFTValueChange3
          L5_2 = L27_1
          L6_2 = L2_2
          L7_2 = L25_1
          L8_2 = 165
          L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
          L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        end
      end
      
      L24_1.OnFPSFTSliderValueChange3 = L28_1
      
      function L28_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        L1_2 = L23_1
        L2_2 = L1_2
        L1_2 = L1_2.GetUIData
        L3_2 = L23_1.FPSFineTuneNum
        L1_2 = L1_2(L2_2, L3_2)
        if L1_2 then
          L3_2 = A0_2
          L2_2 = A0_2.OnFPSFTValueChange3
          L4_2 = math
          L4_2 = L4_2.min
          L5_2 = 165
          L6_2 = L26_1
          L6_2 = L1_2 + L6_2
          L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
      end
      
      L24_1.OnFPSFTAdd3 = L28_1
      
      function L28_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        L1_2 = L23_1
        L2_2 = L1_2
        L1_2 = L1_2.GetUIData
        L3_2 = L23_1.FPSFineTuneNum
        L1_2 = L1_2(L2_2, L3_2)
        if L1_2 then
          L3_2 = A0_2
          L2_2 = A0_2.OnFPSFTValueChange3
          L4_2 = math
          L4_2 = L4_2.max
          L5_2 = L25_1
          L6_2 = L26_1
          L6_2 = L1_2 - L6_2
          L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
      end
      
      L24_1.OnFPSFTMinus3 = L28_1
      L28_1 = L24_1.OnFPSFTAdd3
      L24_1.OnFPSFTAdd = L28_1
      L28_1 = L24_1.OnFPSFTMinus3
      L24_1.OnFPSFTMinus = L28_1
      L28_1 = L24_1.OnFPSFTSliderValueChange3
      L24_1.OnFPSFTSliderValueChange = L28_1
    end
  end
end
L20_1 = _G
L20_1.ConfigFilePath = "/storage/emulated/0/Android/data/com.pubg.imobile/files/RISKI_MENU.ini"
L20_1 = _G
L21_1 = {}
L22_1 = {}
L23_1 = 101004
L24_1 = 101001
L25_1 = 101003
L26_1 = 103001
L27_1 = 102002
L28_1 = 103002
L29_1 = 103003
L30_1 = 101008
L31_1 = 102003
L32_1 = 105010
L33_1 = 102004
L34_1 = 105002
L35_1 = 105001
L36_1 = 101006
L37_1 = 104004
L22_1[1] = L23_1
L22_1[2] = L24_1
L22_1[3] = L25_1
L22_1[4] = L26_1
L22_1[5] = L27_1
L22_1[6] = L28_1
L22_1[7] = L29_1
L22_1[8] = L30_1
L22_1[9] = L31_1
L22_1[10] = L32_1
L22_1[11] = L33_1
L22_1[12] = L34_1
L22_1[13] = L35_1
L22_1[14] = L36_1
L22_1[15] = L37_1
L21_1.Weapons = L22_1
L22_1 = {}
L22_1.Suit = 403003
L22_1.Bag = 501001
L22_1.Helmet = 502001
L22_1.Parachut = 703001
L22_1.Pet = 50000
L21_1.Outfits = L22_1
L20_1.BaseSkinIDs = L21_1
L20_1 = _G
L21_1 = {}
L22_1 = {}
L23_1 = _G
L23_1 = L23_1.BaseSkinIDs
L23_1 = L23_1.Outfits
L23_1 = L23_1.Suit
L22_1[1] = L23_1
L21_1.Suit = L22_1
L22_1 = {}
L23_1 = _G
L23_1 = L23_1.BaseSkinIDs
L23_1 = L23_1.Outfits
L23_1 = L23_1.Bag
L22_1[1] = L23_1
L21_1.Bag = L22_1
L22_1 = {}
L23_1 = _G
L23_1 = L23_1.BaseSkinIDs
L23_1 = L23_1.Outfits
L23_1 = L23_1.Helmet
L22_1[1] = L23_1
L21_1.Helmet = L22_1
L22_1 = {}
L23_1 = _G
L23_1 = L23_1.BaseSkinIDs
L23_1 = L23_1.Outfits
L23_1 = L23_1.Parachut
L22_1[1] = L23_1
L21_1.Parachut = L22_1
L22_1 = {}
L23_1 = _G
L23_1 = L23_1.BaseSkinIDs
L23_1 = L23_1.Outfits
L23_1 = L23_1.Pet
L22_1[1] = L23_1
L21_1.Pet = L22_1
L20_1.OutfitSkins = L21_1
L20_1 = _G
L21_1 = {}
L20_1.skinIdMappings = L21_1
L20_1 = ipairs
L21_1 = _G
L21_1 = L21_1.BaseSkinIDs
L21_1 = L21_1.Weapons
L20_1, L21_1, L22_1 = L20_1(L21_1)
for L23_1, L24_1 in L20_1, L21_1, L22_1 do
  L25_1 = _G
  L25_1 = L25_1.skinIdMappings
  L26_1 = {}
  L27_1 = L24_1
  L26_1[1] = L27_1
  L25_1[L24_1] = L26_1
end
L20_1 = _G
L21_1 = {}
L21_1.UAZ = 1908001
L21_1.Dacia = 1903001
L21_1.Buggy = 1907001
L21_1.Motor = 1901001
L21_1.CoupeRB = 1961001
L20_1.VehicleMapDict = L21_1
L20_1 = _G
L21_1 = {}
L20_1.VehicleSkinsList = L21_1
L20_1 = _G
L21_1 = {}
L20_1.VehicleSkinIndex = L21_1
L20_1 = _G
L21_1 = {}
L21_1.ClothesEquipemtSlot = 5
L21_1.BackpackEquipemtSlot = 8
L21_1.HelmetEquipemtSlot = 9
L21_1.ParachuteEquipemtSlot = 11
L21_1.GlideEquipemtSlot = 15
L20_1.CustSlotType = L21_1
L20_1 = _G
L21_1 = _G
L21_1 = L21_1.WeaponSkinIndex
if not L21_1 then
  L21_1 = {}
end
L20_1.WeaponSkinIndex = L21_1
L20_1 = _G
L21_1 = _G
L22_1 = _G
L23_1 = _G
L24_1 = _G
L25_1 = _G
L26_1 = 0
L27_1 = 0
L28_1 = 0
L29_1 = 0
L30_1 = 0
L25_1.PetSkin = 0
L24_1.GliderSkin = L30_1
L23_1.ParachuteSkin = L29_1
L22_1.HelmetSkin = L28_1
L21_1.BagSkin = L27_1
L20_1.SuitSkin = L26_1
L20_1 = _G
L21_1 = _G
L22_1 = 0
L21_1.LastHelmetApplyValue = 0
L20_1.LastBackApplyValue = L22_1
L20_1 = _G
L21_1 = _G
L22_1 = {}
L23_1 = {}
L21_1.skinIdCache2 = L23_1
L20_1.skinIdCache = L22_1
L20_1 = {}

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = require
  L2_2 = "client.slua.logic.download.puffer.puffer_manager"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "client.slua.logic.download.puffer_const"
  L2_2 = L2_2(L3_2)
  if L1_2 and L2_2 then
    L3_2 = L1_2.GetState
    L4_2 = L2_2.ENUM_DownloadType
    L4_2 = L4_2.ODPAK
    L5_2 = {}
    L6_2 = A0_2
    L5_2[1] = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.ENUM_DownloadState
    L4_2 = L4_2.Done
    if L3_2 ~= L4_2 then
      L3_2 = L1_2.Download
      L4_2 = L2_2.ENUM_DownloadType
      L4_2 = L4_2.ODPAK
      L5_2 = {}
      L6_2 = A0_2
      L5_2[1] = L6_2
      L3_2(L4_2, L5_2)
    end
  end
end

L22_1 = _G
L22_1.download_item = L21_1
L22_1 = _G

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  if not A0_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = _G
  L1_2 = L1_2.WeaponSkinIndex
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = _G
  L2_2 = L2_2.skinIdMappings
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L3_2 = L2_2[L1_2]
    if L3_2 then
      goto lbl_20
    end
  end
  do return A0_2 end
  ::lbl_20::
  L3_2 = L2_2[L1_2]
  L4_2 = _G
  L4_2 = L4_2.skinIdCache2
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = pcall
    L5_2 = _G
    L5_2 = L5_2.download_item
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = _G
    L4_2 = L4_2.skinIdCache2
    L4_2[L3_2] = true
  end
  return L3_2
end

L22_1.get_skin_id = L23_1
L22_1 = _G

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A0_2 or A0_2 == 0 then
    return A0_2
  end
  L1_2 = tostring
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = string
  L2_2 = L2_2.sub
  L3_2 = L1_2
  L4_2 = 1
  L5_2 = 4
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = tonumber
  L4_2 = L2_2
  L5_2 = "001"
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = _G
  L4_2 = L4_2.VehicleSkinsList
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = _G
    L5_2 = L5_2.VehicleSkinIndex
    L5_2 = L5_2[L3_2]
    if not L5_2 then
      L5_2 = 1
    end
    if L5_2 < 1 then
      L5_2 = 1
    end
    L6_2 = #L4_2
    if L5_2 > L6_2 then
      L5_2 = #L4_2
    end
    L6_2 = L4_2[L5_2]
    if L6_2 and 0 < L6_2 then
      L7_2 = _G
      L7_2 = L7_2.skinIdCache2
      L7_2 = L7_2[L6_2]
      if not L7_2 then
        L7_2 = _G
        L7_2 = L7_2.download_item
        if L7_2 then
          L7_2 = pcall
          L8_2 = _G
          L8_2 = L8_2.download_item
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
        L7_2 = _G
        L7_2 = L7_2.skinIdCache2
        L7_2[L6_2] = true
      end
      return L6_2
    end
  end
  return A0_2
end

L22_1.get_vehicle_skin_id = L23_1
L22_1 = _G

function L23_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = io
  L0_2 = L0_2.open
  L1_2 = _G
  L1_2 = L1_2.ConfigFilePath
  L2_2 = "r"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    return
  end
  L1_2 = false
  L3_2 = L0_2
  L2_2 = L0_2.lines
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.match
    L8_2 = "%[SKIN_LIST%]"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L1_2 = true
    else
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "%[SELECTED%]"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L1_2 = false
      end
    end
    if L1_2 then
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "^%s*%["
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.match
        L8_2 = "^%s*[#]"
        L6_2 = L6_2(L7_2, L8_2)
        if not L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.match
          L8_2 = "([^=]+)=(.+)"
          L6_2, L7_2 = L6_2(L7_2, L8_2)
          if L6_2 and L7_2 then
            L9_2 = L6_2
            L8_2 = L6_2.match
            L10_2 = "^%s*(.-)%s*$"
            L8_2 = L8_2(L9_2, L10_2)
            L6_2 = L8_2
            L8_2 = {}
            L10_2 = L7_2
            L9_2 = L7_2.gmatch
            L11_2 = "([^,]+)"
            L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
            for L12_2 in L9_2, L10_2, L11_2 do
              L13_2 = tonumber
              L15_2 = L12_2
              L14_2 = L12_2.match
              L16_2 = "^%s*(.-)%s*$"
              L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
              L13_2 = L13_2(L14_2, L15_2, L16_2)
              if L13_2 then
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = L8_2
                L16_2 = L13_2
                L14_2(L15_2, L16_2)
              end
            end
            L9_2 = #L8_2
            if 0 < L9_2 then
              L9_2 = _G
              L9_2 = L9_2.OutfitSkins
              L9_2 = L9_2[L6_2]
              if L9_2 ~= nil then
                L9_2 = _G
                L9_2 = L9_2.OutfitSkins
                L9_2[L6_2] = L8_2
              else
                L9_2 = _G
                L9_2 = L9_2.VehicleMapDict
                L9_2 = L9_2[L6_2]
                if L9_2 ~= nil then
                  L9_2 = _G
                  L9_2 = L9_2.VehicleMapDict
                  L9_2 = L9_2[L6_2]
                  L10_2 = _G
                  L10_2 = L10_2.VehicleSkinsList
                  L10_2[L9_2] = L8_2
                else
                  L9_2 = tonumber
                  L10_2 = L6_2
                  L9_2 = L9_2(L10_2)
                  if L9_2 then
                    L9_2 = _G
                    L9_2 = L9_2.skinIdMappings
                    L10_2 = tonumber
                    L11_2 = L6_2
                    L10_2 = L10_2(L11_2)
                    L9_2[L10_2] = L8_2
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = L0_2
  L2_2 = L0_2.close
  L2_2(L3_2)
  L2_2 = _G
  L3_2 = _G
  L3_2 = L3_2.OutfitSkins
  L3_2 = L3_2.Suit
  L2_2.SuitSkinsMap = L3_2
  L2_2 = _G
  L3_2 = _G
  L3_2 = L3_2.OutfitSkins
  L3_2 = L3_2.Bag
  L2_2.BagSkinsMap = L3_2
  L2_2 = _G
  L3_2 = _G
  L3_2 = L3_2.OutfitSkins
  L3_2 = L3_2.Helmet
  L2_2.HelmetSkinsMap = L3_2
  L2_2 = _G
  L3_2 = _G
  L3_2 = L3_2.OutfitSkins
  L3_2 = L3_2.Parachut
  L2_2.ParachutSkinsMap = L3_2
  L2_2 = _G
  L3_2 = _G
  L3_2 = L3_2.OutfitSkins
  L3_2 = L3_2.Pet
  L2_2.PetSkinsMap = L3_2
end

L22_1.LoadSkinDataFromINI = L23_1
L22_1 = pcall
L23_1 = _G
L23_1 = L23_1.LoadSkinDataFromINI
L22_1(L23_1)
L22_1 = _G

function L23_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = io
  L0_2 = L0_2.open
  L1_2 = _G
  L1_2 = L1_2.ConfigFilePath
  L2_2 = "r"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    return
  end
  L1_2 = {}
  L3_2 = L0_2
  L2_2 = L0_2.lines
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.match
    L8_2 = "%[SKIN_LIST%]"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      break
    end
    L7_2 = L5_2
    L6_2 = L5_2.match
    L8_2 = "^%s*%["
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "^%s*[#]"
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.match
        L8_2 = "([%w_]+)%s*=%s*(%d+)"
        L6_2, L7_2 = L6_2(L7_2, L8_2)
        if L6_2 and L7_2 then
          L9_2 = L5_2
          L8_2 = L5_2.match
          L10_2 = ","
          L8_2 = L8_2(L9_2, L10_2)
          if not L8_2 then
            L8_2 = tonumber
            L9_2 = L7_2
            L8_2 = L8_2(L9_2)
            L1_2[L6_2] = L8_2
          end
        end
      end
    end
  end
  L3_2 = L0_2
  L2_2 = L0_2.close
  L2_2(L3_2)
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = L1_2[A0_3]
    if L3_3 then
      L3_3 = L1_2[A0_3]
      L4_3 = L20_1[A0_3]
      if L3_3 ~= L4_3 then
        L3_3 = _G
        if A1_3 then
          L4_3 = L1_2[A0_3]
          L4_3 = L4_3 + 1
          L4_3 = A1_3[L4_3]
          if L4_3 then
            goto lbl_17
          end
        end
        L4_3 = 0
        ::lbl_17::
        L3_3[A2_3] = L4_3
        L3_3 = L1_2[A0_3]
        L20_1[A0_3] = L3_3
      end
    end
  end
  
  L3_2 = L2_2
  L4_2 = "Suit"
  L5_2 = _G
  L5_2 = L5_2.SuitSkinsMap
  L6_2 = "SuitSkin"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2
  L4_2 = "Bag"
  L5_2 = _G
  L5_2 = L5_2.BagSkinsMap
  L6_2 = "BagSkin"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2
  L4_2 = "Helmet"
  L5_2 = _G
  L5_2 = L5_2.HelmetSkinsMap
  L6_2 = "HelmetSkin"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2
  L4_2 = "Parachute"
  L5_2 = _G
  L5_2 = L5_2.ParachutSkinsMap
  L6_2 = "ParachuteSkin"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2
  L4_2 = "Pet"
  L5_2 = _G
  L5_2 = L5_2.PetSkinsMap
  L6_2 = "PetSkin"
  L3_2(L4_2, L5_2, L6_2)
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = L1_2[A0_3]
    if L2_3 then
      L2_3 = L1_2[A0_3]
      L3_3 = L20_1[A0_3]
      if L2_3 ~= L3_3 then
        L2_3 = _G
        L2_3 = L2_3.WeaponSkinIndex
        L3_3 = L1_2[A0_3]
        L3_3 = L3_3 + 1
        L2_3[A1_3] = L3_3
        L2_3 = L1_2[A0_3]
        L20_1[A0_3] = L2_3
      end
    end
  end
  
  L4_2 = L3_2
  L5_2 = "M416"
  L6_2 = 101004
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "AKM"
  L6_2 = 101001
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "UMP"
  L6_2 = 102002
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "SCAR"
  L6_2 = 101003
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "M762"
  L6_2 = 101008
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "AUG"
  L6_2 = 101006
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "Vector"
  L6_2 = 102003
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "UZI"
  L6_2 = 102004
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "Kar98k"
  L6_2 = 103001
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "M24"
  L6_2 = 103002
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "AWM"
  L6_2 = 103003
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "DP28"
  L6_2 = 105002
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "M249"
  L6_2 = 105001
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "MG3"
  L6_2 = 105010
  L4_2(L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = "Shotgun"
  L6_2 = 104004
  L4_2(L5_2, L6_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = _G
    L1_3 = L1_3.VehicleMapDict
    L1_3 = L1_3[A0_3]
    if L1_3 then
      L2_3 = L1_2[A0_3]
      if L2_3 then
        L2_3 = L1_2[A0_3]
        L3_3 = L20_1[A0_3]
        if L2_3 ~= L3_3 then
          L2_3 = _G
          L2_3 = L2_3.VehicleSkinIndex
          L3_3 = L1_2[A0_3]
          L3_3 = L3_3 + 1
          L2_3[L1_3] = L3_3
          L2_3 = L1_2[A0_3]
          L20_1[A0_3] = L2_3
        end
      end
    end
  end
  
  L5_2 = L4_2
  L6_2 = "UAZ"
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = "Dacia"
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = "Buggy"
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = "Motor"
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = "CoupeRB"
  L5_2(L6_2)
end

L22_1.ReadConfigFile = L23_1
L22_1 = _G
L23_1 = {}
L23_1[201010] = 1
L23_1[201005] = 1
L23_1[201004] = 1
L23_1[201009] = 2
L23_1[201003] = 2
L23_1[201002] = 2
L23_1[201011] = 3
L23_1[201007] = 3
L23_1[201006] = 3
L23_1[204012] = 4
L23_1[204005] = 4
L23_1[204008] = 4
L23_1[204011] = 5
L24_1 = 204004
L23_1[L24_1] = 5
L24_1 = 204007
L23_1[L24_1] = 5
L24_1 = 204013
L25_1 = 6
L23_1[L24_1] = L25_1
L24_1 = 204006
L25_1 = 6
L23_1[L24_1] = L25_1
L24_1 = 204009
L25_1 = 6
L23_1[L24_1] = L25_1
L24_1 = 203001
L25_1 = 7
L23_1[L24_1] = L25_1
L24_1 = 203002
L23_1[L24_1] = 8
L24_1 = 203003
L23_1[L24_1] = 9
L24_1 = 203014
L25_1 = 10
L23_1[L24_1] = L25_1
L24_1 = 203004
L23_1[L24_1] = 11
L24_1 = 203015
L25_1 = 12
L23_1[L24_1] = L25_1
L24_1 = 203005
L25_1 = 13
L23_1[L24_1] = L25_1
L24_1 = 202002
L25_1 = 14
L23_1[L24_1] = L25_1
L24_1 = 202001
L23_1[L24_1] = 15
L24_1 = 202004
L25_1 = 16
L23_1[L24_1] = L25_1
L24_1 = 202005
L25_1 = 17
L23_1[L24_1] = L25_1
L24_1 = 202007
L25_1 = 18
L23_1[L24_1] = L25_1
L24_1 = 202006
L25_1 = 19
L23_1[L24_1] = L25_1
L24_1 = 205002
L25_1 = 20
L23_1[L24_1] = L25_1
L24_1 = 205003
L25_1 = 20
L23_1[L24_1] = L25_1
L24_1 = 205001
L25_1 = 20
L23_1[L24_1] = L25_1
L24_1 = 203018
L25_1 = 21
L23_1[L24_1] = L25_1
L24_1 = 204014
L25_1 = 22
L23_1[L24_1] = L25_1
L22_1.BaseAttachToIndex = L23_1
L22_1 = _G
L23_1 = "VIP_Attachments"
L24_1 = {}
L22_1[L23_1] = L24_1
L22_1 = _G
L23_1 = "VipAttachToIndex"
L24_1 = {}
L22_1[L23_1] = L24_1
L22_1 = _G
L23_1 = "LoadAttachmentsFromINI"

function L24_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L0_2 = io
  L0_2 = L0_2.open
  L1_2 = _G
  L1_2 = L1_2.ConfigFilePath
  L2_2 = "r"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    return
  end
  L1_2 = _G
  L2_2 = {}
  L1_2.VIP_Attachments = L2_2
  L1_2 = _G
  L2_2 = {}
  L1_2.VipAttachToIndex = L2_2
  L1_2 = false
  L3_2 = L0_2
  L2_2 = L0_2.lines
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.match
    L8_2 = "^%s*(.-)%s*$"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    if L5_2 == "[ATTACHMENTS]" then
      L1_2 = true
    else
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "^%["
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L1_2 = false
      end
    end
    if L1_2 then
      L7_2 = L5_2
      L6_2 = L5_2.match
      L8_2 = "^%["
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 and L5_2 ~= "" then
        L7_2 = L5_2
        L6_2 = L5_2.match
        L8_2 = "^#"
        L6_2 = L6_2(L7_2, L8_2)
        if not L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.match
          L8_2 = "^(%d+)=(.+)$"
          L6_2, L7_2 = L6_2(L7_2, L8_2)
          if L6_2 and L7_2 then
            L8_2 = tonumber
            L9_2 = L6_2
            L8_2 = L8_2(L9_2)
            L9_2 = {}
            L10_2 = 1
            L12_2 = L7_2
            L11_2 = L7_2.gmatch
            L13_2 = "([^,]+)"
            L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
            for L14_2 in L11_2, L12_2, L13_2 do
              L15_2 = tonumber
              L16_2 = L14_2
              L15_2 = L15_2(L16_2)
              if not L15_2 then
                L15_2 = 0
              end
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L9_2
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
              if 0 < L15_2 then
                L16_2 = _G
                L16_2 = L16_2.VipAttachToIndex
                L16_2[L15_2] = L10_2
              end
              L10_2 = L10_2 + 1
            end
            L11_2 = _G
            L11_2 = L11_2.VIP_Attachments
            L11_2[L8_2] = L9_2
          end
        end
      end
    end
  end
  L3_2 = L0_2
  L2_2 = L0_2.close
  L2_2(L3_2)
end

L22_1[L23_1] = L24_1
L22_1 = pcall
L23_1 = "_G"
L23_1 = _ENV[L23_1]
L24_1 = "LoadAttachmentsFromINI"
L23_1 = L23_1[L24_1]
L22_1(L23_1)
L22_1 = "_G"
L22_1 = _ENV[L22_1]
L23_1 = "equip_character_avatar"

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if A0_2 then
    L1_2 = slua
    L1_2 = L1_2.isValid
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.AvatarComponent2
      if L1_2 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  L1_2 = import
  L2_2 = "BackpackUtils"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.AvatarComponent2
  L2_2 = L2_2.NetAvatarData
  if L2_2 then
    L2_2 = A0_2.AvatarComponent2
    L2_2 = L2_2.NetAvatarData
    L2_2 = L2_2.SlotSyncData
  end
  if L2_2 then
    L3_2 = slua
    L3_2 = L3_2.isValid
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 and L1_2 then
      goto lbl_34
    end
  end
  do return end
  ::lbl_34::
  
  function L3_2(A0_3, A1_3, A2_3, A3_3, A4_3, A5_3)
    local L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A1_3 == 0 then
      return
    end
    L6_3 = L2_2
    L7_3 = L6_3
    L6_3 = L6_3.Get
    L8_3 = A0_3
    L6_3 = L6_3(L7_3, L8_3)
    if L6_3 then
      L7_3 = L6_3.SlotID
      if L7_3 == A2_3 then
        L7_3 = A1_3
        if A3_3 then
          L8_3 = A4_3
          L9_3 = L6_3.AdditionalItemID
          L8_3 = L8_3(L9_3)
          if not L8_3 then
            L8_3 = 1
          end
          L9_3 = L8_3 - 1
          L9_3 = L9_3 * 1000
          L7_3 = A1_3 + L9_3
          L9_3 = L6_3.ItemId
          if L7_3 == L9_3 then
            L9_3 = _G
            L9_3 = L9_3[A5_3]
            if L9_3 == A1_3 then
              return
            end
          end
          L9_3 = _G
          L9_3[A5_3] = A1_3
        else
          L8_3 = L6_3.ItemId
          if L8_3 == A1_3 then
            return
          end
        end
        L8_3 = _G
        L8_3 = L8_3.skinIdCache
        L8_3 = L8_3[L7_3]
        if not L8_3 then
          L8_3 = _G
          L8_3 = L8_3.download_item
          L9_3 = L7_3
          L8_3(L9_3)
          L8_3 = _G
          L8_3 = L8_3.skinIdCache
          L8_3[L7_3] = true
        end
        L6_3.ItemId = L7_3
        L8_3 = L2_2
        L9_3 = L8_3
        L8_3 = L8_3.Set
        L10_3 = A0_3
        L11_3 = L6_3
        L8_3(L9_3, L10_3, L11_3)
        L8_3 = A0_2.AvatarComponent2
        L9_3 = L8_3
        L8_3 = L8_3.OnRep_BodySlotStateChanged
        L8_3(L9_3)
      end
    end
  end
  
  L4_2 = false
  L5_2 = 0
  L7_2 = L2_2
  L6_2 = L2_2.Num
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L2_2
    L9_2 = L2_2.Get
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = L9_2.SlotID
      L11_2 = _G
      L11_2 = L11_2.CustSlotType
      L11_2 = L11_2.GlideEquipemtSlot
      if L10_2 == L11_2 then
        L4_2 = true
        break
      end
    end
  end
  if not L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.Add
    L7_2 = {}
    L8_2 = _G
    L8_2 = L8_2.CustSlotType
    L8_2 = L8_2.GlideEquipemtSlot
    L7_2.SlotID = L8_2
    L7_2.ItemId = 0
    L5_2(L6_2, L7_2)
  end
  L5_2 = 0
  L7_2 = L2_2
  L6_2 = L2_2.Num
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2
    L10_2 = L8_2
    L11_2 = _G
    L11_2 = L11_2.SuitSkin
    L12_2 = _G
    L12_2 = L12_2.CustSlotType
    L12_2 = L12_2.ClothesEquipemtSlot
    L13_2 = false
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L3_2
    L10_2 = L8_2
    L11_2 = _G
    L11_2 = L11_2.BagSkin
    L12_2 = _G
    L12_2 = L12_2.CustSlotType
    L12_2 = L12_2.BackpackEquipemtSlot
    L13_2 = true
    L14_2 = L1_2.GetEquipmentBagLevel
    L15_2 = "LastBackApplyValue"
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L9_2 = L3_2
    L10_2 = L8_2
    L11_2 = _G
    L11_2 = L11_2.HelmetSkin
    L12_2 = _G
    L12_2 = L12_2.CustSlotType
    L12_2 = L12_2.HelmetEquipemtSlot
    L13_2 = true
    L14_2 = L1_2.GetEquipmentHelmetLevel
    L15_2 = "LastHelmetApplyValue"
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L9_2 = L3_2
    L10_2 = L8_2
    L11_2 = _G
    L11_2 = L11_2.GliderSkin
    L12_2 = _G
    L12_2 = L12_2.CustSlotType
    L12_2 = L12_2.GlideEquipemtSlot
    L13_2 = false
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L3_2
    L10_2 = L8_2
    L11_2 = _G
    L11_2 = L11_2.ParachuteSkin
    L12_2 = _G
    L12_2 = L12_2.CustSlotType
    L12_2 = L12_2.ParachuteEquipemtSlot
    L13_2 = false
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

L22_1[L23_1] = L24_1
L22_1 = "_G"
L22_1 = _ENV[L22_1]
L23_1 = "ApplyWeaponSkins"

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = pcall
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.GetWeaponManager
    L0_3 = L0_3(L1_3)
    L1_3 = slua
    L1_3 = L1_3.isValid
    L2_3 = L0_3
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L1_3 = 1
    L2_3 = 3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L6_3 = L0_3
      L5_3 = L0_3.GetInventoryWeaponByPropSlot
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = slua
      L6_3 = L6_3.isValid
      L7_3 = L5_3
      L6_3 = L6_3(L7_3)
      if L6_3 then
        L6_3 = slua
        L6_3 = L6_3.isValid
        L7_3 = L5_3.synData
        L6_3 = L6_3(L7_3)
        if L6_3 then
          L7_3 = L5_3
          L6_3 = L5_3.GetWeaponID
          L6_3 = L6_3(L7_3)
          L7_3 = _G
          L7_3 = L7_3.get_skin_id
          L8_3 = L6_3
          L7_3 = L7_3(L8_3)
          if not L7_3 then
            L7_3 = L6_3
          end
          L8_3 = false
          L9_3 = L5_3.synData
          L10_3 = L9_3
          L9_3 = L9_3.Get
          L11_3 = 7
          L9_3 = L9_3(L10_3, L11_3)
          if L9_3 then
            L10_3 = L9_3.defineID
            if L10_3 then
              L10_3 = L9_3.defineID
              L10_3 = L10_3.TypeSpecificID
              if L10_3 ~= L7_3 then
                L10_3 = L9_3.defineID
                L10_3.TypeSpecificID = L7_3
                L10_3 = L5_3.synData
                L11_3 = L10_3
                L10_3 = L10_3.Set
                L12_3 = 7
                L13_3 = L9_3
                L10_3(L11_3, L12_3, L13_3)
                L10_3 = L5_3.SetWeaponAvatarID
                if L10_3 then
                  L10_3 = pcall
                  
                  function L11_3()
                    local L0_4, L1_4, L2_4
                    L0_4 = L5_3
                    L1_4 = L0_4
                    L0_4 = L0_4.SetWeaponAvatarID
                    L2_4 = L7_3
                    L0_4(L1_4, L2_4)
                  end
                  
                  L10_3(L11_3)
                end
                L10_3 = _G
                L10_3 = L10_3.skinIdCache
                L10_3 = L10_3[L7_3]
                if not L10_3 then
                  L10_3 = _G
                  L10_3 = L10_3.download_item
                  L11_3 = L7_3
                  L10_3(L11_3)
                  L10_3 = _G
                  L10_3 = L10_3.skinIdCache
                  L10_3[L7_3] = true
                end
                L8_3 = true
              end
            end
          end
          if 10000000 <= L7_3 then
            L10_3 = _G
            L10_3 = L10_3.VIP_Attachments
            if L10_3 then
              L10_3 = _G
              L10_3 = L10_3.VIP_Attachments
              L10_3 = L10_3[L7_3]
              if L10_3 then
                L10_3 = 0
                L11_3 = 5
                L12_3 = 1
                for L13_3 = L10_3, L11_3, L12_3 do
                  L14_3 = L5_3.synData
                  L15_3 = L14_3
                  L14_3 = L14_3.Get
                  L16_3 = L13_3
                  L14_3 = L14_3(L15_3, L16_3)
                  if L14_3 then
                    L15_3 = slua
                    L15_3 = L15_3.IndexReference
                    L16_3 = L14_3
                    L17_3 = "defineID"
                    L15_3 = L15_3(L16_3, L17_3)
                    if L15_3 then
                      L16_3 = L15_3.TypeSpecificID
                      if L16_3 and 0 < L16_3 then
                        L17_3 = _G
                        L17_3 = L17_3.BaseAttachToIndex
                        L17_3 = L17_3[L16_3]
                        if not L17_3 then
                          L17_3 = _G
                          L17_3 = L17_3.VipAttachToIndex
                          L17_3 = L17_3[L16_3]
                        end
                        if L17_3 then
                          L18_3 = _G
                          L18_3 = L18_3.VIP_Attachments
                          L18_3 = L18_3[L7_3]
                          L18_3 = L18_3[L17_3]
                          if L18_3 then
                            L18_3 = _G
                            L18_3 = L18_3.VIP_Attachments
                            L18_3 = L18_3[L7_3]
                            L18_3 = L18_3[L17_3]
                            if 0 < L18_3 then
                              L18_3 = _G
                              L18_3 = L18_3.VIP_Attachments
                              L18_3 = L18_3[L7_3]
                              L18_3 = L18_3[L17_3]
                              if L18_3 ~= L16_3 then
                                L19_3 = L14_3.defineID
                                L19_3.TypeSpecificID = L18_3
                                L19_3 = L5_3.synData
                                L20_3 = L19_3
                                L19_3 = L19_3.Set
                                L21_3 = L13_3
                                L22_3 = L14_3
                                L19_3(L20_3, L21_3, L22_3)
                                L19_3 = _G
                                L19_3 = L19_3.skinIdCache2
                                L19_3 = L19_3[L18_3]
                                if not L19_3 then
                                  L19_3 = _G
                                  L19_3 = L19_3.download_item
                                  if L19_3 then
                                    L19_3 = pcall
                                    L20_3 = _G
                                    L20_3 = L20_3.download_item
                                    L21_3 = L18_3
                                    L19_3(L20_3, L21_3)
                                  end
                                  L19_3 = _G
                                  L19_3 = L19_3.skinIdCache2
                                  L19_3[L18_3] = true
                                end
                                L8_3 = true
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
          if L8_3 then
            L10_3 = L5_3.DelayHandleAvatarMeshChanged
            if L10_3 then
              L10_3 = pcall
              
              function L11_3()
                local L0_4, L1_4
                L0_4 = L5_3
                L1_4 = L0_4
                L0_4 = L0_4.DelayHandleAvatarMeshChanged
                L0_4(L1_4)
              end
              
              L10_3(L11_3)
            end
            L10_3 = L5_3.OnRep_synData
            if L10_3 then
              L10_3 = pcall
              
              function L11_3()
                local L0_4, L1_4
                L0_4 = L5_3
                L1_4 = L0_4
                L0_4 = L0_4.OnRep_synData
                L0_4(L1_4)
              end
              
              L10_3(L11_3)
            end
          end
        end
      end
    end
  end
  
  L1_2(L2_2)
end

L22_1[L23_1] = L24_1
L22_1 = "_G"
L22_1 = _ENV[L22_1]
L23_1 = "ApplyVehicleSkins"

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = pcall
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.GetCurrentVehicle
    L0_3 = L0_3(L1_3)
    L1_3 = slua
    L1_3 = L1_3.isValid
    L2_3 = L0_3
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L1_3 = _G
      L1_3.LastVehicleEntity = nil
      return
    end
    L1_3 = Game
    L2_3 = L1_3
    L1_3 = L1_3.IsDriver
    L3_3 = A0_2.Object
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      return
    end
    L1_3 = L0_3.VehicleAvatarComponent_BP
    if not L1_3 then
      L2_3 = L0_3
      L1_3 = L0_3.GetAvatarComponent
      L1_3 = L1_3(L2_3)
    end
    L2_3 = slua
    L2_3 = L2_3.isValid
    L3_3 = L1_3
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      return
    end
    L2_3 = 0
    L3_3 = L0_3.AvatarDefaultCfg
    if L3_3 then
      L3_3 = L0_3.AvatarDefaultCfg
      L2_3 = L3_3.TypeSpecificID
    end
    if L2_3 == 0 then
      L3_3 = L1_3.VehicleNetAvatarData
      if L3_3 then
        L3_3 = L1_3.VehicleNetAvatarData
        L3_3 = L3_3.ItemDefineID
        if L3_3 then
          L3_3 = L1_3.VehicleNetAvatarData
          L3_3 = L3_3.ItemDefineID
          L2_3 = L3_3.TypeSpecificID
        end
      end
    end
    if L2_3 == 0 then
      return
    end
    L3_3 = _G
    L3_3 = L3_3.get_vehicle_skin_id
    L4_3 = L2_3
    L3_3 = L3_3(L4_3)
    L5_3 = L1_3
    L4_3 = L1_3.GetCurItemAvatarID
    L4_3 = L4_3(L5_3)
    if L3_3 and L3_3 ~= 0 and L4_3 ~= L3_3 then
      L5_3 = _G
      L5_3 = L5_3.skinIdCache
      L5_3 = L5_3[L3_3]
      if not L5_3 then
        L5_3 = _G
        L5_3 = L5_3.download_item
        if L5_3 then
          L5_3 = pcall
          L6_3 = _G
          L6_3 = L6_3.download_item
          L7_3 = L3_3
          L5_3(L6_3, L7_3)
        end
        L5_3 = _G
        L5_3 = L5_3.skinIdCache
        L5_3[L3_3] = true
      end
      L5_3 = L1_3.VehicleNetAvatarData
      if L5_3 then
        L5_3 = L1_3.VehicleNetAvatarData
        L5_3 = L5_3.ItemDefineID
        if L5_3 then
          L5_3 = L1_3.VehicleNetAvatarData
          L5_3 = L5_3.ItemDefineID
          L5_3.TypeSpecificID = L3_3
          L5_3 = L1_3.VehicleNetAvatarData
          L6_3 = A0_2.PlayerUID
          L5_3.SkinOwnerUID = L6_3
        end
      end
      L5_3 = _G
      L5_3 = L5_3.LastVehicleEntity
      if L5_3 == L0_3 then
        L5_3 = _G
        L5_3 = L5_3.CurrentEquipVehicleID
        if L5_3 == L3_3 then
          goto lbl_111
        end
      end
      L5_3 = _G
      L5_3.LastVehicleEntity = L0_3
      L5_3 = _G
      L5_3.CurrentEquipVehicleID = L3_3
      L5_3 = pcall
      
      function L6_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = L4_3
        L1_3.lastEquipedAvatarId = L0_4
        L0_4 = L1_3.ShowVehicleSwitchEffect
        if L0_4 then
          L0_4 = L1_3
          L1_4 = L0_4
          L0_4 = L0_4.ShowVehicleSwitchEffect
          L0_4(L1_4)
        end
        L0_4 = L3_3
        L1_3.ClientUsedAvatarID = L0_4
        L0_4 = L3_3
        L0_3.ClientUsedAvatarID = L0_4
        L0_4 = L1_3.ChangeItemAvatar
        if L0_4 then
          L0_4 = L1_3
          L1_4 = L0_4
          L0_4 = L0_4.ChangeItemAvatar
          L2_4 = L3_3
          L3_4 = false
          L0_4(L1_4, L2_4, L3_4)
        end
      end
      
      L5_3(L6_3)
      goto lbl_118
      ::lbl_111::
      L5_3 = L1_3.ChangeItemAvatar
      if L5_3 then
        L6_3 = L1_3
        L5_3 = L1_3.ChangeItemAvatar
        L7_3 = L3_3
        L8_3 = false
        L5_3(L6_3, L7_3, L8_3)
      end
      ::lbl_118::
      L5_3 = L1_3.EnableHighTireLight
      if L5_3 then
        L6_3 = L1_3
        L5_3 = L1_3.EnableHighTireLight
        L7_3 = true
        L8_3 = L3_3
        L5_3(L6_3, L7_3, L8_3)
      end
      L5_3 = L0_3.UpdateParticle
      if L5_3 then
        L5_3 = pcall
        
        function L6_3()
          local L0_4, L1_4, L2_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.UpdateParticle
          L2_4 = L3_3
          L0_4(L1_4, L2_4)
        end
        
        L5_3(L6_3)
      end
      L5_3 = L0_3.ChangeParticles
      if L5_3 then
        L5_3 = pcall
        
        function L6_3()
          local L0_4, L1_4, L2_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.ChangeParticles
          L2_4 = L3_3
          L0_4(L1_4, L2_4)
        end
        
        L5_3(L6_3)
      end
      L5_3 = L0_3.ReActivateExhaustParticle
      if L5_3 then
        L5_3 = pcall
        
        function L6_3()
          local L0_4, L1_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.ReActivateExhaustParticle
          L0_4(L1_4)
        end
        
        L5_3(L6_3)
      end
      L5_3 = import
      L6_3 = "VehicleLicenseNumberComponent"
      L5_3 = L5_3(L6_3)
      L7_3 = L0_3
      L6_3 = L0_3.GetComponentByClass
      L8_3 = L5_3
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = slua
      L7_3 = L7_3.isValid
      L8_3 = L6_3
      L7_3 = L7_3(L8_3)
      if L7_3 then
        L7_3 = L6_3.LicensePlate
        if L7_3 then
          L7_3 = L6_3.LicensePlate
          L7_3.ItemID = L3_3
          L7_3 = L6_3.LicensePlate
          L8_3 = L3_3 + 1000
          L7_3.ChassisLightId = L8_3
        end
        L7_3 = L6_3.PreChangeEffect
        if L7_3 then
          L8_3 = L6_3
          L7_3 = L6_3.PreChangeEffect
          L7_3(L8_3)
        end
        L7_3 = L6_3.PreChangeChassisLight
        if L7_3 then
          L8_3 = L6_3
          L7_3 = L6_3.PreChangeChassisLight
          L7_3(L8_3)
        end
      end
      L7_3 = L0_3.SetVehicleMusicPlayState
      if L7_3 then
        L8_3 = L0_3
        L7_3 = L0_3.SetVehicleMusicPlayState
        L9_3 = true
        L7_3(L8_3, L9_3)
      end
    end
  end
  
  L1_2(L2_2)
end

L22_1[L23_1] = L24_1
L22_1 = "_G"
L22_1 = _ENV[L22_1]
L23_1 = "HandlePetLogic"

function L24_1()
  local L0_2, L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = _G
    L0_3 = L0_3.PetSkin
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.PetSkin
      if L0_3 ~= 0 then
        L0_3 = _G
        L0_3 = L0_3.PetSkin
        if L0_3 ~= 50000 then
          L0_3 = _G
          L0_3 = L0_3.PetSkin
          L1_3 = _G
          L1_3 = L1_3.LastAppliedPet
          if L0_3 ~= L1_3 then
            goto lbl_20
          end
        end
      end
    end
    do return end
    ::lbl_20::
    L0_3 = _G
    L0_3 = L0_3.skinIdCache
    L1_3 = _G
    L1_3 = L1_3.PetSkin
    L0_3 = L0_3[L1_3]
    if not L0_3 then
      L0_3 = _G
      L0_3 = L0_3.download_item
      L1_3 = _G
      L1_3 = L1_3.PetSkin
      L0_3(L1_3)
      L0_3 = _G
      L0_3 = L0_3.skinIdCache
      L1_3 = _G
      L1_3 = L1_3.PetSkin
      L0_3[L1_3] = true
    end
    L0_3 = require
    L1_3 = "client.module_framework.ModuleManager"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = L0_3.GetModule
      L2_3 = L0_3.CommonModuleConfig
      L2_3 = L2_3.logic_pet
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L2_3 = L1_3.SetCurPetID
        if L2_3 then
          L3_3 = L1_3
          L2_3 = L1_3.SetCurPetID
          L4_3 = _G
          L4_3 = L4_3.PetSkin
          L2_3(L3_3, L4_3)
        end
        L2_3 = L1_3.EquipPet
        if L2_3 then
          L3_3 = L1_3
          L2_3 = L1_3.EquipPet
          L4_3 = _G
          L4_3 = L4_3.PetSkin
          L2_3(L3_3, L4_3)
        end
      end
    end
    L1_3 = _G
    L2_3 = _G
    L2_3 = L2_3.PetSkin
    L1_3.LastAppliedPet = L2_3
  end
  
  L0_2(L1_2)
end

L22_1[L23_1] = L24_1
L22_1 = _G
L23_1 = "DeadBoxSkins"
L24_1 = _G
L25_1 = "DeadBoxSkins"
L24_1 = L24_1[L25_1]
if not L24_1 then
  L24_1 = {}
end
L22_1[L23_1] = L24_1
L22_1 = _G
L23_1 = "AlreadyChangedSet"
L24_1 = _G
L25_1 = "AlreadyChangedSet"
L24_1 = L24_1[L25_1]
if not L24_1 then
  L24_1 = {}
end
L22_1[L23_1] = L24_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A0_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.X
  L4_2 = A1_2.X
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.Y
  L5_2 = A1_2.Y
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.Z
  L6_2 = A1_2.Z
  L5_2 = L5_2 - L6_2
  L6_2 = L3_2 * L3_2
  L7_2 = L4_2 * L4_2
  L6_2 = L6_2 + L7_2
  L7_2 = L5_2 * L5_2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2 * A2_2
  L6_2 = L6_2 < L7_2
  return L6_2
end

L24_1 = _G
L25_1 = "DeadBox_TemperRequest"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerCharacterSafety
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = import
  L3_2 = "GameplayStatics"
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = import
    L4_2 = "Actor"
    L3_2 = L3_2(L4_2)
    L4_2 = require
    L5_2 = "client.common.ui_util"
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L4_2.GetGameInstance
      L5_2 = L5_2()
      if L5_2 then
        L6_2 = import
        L7_2 = "PlayerTombBox"
        L6_2 = L6_2(L7_2)
        L7_2 = L2_2.GetAllActorsOfClass
        L8_2 = L5_2
        L9_2 = L6_2
        L10_2 = slua
        L10_2 = L10_2.Array
        L11_2 = UEnums
        L11_2 = L11_2.EPropertyClass
        L11_2 = L11_2.Object
        L12_2 = L3_2
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L10_2(L11_2, L12_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
        L8_2 = pairs
        L9_2 = L7_2
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = slua
          L13_2 = L13_2.isValid
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          if L13_2 then
            L13_2 = L12_2.DamageCauser
            if L13_2 then
              L14_2 = L13_2.Playerkey
              L15_2 = A0_2.Playerkey
              if L14_2 == L15_2 then
                L14_2 = L12_2.DeadBoxAvatarComponent_BP
                if L14_2 then
                  L15_2 = L22_1
                  L16_2 = _G
                  L16_2 = L16_2.AlreadyChangedSet
                  L17_2 = L12_2
                  L15_2 = L15_2(L16_2, L17_2)
                  if not L15_2 then
                    L16_2 = L12_2
                    L15_2 = L12_2.K2_GetActorLocation
                    L15_2 = L15_2(L16_2)
                    L16_2 = false
                    L17_2 = pairs
                    L18_2 = _G
                    L18_2 = L18_2.DeadBoxSkins
                    L17_2, L18_2, L19_2 = L17_2(L18_2)
                    for L20_2, L21_2 in L17_2, L18_2, L19_2 do
                      L22_2 = L23_1
                      L23_2 = L21_2.location
                      L24_2 = L15_2
                      L25_2 = 1.0
                      L22_2 = L22_2(L23_2, L24_2, L25_2)
                      if L22_2 then
                        L23_2 = L14_2
                        L22_2 = L14_2.ResetItemAvatar
                        L22_2(L23_2)
                        L23_2 = L14_2
                        L22_2 = L14_2.PreChangeItemAvatar
                        L24_2 = L21_2.SkinID
                        L22_2(L23_2, L24_2)
                        L23_2 = L14_2
                        L22_2 = L14_2.SyncChangeItemAvatar
                        L24_2 = L21_2.SkinID
                        L22_2(L23_2, L24_2)
                        L22_2 = table
                        L22_2 = L22_2.insert
                        L23_2 = _G
                        L23_2 = L23_2.AlreadyChangedSet
                        L24_2 = L12_2
                        L22_2(L23_2, L24_2)
                        L16_2 = true
                        break
                      end
                    end
                    if not L16_2 then
                      L17_2 = 0
                      L18_2 = L1_2.CurrentVehicle
                      if L18_2 then
                        L19_2 = _G
                        L19_2 = L19_2.CurrentEquipVehicleID
                        if L19_2 then
                          L19_2 = _G
                          L19_2 = L19_2.CurrentEquipVehicleID
                          if L19_2 ~= 0 then
                            L19_2 = tonumber
                            L20_2 = tostring
                            L21_2 = _G
                            L21_2 = L21_2.CurrentEquipVehicleID
                            L20_2 = L20_2(L21_2)
                            L21_2 = "1"
                            L20_2 = L20_2 .. L21_2
                            L19_2 = L19_2(L20_2)
                            L17_2 = L19_2 or L17_2
                            if not L19_2 then
                              L17_2 = 0
                            end
                        end
                      end
                      else
                        L20_2 = L1_2
                        L19_2 = L1_2.GetCurrentWeapon
                        L19_2 = L19_2(L20_2)
                        if L19_2 then
                          L20_2 = L19_2.synData
                          if L20_2 then
                            L20_2 = L19_2.synData
                            L21_2 = L20_2
                            L20_2 = L20_2.Get
                            L22_2 = 7
                            L20_2 = L20_2(L21_2, L22_2)
                          end
                          if L20_2 then
                            L21_2 = L20_2.defineID
                            if L21_2 then
                              L21_2 = L20_2.defineID
                              L17_2 = L21_2.TypeSpecificID
                            end
                          end
                        end
                      end
                      if L17_2 ~= 0 then
                        L20_2 = L14_2
                        L19_2 = L14_2.ResetItemAvatar
                        L19_2(L20_2)
                        L20_2 = L14_2
                        L19_2 = L14_2.PreChangeItemAvatar
                        L21_2 = L17_2
                        L19_2(L20_2, L21_2)
                        L20_2 = L14_2
                        L19_2 = L14_2.SyncChangeItemAvatar
                        L21_2 = L17_2
                        L19_2(L20_2, L21_2)
                        L19_2 = table
                        L19_2 = L19_2.insert
                        L20_2 = _G
                        L20_2 = L20_2.DeadBoxSkins
                        L21_2 = {}
                        L21_2.location = L15_2
                        L21_2.SkinID = L17_2
                        L19_2(L20_2, L21_2)
                        L19_2 = table
                        L19_2 = L19_2.insert
                        L20_2 = _G
                        L20_2 = L20_2.AlreadyChangedSet
                        L21_2 = L12_2
                        L19_2(L20_2, L21_2)
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

L24_1[L25_1] = L26_1
L24_1 = "_G"
L24_1 = _ENV[L24_1]
L25_1 = "AKFakeKillCounts"
L26_1 = "_G"
L26_1 = _ENV[L26_1]
L27_1 = "AKFakeKillCounts"
L26_1 = L26_1[L27_1]
if not L26_1 then
  L26_1 = {}
end
L24_1[L25_1] = L26_1
L24_1 = "_G"
L24_1 = _ENV[L24_1]
L25_1 = "ForceEnableKillCounterUI"

function L26_1()
  local L0_2, L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = package
    L0_3 = L0_3.loaded
    L0_3 = L0_3["GameLua.Mod.BaseMod.Client.KillCounter.KillCounterUISubsystem"]
    if not L0_3 then
      L0_3 = require
      L1_3 = "GameLua.Mod.BaseMod.Client.KillCounter.KillCounterUISubsystem"
      L0_3 = L0_3(L1_3)
    end
    if L0_3 then
      L1_3 = L0_3.__inner_impl
      if L1_3 then
        L1_3 = _G
        L1_3 = L1_3.KCUISystemHacked2
        if not L1_3 then
          L1_3 = L0_3.__inner_impl
          
          function L2_3()
            local L0_4, L1_4
            L0_4 = true
            return L0_4
          end
          
          L1_3.CheckSupportKCUI = L2_3
          
          function L2_3(A0_4, A1_4, A2_4)
            local L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4
            L3_4 = slua
            L3_4 = L3_4.isValid
            L4_4 = A1_4
            L3_4 = L3_4(L4_4)
            if L3_4 then
              L4_4 = A1_4
              L3_4 = A1_4.GetWeaponID
              L3_4 = L3_4(L4_4)
              L5_4 = A0_4
              L4_4 = A0_4.UpdateMainKillCounterUI
              L6_4 = true
              L7_4 = L3_4
              L8_4 = _G
              L8_4 = L8_4.get_skin_id
              L9_4 = L3_4
              L8_4 = L8_4(L9_4)
              if not L8_4 then
                L8_4 = L3_4
              end
              L4_4(L5_4, L6_4, L7_4, L8_4)
            else
              L4_4 = A0_4
              L3_4 = A0_4.UpdateMainKillCounterUI
              L5_4 = false
              L3_4(L4_4, L5_4)
            end
          end
          
          L1_3.CheckNeedMainKillCounterUI = L2_3
          L2_3 = L1_3.UpdateMainKillCounterUI
          
          function L3_3(A0_4, A1_4, A2_4, A3_4)
            local L4_4, L5_4, L6_4, L7_4, L8_4
            if A1_4 then
              L4_4 = _G
              L4_4 = L4_4.get_skin_id
              L5_4 = A2_4
              L4_4 = L4_4(L5_4)
              A3_4 = L4_4 or A3_4
              if not L4_4 then
              end
            end
            L4_4 = L2_3
            if L4_4 then
              L4_4 = L2_3
              L5_4 = A0_4
              L6_4 = A1_4
              L7_4 = A2_4
              L8_4 = A3_4
              L4_4(L5_4, L6_4, L7_4, L8_4)
            end
          end
          
          L1_3.UpdateMainKillCounterUI = L3_3
          L3_3 = _G
          L3_3.KCUISystemHacked2 = true
        end
      end
    end
    L1_3 = require
    L2_3 = "client.module_framework.ModuleManager"
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L2_3 = L1_3.GetModule
      L3_3 = L1_3.CommonModuleConfig
      L3_3 = L3_3.LogicKillCounter
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L3_3 = _G
        L3_3 = L3_3.KCLogicHacked2
        if not L3_3 then
          function L3_3()
            local L0_4, L1_4
            
            L0_4 = true
            return L0_4
          end
          
          L2_3.CheckSupportKC = L3_3
          
          function L3_3()
            local L0_4, L1_4
            L0_4 = true
            return L0_4
          end
          
          L2_3.CheckSupportKillCounterAvatar = L3_3
          
          function L3_3()
            local L0_4, L1_4
            L0_4 = true
            return L0_4
          end
          
          L2_3.CheckHasWeaponKillCounter = L3_3
          
          function L3_3()
            local L0_4, L1_4
            L0_4 = 2100004
            return L0_4
          end
          
          L2_3.GetBaseKillCounterIdByWeaponId = L3_3
          
          function L3_3()
            local L0_4, L1_4
            L0_4 = 2100004
            return L0_4
          end
          
          L2_3.GetEquipedKillCounterId = L3_3
          
          function L3_3()
            local L0_4, L1_4
            L0_4 = 2100004
            return L0_4
          end
          
          L2_3.GetMyEquipedKillCounterId = L3_3
          
          function L3_3(A0_4, A1_4, A2_4)
            local L3_4
            L3_4 = _G
            L3_4 = L3_4.AKFakeKillCounts
            L3_4 = L3_4[A2_4]
            if not L3_4 then
              L3_4 = 0
            end
            return L3_4
          end
          
          L2_3.GetOneWeaponKillCountInBattle = L3_3
          
          function L3_3(A0_4, A1_4, A2_4)
            local L3_4
            L3_4 = _G
            L3_4 = L3_4.AKFakeKillCounts
            L3_4 = L3_4[A2_4]
            if not L3_4 then
              L3_4 = 0
            end
            return L3_4
          end
          
          L2_3.GetWeaponKillCountByUid = L3_3
          L3_3 = _G
          L3_3.KCLogicHacked2 = true
        end
      end
    end
    L2_3 = "GameLua.Mod.BaseMod.Client.KillInfoTips.KillInfo"
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3[L2_3]
    if not L3_3 then
      L3_3 = require
      L4_3 = L2_3
      L3_3 = L3_3(L4_3)
    end
    if L3_3 then
      L4_3 = L3_3.__inner_impl
      if L4_3 then
        L4_3 = _G
        L4_3 = L4_3.KillInfoCounterHacked
        if not L4_3 then
          L4_3 = L3_3.__inner_impl
          L4_3 = L4_3.FileItem
          L5_3 = L3_3.__inner_impl
          
          function L6_3(A0_4, A1_4)
            local L2_4, L3_4, L4_4
            L2_4 = pcall
            
            function L3_4()
              local L0_5, L1_5, L2_5, L3_5, L4_5, L5_5, L6_5, L7_5, L8_5, L9_5, L10_5, L11_5, L12_5, L13_5
              L0_5 = require
              L1_5 = "GameLua.GameCore.Data.GameplayData"
              L0_5 = L0_5(L1_5)
              L0_5 = L0_5.GetPlayerCharacter
              L0_5 = L0_5()
              L1_5 = slua
              L1_5 = L1_5.isValid
              L2_5 = L0_5
              L1_5 = L1_5(L2_5)
              if L1_5 then
                L1_5 = A1_4.Causer
                L3_5 = L0_5
                L2_5 = L0_5.GetPlayerNameSafety
                L2_5 = L2_5(L3_5)
                if L1_5 == L2_5 then
                  L2_5 = L0_5
                  L1_5 = L0_5.GetCurrentWeapon
                  L1_5 = L1_5(L2_5)
                  L2_5 = slua
                  L2_5 = L2_5.isValid
                  L3_5 = L1_5
                  L2_5 = L2_5(L3_5)
                  if L2_5 then
                    L3_5 = L1_5
                    L2_5 = L1_5.GetWeaponID
                    L2_5 = L2_5(L3_5)
                    L3_5 = _G
                    L3_5 = L3_5.get_skin_id
                    L4_5 = L2_5
                    L3_5 = L3_5(L4_5)
                    if L3_5 then
                      A1_4.CauserWeaponAvatarID = L3_5
                    end
                    L4_5 = _G
                    L4_5 = L4_5.SuitSkin
                    if L4_5 ~= 0 then
                      L4_5 = _G
                      L4_5 = L4_5.SuitSkin
                      A1_4.CauserClothAvatarID = L4_5
                    end
                    L4_5 = true
                    L5_5 = import
                    L6_5 = "LinearColor"
                    L5_5 = L5_5(L6_5)
                    L6_5 = 1.0
                    L7_5 = 0.8
                    L8_5 = 0.0
                    L9_5 = 1.0
                    L5_5 = L5_5(L6_5, L7_5, L8_5, L9_5)
                    A1_4.UseColor = L5_5
                    A1_4.IsUseColor = L4_5
                    L4_5 = A1_4.ResultHealthStatus
                    if L4_5 == 2 then
                      L4_5 = _G
                      L4_5 = L4_5.AKFakeKillCounts
                      L5_5 = _G
                      L5_5 = L5_5.AKFakeKillCounts
                      L5_5 = L5_5[L2_5]
                      if not L5_5 then
                        L5_5 = 0
                      end
                      L5_5 = L5_5 + 1
                      L4_5[L2_5] = L5_5
                      L4_5 = require
                      L5_5 = "client.slua_ui_framework.manager"
                      L4_5 = L4_5(L5_5)
                      L5_5 = L4_5.GetUI
                      L6_5 = L4_5.UI_Config_InGame
                      L6_5 = L6_5.MainKillCounter
                      L5_5 = L5_5(L6_5)
                      if L5_5 then
                        L6_5 = L5_5.UpdateWeaponID
                        if L6_5 then
                          L6_5 = L3_5 or L6_5
                          if not L3_5 then
                            L7_5 = L1_5
                            L6_5 = L1_5.GetWeaponMainAvatarID
                            L6_5 = L6_5(L7_5)
                          end
                          L8_5 = L5_5
                          L7_5 = L5_5.UpdateWeaponID
                          L9_5 = L2_5
                          L10_5 = L6_5
                          L7_5(L8_5, L9_5, L10_5)
                          L7_5 = L1_3.GetModule
                          L8_5 = L1_3.CommonModuleConfig
                          L8_5 = L8_5.LogicKillCounter
                          L7_5 = L7_5(L8_5)
                          L9_5 = L7_5
                          L8_5 = L7_5.GetEquipedKillCounterId
                          L10_5 = 0
                          L11_5 = L6_5
                          L8_5 = L8_5(L9_5, L10_5, L11_5)
                          L10_5 = L5_5
                          L9_5 = L5_5.SetKillCounterItemShowWithNum
                          L11_5 = L8_5
                          L12_5 = _G
                          L12_5 = L12_5.AKFakeKillCounts
                          L12_5 = L12_5[L2_5]
                          L13_5 = L6_5
                          L9_5(L10_5, L11_5, L12_5, L13_5)
                        end
                      end
                    end
                  end
                end
              end
            end
            
            L2_4(L3_4)
            L2_4 = L4_3
            if L2_4 then
              L2_4 = L4_3
              L3_4 = A0_4
              L4_4 = A1_4
              return L2_4(L3_4, L4_4)
            end
          end
          
          L5_3.FileItem = L6_3
          L5_3 = _G
          L5_3.KillInfoCounterHacked = true
        end
      end
    end
    L4_3 = package
    L4_3 = L4_3.loaded
    L4_3 = L4_3["GameLua.Mod.BaseMod.Client.MainControlUI.SwitchWeaponSlotMode2"]
    if not L4_3 then
      L4_3 = require
      L5_3 = "GameLua.Mod.BaseMod.Client.MainControlUI.SwitchWeaponSlotMode2"
      L4_3 = L4_3(L5_3)
    end
    if L4_3 then
      L5_3 = L4_3.__inner_impl
      if L5_3 then
        L5_3 = _G
        L5_3 = L5_3.SlotBaseHacked
        if not L5_3 then
          L5_3 = L4_3.__inner_impl
          
          function L6_3(A0_4)
            local L1_4, L2_4, L3_4, L4_4
            L1_4 = A0_4.KillCounterImg
            if L1_4 then
              L1_4 = slua
              L1_4 = L1_4.isValid
              L2_4 = A0_4.KillCounterImg
              L1_4 = L1_4(L2_4)
              if L1_4 then
                L1_4 = A0_4.KillCounterImg
                L2_4 = L1_4
                L1_4 = L1_4.SetVisibility
                L3_4 = import
                L4_4 = "ESlateVisibility"
                L3_4 = L3_4(L4_4)
                L3_4 = L3_4.SelfHitTestInvisible
                L1_4(L2_4, L3_4)
              end
            end
          end
          
          L5_3.CheckShowKCIcon = L6_3
          L5_3 = _G
          L5_3.SlotBaseHacked = true
        end
      end
    end
  end
  
  L0_2(L1_2)
end

L24_1[L25_1] = L26_1
L24_1 = "_G"
L24_1 = _ENV[L24_1]
L25_1 = "InitializeSkinModSystem"

function L26_1()
  local L0_2, L1_2, L2_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = package
    L0_3 = L0_3.loaded
    L0_3 = L0_3["client.logic.avatar.LobbyAvatar"]
    if not L0_3 then
      L0_3 = require
      L1_3 = "client.logic.avatar.LobbyAvatar"
      L0_3 = L0_3(L1_3)
    end
    if L0_3 then
      L1_3 = _G
      L1_3 = L1_3.LobbyBypassHacked
      if not L1_3 then
        L1_3 = L0_3.PutonEquipment
        
        function L2_3(A0_4, A1_4, A2_4, A3_4)
          local L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4
          L4_4 = _G
          L4_4 = L4_4.BaseAttachToIndex
          if L4_4 then
            L4_4 = _G
            L4_4 = L4_4.BaseAttachToIndex
            L4_4 = L4_4[A1_4]
          end
          if L4_4 then
            L5_4 = A0_4.GetCurHoldingWeaponSkinID
            if L5_4 then
              L6_4 = A0_4
              L5_4 = A0_4.GetCurHoldingWeaponSkinID
              L5_4 = L5_4(L6_4)
            end
            if L5_4 and 10000000 <= L5_4 then
              L6_4 = _G
              L6_4 = L6_4.VIP_Attachments
              if L6_4 then
                L6_4 = _G
                L6_4 = L6_4.VIP_Attachments
                L6_4 = L6_4[L5_4]
                if L6_4 then
                  L6_4 = _G
                  L6_4 = L6_4.VIP_Attachments
                  L6_4 = L6_4[L5_4]
                  L6_4 = L6_4[L4_4]
                  if L6_4 and 0 < L6_4 then
                    L7_4 = A0_4.HandleDownload
                    if L7_4 then
                      L8_4 = A0_4
                      L7_4 = A0_4.HandleDownload
                      L9_4 = L6_4
                      L10_4 = nil
                      L11_4 = nil
                      L12_4 = false
                      L7_4(L8_4, L9_4, L10_4, L11_4, L12_4)
                    end
                    A1_4 = L6_4
                  end
                end
              end
            end
          end
          L5_4 = L1_3
          if L5_4 then
            L5_4 = L1_3
            L6_4 = A0_4
            L7_4 = A1_4
            L8_4 = A2_4
            L9_4 = A3_4
            return L5_4(L6_4, L7_4, L8_4, L9_4)
          end
        end
        
        L0_3.PutonEquipment = L2_3
        L2_3 = L0_3.CharEquipWeaponByResId
        
        function L3_3(A0_4, A1_4, A2_4, A3_4, A4_4)
          local L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4, L16_4
          L5_4 = nil
          L6_4 = L2_3
          if L6_4 then
            L6_4 = L2_3
            L7_4 = A0_4
            L8_4 = A1_4
            L9_4 = A2_4
            L10_4 = A3_4
            L11_4 = A4_4
            L6_4 = L6_4(L7_4, L8_4, L9_4, L10_4, L11_4)
            L5_4 = L6_4
          end
          if A2_4 then
            L6_4 = A0_4.GetEquipments
            if L6_4 then
              L7_4 = A0_4
              L6_4 = A0_4.GetEquipments
              L6_4 = L6_4(L7_4)
              L7_4 = ipairs
              L8_4 = L6_4
              L7_4, L8_4, L9_4 = L7_4(L8_4)
              for L10_4, L11_4 in L7_4, L8_4, L9_4 do
                L12_4 = _G
                L12_4 = L12_4.BaseAttachToIndex
                if L12_4 then
                  L12_4 = _G
                  L12_4 = L12_4.BaseAttachToIndex
                  L13_4 = L11_4.itemID
                  L12_4 = L12_4[L13_4]
                  if L12_4 then
                    L13_4 = A0_4
                    L12_4 = A0_4.PutonEquipment
                    L14_4 = L11_4.itemID
                    L15_4 = L11_4.CustomInfo
                    L16_4 = {}
                    L16_4.bIsUse = false
                    L12_4(L13_4, L14_4, L15_4, L16_4)
                  end
                end
              end
            end
          end
          return L5_4
        end
        
        L0_3.CharEquipWeaponByResId = L3_3
        L3_3 = _G
        L3_3.LobbyBypassHacked = true
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3
    L0_3 = package
    L0_3 = L0_3.loaded
    L0_3 = L0_3["client.slua.component.item.ItemChildren.Common_Items_UIBP"]
    if not L0_3 then
      L0_3 = require
      L1_3 = "client.slua.component.item.ItemChildren.Common_Items_UIBP"
      L0_3 = L0_3(L1_3)
    end
    if L0_3 then
      L1_3 = _G
      L1_3 = L1_3.IconBaloHacked
      if not L1_3 then
        L1_3 = L0_3.InitView
        
        function L2_3(A0_4, A1_4, A2_4, A3_4, A4_4)
          local L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4
          if not A4_4 then
            L5_4 = {}
            A4_4 = L5_4
          end
          L5_4 = nil
          L6_4 = _G
          L6_4 = L6_4.get_skin_id
          if L6_4 then
            L6_4 = _G
            L6_4 = L6_4.get_skin_id
            L7_4 = A1_4
            L6_4 = L6_4(L7_4)
            if L6_4 and L6_4 ~= A1_4 then
              L5_4 = L6_4
            end
          end
          L6_4 = _G
          L6_4 = L6_4.BaseAttachToIndex
          if L6_4 then
            L6_4 = _G
            L6_4 = L6_4.BaseAttachToIndex
            L6_4 = L6_4[A1_4]
          end
          if not L5_4 and L6_4 then
            L7_4 = require
            L8_4 = "GameLua.GameCore.Data.GameplayData"
            L7_4 = L7_4(L8_4)
            if L7_4 then
              L8_4 = L7_4.GetPlayerCharacter
              L8_4 = L8_4()
              if L8_4 then
                L9_4 = slua
                L9_4 = L9_4.isValid
                L10_4 = L8_4
                L9_4 = L9_4(L10_4)
                if L9_4 then
                  L10_4 = L8_4
                  L9_4 = L8_4.GetCurrentWeapon
                  L9_4 = L9_4(L10_4)
                  L10_4 = slua
                  L10_4 = L10_4.isValid
                  L11_4 = L9_4
                  L10_4 = L10_4(L11_4)
                  if L10_4 then
                    L11_4 = L9_4
                    L10_4 = L9_4.GetWeaponID
                    L10_4 = L10_4(L11_4)
                    L11_4 = _G
                    L11_4 = L11_4.get_skin_id
                    L12_4 = L10_4
                    L11_4 = L11_4(L12_4)
                    if not L11_4 then
                      L11_4 = L10_4
                    end
                    if 10000000 <= L11_4 then
                      L12_4 = _G
                      L12_4 = L12_4.VIP_Attachments
                      if L12_4 then
                        L12_4 = _G
                        L12_4 = L12_4.VIP_Attachments
                        L12_4 = L12_4[L11_4]
                        if L12_4 then
                          L12_4 = _G
                          L12_4 = L12_4.VIP_Attachments
                          L12_4 = L12_4[L11_4]
                          L12_4 = L12_4[L6_4]
                          if L12_4 and 0 < L12_4 then
                            L5_4 = L12_4
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
          if L5_4 then
            A4_4.displayResId = L5_4
            L7_4 = _G
            L7_4 = L7_4.skinIdCache2
            L7_4 = L7_4[L5_4]
            if not L7_4 then
              L7_4 = _G
              L7_4 = L7_4.download_item
              if L7_4 then
                L7_4 = pcall
                L8_4 = _G
                L8_4 = L8_4.download_item
                L9_4 = L5_4
                L7_4(L8_4, L9_4)
              end
              L7_4 = _G
              L7_4 = L7_4.skinIdCache2
              L7_4[L5_4] = true
            end
          end
          L7_4 = L1_3
          if L7_4 then
            L7_4 = L1_3
            L8_4 = A0_4
            L9_4 = A1_4
            L10_4 = A2_4
            L11_4 = A3_4
            L12_4 = A4_4
            return L7_4(L8_4, L9_4, L10_4, L11_4, L12_4)
          end
        end
        
        L0_3.InitView = L2_3
        L2_3 = _G
        L2_3.IconBaloHacked = true
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = "GameLua.Activity.Commercialize.GamePlay.Vehicle.VehiclePlateLicenseUtil"
    L1_3 = package
    L1_3 = L1_3.loaded
    L1_3 = L1_3[L0_3]
    if not L1_3 then
      L1_3 = require
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
    end
    if L1_3 then
      L2_3 = _G
      L2_3 = L2_3.VehicleEffectHacked
      if not L2_3 then
        function L2_3()
          local L0_4, L1_4
          
          L0_4 = true
          return L0_4
        end
        
        L1_3.CheckIsBetterVehicle = L2_3
        
        function L2_3()
          local L0_4, L1_4
          L0_4 = true
          return L0_4
        end
        
        L1_3.CheckHasUnLockFeature = L2_3
        
        function L2_3()
          local L0_4, L1_4
          L0_4 = true
          return L0_4
        end
        
        L1_3.NeedOpenHighTire = L2_3
        L2_3 = L1_3.GetUpgradeEffectList
        
        function L3_3(A0_4)
          local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4
          L1_4 = require
          L2_4 = "GameLua.GameCore.Data.GameplayData"
          L1_4 = L1_4(L2_4)
          L1_4 = L1_4.GetPlayerCharacter
          L1_4 = L1_4()
          L2_4 = slua
          L2_4 = L2_4.isValid
          L3_4 = L1_4
          L2_4 = L2_4(L3_4)
          if L2_4 then
            L3_4 = L1_4
            L2_4 = L1_4.GetCurrentVehicle
            L2_4 = L2_4(L3_4)
            if L2_4 then
              L3_4 = L1_4
              L2_4 = L1_4.GetCurrentVehicle
              L2_4 = L2_4(L3_4)
              L3_4 = L2_4.VehicleAvatarComponent_BP
              if not L3_4 then
                L4_4 = L2_4
                L3_4 = L2_4.GetAvatarComponent
                L3_4 = L3_4(L4_4)
              end
              L4_4 = slua
              L4_4 = L4_4.isValid
              L5_4 = L3_4
              L4_4 = L4_4(L5_4)
              if L4_4 then
                L4_4 = L3_4.VehicleNetAvatarData
                if L4_4 then
                  L4_4 = L3_4.VehicleNetAvatarData
                  L4_4 = L4_4.ItemDefineID
                  L4_4 = L4_4.TypeSpecificID
                  if L4_4 then
                    goto lbl_39
                  end
                end
                L5_4 = L3_4
                L4_4 = L3_4.GetCurItemAvatarID
                L4_4 = L4_4(L5_4)
                ::lbl_39::
                L5_4 = CDataTable
                L5_4 = L5_4.GetTableData
                L6_4 = "BetterVehicleEffect"
                L7_4 = L4_4
                L5_4 = L5_4(L6_4, L7_4)
                if L5_4 then
                  L6_4 = L5_4.EffectIDList
                  if L6_4 then
                    L6_4 = slua
                    L6_4 = L6_4.Array
                    L7_4 = UEnums
                    L7_4 = L7_4.EPropertyClass
                    L7_4 = L7_4.Int
                    L6_4 = L6_4(L7_4)
                    L7_4 = 0
                    L8_4 = L5_4.EffectIDList
                    L9_4 = L8_4
                    L8_4 = L8_4.Num
                    L8_4 = L8_4(L9_4)
                    L8_4 = L8_4 - 1
                    L9_4 = 1
                    for L10_4 = L7_4, L8_4, L9_4 do
                      L12_4 = L6_4
                      L11_4 = L6_4.Add
                      L13_4 = L5_4.EffectIDList
                      L14_4 = L13_4
                      L13_4 = L13_4.Get
                      L15_4 = L10_4
                      L13_4, L14_4, L15_4 = L13_4(L14_4, L15_4)
                      L11_4(L12_4, L13_4, L14_4, L15_4)
                    end
                    return L6_4
                  end
                end
              end
            end
          end
          L2_4 = L2_3
          if L2_4 then
            L2_4 = L2_3
            L3_4 = A0_4
            return L2_4(L3_4)
          end
          L2_4 = nil
          return L2_4
        end
        
        L1_3.GetUpgradeEffectList = L3_3
        L3_3 = _G
        L3_3.VehicleEffectHacked = true
      end
    end
    L2_3 = package
    L2_3 = L2_3.loaded
    L2_3 = L2_3["GameLua.GameCore.Module.Vehicle.Component.VehicleAvatarComponent"]
    if not L2_3 then
      L2_3 = require
      L3_3 = "GameLua.GameCore.Module.Vehicle.Component.VehicleAvatarComponent"
      L2_3 = L2_3(L3_3)
    end
    if L2_3 then
      L3_3 = L2_3.__inner_impl
      if L3_3 then
        L3_3 = _G
        L3_3 = L3_3.VehicleAvatarSwitchHacked
        if not L3_3 then
          L3_3 = L2_3.__inner_impl
          
          function L4_3(A0_4, A1_4, A2_4)
            local L3_4
            L3_4 = true
            return L3_4
          end
          
          L3_3.CheckCanPlaySkinSwitchEffect = L4_3
          L3_3 = L2_3.__inner_impl
          
          function L4_3(A0_4)
            local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4
            L1_4 = A0_4.curSwitchEffectId
            if L1_4 then
              L1_4 = A0_4.curSwitchEffectId
              if not (L1_4 <= 0) then
                goto lbl_8
              end
            end
            A0_4.curSwitchEffectId = 7303001
            ::lbl_8::
            L2_4 = A0_4
            L1_4 = A0_4.GetOwner
            L1_4 = L1_4(L2_4)
            L2_4 = slua
            L2_4 = L2_4.isValid
            L3_4 = L1_4
            L2_4 = L2_4(L3_4)
            if not L2_4 then
              L2_4 = false
              return L2_4
            end
            L2_4 = A0_4.uSwitchEffectActor
            if L2_4 then
              L3_4 = A0_4
              L2_4 = A0_4.StopSkinSwitchEffect
              L2_4(L3_4)
              L2_4 = A0_4.uSwitchEffectActor
              L3_4 = L2_4
              L2_4 = L2_4.K2_DestroyActor
              L2_4(L3_4)
              A0_4.uSwitchEffectActor = nil
            end
            L2_4 = A0_4.lastEquipedAvatarId
            if L2_4 then
              L2_4 = A0_4.lastEquipedAvatarId
              if not (L2_4 <= 0) then
                goto lbl_42
              end
            end
            L2_4 = L1_4.ClientUsedAvatarID
            if not L2_4 then
              L3_4 = L1_4
              L2_4 = L1_4.GetDefaultAvatarID
              L2_4 = L2_4(L3_4)
              if not L2_4 then
                L2_4 = 0
              end
            end
            A0_4.lastEquipedAvatarId = L2_4
            ::lbl_42::
            L2_4 = L1_4.ClientUsedAvatarID
            if not L2_4 then
              L2_4 = A0_4.lastEquipedAvatarId
              if not L2_4 then
                L2_4 = 0
              end
            end
            L4_4 = A0_4
            L3_4 = A0_4.IsLobbyActor
            L3_4 = L3_4(L4_4)
            L4_4 = slua_GameFrontendHUD
            if L4_4 then
              L4_4 = slua_GameFrontendHUD
              L5_4 = L4_4
              L4_4 = L4_4.GetWorld
              L4_4 = L4_4(L5_4)
            end
            if not L4_4 then
              L5_4 = false
              return L5_4
            end
            L5_4 = require
            L6_4 = "GameLua.Activity.Commercialize.GamePlay.Vehicle.VehiclePlateLicenseUtil"
            L5_4 = L5_4(L6_4)
            L6_4 = L5_4.GetSwitchEffectActorPath
            L6_4 = L6_4()
            L7_4 = import
            L8_4 = L6_4
            L7_4 = L7_4(L8_4)
            L9_4 = L4_4
            L8_4 = L4_4.SpawnActor
            L10_4 = L7_4
            L11_4 = nil
            L12_4 = nil
            L13_4 = nil
            L8_4 = L8_4(L9_4, L10_4, L11_4, L12_4, L13_4)
            A0_4.uSwitchEffectActor = L8_4
            L8_4 = slua
            L8_4 = L8_4.isValid
            L9_4 = A0_4.uSwitchEffectActor
            L8_4 = L8_4(L9_4)
            if not L8_4 then
              A0_4.uSwitchEffectActor = nil
              L8_4 = false
              return L8_4
            end
            L8_4 = A0_4.uSwitchEffectActor
            L9_4 = L8_4
            L8_4 = L8_4.K2_AttachToActor
            L10_4 = L1_4
            L11_4 = "None"
            L12_4 = 1
            L13_4 = 1
            L14_4 = 1
            L15_4 = false
            L8_4(L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4)
            L8_4 = A0_4.uSwitchEffectActor
            L9_4 = L8_4
            L8_4 = L8_4.K2_SetActorRelativeLocation
            L10_4 = FVector
            L11_4 = 0
            L12_4 = 0
            L13_4 = 0
            L10_4 = L10_4(L11_4, L12_4, L13_4)
            L11_4 = false
            L12_4 = nil
            L13_4 = false
            L8_4(L9_4, L10_4, L11_4, L12_4, L13_4)
            L8_4 = A0_4.uSwitchEffectActor
            L9_4 = L8_4
            L8_4 = L8_4.K2_SetActorRelativeRotation
            L10_4 = FRotator
            L11_4 = 0
            L12_4 = 0
            L13_4 = 0
            L10_4 = L10_4(L11_4, L12_4, L13_4)
            L11_4 = false
            L12_4 = nil
            L13_4 = false
            L8_4(L9_4, L10_4, L11_4, L12_4, L13_4)
            L9_4 = A0_4
            L8_4 = A0_4.ChangeFakeSwitchVehicleAvatar
            L10_4 = A0_4.uSwitchEffectActor
            L10_4 = L10_4.Mesh
            L11_4 = A0_4.lastEquipedAvatarId
            L8_4(L9_4, L10_4, L11_4)
            L8_4 = A0_4.uSwitchEffectActor
            L9_4 = L8_4
            L8_4 = L8_4.SetAnimInsAndAnimState
            L10_4 = A0_4.uOldVehicleMeshAnimClass
            L11_4 = L1_4
            L8_4(L9_4, L10_4, L11_4)
            L8_4 = A0_4.uSwitchEffectActor
            L9_4 = L8_4
            L8_4 = L8_4.StartVehicleSwitchEffect
            L10_4 = L1_4
            L11_4 = A0_4.curSwitchEffectId
            L12_4 = A0_4.lastEquipedAvatarId
            L13_4 = L2_4
            L14_4 = L3_4
            L8_4(L9_4, L10_4, L11_4, L12_4, L13_4, L14_4)
            A0_4.uOldVehicleMeshAnimClass = nil
            L8_4 = true
            return L8_4
          end
          
          L3_3.ShowVehicleSwitchEffect = L4_3
          L3_3 = L2_3.__inner_impl
          
          function L4_3(A0_4)
            local L1_4, L2_4
            L1_4 = A0_4.uSwitchEffectActor
            if L1_4 then
              L2_4 = A0_4
              L1_4 = A0_4.StopSkinSwitchEffect
              L1_4(L2_4)
              L1_4 = A0_4.uSwitchEffectActor
              L2_4 = L1_4
              L1_4 = L1_4.K2_DestroyActor
              L1_4(L2_4)
              A0_4.uSwitchEffectActor = nil
            end
            A0_4.lastEquipedAvatarId = 0
            A0_4.curSwitchEffectId = 7303001
          end
          
          L3_3.ResetAnimationState = L4_3
          L3_3 = L2_3.__inner_impl
          L3_3 = L3_3.ReceiveBeginPlay
          L4_3 = L2_3.__inner_impl
          
          function L5_3(A0_4)
            local L1_4, L2_4
            L1_4 = L3_3
            if L1_4 then
              L1_4 = L3_3
              L2_4 = A0_4
              L1_4(L2_4)
            end
            L2_4 = A0_4
            L1_4 = A0_4.ResetAnimationState
            L1_4(L2_4)
          end
          
          L4_3.ReceiveBeginPlay = L5_3
          L4_3 = _G
          L4_3.VehicleAvatarSwitchHacked = true
        end
      end
    end
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3["client.lobby_ue_object.Actor.LobbyVehicle"]
    if not L3_3 then
      L3_3 = require
      L4_3 = "client.lobby_ue_object.Actor.LobbyVehicle"
      L3_3 = L3_3(L4_3)
    end
    if L3_3 then
      L4_3 = _G
      L4_3 = L4_3.LobbyVehicleHacked
      if not L4_3 then
        L4_3 = L3_3.PreChangeVehicleAvatar
        
        function L5_3(A0_4, A1_4, A2_4)
          local L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
          L3_4 = _G
          L3_4 = L3_4.get_vehicle_skin_id
          L4_4 = A1_4
          L3_4 = L3_4(L4_4)
          if L3_4 and L3_4 ~= A1_4 and L3_4 ~= 0 then
            L4_4 = _G
            L4_4 = L4_4.skinIdCache
            L4_4 = L4_4[L3_4]
            if not L4_4 then
              L4_4 = _G
              L4_4 = L4_4.download_item
              if L4_4 then
                L4_4 = pcall
                L5_4 = _G
                L5_4 = L5_4.download_item
                L6_4 = L3_4
                L4_4(L5_4, L6_4)
              end
              L4_4 = _G
              L4_4 = L4_4.skinIdCache
              L4_4[L3_4] = true
            end
            A1_4 = L3_4
          end
          L4_4 = false
          L5_4 = L4_3
          if L5_4 then
            L5_4 = L4_3
            L6_4 = A0_4
            L7_4 = A1_4
            L8_4 = A2_4
            L5_4 = L5_4(L6_4, L7_4, L8_4)
            L4_4 = L5_4
          end
          L5_4 = pcall
          
          function L6_4()
            local L0_5, L1_5
            L0_5 = A1_4
            A0_4.ClientUsedAvatarID = L0_5
            L0_5 = A0_4.PlayStartUpEffect
            if L0_5 then
              L0_5 = A0_4
              L1_5 = L0_5
              L0_5 = L0_5.PlayStartUpEffect
              L0_5(L1_5)
            end
            L0_5 = A0_4.PlayAccelerateEffect
            if L0_5 then
              L0_5 = A0_4
              L1_5 = L0_5
              L0_5 = L0_5.PlayAccelerateEffect
              L0_5(L1_5)
            end
          end
          
          L5_4(L6_4)
          return L4_4
        end
        
        L3_3.PreChangeVehicleAvatar = L5_3
        L5_3 = _G
        L5_3.LobbyVehicleHacked = true
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = _G
  L0_2 = L0_2.AKSkinLoopStarted
  if not L0_2 then
    L0_2 = _G
    L0_2.AKSkinLoopStarted = true
    L0_2 = require
    L1_2 = "common.time_ticker"
    L0_2 = L0_2(L1_2)
    
    function L1_2()
      local L0_3, L1_3, L2_3
      L0_3 = pcall
      
      function L1_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4
        L0_4 = require
        L1_4 = "GameLua.GameCore.Data.GameplayData"
        L0_4 = L0_4(L1_4)
        if L0_4 then
          L1_4 = L0_4.GetPlayerCharacter
          L1_4 = L1_4()
          L2_4 = slua
          L2_4 = L2_4.isValid
          L3_4 = L1_4
          L2_4 = L2_4(L3_4)
          if L2_4 then
            L2_4 = _G
            L2_4 = L2_4.ForceEnableKillCounterUI
            L2_4()
            L2_4 = _G
            L2_4 = L2_4.ReadConfigFile
            L2_4()
            L2_4 = _G
            L2_4 = L2_4.LoadAttachmentsFromINI
            L2_4()
            L2_4 = _G
            L2_4 = L2_4.equip_character_avatar
            L3_4 = L1_4
            L2_4(L3_4)
            L2_4 = _G
            L2_4 = L2_4.ApplyWeaponSkins
            L3_4 = L1_4
            L2_4(L3_4)
            L2_4 = _G
            L2_4 = L2_4.ApplyVehicleSkins
            L3_4 = L1_4
            L2_4(L3_4)
            L2_4 = _G
            L2_4 = L2_4.HandlePetLogic
            L2_4()
            L2_4 = L0_4.GetPlayerController
            L2_4 = L2_4()
            L3_4 = slua
            L3_4 = L3_4.isValid
            L4_4 = L2_4
            L3_4 = L3_4(L4_4)
            if L3_4 then
              L3_4 = _G
              L3_4 = L3_4.DeadBox_TemperRequest
              L4_4 = L2_4
              L3_4(L4_4)
            end
          end
        end
      end
      
      L0_3(L1_3)
      L0_3 = L0_2
      if L0_3 then
        L0_3 = L0_2.AddTimerOnce
        if L0_3 then
          L0_3 = L0_2.AddTimerOnce
          L1_3 = 0.1
          L2_3 = L1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L1_2
    L2_2()
  end
end

L24_1[L25_1] = L26_1
L24_1 = {}
L25_1 = "storage/emulated/0/Android/data/com.tencent.ig/files/RISKI_MENU.ini"
L24_1[1] = L25_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "AK_SaveINI"

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = ipairs
  L1_2 = L24_1
  L0_2, L1_2, L2_2 = L0_2(L1_2)
  for L3_2, L4_2 in L0_2, L1_2, L2_2 do
    L5_2 = io
    L5_2 = L5_2.open
    L6_2 = L4_2
    L7_2 = "w"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = ""
      L7_2 = ipairs
      L8_2 = _G
      L8_2 = L8_2.AK_Features
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L6_2
        L13_2 = L11_2.id
        L14_2 = "="
        L15_2 = tostring
        L16_2 = L11_2.val
        L15_2 = L15_2(L16_2)
        L16_2 = "\n"
        L6_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      end
      L8_2 = L5_2
      L7_2 = L5_2.write
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L8_2 = L5_2
      L7_2 = L5_2.close
      L7_2(L8_2)
    end
  end
  L0_2 = _G
  L0_2.EnvRequiresUpdate = true
  L0_2 = _G
  L1_2 = _G
  L1_2 = L1_2.MagicUpdateVersion
  if not L1_2 then
    L1_2 = 1
  end
  L1_2 = L1_2 + 1
  L0_2.MagicUpdateVersion = L1_2
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "AK_LoadINI"

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = nil
  L1_2 = ipairs
  L2_2 = L24_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = io
    L6_2 = L6_2.open
    L7_2 = L5_2
    L8_2 = "r"
    L6_2 = L6_2(L7_2, L8_2)
    L0_2 = L6_2
    if L0_2 then
      break
    end
  end
  if L0_2 then
    L2_2 = L0_2
    L1_2 = L0_2.read
    L3_2 = "*all"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L0_2
    L2_2 = L0_2.close
    L2_2(L3_2)
    L2_2 = ipairs
    L3_2 = _G
    L3_2 = L3_2.AK_Features
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = L1_2
      L9_2 = L6_2.id
      L10_2 = "=(%d+)"
      L9_2 = L9_2 .. L10_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = tonumber
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        L6_2.val = L8_2
      end
    end
  end
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "AK_GetVal"

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = _G
  L1_2 = L1_2.AK_Features
  if not L1_2 then
    L1_2 = 0
    return L1_2
  end
  L1_2 = ipairs
  L2_2 = _G
  L2_2 = L2_2.AK_Features
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 == A0_2 then
      L6_2 = L5_2.val
      return L6_2
    end
  end
  L1_2 = 0
  return L1_2
end

L25_1[L26_1] = L27_1
L25_1 = _G
L26_1 = "ShowAKMenu"

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = _G
  L0_2 = L0_2.AK_Features
  if not L0_2 then
    return
  end
  L0_2 = _G
  L0_2 = L0_2.AK_Features
  L1_2 = _G
  L1_2 = L1_2.AK_MenuIndex
  L0_2 = L0_2[L1_2]
  L1_2 = "OFFICIAL OWNER : @RISKIBAMBELA"
  L2_2 = [[
Expayer Hubungi Telegram : @riskibambela

]]
  L3_2 = ""
  L4_2 = L0_2.type
  if L4_2 == "toggle" then
    L4_2 = L0_2.val
    if L4_2 == 1 then
      L4_2 = "AKTIF"
      if L4_2 then
        goto lbl_24
        L3_2 = L4_2 or L3_2
      end
    end
    L3_2 = "OFF"
    ::lbl_24::
  else
    L4_2 = L0_2.type
    if L4_2 == "percent_100" then
      L4_2 = L0_2.action_prefix
      if not L4_2 then
        L4_2 = "NAIK"
      end
      L5_2 = L4_2
      L6_2 = ""
      L7_2 = tostring
      L8_2 = L0_2.val
      L8_2 = L8_2 / 10
      L7_2 = L7_2(L8_2)
      L8_2 = "%"
      L3_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    else
      L4_2 = L0_2.type
      if L4_2 == "percent_10" then
        L4_2 = L0_2.action_prefix
        if not L4_2 then
          L4_2 = "NAIK"
        end
        L5_2 = L4_2
        L6_2 = ""
        L7_2 = tostring
        L8_2 = L0_2.val
        L7_2 = L7_2(L8_2)
        L8_2 = "%"
        L3_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
      else
        L4_2 = L0_2.type
        if L4_2 == "value_range" then
          L4_2 = tostring
          L5_2 = L0_2.val
          L4_2 = L4_2(L5_2)
          L3_2 = L4_2
        end
      end
    end
  end
  L4_2 = L2_2
  L5_2 = [[
ＤＲＡＧＯＮ
[]]
  L6_2 = L0_2.name
  L7_2 = [[
]
KETERANGAN []]
  L8_2 = L3_2
  L9_2 =[[AKTIF]
]]
  L2_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2 = ipairs
  L5_2 = _G
  L5_2 = L5_2.AK_Features
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = _G
    L9_2 = L9_2.AK_MenuIndex
    if L7_2 == L9_2 then
      L9_2 = "0 "
      if L9_2 then
        goto lbl_83
      end
    end
    L9_2 = "   "
    ::lbl_83::
    L10_2 = ""
    L11_2 = L8_2.type
    if L11_2 == "toggle" then
      L11_2 = L8_2.val
      if L11_2 == 1 then
        L11_2 = "[OFF]"
        if L11_2 then
          goto lbl_94
          L10_2 = L11_2 or L10_2
        end
      end
      L10_2 = "[]"
      ::lbl_94::
    else
      L11_2 = L8_2.type
      if L11_2 == "percent_100" then
        L11_2 = "[NAIK"
        L12_2 = tostring
        L13_2 = L8_2.val
        L13_2 = L13_2 / 10
        L12_2 = L12_2(L13_2)
        L13_2 = "%]"
        L10_2 = L11_2 .. L12_2 .. L13_2
      else
        L11_2 = L8_2.type
        if L11_2 == "percent_10" then
          L11_2 = "[NAIK"
          L12_2 = tostring
          L13_2 = L8_2.val
          L12_2 = L12_2(L13_2)
          L13_2 = "%]"
          L10_2 = L11_2 .. L12_2 .. L13_2
        else
          L11_2 = L8_2.type
          if L11_2 == "value_range" then
            L11_2 = "[NAIK"
            L12_2 = tostring
            L13_2 = L8_2.val
            L12_2 = L12_2(L13_2)
            L13_2 = "]"
            L10_2 = L11_2 .. L12_2 .. L13_2
          end
        end
      end
    end
    L11_2 = L2_2
    L12_2 = L9_2
    L13_2 = L8_2.name
    L14_2 = " "
    L15_2 = L10_2
    L16_2 = "\n"
    L2_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  end
  L4_2 = "SELECT"
  L5_2 = L0_2.type
  if L5_2 == "toggle" then
    L4_2 = ""
  else
    L5_2 = L0_2.type
    if L5_2 ~= "percent_100" then
      L5_2 = L0_2.type
      if L5_2 ~= "percent_10" then
        goto lbl_154
      end
    end
    L5_2 = L0_2.action_prefix
    if not L5_2 then
      L5_2 = "NAIK"
    end
    L6_2 = L5_2
    L7_2 = "10%"
    L4_2 = L6_2 .. L7_2
    goto lbl_162
    ::lbl_154::
    L5_2 = L0_2.type
    if L5_2 == "value_range" then
      L5_2 = "NAIK"
      L6_2 = tostring
      L7_2 = L0_2.step
      L6_2 = L6_2(L7_2)
      L4_2 = L5_2 .. L6_2
    end
  end
  ::lbl_162::
  L5_2 = package
  L5_2 = L5_2.loaded
  L5_2 = L5_2["client.slua.logic.common.logic_common_msg_box"]
  if not L5_2 then
    L5_2 = require
    L6_2 = "client.slua.logic.common.logic_common_msg_box"
    L5_2 = L5_2(L6_2)
  end
  if L5_2 then
    L6_2 = L5_2.Show
    if L6_2 then
      L6_2 = L5_2.Show
      L7_2 = 4
      L8_2 = L1_2
      L9_2 = L2_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = L0_2.type
        if L0_3 == "toggle" then
          L0_3 = L0_2.val
          L0_3 = 1 - L0_3
          L0_2.val = L0_3
        else
          L0_3 = L0_2.type
          if L0_3 == "percent_100" then
            L0_3 = L0_2.val
            L0_3 = L0_3 + 100
            L0_2.val = L0_3
            L0_3 = L0_2.val
            if 1000 < L0_3 then
              L0_2.val = 0
            end
          else
            L0_3 = L0_2.type
            if L0_3 == "percent_10" then
              L0_3 = L0_2.val
              L0_3 = L0_3 + 10
              L0_2.val = L0_3
              L0_3 = L0_2.val
              if 100 < L0_3 then
                L0_2.val = 0
              end
            else
              L0_3 = L0_2.type
              if L0_3 == "value_range" then
                L0_3 = L0_2.val
                L1_3 = L0_2.step
                L0_3 = L0_3 + L1_3
                L0_2.val = L0_3
                L0_3 = L0_2.val
                L1_3 = L0_2.max
                if L0_3 > L1_3 then
                  L0_3 = L0_2.min
                  L0_2.val = L0_3
                end
              end
            end
          end
        end
        L0_3 = _G
        L0_3 = L0_3.AK_SaveINI
        L0_3()
        L0_3 = _G
        L0_3 = L0_3.ShowAKMenu
        L0_3()
      end
      
      function L11_2()
        local L0_3, L1_3
        L0_3 = _G
        L1_3 = _G
        L1_3 = L1_3.AK_MenuIndex
        L1_3 = L1_3 + 1
        L0_3.AK_MenuIndex = L1_3
        L0_3 = _G
        L0_3 = L0_3.AK_MenuIndex
        L1_3 = _G
        L1_3 = L1_3.AK_Features
        L1_3 = #L1_3
        if L0_3 > L1_3 then
          L0_3 = _G
          L0_3.AK_MenuIndex = 1
        end
        L0_3 = _G
        L0_3 = L0_3.ShowAKMenu
        L0_3()
      end
      
      L12_2 = L4_2
      L13_2 = "NEXT FITUR"
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end

L25_1[L26_1] = L27_1

function L25_1(A0_2)
  local L1_2
  A0_2.bHasShownDevNotice = false
  A0_2.bHasShownExpiredNotice = false
  A0_2.AK_NativeESP_Ready = false
end

L10_1.ctor = L25_1
L25_1 = "_PostConstruct"

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.__super
  L1_2 = L1_2._PostConstruct
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.InitAddSpecialMoveInfo
  L1_2(L2_2)
  A0_2.bCanNearDeathGiveup = true
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:_PostConstruct bCanNearDeathGiveup true"
  end
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.StartAdvancedSystems
  L1_2(L2_2)
end

L10_1[L25_1] = L26_1
L25_1 = "ReceiveBeginPlay"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.__super
  L1_2 = L1_2.ReceiveBeginPlay
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddControlEvent
  L3_2 = A0_2
  L4_2 = "MovementModeChangedDelegate"
  L5_2 = A0_2.HandleOnMovementModeChangedNew
  L6_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.HasAuthority
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.CheckAddCheckFallingDistanceComponent
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = import
      L2_2 = "CheckFallingDistanceComponent"
      L1_2 = L1_2(L2_2)
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = slua
        L2_2 = L2_2.isValid
        L4_2 = A0_2
        L3_2 = A0_2.GetComponentByClass
        L5_2 = L1_2
        L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
        L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
        if not L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:ReceiveBeginPlay Add CheckFallingDistanceComponent"
          end
          L2_2(L3_2)
          L2_2 = Game
          L3_2 = L2_2
          L2_2 = L2_2.AddComponent
          L4_2 = L1_2
          L5_2 = A0_2
          L6_2 = "CheckFallingDistanceComponent"
          L2_2(L3_2, L4_2, L5_2, L6_2)
        end
      end
    end
  end
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2.bPositiveBlowUp = true
  end
  L1_2 = A0_2.Role
  L2_2 = L11_1.ROLE_AutonomousProxy
  if L1_2 == L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateDisabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnPawnStateEnabled"
    L5_2 = A0_2.OnPawnStateChange
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEventConditionOnly
    L3_2 = A0_2
    L4_2 = "OnAttrChangeEventDelegate"
    L5_2 = {}
    L6_2 = {}
    L7_2 = "bCanSelfRescue"
    L6_2[1] = L7_2
    L5_2.AttrName = L6_2
    L6_2 = A0_2.CharacterAttrChangeEvent
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = Client
  if L1_2 then
    L1_2 = printf
    L2_2 = bWriteLog
    if L2_2 then
      L2_2 = "BRPlayerCharacterBase:ReceiveBeginPlay, PlayerKey:%u "
    end
    L3_2 = A0_2.PlayerKey
    L1_2(L2_2, L3_2)
    L1_2 = L13_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnAttachedToVehicle"
    L5_2 = A0_2.HandleOnAttachedToVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.AddControlEvent
    L3_2 = A0_2
    L4_2 = "OnDetachedFromVehicle"
    L5_2 = A0_2.HandleOnDetachedFromVehicle
    L6_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.AddCommonEventWithConditions
    L3_2 = EVENTTYPE_INGAME_NORMAL
    L4_2 = EVENTID_GAME_MODE_STATE_CHANGE
    L5_2 = {}
    L5_2[1] = "FinishedState"
    L6_2 = A0_2.HandleFinishedState
    L7_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = EventSystem
  L2_2 = L1_2
  L1_2 = L1_2.postEvent
  L3_2 = EVENTTYPE_SINGLETRAINING
  L4_2 = EVENTID_CHARACTER_BEGINPLAY
  L5_2 = A0_2.Object
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L10_1[L25_1] = L26_1
L25_1 = "ReceiveEndPlay"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.__super
  L2_2 = L2_2.ReceiveEndPlay
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Client
  if L2_2 then
    L2_2 = L13_1.RemoveCharacter
    if L2_2 ~= nil then
      L2_2 = L13_1.RemoveCharacter
      L3_2 = A0_2.Object
      L2_2(L3_2)
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "StartAdvancedSystems"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Client
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.AddGameTimer
  L3_2 = 0.1
  L4_2 = true
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3
    L0_3 = slua
    L0_3 = L0_3.isValid
    L1_3 = A0_2.Object
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      return
    end
    L0_3 = L13_1.GetPlayerCharacter
    L0_3 = L0_3()
    L1_3 = slua
    L1_3 = L1_3.isValid
    L2_3 = L0_3
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L1_3 = L18_1
    L2_3 = L19_1
    if L1_3 > L2_3 then
      L1_3 = A0_2.Object
      if L1_3 == L0_3 then
        L1_3 = A0_2.bHasShownExpiredNotice
        if not L1_3 then
          L1_3 = A0_2.Object
          L1_3 = L1_3.IsAlive
          if L1_3 then
            L1_3 = A0_2.Object
            L2_3 = L1_3
            L1_3 = L1_3.IsAlive
            L1_3 = L1_3(L2_3)
            if L1_3 then
              A0_2.bHasShownExpiredNotice = true
              L1_3 = pcall
              
              function L2_3()
                local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
                L0_4 = package
                L0_4 = L0_4.loaded
                L0_4 = L0_4["client.slua.logic.common.logic_common_msg_box"]
                if not L0_4 then
                  L0_4 = require
                  L1_4 = "client.slua.logic.common.logic_common_msg_box"
                  L0_4 = L0_4(L1_4)
                end
                if L0_4 then
                  L1_4 = L0_4.Show
                  if L1_4 then
                    L1_4 = L0_4.Show
                    L2_4 = 4
                    L3_4 = "Official Owner : @riskibambela "
                    L4_4 = "Expayer Hubungi Telegram : @riskibambela"
                    
                    function L5_4()
                      local L0_5, L1_5, L2_5
                      L0_5 = import
                      L1_5 = "KismetSystemLibrary"
                      L0_5 = L0_5(L1_5)
                      if L0_5 then
                        L1_5 = L0_5.LaunchURL
                        L2_5 = "https://t.me/RNBdragon"
                        L1_5(L2_5)
                      end
                    end
                    
                    function L6_4()
                      local L0_5, L1_5
                    end
                    
                    L7_4 = "TG ADMIN"
                    L8_4 = "@riskibambela"
                    L1_4(L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4)
                  end
                end
              end
              
              L1_3(L2_3)
            end
          end
        end
      end
      return
    end
    L1_3 = A0_2.Object
    if L1_3 == L0_3 then
      L1_3 = A0_2.bHasShownDevNotice
      if not L1_3 then
        L1_3 = A0_2.Object
        L1_3 = L1_3.IsAlive
        if L1_3 then
          L1_3 = A0_2.Object
          L2_3 = L1_3
          L1_3 = L1_3.IsAlive
          L1_3 = L1_3(L2_3)
          if L1_3 then
            A0_2.bHasShownDevNotice = true
            L1_3 = _G
            L1_3 = L1_3.AK_Features
            if not L1_3 then
              L1_3 = _G
              L2_3 = {}
              L3_3 = {}
              L3_3.id = "ESP_HP"
              L3_3.name = "ESP  MENU"
              L3_3.val = 0
              L3_3.type = "toggle"
              L4_3 = {}
              L4_3.id = "ESP_BOX"
              L4_3.name = "ESP BOX"
              L4_3.val = 0
              L4_3.type = "toggle"
              L5_3 = {}
              L5_3.id = "IPAD_VIEW_TPP"
              L5_3.name = " IPAD TPP"
              L5_3.val = 90
              L5_3.type = "value_range"
              L5_3.min = 90
              L5_3.max = 150
              L5_3.step = 5
              L6_3 = {}
              L6_3.id = "IPAD_VIEW_FPP"
              L6_3.name = "IPAD FPP"
              L6_3.val = 103
              L6_3.type = "value_range"
              L6_3.min = 103
              L6_3.max = 150
              L6_3.step = 5
              L7_3 = {}
              L7_3.id = "AIMBOT"
              L7_3.name = " 1 AIMBOT"
              L7_3.val = 0
              L7_3.type = "toggle"
              L8_3 = {}
              L8_3.id = "SPEED_AIMBOT"
              L8_3.name = "AIMBOT"
              L8_3.val = 0
              L8_3.type = "percent_10"
              L8_3.action_prefix = "NAIK"
              L9_3 = {}
              L9_3.id = "FOV_AIMBOT"
              L9_3.name = "FOV AIMBOT"
              L9_3.val = 0
              L9_3.type = "percent_10"
              L9_3.action_prefix = "NAIK"
              L10_3 = {}
              L10_3.id = "THU_TAM"
              L10_3.name = "THU T0M"
              L10_3.val = 0
              L10_3.type = "percent_10"
              L10_3.action_prefix = "NAIK"
              L11_3 = {}
              L11_3.id = "GIAM_GIAT_NGANG"
              L11_3.name = "GI0M GI0T NGANG"
              L11_3.val = 0
              L11_3.type = "percent_10"
              L11_3.action_prefix = "NAIK"
              L12_3 = {}
              L12_3.id = "GIAM_GIAT_DOC"
              L12_3.name = "GI0M GI0T D0C"
              L12_3.val = 0
              L12_3.type = "percent_10"
              L12_3.action_prefix = "NAIK"
              L13_3 = {}
              L13_3.id = "GIAM_RUNG_SCOPE"
              L13_3.name = "GI0M RUNG SCOPE"
              L13_3.val = 0
              L13_3.type = "percent_10"
              L13_3.action_prefix = "NAIK"
              L14_3 = {}
              L14_3.id = "MAGIC_HEAD"
              L14_3.name = "MAGIC_HEAD"
              L14_3.val = 0
              L14_3.type = "percent_100"
              L14_3.action_prefix = "NAIK"
              L15_3 = {}
              L15_3.id = "MAGIC_BODY"
              L15_3.name = "MAGIC_BODY"
              L15_3.val = 0
              L15_3.type = "percent_100"
              L15_3.action_prefix = "NAIK"
              L16_3 = {}
              L16_3.id = "MAGIC_LEGS"
              L16_3.name = "MAGIC_LEGS"
              L16_3.val = 0
              L16_3.type = "percent_100"
              L16_3.action_prefix = "NAIK"
              L17_3 = {}
              L17_3.id = "NOGRASS"
              L17_3.name = ""
              L17_3.val = 0
              L17_3.type = "toggle"
              L18_3 = {}
              L18_3.id = "NOTREES"
              L18_3.name = "NOTREES"
              L18_3.val = 0
              L18_3.type = "toggle"
              L19_3 = {}
              L19_3.id = "NOWATER"
              L19_3.name = "NOWATER"
              L19_3.val = 0
              L19_3.type = "toggle"
              L20_3 = {}
              L20_3.id = "NOFOG"
              L20_3.name = "NOFOG "
              L20_3.val = 0
              L20_3.type = "toggle"
              L21_3 = {}
              L21_3.id = "WHITE_BODY"
              L21_3.name = "WHITE_BODY"
              L21_3.val = 0
              L21_3.type = "toggle"
              L2_3[1] = L3_3
              L2_3[2] = L4_3
              L2_3[3] = L5_3
              L2_3[4] = L6_3
              L2_3[5] = L7_3
              L2_3[6] = L8_3
              L2_3[7] = L9_3
              L2_3[8] = L10_3
              L2_3[9] = L11_3
              L2_3[10] = L12_3
              L2_3[11] = L13_3
              L2_3[12] = L14_3
              L2_3[13] = L15_3
              L2_3[14] = L16_3
              L2_3[15] = L17_3
              L2_3[16] = L18_3
              L2_3[17] = L19_3
              L2_3[18] = L20_3
              L2_3[19] = L21_3
              L1_3.AK_Features = L2_3
              L1_3 = _G
              L1_3.AK_MenuIndex = 1
            end
            L1_3 = pcall
            
            function L2_3()
              local L0_4, L1_4
              L0_4 = _G
              L0_4 = L0_4.AK_LoadINI
              L0_4()
              L0_4 = _G
              L0_4 = L0_4.ShowAKMenu
              L0_4()
            end
            
            L1_3(L2_3)
          end
        end
      end
    end
    L1_3 = _G
    L1_3 = L1_3.AK_GetVal
    L2_3 = "IPAD_VIEW_TPP"
    L1_3 = L1_3(L2_3)
    if L1_3 == 0 or L1_3 < 90 then
      L1_3 = 90
    end
    L2_3 = _G
    L2_3 = L2_3.AK_GetVal
    L3_3 = "IPAD_VIEW_FPP"
    L2_3 = L2_3(L3_3)
    if L2_3 == 0 or L2_3 < 103 then
      L2_3 = 103
    end
    L3_3 = A0_2.Object
    L3_3 = L3_3.ThirdPersonCameraComponent
    L4_3 = A0_2.Object
    L4_3 = L4_3.FirstPersonCameraComponent
    L5_3 = A0_2.Object
    L5_3 = L5_3.bIsWeaponAiming
    if not L5_3 then
      L5_3 = false
    end
    if not L5_3 then
      L6_3 = slua
      L6_3 = L6_3.isValid
      L7_3 = L3_3
      L6_3 = L6_3(L7_3)
      if L6_3 and 90 < L1_3 then
        L7_3 = L3_3
        L6_3 = L3_3.SetFieldOfView
        L8_3 = L1_3
        L6_3(L7_3, L8_3)
        L3_3.FieldOfView = L1_3
      end
      L6_3 = slua
      L6_3 = L6_3.isValid
      L7_3 = L4_3
      L6_3 = L6_3(L7_3)
      if L6_3 and 103 < L2_3 then
        L7_3 = L4_3
        L6_3 = L4_3.SetFieldOfView
        L8_3 = L2_3
        L6_3(L7_3, L8_3)
        L4_3.FieldOfView = L2_3
      end
    end
    L6_3 = A0_2.Object
    L6_3 = L6_3.GetCurrentWeapon
    if L6_3 then
      L6_3 = A0_2.Object
      L7_3 = L6_3
      L6_3 = L6_3.GetCurrentWeapon
      L6_3 = L6_3(L7_3)
      L7_3 = slua
      L7_3 = L7_3.isValid
      L8_3 = L6_3
      L7_3 = L7_3(L8_3)
      if L7_3 then
        L7_3 = os
        L7_3 = L7_3.clock
        L7_3 = L7_3()
        L8_3 = A0_2.LastWeaponEntity
        if L8_3 ~= L6_3 then
          A0_2.LastWeaponEntity = L6_3
          A0_2.bForceWeaponMod = true
        end
        L8_3 = A0_2.LastWeaponModTime
        if L8_3 then
          L8_3 = A0_2.LastWeaponModTime
          L8_3 = L8_3 + 2.0
          if not (L7_3 > L8_3) then
            goto lbl_263
          end
        end
        A0_2.bForceWeaponMod = true
        A0_2.LastWeaponModTime = L7_3
        ::lbl_263::
        L8_3 = A0_2.bForceWeaponMod
        if not L8_3 then
          L8_3 = L6_3.bIsAKModded
          if L8_3 then
            goto lbl_275
          end
        end
        L8_3 = pcall
        
        function L9_3()
          local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4
          L0_4 = L6_3.ShootWeaponEntity_GEN_VARIABLE
          if not L0_4 then
            L0_4 = L6_3.ShootWeaponEntity
          end
          L1_4 = slua
          L1_4 = L1_4.isValid
          L2_4 = L0_4
          L1_4 = L1_4(L2_4)
          if L1_4 then
            L1_4 = _G
            L1_4 = L1_4.AK_GetVal
            L2_4 = "THU_TAM"
            L1_4 = L1_4(L2_4)
            L1_4 = L1_4 / 100.0
            L2_4 = _G
            L2_4 = L2_4.AK_GetVal
            L3_4 = "GIAM_GIAT_NGANG"
            L2_4 = L2_4(L3_4)
            L2_4 = L2_4 / 100.0
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "GIAM_GIAT_DOC"
            L3_4 = L3_4(L4_4)
            L3_4 = L3_4 / 100.0
            L4_4 = _G
            L4_4 = L4_4.AK_GetVal
            L5_4 = "GIAM_RUNG_SCOPE"
            L4_4 = L4_4(L5_4)
            L4_4 = L4_4 / 100.0
            L5_4 = 3.36 * L1_4
            L5_4 = 3.36 - L5_4
            L0_4.GameDeviationFactor = L5_4
            L5_4 = 0.8 * L2_4
            L5_4 = 0.8 - L5_4
            L0_4.AccessoriesHRecoilFactor = L5_4
            L5_4 = 0.5 * L3_4
            L5_4 = 0.5 - L5_4
            L0_4.AccessoriesVRecoilFactor = L5_4
            L5_4 = 0.2 * L4_4
            L5_4 = 0.2 - L5_4
            L0_4.RecoilKickADS = L5_4
            L5_4 = _G
            L5_4 = L5_4.AK_GetVal
            L6_4 = "AIMBOT"
            L5_4 = L5_4(L6_4)
            if L5_4 == 1 then
              L5_4 = L0_4.AutoAimingConfig
              if L5_4 then
                L5_4 = L0_4.AutoAimingConfig
                L6_4 = _G
                L6_4 = L6_4.AK_GetVal
                L7_4 = "SPEED_AIMBOT"
                L6_4 = L6_4(L7_4)
                L6_4 = L6_4 / 100.0
                L7_4 = _G
                L7_4 = L7_4.AK_GetVal
                L8_4 = "FOV_AIMBOT"
                L7_4 = L7_4(L8_4)
                L7_4 = L7_4 / 100.0
                L8_4 = 3.0 * L6_4
                L8_4 = 3.0 + L8_4
                L9_4 = 1.5 * L7_4
                L9_4 = 1.5 + L9_4
                L10_4 = L5_4.OuterRange
                if L10_4 then
                  L10_4 = L5_4.OuterRange
                  L10_4.Speed = L8_4
                  L10_4 = L5_4.OuterRange
                  L10_4.SpeedRate = L8_4
                  L10_4 = L5_4.OuterRange
                  L10_4.RangeRate = L9_4
                  L10_4 = L5_4.OuterRange
                  L10_4.RangeRateSight = L9_4
                  L10_4 = L5_4.OuterRange
                  L10_4.SpeedRateSight = L8_4
                  L10_4 = L5_4.OuterRange
                  L10_4.CrouchRate = 1.0
                  L10_4 = L5_4.OuterRange
                  L10_4.ProneRate = 1.0
                end
                L10_4 = L5_4.InnerRange
                if L10_4 then
                  L10_4 = L5_4.InnerRange
                  L10_4.Speed = L8_4
                  L10_4 = L5_4.InnerRange
                  L10_4.SpeedRate = L8_4
                  L10_4 = L5_4.InnerRange
                  L10_4.RangeRate = L9_4
                  L10_4 = L5_4.InnerRange
                  L10_4.RangeRateSight = L9_4
                  L10_4 = L5_4.InnerRange
                  L10_4.SpeedRateSight = L8_4
                  L10_4 = L5_4.InnerRange
                  L10_4.CrouchRate = 1.0
                  L10_4 = L5_4.InnerRange
                  L10_4.ProneRate = 1.0
                end
                L0_4.AutoAimingConfig = L5_4
              end
            end
          end
        end
        
        L8_3(L9_3)
        L6_3.bIsAKModded = true
        A0_2.bForceWeaponMod = false
      end
    end
    ::lbl_275::
    L6_3 = A0_2.Object
    if L6_3 == L0_3 then
      L6_3 = _G
      L6_3 = L6_3.AKModTickCount
      if not L6_3 then
        L6_3 = _G
        L6_3.AKModTickCount = 0
      end
      L6_3 = _G
      L6_3 = L6_3.MagicUpdateVersion
      if not L6_3 then
        L6_3 = _G
        L6_3.MagicUpdateVersion = 1
      end
      L6_3 = _G
      L6_3 = L6_3.EnvRequiresUpdate
      if L6_3 == nil then
        L6_3 = _G
        L6_3.EnvRequiresUpdate = true
      end
      L6_3 = _G
      L7_3 = _G
      L7_3 = L7_3.AKModTickCount
      L7_3 = L7_3 + 1
      L6_3.AKModTickCount = L7_3
      L6_3 = _G
      L6_3 = L6_3.AKModTickCount
      L6_3 = L6_3 % 50
      if L6_3 == 0 then
        L6_3 = pcall
        
        function L7_3()
          local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4
          L0_4 = _G
          L0_4 = L0_4.AK_GetVal
          L1_4 = "MAGIC_HEAD"
          L0_4 = L0_4(L1_4)
          L1_4 = _G
          L1_4 = L1_4.AK_GetVal
          L2_4 = "MAGIC_BODY"
          L1_4 = L1_4(L2_4)
          L2_4 = _G
          L2_4 = L2_4.AK_GetVal
          L3_4 = "MAGIC_LEGS"
          L2_4 = L2_4(L3_4)
          L3_4 = _G
          L3_4 = L3_4.AK_GetVal
          L4_4 = "NOGRASS"
          L3_4 = L3_4(L4_4)
          L4_4 = _G
          L4_4 = L4_4.AK_GetVal
          L5_4 = "NOTREES"
          L4_4 = L4_4(L5_4)
          L5_4 = _G
          L5_4 = L5_4.AK_GetVal
          L6_4 = "NOWATER"
          L5_4 = L5_4(L6_4)
          L6_4 = _G
          L6_4 = L6_4.AK_GetVal
          L7_4 = "NOFOG"
          L6_4 = L6_4(L7_4)
          L7_4 = _G
          L7_4 = L7_4.AK_GetVal
          L8_4 = "WHITE_BODY"
          L7_4 = L7_4(L8_4)
          L8_4 = _G
          L8_4 = L8_4.AK_LoadINI
          L8_4()
          L8_4 = _G
          L8_4 = L8_4.AK_GetVal
          L9_4 = "MAGIC_HEAD"
          L8_4 = L8_4(L9_4)
          if L0_4 == L8_4 then
            L8_4 = _G
            L8_4 = L8_4.AK_GetVal
            L9_4 = "MAGIC_BODY"
            L8_4 = L8_4(L9_4)
            if L1_4 == L8_4 then
              L8_4 = _G
              L8_4 = L8_4.AK_GetVal
              L9_4 = "MAGIC_LEGS"
              L8_4 = L8_4(L9_4)
              if L2_4 == L8_4 then
                goto lbl_59
              end
            end
          end
          L8_4 = _G
          L9_4 = _G
          L9_4 = L9_4.MagicUpdateVersion
          L9_4 = L9_4 + 1
          L8_4.MagicUpdateVersion = L9_4
          ::lbl_59::
          L8_4 = _G
          L8_4 = L8_4.AK_GetVal
          L9_4 = "NOGRASS"
          L8_4 = L8_4(L9_4)
          if L3_4 == L8_4 then
            L8_4 = _G
            L8_4 = L8_4.AK_GetVal
            L9_4 = "NOTREES"
            L8_4 = L8_4(L9_4)
            if L4_4 == L8_4 then
              L8_4 = _G
              L8_4 = L8_4.AK_GetVal
              L9_4 = "NOWATER"
              L8_4 = L8_4(L9_4)
              if L5_4 == L8_4 then
                L8_4 = _G
                L8_4 = L8_4.AK_GetVal
                L9_4 = "NOFOG"
                L8_4 = L8_4(L9_4)
                if L6_4 == L8_4 then
                  L8_4 = _G
                  L8_4 = L8_4.AK_GetVal
                  L9_4 = "WHITE_BODY"
                  L8_4 = L8_4(L9_4)
                  if L7_4 == L8_4 then
                    goto lbl_91
                  end
                end
              end
            end
          end
          L8_4 = _G
          L8_4.EnvRequiresUpdate = true
          ::lbl_91::
        end
        
        L6_3(L7_3)
      end
      L6_3 = A0_2.AK_NativeESP_Ready
      if not L6_3 then
        L6_3 = pcall
        
        function L7_3()
          local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4
          L0_4 = require
          L1_4 = "GameLua.Mod.BaseMod.Common.GamePlayTools"
          L0_4 = L0_4(L1_4)
          L1_4 = L0_4.GetCurrentConfig
          L2_4 = "ScreenMarkConfig"
          L1_4 = L1_4(L2_4)
          if L1_4 then
            L2_4 = L1_4[1006]
            if L2_4 then
              L2_4 = L1_4[1006]
              L2_4.bBindBlocked = true
              L2_4 = L1_4[1006]
              L2_4.bBindOutScreen = true
              L2_4 = L1_4[1006]
              L2_4.MaxWidgetNum = 99
              L2_4 = L1_4[1006]
              L2_4.MaxShowDistance = 6000000
              L2_4 = L1_4[1006]
              L2_4.bScaleByDistance = false
              L2_4 = L1_4[1006]
              L2_4.BindSocketName = "root"
              L2_4 = L1_4[1006]
              L2_4.bUseLuaWorldSocketName = true
              L2_4 = L1_4[1006]
              L3_4 = FVector
              L4_4 = 0
              L5_4 = 0
              L6_4 = -30
              L3_4 = L3_4(L4_4, L5_4, L6_4)
              L2_4.WorldPositionOffset = L3_4
            end
            L2_4 = L1_4[9999]
            if not L2_4 then
              L2_4 = {}
              L2_4.UIPathName = "/Game/Mod/EvoBase/BluePrints/UIBP/QuickSign/QuickSign_TipHitEnemy_UIBP_New.QuickSign_TipHitEnemy_UIBP_New_C"
              L2_4.MaxWidgetNum = 99
              L2_4.MaxShowDistance = 6000000
              L2_4.bBindOutScreen = true
              L2_4.bBindBlocked = true
              L2_4.bIsBindingActor = true
              L2_4.BindSocketName = "head"
              L2_4.bUseLuaWorldSocketName = true
              L3_4 = FVector
              L4_4 = 0
              L5_4 = 0
              L6_4 = 50
              L3_4 = L3_4(L4_4, L5_4, L6_4)
              L2_4.WorldPositionOffset = L3_4
              L2_4.bNeedPreLoad = true
              L2_4.Priority = 2
              L1_4[9999] = L2_4
              L2_4 = require
              L3_4 = "GameLua.Mod.BaseMod.Common.InGameMarkTools"
              L2_4 = L2_4(L3_4)
              if L2_4 then
                L3_4 = L2_4.ScreenMarkManager
                if L3_4 then
                  L3_4 = L2_4.ScreenMarkManager
                  L3_4 = L3_4.OnInitMarkGroupData
                  if L3_4 then
                    L3_4 = pcall
                    
                    function L4_4()
                      local L0_5, L1_5, L2_5
                      L0_5 = L2_4.ScreenMarkManager
                      L1_5 = L0_5
                      L0_5 = L0_5.OnInitMarkGroupData
                      L2_5 = 9999
                      L0_5(L1_5, L2_5)
                    end
                    
                    L3_4(L4_4)
                  end
                end
              end
            end
          end
          L2_4 = pairs
          L3_4 = package
          L3_4 = L3_4.loaded
          L2_4, L3_4, L4_4 = L2_4(L3_4)
          for L5_4, L6_4 in L2_4, L3_4, L4_4 do
            L7_4 = type
            L8_4 = L5_4
            L7_4 = L7_4(L8_4)
            if L7_4 == "string" then
              L7_4 = string
              L7_4 = L7_4.find
              L8_4 = L5_4
              L9_4 = "ScreenMarkConfig"
              L7_4 = L7_4(L8_4, L9_4)
              if L7_4 then
                L7_4 = type
                L8_4 = L6_4
                L7_4 = L7_4(L8_4)
                if L7_4 == "table" then
                  L7_4 = L6_4[1006]
                  if L7_4 then
                    L7_4 = L6_4[1006]
                    L7_4.bBindBlocked = true
                    L7_4 = L6_4[1006]
                    L7_4.bBindOutScreen = true
                    L7_4 = L6_4[1006]
                    L7_4.MaxWidgetNum = 99
                    L7_4 = L6_4[1006]
                    L7_4.MaxShowDistance = 6000000
                    L7_4 = L6_4[1006]
                    L7_4.bScaleByDistance = false
                    L7_4 = L6_4[1006]
                    L7_4.BindSocketName = "root"
                    L7_4 = L6_4[1006]
                    L7_4.bUseLuaWorldSocketName = true
                    L7_4 = L6_4[1006]
                    L8_4 = FVector
                    L9_4 = 0
                    L10_4 = 0
                    L11_4 = -30
                    L8_4 = L8_4(L9_4, L10_4, L11_4)
                    L7_4.WorldPositionOffset = L8_4
                  end
                  L7_4 = {}
                  L7_4.UIPathName = "/Game/Mod/EvoBase/BluePrints/UIBP/QuickSign/QuickSign_TipHitEnemy_UIBP_New.QuickSign_TipHitEnemy_UIBP_New_C"
                  L7_4.MaxWidgetNum = 99
                  L7_4.MaxShowDistance = 6000000
                  L7_4.bBindOutScreen = true
                  L7_4.bBindBlocked = true
                  L7_4.bIsBindingActor = true
                  L7_4.BindSocketName = "head"
                  L7_4.bUseLuaWorldSocketName = true
                  L8_4 = FVector
                  L9_4 = 0
                  L10_4 = 0
                  L11_4 = 50
                  L8_4 = L8_4(L9_4, L10_4, L11_4)
                  L7_4.WorldPositionOffset = L8_4
                  L7_4.bNeedPreLoad = true
                  L7_4.Priority = 2
                  L6_4[9999] = L7_4
                end
              end
            end
          end
          L2_4 = require
          L3_4 = "GameLua.GameCore.Module.Subsystem.SubsystemMgr"
          L2_4 = L2_4(L3_4)
          L4_4 = L2_4
          L3_4 = L2_4.Get
          L5_4 = "ClientHPBarSubSystem"
          L3_4 = L3_4(L4_4, L5_4)
          if L3_4 then
            L4_4 = L3_4.SetPauseCheck
            if L4_4 then
              L5_4 = L3_4
              L4_4 = L3_4.SetPauseCheck
              L6_4 = true
              L4_4(L5_4, L6_4)
            end
            L4_4 = L3_4.FocusActorCheckParam
            if L4_4 then
              L4_4 = L3_4.FocusActorCheckParam
              L4_4.CheckBlock = false
              L4_4 = L3_4.FocusActorCheckParam
              L4_4.CheckDistance = 1000000
            end
          end
          L4_4 = lI11IIIlIIlIl
          if L4_4 then
            L4_4 = lI11IIIlIIlIl
            L4_4 = L4_4.GetUI
            if L4_4 then
              L4_4 = lI11IIIlIIlIl
              L4_4 = L4_4.GetUI
              L5_4 = lI11IIIlIIlIl
              L5_4 = L5_4.UI_Config_InGame
              L5_4 = L5_4.EnemyHpWidgetsMain
              L4_4 = L4_4(L5_4)
              L5_4 = slua
              L5_4 = L5_4.isValid
              L6_4 = L4_4
              L5_4 = L5_4(L6_4)
              if L5_4 then
                L5_4 = L4_4.SetCheckBlock
                if L5_4 then
                  L6_4 = L4_4
                  L5_4 = L4_4.SetCheckBlock
                  L7_4 = false
                  L5_4(L6_4, L7_4)
                end
                L5_4 = L4_4.UIRoot
                if L5_4 then
                  L5_4 = L4_4.UIRoot
                  L5_4 = L5_4.CanvasPanel_HPBarWidgets
                  if L5_4 then
                    L5_4 = L4_4.UIRoot
                    L5_4 = L5_4.CanvasPanel_HPBarWidgets
                    L5_4 = L5_4.SetRenderScale
                    if L5_4 then
                      L5_4 = L4_4.UIRoot
                      L5_4 = L5_4.CanvasPanel_HPBarWidgets
                      L6_4 = L5_4
                      L5_4 = L5_4.SetRenderScale
                      L7_4 = FVector2D
                      L8_4 = 1.5
                      L9_4 = 1.5
                      L7_4, L8_4, L9_4, L10_4, L11_4 = L7_4(L8_4, L9_4)
                      L5_4(L6_4, L7_4, L8_4, L9_4, L10_4, L11_4)
                    end
                  end
                end
              end
            end
          end
        end
        
        L6_3(L7_3)
        A0_2.AK_NativeESP_Ready = true
      end
      L6_3 = _G
      L6_3 = L6_3.EnvRequiresUpdate
      if L6_3 then
        L6_3 = _G
        L6_3.EnvRequiresUpdate = false
        L6_3 = pcall
        
        function L7_3()
          local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4
          L0_4 = import
          L1_4 = "KismetSystemLibrary"
          L0_4 = L0_4(L1_4)
          L1_4 = L13_1.GetPlayerController
          L1_4 = L1_4()
          
          function L2_4(A0_5, A1_5)
            local L2_5, L3_5, L4_5, L5_5, L6_5
            L2_5 = slua
            L2_5 = L2_5.isValid
            L3_5 = L0_4
            L2_5 = L2_5(L3_5)
            if L2_5 then
              L2_5 = slua
              L2_5 = L2_5.isValid
              L3_5 = L1_4
              L2_5 = L2_5(L3_5)
              if L2_5 then
                L2_5 = L0_4.ExecuteConsoleCommand
                L3_5 = L1_4
                L4_5 = A0_5
                L5_5 = " "
                L6_5 = A1_5
                L4_5 = L4_5 .. L5_5 .. L6_5
                L2_5(L3_5, L4_5)
              end
            end
            L2_5 = slua_GameFrontendHUD
            if L2_5 then
              L2_5 = slua_GameFrontendHUD
              L3_5 = L2_5
              L2_5 = L2_5.GetGameInstance
              L2_5 = L2_5(L3_5)
            end
            L3_5 = slua
            L3_5 = L3_5.isValid
            L4_5 = L2_5
            L3_5 = L3_5(L4_5)
            if L3_5 then
              L3_5 = L2_5.ExecuteCMD
              if L3_5 then
                L4_5 = L2_5
                L3_5 = L2_5.ExecuteCMD
                L5_5 = A0_5
                L6_5 = A1_5
                L3_5(L4_5, L5_5, L6_5)
              end
            end
          end
          
          L3_4 = slua
          L3_4 = L3_4.isValid
          L4_4 = L1_4
          L3_4 = L3_4(L4_4)
          if L3_4 then
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "NOGRASS"
            L3_4 = L3_4(L4_4)
            if L3_4 == 1 then
              L3_4 = L2_4
              L4_4 = "r.DisableGrassRender"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
            else
              L3_4 = L2_4
              L4_4 = "r.DisableGrassRender"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
            end
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "NOTREES"
            L3_4 = L3_4(L4_4)
            if L3_4 == 1 then
              L3_4 = L2_4
              L4_4 = "foliage.DensityScale"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Foliage.DensityScale"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "foliage.MinimumScreenSize"
              L5_4 = "10000"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableTreeRender"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
            else
              L3_4 = L2_4
              L4_4 = "foliage.DensityScale"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Foliage.DensityScale"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "foliage.MinimumScreenSize"
              L5_4 = "0.0001"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableTreeRender"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
            end
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "NOWATER"
            L3_4 = L3_4(L4_4)
            if L3_4 == 1 then
              L3_4 = L2_4
              L4_4 = "r.Water.SingleLayer.Enable"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Show.Water"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Show.Translucency"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableWaterRender"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
            else
              L3_4 = L2_4
              L4_4 = "r.Water.SingleLayer.Enable"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Show.Water"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Show.Translucency"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableWaterRender"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
            end
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "NOFOG"
            L3_4 = L3_4(L4_4)
            if L3_4 == 1 then
              L3_4 = L2_4
              L4_4 = "r.SkyAtmosphere"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Atmosphere"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Fog"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.VolumetricFog"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableSkyRender"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
            else
              L3_4 = L2_4
              L4_4 = "r.SkyAtmosphere"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Atmosphere"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.Fog"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.VolumetricFog"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.DisableSkyRender"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
            end
            L3_4 = _G
            L3_4 = L3_4.AK_GetVal
            L4_4 = "WHITE_BODY"
            L3_4 = L3_4(L4_4)
            if L3_4 == 1 then
              L3_4 = L2_4
              L4_4 = "r.CharacterDiffuseOffset"
              L5_4 = "2"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.CharacterDiffusePower"
              L5_4 = "5"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.CharacterMinShadowFactor"
              L5_4 = "100"
              L3_4(L4_4, L5_4)
            else
              L3_4 = L2_4
              L4_4 = "r.CharacterDiffuseOffset"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.CharacterDiffusePower"
              L5_4 = "1"
              L3_4(L4_4, L5_4)
              L3_4 = L2_4
              L4_4 = "r.CharacterMinShadowFactor"
              L5_4 = "0"
              L3_4(L4_4, L5_4)
            end
          end
        end
        
        L6_3(L7_3)
      end
      L6_3 = {}
      L7_3 = L13_1.GetAllPlayerCharacters
      if L7_3 then
        L7_3 = L13_1.GetAllPlayerCharacters
        L7_3 = L7_3()
        L6_3 = L7_3
      else
        L7_3 = L13_1.GameCharacters
        if L7_3 then
          L7_3 = pairs
          L8_3 = L13_1.GameCharacters
          L7_3, L8_3, L9_3 = L7_3(L8_3)
          for L10_3, L11_3 in L7_3, L8_3, L9_3 do
            L12_3 = table
            L12_3 = L12_3.insert
            L13_3 = L6_3
            L14_3 = L11_3
            L12_3(L13_3, L14_3)
          end
        end
      end
      L7_3 = _G
      L7_3 = L7_3.AK_Active_Marks_Cache
      if not L7_3 then
        L7_3 = _G
        L8_3 = {}
        L7_3.AK_Active_Marks_Cache = L8_3
      end
      L7_3 = pairs
      L8_3 = _G
      L8_3 = L8_3.AK_Active_Marks_Cache
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = false
        L13_3 = slua
        L13_3 = L13_3.isValid
        L14_3 = L11_3.actor
        L13_3 = L13_3(L14_3)
        if not L13_3 then
          L12_3 = true
        else
          L13_3 = pcall
          
          function L14_3()
            local L0_4, L1_4, L2_4
            L0_4 = L11_3.actor
            L1_4 = L0_4.bHidden
            if not L1_4 then
              L1_4 = L0_4.Mesh
              if not L1_4 then
                goto lbl_14
              end
              L1_4 = L0_4.Mesh
              L1_4 = L1_4.bHidden
              if not L1_4 then
                goto lbl_14
              end
            end
            L1_4 = true
            L12_3 = L1_4
            ::lbl_14::
            L1_4 = type
            L2_4 = L0_4.IsDead
            L1_4 = L1_4(L2_4)
            if L1_4 == "function" then
              L2_4 = L0_4
              L1_4 = L0_4.IsDead
              L1_4 = L1_4(L2_4)
              if L1_4 then
                L1_4 = true
                L12_3 = L1_4
            end
            else
              L1_4 = L0_4.bIsDead
              if L1_4 ~= true then
                L1_4 = L0_4.bIsDeadFlag
                if L1_4 ~= true then
                  goto lbl_34
                end
              end
              L1_4 = true
              L12_3 = L1_4
            end
            ::lbl_34::
          end
          
          L13_3(L14_3)
        end
        if L12_3 then
          L13_3 = pcall
          
          function L14_3()
            local L0_4, L1_4
            L0_4 = L17_1
            if L0_4 then
              L0_4 = L17_1.ClientRemoveMapMark
              if L0_4 then
                L0_4 = L17_1.ClientRemoveMapMark
                L1_4 = L11_3.hpMark
                L0_4(L1_4)
                L0_4 = L11_3.distMark
                if L0_4 then
                  L0_4 = L17_1.ClientRemoveMapMark
                  L1_4 = L11_3.distMark
                  L0_4(L1_4)
                end
              end
            end
          end
          
          L13_3(L14_3)
          L13_3 = _G
          L13_3 = L13_3.AK_Active_Marks_Cache
          L13_3[L10_3] = nil
        end
      end
      L7_3 = pairs
      L8_3 = L6_3
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = slua
        L12_3 = L12_3.isValid
        L13_3 = L11_3
        L12_3 = L12_3(L13_3)
        if L12_3 and L11_3 ~= L0_3 then
          L12_3 = L11_3.TeamID
          L13_3 = L0_3.TeamID
          if L12_3 ~= L13_3 then
            L12_3 = false
            L13_3 = false
            L14_3 = pcall
            
            function L15_3()
              local L0_4, L1_4, L2_4
              L0_4 = type
              L1_4 = L11_3.IsNearDeath
              L0_4 = L0_4(L1_4)
              if L0_4 == "function" then
                L0_4 = L11_3
                L1_4 = L0_4
                L0_4 = L0_4.IsNearDeath
                L0_4 = L0_4(L1_4)
                L13_3 = L0_4
              else
                L0_4 = L11_3.bIsNearDeath
                if L0_4 ~= nil then
                  L0_4 = L11_3.bIsNearDeath
                  L13_3 = L0_4
                end
              end
              L0_4 = type
              L1_4 = L11_3.IsDead
              L0_4 = L0_4(L1_4)
              if L0_4 == "function" then
                L0_4 = L11_3
                L1_4 = L0_4
                L0_4 = L0_4.IsDead
                L0_4 = L0_4(L1_4)
                L12_3 = L0_4
              else
                L0_4 = L11_3.bIsDead
                if L0_4 ~= nil then
                  L0_4 = L11_3.bIsDead
                  L12_3 = L0_4
                else
                  L0_4 = L11_3.bIsDeadFlag
                  if L0_4 ~= nil then
                    L0_4 = L11_3.bIsDeadFlag
                    L12_3 = L0_4
                  end
                end
              end
              L0_4 = L11_3.bHidden
              if not L0_4 then
                L0_4 = L11_3.Mesh
                if not L0_4 then
                  goto lbl_49
                end
                L0_4 = L11_3.Mesh
                L0_4 = L0_4.bHidden
                if not L0_4 then
                  goto lbl_49
                end
              end
              L0_4 = true
              L12_3 = L0_4
              ::lbl_49::
              L0_4 = L13_3
              if not L0_4 then
                L0_4 = 100
                L1_4 = type
                L2_4 = L11_3.GetHealth
                L1_4 = L1_4(L2_4)
                if L1_4 == "function" then
                  L1_4 = L11_3
                  L2_4 = L1_4
                  L1_4 = L1_4.GetHealth
                  L1_4 = L1_4(L2_4)
                  L0_4 = L1_4
                else
                  L1_4 = L11_3.Health
                  if L1_4 ~= nil then
                    L0_4 = L11_3.Health
                  end
                end
                if L0_4 <= 0 then
                  L1_4 = true
                  L12_3 = L1_4
                end
              end
            end
            
            L14_3(L15_3)
            if not L12_3 then
              L14_3 = L11_3.bHasAKNativeHPBar
              if L14_3 then
                L14_3 = L11_3.AK_LastKnockState
                if L14_3 ~= nil then
                  L14_3 = L11_3.AK_LastKnockState
                  if L14_3 ~= L13_3 then
                    L14_3 = pcall
                    
                    function L15_3()
                      local L0_4, L1_4
                      L0_4 = L17_1
                      if L0_4 then
                        L0_4 = L17_1.ClientRemoveMapMark
                        if L0_4 then
                          L0_4 = L17_1.ClientRemoveMapMark
                          L1_4 = L11_3.NativeHPBarMark
                          L0_4(L1_4)
                          L0_4 = L17_1.ClientRemoveMapMark
                          L1_4 = L11_3.NativeDistMark
                          L0_4(L1_4)
                        end
                      end
                    end
                    
                    L14_3(L15_3)
                    L11_3.bHasAKNativeHPBar = false
                    L14_3 = _G
                    L14_3 = L14_3.AK_Active_Marks_Cache
                    L15_3 = tostring
                    L16_3 = L11_3
                    L15_3 = L15_3(L16_3)
                    L14_3[L15_3] = nil
                  end
                end
              end
              L11_3.AK_LastKnockState = L13_3
              L14_3 = _G
              L14_3 = L14_3.AK_GetVal
              L15_3 = "ESP_HP"
              L14_3 = L14_3(L15_3)
              if L14_3 == 1 then
                L14_3 = L11_3.bHasAKNativeHPBar
                if not L14_3 then
                  L14_3 = pcall
                  
                  function L15_3()
                    local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
                    L0_4 = L17_1
                    if L0_4 then
                      L0_4 = L17_1.ClientAddMapMark
                      if L0_4 then
                        L0_4 = L17_1.ClientAddMapMark
                        L1_4 = 1006
                        L2_4 = FVector
                        L3_4 = 0
                        L4_4 = 0
                        L5_4 = 0
                        L2_4 = L2_4(L3_4, L4_4, L5_4)
                        L3_4 = 0
                        L4_4 = ""
                        L5_4 = 4
                        L6_4 = L11_3
                        L0_4 = L0_4(L1_4, L2_4, L3_4, L4_4, L5_4, L6_4)
                        L11_3.NativeHPBarMark = L0_4
                        L0_4 = L17_1.ClientAddMapMark
                        L1_4 = 9999
                        L2_4 = FVector
                        L3_4 = 0
                        L4_4 = 0
                        L5_4 = 0
                        L2_4 = L2_4(L3_4, L4_4, L5_4)
                        L3_4 = 0
                        L4_4 = ""
                        L5_4 = 4
                        L6_4 = L11_3
                        L0_4 = L0_4(L1_4, L2_4, L3_4, L4_4, L5_4, L6_4)
                        L11_3.NativeDistMark = L0_4
                        L11_3.bHasAKNativeHPBar = true
                        L0_4 = _G
                        L0_4 = L0_4.AK_Active_Marks_Cache
                        L1_4 = tostring
                        L2_4 = L11_3
                        L1_4 = L1_4(L2_4)
                        L2_4 = {}
                        L3_4 = L11_3
                        L2_4.lIlIl111lIl1l = L3_4
                        L3_4 = L11_3.NativeHPBarMark
                        L2_4.hpMark = L3_4
                        L3_4 = L11_3.NativeDistMark
                        L2_4.distMark = L3_4
                        L0_4[L1_4] = L2_4
                      end
                    end
                  end
                  
                  L14_3(L15_3)
                end
              else
                L14_3 = L11_3.bHasAKNativeHPBar
                if L14_3 then
                  L14_3 = L17_1
                  if L14_3 then
                    L14_3 = pcall
                    
                    function L15_3()
                      local L0_4, L1_4
                      L0_4 = L17_1.ClientRemoveMapMark
                      if L0_4 then
                        L0_4 = L17_1.ClientRemoveMapMark
                        L1_4 = L11_3.NativeHPBarMark
                        L0_4(L1_4)
                        L0_4 = L11_3.NativeDistMark
                        if L0_4 then
                          L0_4 = L17_1.ClientRemoveMapMark
                          L1_4 = L11_3.NativeDistMark
                          L0_4(L1_4)
                        end
                      else
                        L0_4 = L17_1.HideMapMark
                        L1_4 = L11_3.NativeHPBarMark
                        L0_4(L1_4)
                        L0_4 = L11_3.NativeDistMark
                        if L0_4 then
                          L0_4 = L17_1.HideMapMark
                          L1_4 = L11_3.NativeDistMark
                          L0_4(L1_4)
                        end
                      end
                    end
                    
                    L14_3(L15_3)
                    L11_3.NativeHPBarMark = nil
                    L11_3.NativeDistMark = nil
                    L11_3.bHasAKNativeHPBar = false
                    L14_3 = _G
                    L14_3 = L14_3.AK_Active_Marks_Cache
                    L15_3 = tostring
                    L16_3 = L11_3
                    L15_3 = L15_3(L16_3)
                    L14_3[L15_3] = nil
                  end
                end
              end
              L14_3 = _G
              L14_3 = L14_3.AK_GetVal
              L15_3 = "ESP_BOX"
              L14_3 = L14_3(L15_3)
              if L14_3 == 1 then
                L14_3 = pcall
                
                function L15_3()
                  local L0_4, L1_4, L2_4, L3_4
                  L0_4 = L11_3.Replay_IsEnemyFrameUIExisted
                  if L0_4 then
                    L0_4 = L11_3
                    L1_4 = L0_4
                    L0_4 = L0_4.Replay_IsEnemyFrameUIExisted
                    L0_4 = L0_4(L1_4)
                    if not L0_4 then
                      L0_4 = L11_3
                      L1_4 = L0_4
                      L0_4 = L0_4.Replay_CreateEnemyFrameUI
                      L2_4 = true
                      L3_4 = true
                      L0_4(L1_4, L2_4, L3_4)
                    end
                    L0_4 = L11_3.Replay_SetVisiableOfFrameUI
                    if L0_4 then
                      L0_4 = L11_3
                      L1_4 = L0_4
                      L0_4 = L0_4.Replay_SetVisiableOfFrameUI
                      L2_4 = true
                      L0_4(L1_4, L2_4)
                    end
                  end
                end
                
                L14_3(L15_3)
              else
                L14_3 = pcall
                
                function L15_3()
                  local L0_4, L1_4, L2_4
                  L0_4 = L11_3.Replay_SetVisiableOfFrameUI
                  if L0_4 then
                    L0_4 = L11_3
                    L1_4 = L0_4
                    L0_4 = L0_4.Replay_SetVisiableOfFrameUI
                    L2_4 = false
                    L0_4(L1_4, L2_4)
                  end
                end
                
                L14_3(L15_3)
              end
              L14_3 = L11_3.Mesh
              if not L14_3 then
                L14_3 = L11_3.getAvatarComponent2
                if L14_3 then
                  L15_3 = L11_3
                  L14_3 = L11_3.getAvatarComponent2
                  L14_3 = L14_3(L15_3)
                end
              end
              L15_3 = slua
              L15_3 = L15_3.isValid
              L16_3 = L14_3
              L15_3 = L15_3(L16_3)
              if not L15_3 then
                goto lbl_522
              end
              L15_3 = L14_3.LastHitboxUpdateVersion
              if L15_3 then
                L15_3 = L14_3.LastHitboxUpdateVersion
                L16_3 = _G
                L16_3 = L16_3.MagicUpdateVersion
                if L15_3 == L16_3 then
                  goto lbl_493
                end
              end
              L14_3.bIsAKHitboxModded = false
              ::lbl_493::
              L15_3 = L14_3.bIsAKHitboxModded
              if not L15_3 then
                L15_3 = pcall
                
                function L16_3()
                  local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4, L16_4, L17_4, L18_4, L19_4, L20_4, L21_4, L22_4, L23_4, L24_4, L25_4
                  L0_4 = L14_3.PhysicsAssetOverride
                  L1_4 = slua
                  L1_4 = L1_4.isValid
                  L2_4 = L0_4
                  L1_4 = L1_4(L2_4)
                  if not L1_4 then
                    L1_4 = L14_3.SkeletalMesh
                    if L1_4 then
                      L1_4 = L14_3.SkeletalMesh
                      L0_4 = L1_4.PhysicsAsset
                    end
                  end
                  L1_4 = slua
                  L1_4 = L1_4.isValid
                  L2_4 = L0_4
                  L1_4 = L1_4(L2_4)
                  if L1_4 then
                    L1_4 = L0_4.SkeletalBodySetups
                    if L1_4 then
                      L1_4 = _G
                      L1_4 = L1_4.AK_OrigHitboxes
                      if not L1_4 then
                        L1_4 = _G
                        L2_4 = {}
                        L1_4.AK_OrigHitboxes = L2_4
                      end
                      L1_4 = ""
                      L2_4 = pcall
                      
                      function L3_4()
                        local L0_5, L1_5
                        L0_5 = L0_4
                        L1_5 = L0_5
                        L0_5 = L0_5.GetName
                        L0_5 = L0_5(L1_5)
                        L1_4 = L0_5
                      end
                      
                      L2_4(L3_4)
                      if L1_4 == "" then
                        L1_4 = "DefaultPhys"
                      end
                      L2_4 = _G
                      L2_4 = L2_4.AK_OrigHitboxes
                      L2_4 = L2_4[L1_4]
                      if not L2_4 then
                        L2_4 = _G
                        L2_4 = L2_4.AK_OrigHitboxes
                        L3_4 = {}
                        L2_4[L1_4] = L3_4
                      end
                      L2_4 = _G
                      L2_4 = L2_4.AK_OrigHitboxes
                      L2_4 = L2_4[L1_4]
                      L3_4 = _G
                      L3_4 = L3_4.AK_GetVal
                      L4_4 = "MAGIC_HEAD"
                      L3_4 = L3_4(L4_4)
                      L3_4 = L3_4 / 100.0
                      L3_4 = 1.0 + L3_4
                      L4_4 = _G
                      L4_4 = L4_4.AK_GetVal
                      L5_4 = "MAGIC_BODY"
                      L4_4 = L4_4(L5_4)
                      L4_4 = L4_4 / 100.0
                      L4_4 = 1.0 + L4_4
                      L5_4 = _G
                      L5_4 = L5_4.AK_GetVal
                      L6_4 = "MAGIC_LEGS"
                      L5_4 = L5_4(L6_4)
                      L5_4 = L5_4 / 100.0
                      L5_4 = 1.0 + L5_4
                      L6_4 = {}
                      L6_4.head = L3_4
                      L6_4.pelvis = L4_4
                      L6_4.spine_03 = L4_4
                      L6_4.thigh_l = L5_4
                      L6_4.thigh_r = L5_4
                      L6_4.calf_l = L5_4
                      L6_4.calf_r = L5_4
                      L6_4.foot_l = L5_4
                      L6_4.foot_r = L5_4
                      L7_4 = L0_4.SkeletalBodySetups
                      L8_4 = 1
                      L9_4 = 50
                      L10_4 = 1
                      for L11_4 = L8_4, L9_4, L10_4 do
                        L12_4 = nil
                        L13_4 = pcall
                        
                        function L14_4()
                          local L0_5, L1_5, L2_5
                          L0_5 = type
                          L1_5 = L7_4.Get
                          L0_5 = L0_5(L1_5)
                          if L0_5 == "function" then
                            L0_5 = L7_4
                            L1_5 = L0_5
                            L0_5 = L0_5.Get
                            L2_5 = L11_4
                            L2_5 = L2_5 - 1
                            L0_5 = L0_5(L1_5, L2_5)
                            if L0_5 then
                              goto lbl_15
                            end
                          end
                          L0_5 = L11_4
                          L0_5 = L7_4[L0_5]
                          ::lbl_15::
                          L12_4 = L0_5
                        end
                        
                        L13_4(L14_4)
                        if not L12_4 then
                          break
                        end
                        L13_4 = slua
                        L13_4 = L13_4.isValid
                        L14_4 = L12_4
                        L13_4 = L13_4(L14_4)
                        if L13_4 then
                          L13_4 = string
                          L13_4 = L13_4.lower
                          L14_4 = tostring
                          L15_4 = L12_4.BoneName
                          L14_4, L15_4, L16_4, L17_4, L18_4, L19_4, L20_4, L21_4, L22_4, L23_4, L24_4, L25_4 = L14_4(L15_4)
                          L13_4 = L13_4(L14_4, L15_4, L16_4, L17_4, L18_4, L19_4, L20_4, L21_4, L22_4, L23_4, L24_4, L25_4)
                          L14_4 = nil
                          L15_4 = pairs
                          L16_4 = L6_4
                          L15_4, L16_4, L17_4 = L15_4(L16_4)
                          for L18_4, L19_4 in L15_4, L16_4, L17_4 do
                            L20_4 = string
                            L20_4 = L20_4.find
                            L21_4 = L13_4
                            L22_4 = L18_4
                            L20_4 = L20_4(L21_4, L22_4)
                            if L20_4 then
                              L14_4 = L18_4
                              break
                            end
                          end
                          if L14_4 then
                            L15_4 = L6_4[L14_4]
                            L16_4 = L12_4.AggGeom
                            if L16_4 then
                              L17_4 = L16_4.BoxElems
                              if L17_4 then
                                goto lbl_125
                              end
                            end
                            L17_4 = L12_4.BoxElems
                            ::lbl_125::
                            if L16_4 then
                              L18_4 = L16_4.SphereElems
                              if L18_4 then
                                goto lbl_131
                              end
                            end
                            L18_4 = L12_4.SphereElems
                            ::lbl_131::
                            if L16_4 then
                              L19_4 = L16_4.SphylElems
                              if L19_4 then
                                goto lbl_137
                              end
                            end
                            L19_4 = L12_4.SphylElems
                            ::lbl_137::
                            L20_4 = nil
                            if L17_4 then
                              L21_4 = pcall
                              
                              function L22_4()
                                local L0_5, L1_5, L2_5
                                L0_5 = type
                                L1_5 = L17_4.Get
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L17_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Get
                                  L2_5 = 0
                                  L0_5 = L0_5(L1_5, L2_5)
                                  if L0_5 then
                                    goto lbl_13
                                  end
                                end
                                L0_5 = L17_4[1]
                                ::lbl_13::
                                L20_4 = L0_5
                              end
                              
                              L21_4(L22_4)
                            end
                            L21_4 = nil
                            if L18_4 then
                              L22_4 = pcall
                              
                              function L23_4()
                                local L0_5, L1_5, L2_5
                                L0_5 = type
                                L1_5 = L18_4.Get
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L18_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Get
                                  L2_5 = 0
                                  L0_5 = L0_5(L1_5, L2_5)
                                  if L0_5 then
                                    goto lbl_13
                                  end
                                end
                                L0_5 = L18_4[1]
                                ::lbl_13::
                                L21_4 = L0_5
                              end
                              
                              L22_4(L23_4)
                            end
                            L22_4 = nil
                            if L19_4 then
                              L23_4 = pcall
                              
                              function L24_4()
                                local L0_5, L1_5, L2_5
                                L0_5 = type
                                L1_5 = L19_4.Get
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L19_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Get
                                  L2_5 = 0
                                  L0_5 = L0_5(L1_5, L2_5)
                                  if L0_5 then
                                    goto lbl_13
                                  end
                                end
                                L0_5 = L19_4[1]
                                ::lbl_13::
                                L22_4 = L0_5
                              end
                              
                              L23_4(L24_4)
                            end
                            L23_4 = L2_4[L14_4]
                            if not L23_4 then
                              L23_4 = {}
                              L23_4.Box = nil
                              L23_4.Sphere = nil
                              L23_4.Sphyl = nil
                              L2_4[L14_4] = L23_4
                              if L20_4 then
                                L23_4 = L2_4[L14_4]
                                L24_4 = {}
                                L25_4 = L20_4.X
                                L24_4.X = L25_4
                                L25_4 = L20_4.Y
                                L24_4.Y = L25_4
                                L25_4 = L20_4.Z
                                L24_4.Z = L25_4
                                L23_4.Box = L24_4
                              end
                              if L21_4 then
                                L23_4 = L2_4[L14_4]
                                L24_4 = {}
                                L25_4 = L21_4.Radius
                                L24_4.Radius = L25_4
                                L23_4.Sphere = L24_4
                              end
                              if L22_4 then
                                L23_4 = L2_4[L14_4]
                                L24_4 = {}
                                L25_4 = L22_4.Radius
                                L24_4.Radius = L25_4
                                L25_4 = L22_4.Length
                                L24_4.Length = L25_4
                                L23_4.Sphyl = L24_4
                              end
                            end
                            L23_4 = L2_4[L14_4]
                            L24_4 = L23_4.Box
                            if L24_4 and L20_4 then
                              L24_4 = L23_4.Box
                              L24_4 = L24_4.X
                              L24_4 = L24_4 * L15_4
                              L20_4.X = L24_4
                              L24_4 = L23_4.Box
                              L24_4 = L24_4.Y
                              L24_4 = L24_4 * L15_4
                              L20_4.Y = L24_4
                              L24_4 = L23_4.Box
                              L24_4 = L24_4.Z
                              L24_4 = L24_4 * L15_4
                              L20_4.Z = L24_4
                              L24_4 = pcall
                              
                              function L25_4()
                                local L0_5, L1_5, L2_5, L3_5
                                L0_5 = type
                                L1_5 = L17_4.Set
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L17_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Set
                                  L2_5 = 0
                                  L3_5 = L20_4
                                  L0_5(L1_5, L2_5, L3_5)
                                else
                                  L0_5 = L20_4
                                  L17_4[1] = L0_5
                                end
                              end
                              
                              L24_4(L25_4)
                              if L16_4 then
                                L16_4.BoxElems = L17_4
                                L12_4.AggGeom = L16_4
                              else
                                L12_4.BoxElems = L17_4
                              end
                            end
                            L24_4 = L23_4.Sphere
                            if L24_4 and L21_4 then
                              L24_4 = L23_4.Sphere
                              L24_4 = L24_4.Radius
                              L24_4 = L24_4 * L15_4
                              L21_4.Radius = L24_4
                              L24_4 = pcall
                              
                              function L25_4()
                                local L0_5, L1_5, L2_5, L3_5
                                L0_5 = type
                                L1_5 = L18_4.Set
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L18_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Set
                                  L2_5 = 0
                                  L3_5 = L21_4
                                  L0_5(L1_5, L2_5, L3_5)
                                else
                                  L0_5 = L21_4
                                  L18_4[1] = L0_5
                                end
                              end
                              
                              L24_4(L25_4)
                              if L16_4 then
                                L16_4.SphereElems = L18_4
                                L12_4.AggGeom = L16_4
                              else
                                L12_4.SphereElems = L18_4
                              end
                            end
                            L24_4 = L23_4.Sphyl
                            if L24_4 and L22_4 then
                              L24_4 = L23_4.Sphyl
                              L24_4 = L24_4.Radius
                              L24_4 = L24_4 * L15_4
                              L22_4.Radius = L24_4
                              L24_4 = L23_4.Sphyl
                              L24_4 = L24_4.Length
                              L24_4 = L24_4 * L15_4
                              L22_4.Length = L24_4
                              L24_4 = pcall
                              
                              function L25_4()
                                local L0_5, L1_5, L2_5, L3_5
                                L0_5 = type
                                L1_5 = L19_4.Set
                                L0_5 = L0_5(L1_5)
                                if L0_5 == "function" then
                                  L0_5 = L19_4
                                  L1_5 = L0_5
                                  L0_5 = L0_5.Set
                                  L2_5 = 0
                                  L3_5 = L22_4
                                  L0_5(L1_5, L2_5, L3_5)
                                else
                                  L0_5 = L22_4
                                  L19_4[1] = L0_5
                                end
                              end
                              
                              L24_4(L25_4)
                              if L16_4 then
                                L16_4.SphylElems = L19_4
                                L12_4.AggGeom = L16_4
                              else
                                L12_4.SphylElems = L19_4
                              end
                            end
                          end
                        end
                      end
                      L8_4 = pcall
                      
                      function L9_4()
                        local L0_5, L1_5, L2_5
                        L0_5 = L14_3.SetPhysicsAsset
                        if L0_5 then
                          L0_5 = L14_3
                          L1_5 = L0_5
                          L0_5 = L0_5.SetPhysicsAsset
                          L2_5 = L0_4
                          L0_5(L1_5, L2_5)
                        end
                        L0_5 = L0_4
                        L14_3.PhysicsAssetOverride = L0_5
                        L0_5 = L14_3.RecreatePhysicsState
                        if L0_5 then
                          L0_5 = L14_3
                          L1_5 = L0_5
                          L0_5 = L0_5.RecreatePhysicsState
                          L0_5(L1_5)
                        end
                        L0_5 = L14_3.WakeAllRigidBodies
                        if L0_5 then
                          L0_5 = L14_3
                          L1_5 = L0_5
                          L0_5 = L0_5.WakeAllRigidBodies
                          L0_5(L1_5)
                        end
                        L0_5 = L14_3.ForceUpdateBones
                        if L0_5 then
                          L0_5 = L14_3
                          L1_5 = L0_5
                          L0_5 = L0_5.ForceUpdateBones
                          L0_5(L1_5)
                        end
                        L0_5 = L14_3.UpdateBounds
                        if L0_5 then
                          L0_5 = L14_3
                          L1_5 = L0_5
                          L0_5 = L0_5.UpdateBounds
                          L0_5(L1_5)
                        end
                        L14_3.bEnableUpdateRateOptimizations = false
                      end
                      
                      L8_4(L9_4)
                    end
                  end
                end
                
                L15_3(L16_3)
                L14_3.bIsAKHitboxModded = true
                L15_3 = _G
                L15_3 = L15_3.MagicUpdateVersion
                L14_3.LastHitboxUpdateVersion = L15_3
              end
            else
              L14_3 = L11_3.bHasAKNativeHPBar
              if L14_3 then
                L14_3 = L17_1
                if L14_3 then
                  L14_3 = pcall
                  
                  function L15_3()
                    local L0_4, L1_4
                    L0_4 = L17_1.ClientRemoveMapMark
                    if L0_4 then
                      L0_4 = L17_1.ClientRemoveMapMark
                      L1_4 = L11_3.NativeHPBarMark
                      L0_4(L1_4)
                      L0_4 = L11_3.NativeDistMark
                      if L0_4 then
                        L0_4 = L17_1.ClientRemoveMapMark
                        L1_4 = L11_3.NativeDistMark
                        L0_4(L1_4)
                      end
                    else
                      L0_4 = L17_1.HideMapMark
                      L1_4 = L11_3.NativeHPBarMark
                      L0_4(L1_4)
                      L0_4 = L11_3.NativeDistMark
                      if L0_4 then
                        L0_4 = L17_1.HideMapMark
                        L1_4 = L11_3.NativeDistMark
                        L0_4(L1_4)
                      end
                    end
                  end
                  
                  L14_3(L15_3)
                  L11_3.NativeHPBarMark = nil
                  L11_3.NativeDistMark = nil
                  L11_3.bHasAKNativeHPBar = false
                end
              end
              L14_3 = pcall
              
              function L15_3()
                local L0_4, L1_4, L2_4
                L0_4 = L11_3.Replay_SetVisiableOfFrameUI
                if L0_4 then
                  L0_4 = L11_3
                  L1_4 = L0_4
                  L0_4 = L0_4.Replay_SetVisiableOfFrameUI
                  L2_4 = false
                  L0_4(L1_4, L2_4)
                end
              end
              
              L14_3(L15_3)
            end
          end
        end
        ::lbl_522::
      end
    end
  end
  
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L10_1[L25_1] = L26_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "InitializeSkinBypass"

function L27_1()
  local L0_2, L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = package
    L0_3 = L0_3.loaded
    L0_3 = L0_3["client.slua.logic.download.report.puffer_tlog"]
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
      end
      
      L0_3.ReportEvent = L1_3
      
      function L1_3()
        local L0_4, L1_4
      end
      
      L0_3.ReportDownloadResult = L1_3
      
      function L1_3()
        local L0_4, L1_4
      end
      
      L0_3.ReportODPAKError = L1_3
    end
    L1_3 = package
    L1_3 = L1_3.loaded
    L1_3 = L1_3.AvatarUtils
    if L1_3 then
      function L2_3()
        local L0_4, L1_4
        
        L0_4 = false
        return L0_4
      end
      
      L1_3.CheckIsWeaponInBlackList = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = true
        return L0_4
      end
      
      L1_3.IsValidAvatar = L2_3
    end
    L2_3 = require
    L3_3 = "GameLua.GameCore.Module.Subsystem.SubsystemMgr"
    L2_3 = L2_3(L3_3)
    L3_3 = L2_3
    L2_3 = L2_3.Get
    L4_3 = "FileCheckSubsystem"
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.StartCheck = L3_3
      
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.ReportAbnormalFile = L3_3
    end
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3["client.slua.logic.report.EquipmentExceptionReport"]
    if L3_3 then
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.Report = L4_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[SkinBypass] Resource & Skin Scanners Bypassed!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "InitializeLogBlocker"

function L27_1()
  local L0_2, L1_2
  L0_2 = print
  L1_2 = "[LogBlocker] Initializing Ultimate Log/Crash/Screenshot Blocker V11..."
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = import
    L1_3 = "ScreenshotMaker"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
        
        L0_4 = ""
        return L0_4
      end
      
      L0_3.MakePicture = L1_3
      
      function L1_3()
        local L0_4, L1_4
        L0_4 = ""
        return L0_4
      end
      
      L0_3.ReMakePicture = L1_3
      
      function L1_3()
        local L0_4, L1_4
        L0_4 = true
        return L0_4
      end
      
      L0_3.HasCaptured = L1_3
    end
    L1_3 = package
    L1_3 = L1_3.loaded
    L1_3 = L1_3.TLog
    if not L1_3 then
      L1_3 = _G
      L1_3 = L1_3.TLog
    end
    if L1_3 then
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.Info = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.Warning = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.Error = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.Debug = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.Report = L2_3
    end
    L2_3 = package
    L2_3 = L2_3.loaded
    L2_3 = L2_3.CrashSight
    if not L2_3 then
      L2_3 = _G
      L2_3 = L2_3.CrashSight
    end
    if L2_3 then
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.ReportException = L3_3
      
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.SetCustomData = L3_3
      
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.Log = L3_3
    end
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3["GameLua.Mod.BaseMod.GamePlay.GameReport.GameReportUtils"]
    if L3_3 then
      function L4_3()
        local L0_4, L1_4
        
        L0_4 = false
        return L0_4
      end
      
      L3_3.BugglyPostExceptionFull = L4_3
      
      function L4_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L3_3.CheckCanBugglyPostException = L4_3
      
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.ReplayReportData = L4_3
      
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.ReportGameException = L4_3
    end
    L4_3 = package
    L4_3 = L4_3.loaded
    L4_3 = L4_3["client.slua.logic.report.ClientToolsReport"]
    if L4_3 then
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.SendReport = L5_3
      
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.SendException = L5_3
    end
    L5_3 = package
    L5_3 = L5_3.loaded
    L5_3 = L5_3["client.slua.config.tlog.tlog_report_utils"]
    if L5_3 then
      function L6_3()
        local L0_4, L1_4
      end
      
      L5_3.ReportTLogEvent = L6_3
    end
    L6_3 = package
    L6_3 = L6_3.loaded
    L6_3 = L6_3["client.slua.logic.ugc.UGCNewTLogReport"]
    if not L6_3 then
      L6_3 = package
      L6_3 = L6_3.loaded
      L6_3 = L6_3["client.slua.data.BasicData.BasicDataTLogReport"]
    end
    if L6_3 then
      function L7_3()
        local L0_4, L1_4
      end
      
      L6_3.SendExposeReq = L7_3
      
      function L7_3()
        local L0_4, L1_4
      end
      
      L6_3.SendInteractionReq = L7_3
      
      function L7_3()
        local L0_4, L1_4
      end
      
      L6_3.TLogReport = L7_3
    end
    L7_3 = package
    L7_3 = L7_3.loaded
    L7_3 = L7_3["client.slua.logic.ugc.logic_ugc_tlog"]
    if L7_3 then
      function L8_3()
        local L0_4, L1_4
      end
      
      L7_3.SendModTLog = L8_3
      
      function L8_3()
        local L0_4, L1_4
      end
      
      L7_3.ReportStay = L8_3
    end
    L8_3 = package
    L8_3 = L8_3.loaded
    L8_3 = L8_3["GameLua.Mod.BaseMod.Client.ClientTLog.ClientTLogUtil"]
    if L8_3 then
      function L9_3()
        local L0_4, L1_4
      end
      
      L8_3.ReportGeneralCountByBRPhase = L9_3
      
      function L9_3()
        local L0_4, L1_4
      end
      
      L8_3.ReportCommonTLogDataByBRPhase = L9_3
    end
    L9_3 = require
    L10_3 = "GameLua.GameCore.Data.GameplayData"
    L9_3 = L9_3(L10_3)
    if L9_3 then
      L10_3 = L9_3.GetPlayerControllerSafety
      if L10_3 then
        L10_3 = L9_3.GetPlayerControllerSafety
        L10_3 = L10_3()
        if L10_3 then
          goto lbl_123
        end
      end
      L10_3 = L9_3.GetPlayerController
      L10_3 = L10_3()
      ::lbl_123::
      L11_3 = slua
      L11_3 = L11_3.isValid
      L12_3 = L10_3
      L11_3 = L11_3(L12_3)
      if L11_3 then
        L11_3 = L10_3.ReportCrashKitFeature
        if L11_3 then
          L11_3 = L10_3.ReportCrashKitFeature
          
          function L12_3()
            local L0_4, L1_4
          end
          
          L11_3.ReportCharacterAttachedOnVehicleException = L12_3
        end
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[LogBlocker] Log/Crash/Buggly & Silent Screenshots Bypassed!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "InitializeScannerBlocker"

function L27_1()
  local L0_2, L1_2
  L0_2 = print
  L1_2 = "[ScannerBlocker] Initializing Scanner Blocker V11..."
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = require
    L1_3 = "GameLua.GameCore.Module.Subsystem.SubsystemMgr"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L2_3 = L0_3
      L1_3 = L0_3.Get
      L3_3 = "AFKReportorSubsystem"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        function L2_3()
          local L0_4, L1_4
        end
        
        L1_3.PlayerHaveAction = L2_3
        
        function L2_3()
          local L0_4, L1_4
        end
        
        L1_3.ReportAFK = L2_3
      end
      L3_3 = L0_3
      L2_3 = L0_3.Get
      L4_3 = "ClientDataStatistcsSubsystem"
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        function L3_3()
          local L0_4, L1_4
        end
        
        L2_3.StartToCheck = L3_3
        L2_3.DelayCount = 0
        L3_3 = L2_3.ReportPingDelayTimer
        if L3_3 then
          L4_3 = L2_3
          L3_3 = L2_3.RemoveGameTimer
          L5_3 = L2_3.ReportPingDelayTimer
          L3_3(L4_3, L5_3)
          L2_3.ReportPingDelayTimer = nil
        end
      end
      L4_3 = L0_3
      L3_3 = L0_3.Get
      L5_3 = "AvatarExceptionSubsystem"
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        function L4_3()
          local L0_4, L1_4
        end
        
        L3_3.ReportException = L4_3
        
        function L4_3()
          local L0_4, L1_4
        end
        
        L3_3.BindPlayerCharacter = L4_3
        
        function L4_3()
          local L0_4, L1_4
          L0_4 = true
          return L0_4
        end
        
        L3_3.CheckAvatarValid = L4_3
      end
      L5_3 = L0_3
      L4_3 = L0_3.Get
      L6_3 = "ShootVerifySubSystemClient"
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        function L5_3()
          local L0_4, L1_4
        end
        
        L4_3.ReportVerifyFail = L5_3
        
        function L5_3()
          local L0_4, L1_4
        end
        
        L4_3.OnVerifyFailed = L5_3
      end
    end
    L1_3 = import
    L2_3 = "CreativeModeBlueprintLibrary"
    L1_3 = L1_3(L2_3)
    if L1_3 then
      function L2_3()
        local L0_4, L1_4
        
        L0_4 = "BYPASSED_MD5_HASH"
        return L0_4
      end
      
      L1_3.MD5HashByteArray = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = true
        L1_4 = "BYPASSED"
        return L0_4, L1_4
      end
      
      L1_3.GetContentDiffData = L2_3
    end
    L2_3 = package
    L2_3 = L2_3.loaded
    L2_3 = L2_3["GameLua.Mod.Library.GamePlay.Avatar.Exception.AvatarExceptionPlayerInst"]
    if L2_3 then
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.CheckAvatarException = L3_3
      
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.CheckAvatarExceptionOnce = L3_3
      
      function L3_3()
        local L0_4, L1_4
      end
      
      L2_3.ReportAvatarException = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L2_3.CheckSlotMeshVisible = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L2_3.CheckPawnVisible = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L2_3.CheckCanBugglyPostException = L3_3
    end
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3["blacklist.slua.logic.lobby_gm.AvatarCheckerModule"]
    if L3_3 then
      function L4_3()
        local L0_4, L1_4
        
        L0_4 = true
        return L0_4
      end
      
      L3_3.CheckAvatar = L4_3
      
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.ReportException = L4_3
    end
    L4_3 = package
    L4_3 = L4_3.loaded
    L4_3 = L4_3["client.slua.logic.memory_warning.logic_memory_warning"]
    if L4_3 then
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.OnMemoryWarning = L5_3
      
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.ReportMemoryWarning = L5_3
    end
    L5_3 = package
    L5_3 = L5_3.loaded
    L5_3 = L5_3["client.slua.logic.store.logic_store_game_interface"]
    if L5_3 then
      function L6_3()
        local L0_4, L1_4
        
        L0_4 = true
        return L0_4
      end
      
      L5_3.IsStoreGameSupported = L6_3
      
      function L6_3()
        local L0_4, L1_4
      end
      
      L5_3.NotifyGetPGSLoginInfo = L6_3
    end
    L6_3 = package
    L6_3 = L6_3.loaded
    L6_3 = L6_3["GameLua.Mod.BaseMod.Client.Voice.VoiceChatSubsystem"]
    if L6_3 then
      function L7_3()
        local L0_4, L1_4
      end
      
      L6_3.OnPlayerSubmitComplaint = L7_3
    end
    L7_3 = package
    L7_3 = L7_3.loaded
    L7_3 = L7_3.TssSdk
    if not L7_3 then
      L7_3 = _G
      L7_3 = L7_3.TssSdk
    end
    if L7_3 then
      L8_3 = L7_3.OnRecvData
      
      function L9_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = type
        L2_4 = A0_4
        L1_4 = L1_4(L2_4)
        if L1_4 == "string" then
          L1_4 = string
          L1_4 = L1_4.find
          L2_4 = A0_4
          L3_4 = "report"
          L1_4 = L1_4(L2_4, L3_4)
          if not L1_4 then
            L1_4 = string
            L1_4 = L1_4.find
            L2_4 = A0_4
            L3_4 = "exception"
            L1_4 = L1_4(L2_4, L3_4)
            if not L1_4 then
              goto lbl_21
            end
          end
          return
        end
        ::lbl_21::
        L1_4 = L8_3
        if L1_4 then
          L1_4 = L8_3
          L2_4 = A0_4
          L1_4(L2_4)
        end
      end
      
      L7_3.OnRecvData = L9_3
      
      function L9_3()
        local L0_4, L1_4
      end
      
      L7_3.SendReportInfo = L9_3
      
      function L9_3()
        local L0_4, L1_4
        L0_4 = true
        return L0_4
      end
      
      L7_3.ScanMemory = L9_3
      
      function L9_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L7_3.IsEmulator = L9_3
      
      function L9_3()
        local L0_4, L1_4
        L0_4 = ""
        return L0_4
      end
      
      L7_3.GetTssSdkReportInfo = L9_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[ScannerBlocker] Magic Bullet/MD5 Checks/TSS/OS Scans Bypassed!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "InitializeReplayTelemetryBlocker"

function L27_1()
  local L0_2, L1_2
  L0_2 = print
  L1_2 = "[ReplayBlocker] Initializing Replay Telemetry Blocker V11..."
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = require
    L1_3 = "GameLua.GameCore.Module.Subsystem.SubsystemMgr"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3 or L1_3
    if L0_3 then
      L2_3 = L0_3
      L1_3 = L0_3.Get
      L3_3 = "RescueBtnReplayTraceSubsystem"
      L1_3 = L1_3(L2_3, L3_3)
    end
    if L1_3 then
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.ReportTrace = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.StartTickMonitor = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.TickMonitorCheck = L2_3
      
      function L2_3()
        local L0_4, L1_4
      end
      
      L1_3.ReportTickMonitorHeartbeat = L2_3
    end
    L2_3 = L0_3 or L2_3
    if L0_3 then
      L3_3 = L0_3
      L2_3 = L0_3.Get
      L4_3 = "GameReportSubsystem"
      L2_3 = L2_3(L3_3, L4_3)
    end
    if L2_3 then
      function L3_3()
        local L0_4, L1_4
        
        L0_4 = false
        return L0_4
      end
      
      L2_3.ReplayReportData = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L2_3.CheckCanBugglyPostException = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L2_3.BugglyPostExceptionFull = L3_3
      
      function L3_3()
        local L0_4, L1_4
        L0_4 = nil
        return L0_4
      end
      
      L2_3.GetClientReplayDataReporter = L3_3
      L3_3 = L2_3.Reporter
      if L3_3 then
        L3_3 = L2_3.Reporter
        
        function L4_3()
          local L0_4, L1_4
        end
        
        L3_3.ReportIntArrayData = L4_3
        L3_3 = L2_3.Reporter
        
        function L4_3()
          local L0_4, L1_4
        end
        
        L3_3.ReportUInt8ArrayData = L4_3
        L3_3 = L2_3.Reporter
        
        function L4_3()
          local L0_4, L1_4
        end
        
        L3_3.ReportFloatArrayData = L4_3
      end
    end
    L3_3 = package
    L3_3 = L3_3.loaded
    L3_3 = L3_3["client.slua.logic.replay.logic_report_replay"]
    if L3_3 then
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.ReportReplay = L4_3
      
      function L4_3()
        local L0_4, L1_4
      end
      
      L3_3.SendReportReq = L4_3
    end
    L4_3 = package
    L4_3 = L4_3.loaded
    L4_3 = L4_3["client.slua.logic.home.logic_home_report"]
    if L4_3 then
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.ShowInGameReportUI = L5_3
      
      function L5_3()
        local L0_4, L1_4
      end
      
      L4_3.SendReport = L5_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[ReplayBlocker] Replay Evidence Collection Stopped!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "DisableHiggsBoson"

function L27_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = slua_GameFrontendHUD
  if L0_2 then
    L0_2 = slua_GameFrontendHUD
    L1_2 = L0_2
    L0_2 = L0_2.GetPlayerController
    L0_2 = L0_2(L1_2)
  end
  if L0_2 then
    L1_2 = slua
    L1_2 = L1_2.isValid
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L1_2 = L0_2.HiggsBoson
  if L1_2 then
    L1_2 = L0_2.HiggsBoson
    L1_2.bMHActive = false
    L1_2 = L0_2.HiggsBoson
    L1_2.bCallPreReplication = false
  end
  L1_2 = L0_2.HiggsBosonComponent
  if L1_2 then
    L1_2 = L0_2.HiggsBosonComponent
    L1_2.bMHActive = false
    L1_2 = L0_2.HiggsBosonComponent
    L2_2 = L1_2
    L1_2 = L1_2.ControlMHActive
    L3_2 = 0
    L1_2(L2_2, L3_2)
  end
end

L25_1[L26_1] = L27_1
L25_1 = "_G"
L25_1 = _ENV[L25_1]
L26_1 = "InitializeAntiCheatHooks"

function L27_1()
  local L0_2, L1_2
  L0_2 = print
  L1_2 = "[AntiCheat] Initializing bypass system..."
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = require
    L1_3 = "GameLua.Mod.BaseMod.Common.Security.HiggsBosonComponent"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = L0_3.StaticShowSecurityAlertInDev
      if L1_3 then
        function L1_3()
          local L0_4, L1_4
        end
        
        L0_3.StaticShowSecurityAlertInDev = L1_3
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = _G
  L0_2 = L0_2.AvatarCheckCallback
  if L0_2 then
    L0_2 = _G
    L0_2 = L0_2.AvatarCheckCallback
    
    function L1_2(A0_3)
      local L1_3
    end
    
    L0_2.StartAvatarCheck = L1_2
    L0_2 = _G
    L0_2 = L0_2.AvatarCheckCallback
    
    function L1_2(A0_3)
      local L1_3
    end
    
    L0_2.OnReportItemID = L1_2
    L0_2 = _G
    L0_2 = L0_2.AvatarCheckCallback
    
    function L1_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = slua
      L1_3 = L1_3.isValid
      L2_3 = A0_3
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_3.HiggsBosonComponent
        if L1_3 then
          L1_3 = A0_3.HiggsBosonComponent
          L2_3 = L1_3
          L1_3 = L1_3.ControlMHActive
          L3_3 = 0
          L1_3(L2_3, L3_3)
          L1_3 = A0_3.HiggsBosonComponent
          L1_3.bMHActive = false
        end
      end
    end
    
    L0_2.PostPlayerControllerLoginInit = L1_2
  end
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = require
    L1_3 = "GameLua.Mod.BaseMod.Common.Security.HiggsBosonComponent"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = L0_3.BlackList
      if L1_3 then
        L1_3 = pairs
        L2_3 = L0_3.BlackList
        L1_3, L2_3, L3_3 = L1_3(L2_3)
        for L4_3 in L1_3, L2_3, L3_3 do
          L5_3 = L0_3.BlackList
          L5_3[L4_3] = nil
        end
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = _G
  L1_2 = {}
  L0_2.BlackList = L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = _G
    L1_3 = _G
    L1_3 = L1_3.GlobalPlayerCoronaData
    if not L1_3 then
      L1_3 = {}
    end
    L0_3.GlobalPlayerCoronaData = L1_3
    L0_3 = _G
    L1_3 = _G
    L1_3 = L1_3.GlobalPlayerCheatTimes
    if not L1_3 then
      L1_3 = {}
    end
    L0_3.GlobalPlayerCheatTimes = L1_3
    L0_3 = getmetatable
    L1_3 = _G
    L1_3 = L1_3.GlobalPlayerCoronaData
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      L0_3 = {}
    end
    
    function L1_3(A0_4, A1_4, A2_4)
    end
    
    L0_3.__newindex = L1_3
    L1_3 = setmetatable
    L2_3 = _G
    L2_3 = L2_3.GlobalPlayerCoronaData
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = _G
    L0_3 = L0_3.GameSafeCallbacks
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.GameSafeCallbacks
      L0_3 = L0_3.RecordStrategyTimestampInReplay
      if L0_3 then
        L0_3 = _G
        L0_3 = L0_3.GameSafeCallbacks
        
        function L1_3(...)
          local L0_4, L1_4
        end
        
        L0_3.RecordStrategyTimestampInReplay = L1_3
        L0_3 = _G
        L0_3 = L0_3.GameSafeCallbacks
        
        function L1_3()
          local L0_4, L1_4
        end
        
        L0_3.DoAttackFlowStrategy = L1_3
        L0_3 = _G
        L0_3 = L0_3.GameSafeCallbacks
        
        function L1_3()
          local L0_4, L1_4
          L0_4 = ""
          return L0_4
        end
        
        L0_3.GetScriptReportContent = L1_3
      end
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = import
    L1_3 = "STExtraBlueprintFunctionLibrary"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
        
        L0_4 = false
        return L0_4
      end
      
      L0_3.IsDevelopment = L1_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[AntiCheat] Bypass system activated!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = _G
L26_1 = "InitializeAntiReport"

function L27_1()
  local L0_2, L1_2
  L0_2 = print
  L1_2 = "[AntiReport] Initializing System..."
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = {}
    L1_3 = "GameLua.Mod.BaseMod.Client.Security.ClientReportPlayerSubsystem"
    L2_3 = "Client.Security.ClientReportPlayerSubsystem"
    L0_3[1] = L1_3
    L0_3[2] = L2_3
    L1_3 = nil
    L2_3 = ipairs
    L3_3 = L0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = package
      L7_3 = L7_3.loaded
      L7_3 = L7_3[L6_3]
      if L7_3 then
        L7_3 = package
        L7_3 = L7_3.loaded
        L1_3 = L7_3[L6_3]
        break
      end
      L7_3 = pcall
      L8_3 = require
      L9_3 = L6_3
      L7_3, L8_3 = L7_3(L8_3, L9_3)
      if L7_3 and L8_3 then
        L1_3 = L8_3
        break
      end
    end
    if L1_3 then
      function L2_3(A0_4)
        local L1_4
        
        return
      end
      
      L1_3.OnInit = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnPlayerKilledOtherPlayer = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._RecordFatalDamager = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnDeathReplayDataWhenFatalDamaged = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._RecordMurdererFromDeathReplayData = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._RecordTeammatePlayerInfo = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnShowQuickReportMutualExclusiveUI = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = {}
        return L0_4
      end
      
      L1_3.GetFatalDamagerMap = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = {}
        return L0_4
      end
      
      L1_3.GetCachedTeammateName2InfoMap = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = {}
        return L0_4
      end
      
      L1_3.GetTeammateName2InfoMapDuringBattle = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = {}
        return L0_4
      end
      
      L1_3.GetCurrentNotInTeamHistoricalTeammateMap = L2_3
      
      function L2_3()
        local L0_4, L1_4
        L0_4 = -1
        return L0_4
      end
      
      L1_3.GetInTeamIndexFromHistoricalTeammateInfo = L2_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = {}
    L1_3 = "GameLua.Mod.BaseMod.DS.Security.DSReportPlayerSubsystem"
    L2_3 = "GameLua.Mod.BaseMod.Client.Security.DSReportPlayerSubsystem"
    L0_3[1] = L1_3
    L0_3[2] = L2_3
    L1_3 = nil
    L2_3 = ipairs
    L3_3 = L0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = package
      L7_3 = L7_3.loaded
      L7_3 = L7_3[L6_3]
      if L7_3 then
        L7_3 = package
        L7_3 = L7_3.loaded
        L1_3 = L7_3[L6_3]
        break
      end
      L7_3 = pcall
      L8_3 = require
      L9_3 = L6_3
      L7_3, L8_3 = L7_3(L8_3, L9_3)
      if L7_3 and L8_3 then
        L1_3 = L8_3
        break
      end
    end
    if L1_3 then
      function L2_3(A0_4)
        local L1_4
        
        return
      end
      
      L1_3.OnInit = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnNearDeathOrRescued = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnCharacterDied = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnTeammateDamage = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._OnPlayerSettlementStart = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._AddKnockDownerToBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._AddKillerToBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._AddTeammateMurderToBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._AddFatalDamagerMapToBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._AddMLKillerUIDToBattleResult = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._SaveHistoricalTeammateInfo = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._RecordFatalDamager = L2_3
      
      function L2_3()
        local L0_4, L1_4
        return
      end
      
      L1_3._RecordTeammateMurderer = L2_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = require
    L1_3 = "GameLua.Mod.BaseMod.Common.Security.ReportPlayerUtils"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
        
        return
      end
      
      L0_3.RecordFatalDamager = L1_3
      
      function L1_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L0_3.IsUsingHistoricalTeammateInfo = L1_3
      
      function L1_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L0_3.IsCharacterDeliverAI = L1_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = require
    L1_3 = "GameLua.Mod.BaseMod.Common.Security.SecurityCommonUtils"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
        
        L0_4 = {}
        return L0_4
      end
      
      L0_3.ExtractPlayerBasicInfo = L1_3
      
      function L1_3()
        local L0_4, L1_4
        L0_4 = false
        return L0_4
      end
      
      L0_3.LogIf = L1_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = require
    L1_3 = "GameLua.Mod.BaseMod.Client.Security.ClientQuickReportMaliciousTeammate"
    L0_3 = L0_3(L1_3)
    if L0_3 then
      function L1_3()
        local L0_4, L1_4
        
        return
      end
      
      L0_3.OnShowMutualExclusiveUI = L1_3
      
      function L1_3()
        local L0_4, L1_4
        return
      end
      
      L0_3.OnHideMutualExclusiveUI = L1_3
    end
  end
  
  L0_2(L1_2)
  L0_2 = print
  L1_2 = "[AntiReport] System Fully Active!"
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = _G
L26_1 = "InitializeGameplayBypass"

function L27_1()
  local L0_2, L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = _G
    L0_3 = L0_3.GameplayCallbacks
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.GameplayCallbacks
      L0_3 = L0_3.IsBypassed
      if not L0_3 then
        goto lbl_11
      end
    end
    do return end
    ::lbl_11::
    L0_3 = _G
    L0_3 = L0_3.GameplayCallbacks
    L1_3 = print
    L2_3 = "[GameplayBypass] Hooking GameplayCallbacks..."
    L1_3(L2_3)
    L1_3 = L0_3.OnDSPlayerStateChanged
    
    function L2_3(A0_4, A1_4, A2_4, A3_4, A4_4)
      local L5_4, L6_4, L7_4, L8_4, L9_4, L10_4
      if A1_4 then
        L5_4 = string
        L5_4 = L5_4.lower
        L6_4 = tostring
        L7_4 = A1_4
        L6_4, L7_4, L8_4, L9_4, L10_4 = L6_4(L7_4)
        L5_4 = L5_4(L6_4, L7_4, L8_4, L9_4, L10_4)
        if L5_4 == "cheatdetected" then
          return
        end
      end
      L5_4 = L1_3
      if L5_4 then
        L5_4 = L1_3
        L6_4 = A0_4
        L7_4 = A1_4
        L8_4 = A2_4
        L9_4 = A3_4
        L10_4 = A4_4
        return L5_4(L6_4, L7_4, L8_4, L9_4, L10_4)
      end
    end
    
    L0_3.OnDSPlayerStateChanged = L2_3
    
    function L2_3()
      local L0_4, L1_4
      return
    end
    
    function L3_3()
      local L0_4, L1_4
      L0_4 = {}
      return L0_4
    end
    
    function L4_3()
      local L0_4, L1_4
      L0_4 = nil
      return L0_4
    end
    
    L0_3.ReportAttackFlow = L2_3
    L0_3.ReportSecAttackFlow = L2_3
    L0_3.ReportHurtFlow = L2_3
    L0_3.ReportFireArms = L2_3
    L0_3.ReportVerifyInfoFlow = L2_3
    L0_3.ReportMrpcsFlow = L2_3
    L0_3.ReportPlayerBehavior = L2_3
    L0_3.ReportTeammatHurt = L2_3
    L0_3.ReportMisKillByTeammate = L2_3
    L0_3.ReportForbitPick = L2_3
    L0_3.ReportPlayerMoveRoute = L2_3
    L0_3.ReportPlayerPosition = L2_3
    L0_3.ReportVehicleMoveFlow = L2_3
    L0_3.ReportSecTgameMovingFlow = L2_3
    L0_3.ReportParachuteData = L2_3
    L0_3.SendTssSdkAntiDataToLobby = L2_3
    L0_3.SendDSErrorLogToLobby = L2_3
    L0_3.SendDSErrorLogToLobbyOnece = L2_3
    L0_3.SendDSHawkEyePatrolLogToLobby = L2_3
    L0_3.ReportEquipmentFlow = L2_3
    L0_3.ReportAimFlow = L2_3
    L0_3.GetWeaponReport = L3_3
    L0_3.GetOneWeaponReport = L3_3
    L0_3.ReportHeavyWeaponBoxSpawnFlow = L2_3
    L0_3.ReportHeavyWeaponBoxActivationFlow = L2_3
    L0_3.ReportHeavyWeaponBoxOpenPlayerFlow = L2_3
    L0_3.ReportHeavyWeaponBoxItemFlow = L2_3
    L0_3.ReportPlayersPing = L2_3
    L0_3.ReportPlayerIP = L2_3
    L0_3.ReportPlayerFramePingRecord = L2_3
    L0_3.OnDSConnectionSaturated = L2_3
    L0_3.ReportDSNetSaturation = L2_3
    L0_3.ReportNetContinuousSaturate = L2_3
    L0_3.ReportDSNetRate = L2_3
    L0_3.SendClientStats = L2_3
    L0_3.SendServerAvgTickDelta = L2_3
    L0_3.ReportCircleFlow = L2_3
    L0_3.ReportDSCircleFlow = L2_3
    L0_3.ReportJumpFlow = L2_3
    L0_3.ReportAIStrategyInfo = L2_3
    L0_3.SendAIDeliveryInfo = L2_3
    L0_3.ReportDailyTaskInfo = L2_3
    L0_3.ReportMatchRoomData = L2_3
    L0_3.SendPlayerSpectatingLog = L2_3
    L0_3.ReportIDCardProduceFlow = L2_3
    L0_3.ReportIDCardPickUpFlow = L2_3
    L0_3.ReportIDCardDestroyFlow = L2_3
    L0_3.ReportRevivalFlow = L2_3
    L0_3.ReportGameSetting = L2_3
    L0_3.ReportGameSettingNew = L2_3
    L0_3.ReportAntsVoiceTeamCreate = L2_3
    L0_3.ReportAntsVoiceTeamQuit = L2_3
    L0_3.ReportCommonInfo = L2_3
    L0_3.ReportLightweightStat = L2_3
    L0_3.SendSecTLog = L2_3
    L0_3.SendDataMiningTLog = L2_3
    L0_3.SendActivityTLog = L2_3
    L0_3.GetGeneralTLogData = L4_3
    L0_3.IsBypassed = true
  end
  
  L0_2(L1_2)
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = NetUtil
    if L0_3 then
      L0_3 = NetUtil
      L0_3 = L0_3.SendPacket
      if L0_3 then
        L0_3 = NetUtil
        L0_3 = L0_3.IsBypassed
        if not L0_3 then
          L0_3 = NetUtil
          L0_3 = L0_3.SendPacket
          L1_3 = {}
          L1_3.ReportAttackFlow = 1
          L1_3.ReportSecAttackFlow = 1
          L1_3.ReportHurtFlow = 1
          L1_3.ReportFireArms = 1
          L1_3.ReportVerifyInfoFlow = 1
          L1_3.ReportMrpcsFlow = 1
          L1_3.ReportPlayerBehavior = 1
          L1_3.ReportTeammatHurt = 1
          L1_3.ReportTeammateKillConfirmFlow = 1
          L1_3.ReportForbiddenPickupFlow = 1
          L1_3.ReportPlayerMoveRoute = 1
          L1_3.ReportPlayerPosition = 1
          L1_3.ReportSecVehicleMoveFlow = 1
          L1_3.ReportSecTgameMovingFlow = 1
          L1_3.report_parachute_data = 1
          L1_3.report_character_all_drag = 1
          L1_3.report_parachute_all_drag = 1
          L1_3.report_vehicle_move_drag = 1
          L1_3.on_tss_sdk_anti_data = 1
          L1_3.report_unrealnet_exception = 1
          L1_3.ReportPlayerEquipmentInfo = 1
          L1_3.ReportAimFlow = 1
          L1_3.ReportHitFlow = 1
          L1_3.log_shooting_miss = 1
          L1_3.report_heavy_weapon_box_activation_flow = 1
          L1_3.report_heavy_weapon_box_item_flow = 1
          L1_3.ReportCircleFlow = 1
          L1_3.report_ds_player_circle_flow = 1
          L1_3.ReportJumpFlow = 1
          L1_3.ReportGameStartFlow = 1
          L1_3.ReportGameEndFlow = 1
          L1_3.report_players_ping = 1
          L1_3.report_player_ip = 1
          L1_3.report_player_frame_ping_record = 1
          L1_3.report_net_saturate = 1
          L1_3.report_ds_netsaturate = 1
          L1_3.report_ds_net_continuous_saturate = 1
          L1_3.report_ds_netrate = 1
          L1_3.report_unrealnet_clientstats = 1
          L1_3.report_serverstat_avgtickdelta = 1
          L1_3.report_all_players_address = 1
          L1_3.report_ai_strategyinfo = 1
          L1_3.ReportAIActionFlow = 1
          L1_3.ReportGenerateMonsterFlow = 1
          L1_3.report_ds_match_room_data = 1
          L1_3.SendSpectatingLog = 1
          L1_3.ReportIDCardProduceFlow = 1
          L1_3.ReportIDCardPickUpFlow = 1
          L1_3.ReportIDCardDestroyFlow = 1
          L1_3.ReportRevivalFlow = 1
          L1_3.ReportGameSetting = 1
          L1_3.ReportGameSettingNew = 1
          L1_3.ReportAntsVoiceTeamCreate = 1
          L1_3.ReportAntsVoiceTeamQuit = 1
          L1_3.report_common_info = 1
          L1_3.report_common_battle_info = 1
          L1_3.report_client_scan_result = 1
          L1_3.tss_sdk_report = 1
          L1_3.report_memory_exception = 1
          L1_3.report_avatar_exception = 1
          L1_3.report_ui_state = 1
          L1_3.report_hit_reg_fail = 1
          L1_3.report_character_state = 1
          L1_3.report_vehicle_exception = 1
          L1_3.report_camera_exception = 1
          L1_3.ReportPlayerControllerStateChanged = 1
          L1_3.ReportAvatarFlow = 1
          L1_3.send_ugc_report_uni_mod_expose_req = 1
          L1_3.send_ugc_report_uni_mod_interactive_req = 1
          L2_3 = NetUtil
          
          function L3_3(A0_4, ...)
            local L1_4, L2_4, L3_4
            L1_4 = L1_3[A0_4]
            if L1_4 then
              return
            end
            L1_4 = L0_3
            L2_4 = A0_4
            L3_4 = ...
            return L1_4(L2_4, L3_4)
          end
          
          L2_3.SendPacket = L3_3
          L2_3 = NetUtil
          L2_3.IsBypassed = true
        end
      end
    end
  end
  
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = _G
L26_1 = "InitializeConnectionGuard"

function L27_1()
  local L0_2, L1_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = _G
    L0_3 = L0_3.ConnectionGuardInitialized
    if not L0_3 then
      L0_3 = _G
      L0_3 = L0_3.GameplayCallbacks
      if L0_3 then
        goto lbl_10
      end
    end
    do return end
    ::lbl_10::
    L0_3 = print
    L1_3 = "[ConnectionGuard] Initializing Shield..."
    L0_3(L1_3)
    L0_3 = _G
    L0_3 = L0_3.GameplayCallbacks
    L1_3 = L0_3.OnDSPlayerStateChanged
    
    function L2_3(A0_4, A1_4, A2_4, A3_4, A4_4)
      local L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4
      if A1_4 then
        L5_4 = string
        L5_4 = L5_4.lower
        L6_4 = tostring
        L7_4 = A1_4
        L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4 = L6_4(L7_4)
        L5_4 = L5_4(L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4)
        if L5_4 then
          goto lbl_12
        end
      end
      L5_4 = ""
      ::lbl_12::
      L6_4 = {}
      L6_4.cheatdetected = true
      L6_4.connectionlost = true
      L6_4.connectiontimeout = true
      L6_4.connectionexception = true
      L6_4.netdrivererror = true
      L7_4 = L6_4[L5_4]
      if L7_4 then
        return
      end
      L7_4 = L1_3
      if L7_4 then
        L7_4 = pcall
        L8_4 = L1_3
        L9_4 = A0_4
        L10_4 = A1_4
        L11_4 = A2_4
        L12_4 = A3_4
        L13_4 = A4_4
        L7_4(L8_4, L9_4, L10_4, L11_4, L12_4, L13_4)
      end
    end
    
    L0_3.OnDSPlayerStateChanged = L2_3
    
    function L2_3(A0_4, A1_4, A2_4, A3_4)
    end
    
    L0_3.OnPlayerNetConnectionClosed = L2_3
    
    function L2_3(A0_4, A1_4, A2_4, A3_4)
    end
    
    L0_3.OnPlayerActorChannelError = L2_3
    
    function L2_3(A0_4, A1_4, A2_4, A3_4)
    end
    
    L0_3.OnPlayerRPCValidateFailed = L2_3
    
    function L2_3(A0_4, A1_4, A2_4, A3_4)
    end
    
    L0_3.OnPlayerSpectateException = L2_3
    
    function L2_3(A0_4)
      local L1_4
    end
    
    L0_3.OnShutdownAfterError = L2_3
    L2_3 = _G
    L2_3.ConnectionGuardInitialized = true
    L2_3 = print
    L3_3 = "[ConnectionGuard] Active & Protecting!"
    L2_3(L3_3)
  end
  
  L0_2(L1_2)
end

L25_1[L26_1] = L27_1
L25_1 = "HandleOnMovementModeChangedNew"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = print
  L2_2 = bWriteLog
  if L2_2 then
    L2_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged11"
  end
  L1_2(L2_2)
  L1_2 = import
  L2_2 = "EMovementMode"
  L1_2 = L1_2(L2_2)
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsValid
  L4_2 = A0_2.STCharacterMovement
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.STCharacterMovement
    L2_2 = L2_2.MovementMode
    L3_2 = L1_2.MOVE_Swimming
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.CheckBaseIsMoveable
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = print
        L3_2 = bWriteLog
        if L3_2 then
          L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChanged22"
        end
        L2_2(L3_2)
        L2_2 = A0_2.CharacterMovement
        L3_2 = L2_2
        L2_2 = L2_2.SetBase
        L4_2 = nil
        L5_2 = ""
        L6_2 = true
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
    end
  end
  L2_2 = A0_2.Role
  L3_2 = L11_1.ROLE_AutonomousProxy
  if L2_2 == L3_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsValid
    L4_2 = A0_2.STCharacterMovement
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.STCharacterMovement
      L2_2 = L2_2.MovementMode
      L3_2 = L1_2.MOVE_Walking
      if L2_2 == L3_2 then
        L2_2 = lI11IIIlIIlIl
        L2_2 = L2_2.UI_Config_InGame
        L2_2 = L2_2.ParachuteOpenUI
        if L2_2 then
          L2_2 = print
          L3_2 = bWriteLog
          if L3_2 then
            L3_2 = "BRPlayerCharacterBase:HandleOnMovementModeChangedNew CloseUI"
          end
          L2_2(L3_2)
          L2_2 = lI11IIIlIIlIl
          L2_2 = L2_2.CloseUI
          L3_2 = lI11IIIlIIlIl
          L3_2 = L3_2.UI_Config_InGame
          L3_2 = L3_2.ParachuteOpenUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "HandleOnAttachedToVehicle"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "BRPlayerCharacterBase:HandleOnAttachedToVehicle"
    L5_2 = Game
    L6_2 = L5_2
    L5_2 = L5_2.GetObjName
    L7_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L2_2(L3_2)
  L2_2 = A0_2.Role
  L3_2 = L11_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 5
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.UpdatePlayerAttachToVehicle
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.AddGameTimer
    L4_2 = 3
    L5_2 = true
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = slua
      L0_3 = L0_3.isValid
      L1_3 = A0_2.Object
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = slua
        L0_3 = L0_3.isValid
        L1_3 = A1_2
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.FixMeshContainerOffsetIfNeeded
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        end
      end
    end
    
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.nFixMeshContainerTimer = L2_2
  end
end

L10_1[L25_1] = L26_1
L25_1 = "HandleOnDetachedFromVehicle"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = bWriteLog
  if L3_2 then
    L3_2 = "BRPlayerCharacterBase:HandleOnDetachedFromVehicle"
  end
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.Role
  L3_2 = L11_1.ROLE_SimulatedProxy
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.ClearAttachToVehicleTimer
    L2_2(L3_2)
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L10_1[L25_1] = L26_1
L25_1 = "UpdatePlayerAttachToVehicle"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.CapsuleComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A0_2.Mesh
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = slua
      L2_2 = L2_2.isValid
      L3_2 = A0_2.MeshContainer
      L2_2 = L2_2(L3_2)
      if L2_2 then
        goto lbl_33
      end
    end
  end
  do return end
  ::lbl_33::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if not L2_2 then
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L2_2 = import
  L3_2 = "ESTEPoseState"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.PoseState
  L4_2 = L2_2.Stand
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.CapsuleComponent
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.Mesh
  L6_2 = L5_2
  L5_2 = L5_2.GetRelativeTransform
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.GetLocation
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.MeshContainer
  L7_2 = L6_2
  L6_2 = L6_2.GetRelativeTransform
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.GetLocation
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.Z
  L7_2 = A0_2.CapsuleComponent
  L8_2 = L7_2
  L7_2 = L7_2.GetScaledCapsuleRadius
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.CapsuleComponent
  L9_2 = L8_2
  L8_2 = L8_2.GetScaledCapsuleHalfHeight
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.StandHalfHeight
  L9_2 = -1 * L9_2
  L10_2 = A0_2.StandRadius
  L11_2 = A0_2.StandHalfHeight
  L12_2 = FVector
  L13_2 = 0
  L14_2 = 0
  L15_2 = 0
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = FVector
  L14_2 = 0
  L15_2 = 0
  L16_2 = A0_2.StandHalfHeight
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = 1.0
  L16_2 = L4_2
  L15_2 = L4_2.Equals
  L17_2 = L13_2
  L18_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L17_2 = L5_2
  L16_2 = L5_2.Equals
  L18_2 = L12_2
  L19_2 = L14_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = math
  L17_2 = L17_2.abs
  L18_2 = L6_2 - L9_2
  L17_2 = L17_2(L18_2)
  L17_2 = L14_2 > L17_2
  L18_2 = math
  L18_2 = L18_2.abs
  L19_2 = L7_2 - L10_2
  L18_2 = L18_2(L19_2)
  L18_2 = L14_2 > L18_2
  L19_2 = math
  L19_2 = L19_2.abs
  L20_2 = L8_2 - L11_2
  L19_2 = L19_2(L20_2)
  L19_2 = L14_2 > L19_2
  L20_2 = L3_2 or L20_2
  L20_2 = L15_2 or L20_2
  L20_2 = L16_2 or L20_2
  L20_2 = L17_2 or L20_2
  L20_2 = L18_2 or L20_2
  if L3_2 and L15_2 and L16_2 and L17_2 and L18_2 then
    L20_2 = L19_2
  end
  if not L20_2 then
    L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
    L21_2 = L21_2 + 1
    A0_2.nUpdatePlayerAttachToVehicleCount = L21_2
  else
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
  L21_2 = A0_2.nUpdatePlayerAttachToVehicleCount
  if 3 <= L21_2 and not L20_2 then
    L21_2 = L13_1.GetPlayerController
    L21_2 = L21_2()
    L22_2 = L21_2.ReportCrashKitFeature
    if L22_2 then
      L22_2 = L21_2.ReportCrashKitFeature
      L22_2 = L22_2.ReportCharacterAttachedOnVehicleException
      if L22_2 then
        L22_2 = string
        L22_2 = L22_2.format
        L23_2 = "VehicleShapeType:%s PlayerKey:%s. Check Result:%d %d %d %d %d %d. Capsule.RelativeLoc:%s Capsule.Radius:%s Capsule.HalfHeight:%s Mesh.RelativeLoc:%s MeshContainer.RelativeLocZ:%s"
        L24_2 = tostring
        L25_2 = A1_2.VehicleShapeType
        L24_2 = L24_2(L25_2)
        L25_2 = tostring
        L26_2 = A0_2.PlayerKey
        L25_2 = L25_2(L26_2)
        if L3_2 then
          L26_2 = 1
          if L26_2 then
            goto lbl_177
          end
        end
        L26_2 = 0
        ::lbl_177::
        if L15_2 then
          L27_2 = 1
          if L27_2 then
            goto lbl_183
          end
        end
        L27_2 = 0
        ::lbl_183::
        if L16_2 then
          L28_2 = 1
          if L28_2 then
            goto lbl_189
          end
        end
        L28_2 = 0
        ::lbl_189::
        if L17_2 then
          L29_2 = 1
          if L29_2 then
            goto lbl_195
          end
        end
        L29_2 = 0
        ::lbl_195::
        if L18_2 then
          L30_2 = 1
          if L30_2 then
            goto lbl_201
          end
        end
        L30_2 = 0
        ::lbl_201::
        if L19_2 then
          L31_2 = 1
          if L31_2 then
            goto lbl_207
          end
        end
        L31_2 = 0
        ::lbl_207::
        L33_2 = L4_2
        L32_2 = L4_2.ToString
        L32_2 = L32_2(L33_2)
        L33_2 = tostring
        L34_2 = L7_2
        L33_2 = L33_2(L34_2)
        L34_2 = tostring
        L35_2 = L8_2
        L34_2 = L34_2(L35_2)
        L36_2 = L5_2
        L35_2 = L5_2.ToString
        L35_2 = L35_2(L36_2)
        L36_2 = tostring
        L37_2 = L6_2
        L36_2, L37_2 = L36_2(L37_2)
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2)
        L23_2 = L21_2.ReportCrashKitFeature
        L24_2 = L23_2
        L23_2 = L23_2.ReportCharacterAttachedOnVehicleException
        L25_2 = L22_2
        L23_2(L24_2, L25_2)
      end
    end
    A0_2.nUpdatePlayerAttachToVehicleCount = 0
  end
end

L10_1[L25_1] = L26_1
L25_1 = "FixMeshContainerOffsetIfNeeded"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.Object
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.MeshContainer
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = slua
  L2_2 = L2_2.isValid
  L4_2 = A0_2
  L3_2 = A0_2.GetCurrentVehicle
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if not L2_2 then
    return
  end
  L2_2 = Game
  L3_2 = L2_2
  L2_2 = L2_2.IsDriver
  L4_2 = A0_2.Object
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = 1.0
  L3_2 = A0_2.StandHalfHeight
  L3_2 = -1 * L3_2
  L4_2 = A0_2.MeshContainer
  L5_2 = L4_2
  L4_2 = L4_2.GetRelativeTransform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetLocation
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.Z
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = L4_2 - L3_2
  L5_2 = L5_2(L6_2)
  if L2_2 <= L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.SetMeshContainerOffsetZ
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  end
end

L10_1[L25_1] = L26_1
L25_1 = "ClearAttachToVehicleTimer"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nUpdatePlayerAttachToVehicleTimer
    L1_2(L2_2, L3_2)
    A0_2.nUpdatePlayerAttachToVehicleTimer = nil
  end
  L1_2 = A0_2.nFixMeshContainerTimer
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveGameTimer
    L3_2 = A0_2.nFixMeshContainerTimer
    L1_2(L2_2, L3_2)
    A0_2.nFixMeshContainerTimer = nil
  end
end

L10_1[L25_1] = L26_1
L25_1 = "CharacterAttrChangeEvent"

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L10_1.__super
  L4_2 = L4_2.CharacterAttrChangeEvent
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.Object
  if L4_2 ~= A1_2 then
    return
  end
  L4_2 = A0_2.Role
  L5_2 = L11_1.ROLE_AutonomousProxy
  if L4_2 == L5_2 and A2_2 == "bCanSelfRescue" then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.BroadcastUIMessage
      L7_2 = "UIMsg_CanSelfRescue"
      L8_2 = 0
      L9_2 = ""
      L10_2 = ""
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "OnPawnStateChange"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = import
  L3_2 = "EPawnState"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.SwitchPP
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetPlayerControllerSafety
    L3_2 = L3_2(L4_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.BroadcastUIMessage
      L6_2 = "UIMsg_FPPModeChange"
      L7_2 = 0
      L8_2 = ""
      L9_2 = ""
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "HandleFinishedState"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = A0_2.STCharacterMovement
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.STCharacterMovement
    L1_2 = L1_2.SetDynamicSimpleQueryConfig
    if L1_2 then
      L1_2 = A0_2.STCharacterMovement
      L2_2 = L1_2
      L1_2 = L1_2.SetDynamicSimpleQueryConfig
      L3_2 = false
      L1_2(L2_2, L3_2)
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "CheckAddCheckFallingDistanceComponent"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = CGameMode
  if L1_2 then
    L1_2 = CGameMode
    L1_2 = L1_2.GameModeType
    if L1_2 then
      L1_2 = CGameState
      if L1_2 then
        L1_2 = CGameState
        L1_2 = L1_2.GameModeID
        if L1_2 then
          L1_2 = import
          L2_2 = "EGameModeType"
          L1_2 = L1_2(L2_2)
          L2_2 = require
          L3_2 = "GameLua.Mod.BaseMod.GamePlay.Config.MatchModeIdsConfig"
          L2_2 = L2_2(L3_2)
          L3_2 = CGameMode
          L3_2 = L3_2.GameModeType
          L4_2 = tonumber
          L5_2 = CGameState
          L5_2 = L5_2.GameModeID
          L4_2 = L4_2(L5_2)
          L5_2 = L1_2.ETypicalGameMode
          L5_2 = L3_2 == L5_2
          L6_2 = L2_2[L4_2]
          L6_2 = not L6_2
          L7_2 = L5_2 or L7_2
          if L5_2 then
            L7_2 = L6_2
          end
          return L7_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

L10_1[L25_1] = L26_1
L25_1 = "LuaHandleParachuteStateChanged"

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.__super
  L3_2 = L3_2.LuaHandleParachuteStateChanged
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = import
  L4_2 = "EParachuteState"
  L3_2 = L3_2(L4_2)
  L4_2 = Client
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.GetPlayerControllerSafety
    L4_2 = L4_2(L5_2)
    L5_2 = slua
    L5_2 = L5_2.isValid
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L4_2.CheckParachuteOpenFeature
      if L5_2 then
        L5_2 = L3_2.PS_Opening
        if A2_2 == L5_2 then
          L5_2 = L4_2.CheckParachuteOpenFeature
          L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
          if L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L6_2 = L5_2
            L5_2 = L5_2.SatrtCheckShowParachuteCloseUI
            L5_2(L6_2)
          end
        else
          L5_2 = L3_2.PS_None
          if A2_2 == L5_2 then
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.RecoverParachuteOpenParam
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.RecoverParachuteOpenParam
              L5_2(L6_2)
            end
            L5_2 = L4_2.CheckParachuteOpenFeature
            L5_2 = L5_2.ClearTimerAndState
            if L5_2 then
              L5_2 = L4_2.CheckParachuteOpenFeature
              L6_2 = L5_2
              L5_2 = L5_2.ClearTimerAndState
              L5_2(L6_2)
            end
          end
        end
      end
    end
  end
end

L10_1[L25_1] = L26_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.HandleOnLanded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.HandleOnLanded
    L3_2 = -1
    L1_2(L2_2, L3_2)
  end
  L1_2 = Client
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.GetPlayerControllerSafety
    L1_2 = L1_2(L2_2)
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.CheckParachuteOpenFeature
      if L2_2 then
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ClearTimerAndState
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ClearTimerAndState
          L2_2(L3_2)
        end
        L2_2 = L1_2.CheckParachuteOpenFeature
        L2_2 = L2_2.ResetCheckShowUI
        if L2_2 then
          L2_2 = L1_2.CheckParachuteOpenFeature
          L3_2 = L2_2
          L2_2 = L2_2.ResetCheckShowUI
          L2_2(L3_2)
        end
      end
    end
  end
end

L10_1.OnLanded = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = require
  L2_2 = "GameLua.GameCore.Data.GameplayData"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.GetGameState
  L2_2 = L2_2(L3_2)
  L3_2 = import
  L4_2 = "STExtraGameStateBase"
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = Game
    L5_2 = L4_2
    L4_2 = L4_2.IsClassOf
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = import
      L5_2 = "EGameModeType"
      L4_2 = L4_2(L5_2)
      L5_2 = L2_2.GameModeType
      L6_2 = L4_2.EWarGameMode
      L5_2 = L5_2 == L6_2
      return L5_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L10_1.IsWarGameMode = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L10_1.BPOnRecycled = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
  end
end

L10_1.BPOnRespawned = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L13_1.RemoveCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L10_1.ReceiveOnRecycle = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = Client
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ResetMeshRelativeLocationAndRotation
    L1_2(L2_2)
    L1_2 = L13_1.AddCharacter
    L2_2 = A0_2.Object
    L1_2(L2_2)
  end
end

L10_1.ReceiveOnSpawn = L25_1
L25_1 = "ResetMeshRelativeLocationAndRotation"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Game
  L2_2 = L1_2
  L1_2 = L1_2.IsValid
  L3_2 = A0_2.Object
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = Game
    L2_2 = L1_2
    L1_2 = L1_2.IsValid
    L3_2 = A0_2.Mesh
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = FRotator
      L2_2 = 0
      L3_2 = -90
      L4_2 = 0
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      L2_2 = FVector
      L3_2 = 0
      L4_2 = 0
      L5_2 = 0
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L3_2 = A0_2.Mesh
      L3_2 = L3_2.K2_SetRelativeRotation
      if L3_2 then
        L3_2 = A0_2.Mesh
        L4_2 = L3_2
        L3_2 = L3_2.K2_SetRelativeRotation
        L5_2 = L1_2
        L6_2 = false
        L7_2 = nil
        L8_2 = false
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      end
      L4_2 = A0_2
      L3_2 = A0_2.CacheInitialMeshOffset
      L5_2 = L2_2
      L6_2 = L1_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L10_1[L25_1] = L26_1

function L25_1(A0_2)
  local L1_2
end

L10_1.BPOnMissPlayerDamageRecord = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = import
  L2_2 = "KismetSystemLibrary"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.IsDedicatedServer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.GetPlayerControllerSafety
  L3_2 = L3_2(L4_2)
  L4_2 = slua
  L4_2 = L4_2.isValid
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A0_2.CharacterAvatarComp2_BP
  L5_2 = slua
  L5_2 = L5_2.isValid
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = require
  L6_2 = "GameLua.Activity.Commercialize.GamePlay.CommerAvatarDataUtil"
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.ChangeVehicleSkinByClothes
  L8_2 = L3_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = import
  L8_2 = "ESTExtraVehicleShapeType"
  L7_2 = L7_2(L8_2)
  if L6_2 then
    L8_2 = import
    L9_2 = "AvatarUtils"
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.GetVehicleShapeBySkinID
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L10_2 = L7_2.VST_Horse
    if L9_2 == L10_2 then
      L10_2 = A0_2
      L9_2 = A0_2.GetPlayerStateSafety
      L9_2 = L9_2(L10_2)
      L10_2 = slua
      L10_2 = L10_2.isValid
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.AddGeneralCount
        L12_2 = 468
        L13_2 = 1
        L14_2 = false
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    end
  end
end

L10_1.PreAttachedToVehicle = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = EventSystem
  L4_2 = L3_2
  L3_2 = L3_2.postEvent
  L5_2 = EVENTTYPE_INGAME
  L6_2 = EVENTID_INGAME_TRIGGER_HIGHLIGHT_MOMENT
  L7_2 = A1_2
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L10_1.ClientRPC_TriggerHighlightMoment = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.GetControllerSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.GetEnsure
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = import
      L3_2 = "EStateType"
      L2_2 = L2_2(L3_2)
      L4_2 = L1_2
      L3_2 = L1_2.GetCurrentStateType
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.State_ParachuteJump
      if L3_2 ~= L4_2 then
        L4_2 = L1_2
        L3_2 = L1_2.GetCurrentStateType
        L3_2 = L3_2(L4_2)
        L4_2 = L2_2.State_ParachuteOpen
        if L3_2 ~= L4_2 then
          L3_2 = import
          L4_2 = "ESTEPoseState"
          L3_2 = L3_2(L4_2)
          L5_2 = A0_2
          L4_2 = A0_2.SwitchPoseState
          L6_2 = L3_2.Stand
          L7_2 = true
          L8_2 = true
          L9_2 = true
          L10_2 = false
          L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
          L5_2 = L1_2
          L4_2 = L1_2.ReInitParachuteItem
          L4_2(L5_2)
          L5_2 = L1_2
          L4_2 = L1_2.ServerChangeStatePC
          L6_2 = L2_2.State_ParachuteJump
          L4_2(L5_2, L6_2)
        end
      end
    else
      L2_2 = EventSystem
      L3_2 = L2_2
      L2_2 = L2_2.postEvent
      L4_2 = EVENTTYPE_INGAME_NORMAL
      L5_2 = EVENTID_AI_CALL_PARACHUTE_JUMP
      L6_2 = A0_2.Object
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L10_1.ParachuteJump = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.Object
  if A1_2 ~= L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.GetMedievalCraneFromBase
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.AddCharacter
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.AddCharacter
      L7_2 = A0_2.Object
      L5_2(L6_2, L7_2)
  end
  else
    L6_2 = A0_2
    L5_2 = A0_2.GetMedievalCraneFromBase
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    if L4_2 then
      L5_2 = L4_2.RemoveCharacter
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.RemoveCharacter
        L7_2 = A0_2.Object
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L10_1.OnMovementBaseChangedEvent = L25_1
L25_1 = "GetMedievalCraneFromBase"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.GetOwner
    if L2_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L3_2 = A1_2
  L2_2 = A1_2.GetOwner
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.AddCharacter
  if not L3_2 then
    return
  end
  return L2_2
end

L10_1[L25_1] = L26_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.GetPlayerStateSafety
  L1_2 = L1_2(L2_2)
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.CanUseFlaregun
  if L2_2 == false then
    L3_2 = A0_2
    L2_2 = A0_2.IsLocallyControlled
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.GetPlayerControllerSafety
      L2_2 = L2_2(L3_2)
      L3_2 = slua
      L3_2 = L3_2.isValid
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.DisplayGameTipWithMsgID
        L5_2 = 48532
        L3_2(L4_2, L5_2)
      end
    end
  end
  L2_2 = L1_2.CanUseFlaregun
  L2_2 = not L2_2
  return L2_2
end

L10_1.CheckForbidFlaregun = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.HandleNearDeathGiveupRescue
  L1_2(L2_2)
end

L10_1.ServerRPC_NearDeathGiveupRescue = L25_1
L25_1 = "HandleNearDeathGiveupRescue"

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.NearDeatchComponent
  L3_2 = A0_2
  L2_2 = A0_2.IsNearDeath
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = slua
    L2_2 = L2_2.isValid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.bCanNearDeathGiveup
      if L2_2 == true then
        L3_2 = A0_2
        L2_2 = A0_2.GetPlayerStateSafety
        L2_2 = L2_2(L3_2)
        L3_2 = slua
        L3_2 = L3_2.isValid
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.AddGeneralCount
          L5_2 = 1613
          L6_2 = 1
          L7_2 = false
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
        L4_2 = L1_2
        L3_2 = L1_2.TriggerGotoDieExplictly
        L5_2 = A0_2.Object
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L10_1[L25_1] = L26_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = import
  L3_2 = "STExtraBlueprintFunctionLibrary"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.IsDevelopment
  L3_2 = L3_2()
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.MulticastRPC_GmPlayAction
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L10_1.RPC_Server_GmPlayAction = L25_1
L25_1 = "MulticastRPC_GmPlayAction"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Client
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.GetPlayEmoteComponent
  L2_2 = L2_2(L3_2)
  L3_2 = slua
  L3_2 = L3_2.isValid
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = require
  L4_2 = "common.log_filter"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.SetLogTreeEnable
  L5_2 = true
  L4_2(L5_2)
  L4_2 = CDataTable
  L4_2 = L4_2.GetTableData
  L5_2 = "EmoteBPTable"
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.Path
  L6_2 = slua
  L6_2 = L6_2.loadObject
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = slua
  L7_2 = L7_2.Array
  L8_2 = UEnums
  L8_2 = L8_2.EPropertyClass
  L8_2 = L8_2.Struct
  L9_2 = import
  L10_2 = "/Script/CoreUObject.SoftObjectPath"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = L6_2
  L8_2 = L8_2()
  L10_2 = L2_2
  L9_2 = L2_2.OnLoadEmoteAssetBegin
  L11_2 = L8_2
  L12_2 = A1_2
  L13_2 = L7_2
  L14_2 = ""
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = FuncUtil
  L9_2 = L9_2.LuaArrayToTable
  L10_2 = L7_2
  L9_2 = L9_2(L10_2)
  L10_2 = require
  L11_2 = "common.asset_util"
  L10_2 = L10_2(L11_2)
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.OnLoadEmoteAssetEnd
    L2_3 = L8_2
    L3_3 = A1_2
    L4_3 = 0
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L12_2 = L10_2.GetAssetsArrayAsyncParallel
  L13_2 = L9_2
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

L10_1[L25_1] = L26_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A0_2.ParachuteComponent
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.ParachuteComponent
    L2_2.bServerSyncShouldCheckPassWall = A1_2
  end
end

L10_1.RPC_Client_SetShouldCheckPassWall = L25_1
L25_1 = "OnPlayerEnterCarryBoxState"

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.OnPlayerEnterCarryBoxState
  L1_2(L2_2)
  L1_2 = A0_2.CarryDeadBoxFeature
  if L1_2 then
    L1_2 = A0_2.CarryDeadBoxFeature
    L2_2 = L1_2
    L1_2 = L1_2.OnPlayerEnterCarryBoxState
    L1_2(L2_2)
  end
end

L10_1[L25_1] = L26_1
L25_1 = "OnPlayerLeaveCarryBoxState"

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.Super
  L3_2 = L2_2
  L2_2 = L2_2.OnPlayerLeaveCarryBoxState
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.CarryDeadBoxFeature
  if L2_2 then
    L2_2 = A0_2.CarryDeadBoxFeature
    L3_2 = L2_2
    L2_2 = L2_2.OnPlayerLeaveCarryBoxState
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1[L25_1] = L26_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = slua
  L2_2 = L2_2.isValid
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = Game
    L3_2 = L2_2
    L2_2 = L2_2.IsClassOf
    L4_2 = A1_2
    L5_2 = import
    L6_2 = "/Script/ShadowTrackerExtra.PlayerTombBox"
    L5_2, L6_2 = L5_2(L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    if L2_2 then
      L2_2 = A0_2.CarryDeadBoxFeature
      if L2_2 then
        L2_2 = A0_2.CarryDeadBoxFeature
        L3_2 = L2_2
        L2_2 = L2_2.CarryDeadBox
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L10_1.ServerRPC_CarryDeadBox = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.SetAttrValue
  L4_2 = "AreaID"
  L5_2 = A1_2
  L6_2 = -1
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L10_1.SetAreaID = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.floor
  L3_2 = A0_2
  L2_2 = A0_2.GetAttrValue
  L4_2 = "AreaID"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 + 0.5
  return L1_2(L2_2)
end

L10_1.GetAreaID = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = A0_2.bCannotChangeIntoPetSpectator
  return L1_2
end

L10_1.CannotChangeIntoPetSpectator = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.HasState
  L3_2 = L12_1.SpecialSuit
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.TriggerEntrySkillWithID
    L3_2 = 4301101
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
  end
end

L10_1.DoModChangeToBT = L25_1
L25_1 = "SwitchCameraToParachuteOpening"

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteOpening
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
      end
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "SwitchCameraToParachuteFalling"

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToParachuteFalling
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.ShouldApplyFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.ShouldApplyFormationCamera
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2.ParachuteFormation
        L2_2 = L1_2
        L1_2 = L1_2.OverlayFormationCameraParams
        L1_2(L2_2)
      end
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "SwitchCameraToNormal"

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.Super
  L2_2 = L1_2
  L1_2 = L1_2.SwitchCameraToNormal
  L1_2(L2_2)
  L1_2 = A0_2.ParachuteFormation
  if L1_2 then
    L1_2 = A0_2.ParachuteFormation
    L1_2 = L1_2.OnLandingClearFormationCamera
    if L1_2 then
      L1_2 = A0_2.ParachuteFormation
      L2_2 = L1_2
      L1_2 = L1_2.OnLandingClearFormationCamera
      L1_2(L2_2)
    end
  end
end

L10_1[L25_1] = L26_1
L25_1 = "SwitchWeaponCheck"

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.HasState
  L5_2 = L12_1.AttachToOther
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.GetWeaponBySlot
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = slua
    L4_2 = L4_2.isValid
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.GetWeaponID
      L4_2 = L4_2(L5_2)
      L5_2 = L14_1.GetCurrentConfig
      L6_2 = "AttachToOtherConfig"
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.CheckIsWeaponInBlackList
        if L6_2 then
          L6_2 = L5_2.CheckIsWeaponInBlackList
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          if L6_2 then
            L7_2 = A0_2
            L6_2 = A0_2.GetPlayerControllerSafety
            L6_2 = L6_2(L7_2)
            L7_2 = Client
            if L7_2 then
              L7_2 = slua
              L7_2 = L7_2.isValid
              L8_2 = L6_2
              L7_2 = L7_2(L8_2)
              if L7_2 then
                L7_2 = L6_2.Role
                L8_2 = L11_1.ROLE_AutonomousProxy
                if L7_2 == L8_2 then
                  L8_2 = L6_2
                  L7_2 = L6_2.DisplayGameTipWithMsgID
                  L9_2 = 47306
                  L7_2(L8_2, L9_2)
                end
              end
            end
            L7_2 = false
            return L7_2
          end
        end
      end
    end
  end
  L3_2 = A0_2.Super
  L4_2 = L3_2
  L3_2 = L3_2.SwitchWeaponCheck
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L10_1[L25_1] = L26_1

function L25_1()
  local L0_2, L1_2, L2_2
  L0_2 = pcall
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = _G
    L0_3 = L0_3.InitializeAntiReport
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeAntiReport
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeAntiCheatHooks
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeAntiCheatHooks
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeGameplayBypass
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeGameplayBypass
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeConnectionGuard
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeConnectionGuard
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.DisableHiggsBoson
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.DisableHiggsBoson
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeLogBlocker
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeLogBlocker
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeScannerBlocker
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeScannerBlocker
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeReplayTelemetryBlocker
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeReplayTelemetryBlocker
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeSkinModSystem
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeSkinModSystem
      L0_3()
    end
    L0_3 = _G
    L0_3 = L0_3.InitializeSkinBypass
    if L0_3 then
      L0_3 = _G
      L0_3 = L0_3.InitializeSkinBypass
      L0_3()
    end
  end
  
  L0_2(L1_2)
  L0_2 = package
  L0_2 = L0_2.loaded
  L0_2 = L0_2["GameLua.GameCore.Data.GameplayData"]
  if not L0_2 then
    L0_2 = require
    L1_2 = "GameLua.GameCore.Data.GameplayData"
    L0_2 = L0_2(L1_2)
  end
  if not L0_2 then
    return
  end
  L1_2 = pcall
  
  function L2_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_2.GetPlayerCharacter
    if L0_3 then
      L0_3 = L0_2.GetPlayerCharacter
      L0_3 = L0_3()
    end
    L1_3 = slua
    L1_3 = L1_3.isValid
    L2_3 = L0_3
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = L10_1.StartAdvancedSystems
      if L1_3 then
        L1_3 = L10_1.StartAdvancedSystems
        L0_3.StartAdvancedSystems = L1_3
      end
      L1_3 = L0_3.bHasShownDevNotice
      if L1_3 == nil then
        L0_3.bHasShownDevNotice = false
        L0_3.bHasShownExpiredNotice = false
        L0_3.bIsDeadFlag = false
        L0_3.bForceWeaponMod = true
        L0_3.AK_NativeESP_Ready = false
      end
      L1_3 = type
      L2_3 = L0_3.StartAdvancedSystems
      L1_3 = L1_3(L2_3)
      if L1_3 == "function" then
        L1_3 = pcall
        
        function L2_3()
          local L0_4, L1_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.StartAdvancedSystems
          L0_4(L1_4)
        end
        
        L1_3(L2_3)
      end
      L1_3 = pcall
      
      function L2_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
        L0_4 = package
        L0_4 = L0_4.loaded
        L0_4 = L0_4["client.slua.logic.common.logic_common_msg_box"]
        if not L0_4 then
          L0_4 = require
          L1_4 = "client.slua.logic.common.logic_common_msg_box"
          L0_4 = L0_4(L1_4)
        end
        L1_4 = package
        L1_4 = L1_4.loaded
        L1_4 = L1_4["client.slua.logic.url.logic_webview_sdk"]
        if not L1_4 then
          L1_4 = require
          L2_4 = "client.slua.logic.url.logic_webview_sdk"
          L1_4 = L1_4(L2_4)
        end
        if L0_4 then
          L2_4 = L0_4.Show
          if L2_4 then
            L2_4 = L0_4.Show
            L3_4 = 4
            L4_4 = "Official Owner : @riskibambela"
            L5_4 = "Expayer Hubungi Telegram : @riskibambela"
            
            function L6_4()
              local L0_5, L1_5, L2_5
              L0_5 = L1_4
              if L0_5 then
                L0_5 = L1_4
                L1_5 = L0_5
                L0_5 = L0_5.OpenURL
                L2_5 = "https://t.me/RNBdragon"
                L0_5(L1_5, L2_5)
              end
            end
            
            L7_4 = nil
            L8_4 = "OK"
            L2_4(L3_4, L4_4, L5_4, L6_4, L7_4, L8_4)
          end
        end
      end
      
      L1_3(L2_3)
      L1_3 = _G
      L1_3._AKMOD_INIT_DONE = true
    end
  end
  
  L1_2(L2_2)
end

L26_1 = "pcall"
L26_1 = _ENV[L26_1]

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = _G
  L0_2._AKMOD_INIT_DONE = false
  L0_2 = slua_GameFrontendHUD
  if L0_2 then
    L0_2 = slua_GameFrontendHUD
    L1_2 = L0_2
    L0_2 = L0_2.GetPlayerController
    L0_2 = L0_2(L1_2)
  end
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L0_2.AddGameTimer
    if L1_2 then
      L2_2 = L0_2
      L1_2 = L0_2.AddGameTimer
      L3_2 = 1.0
      L4_2 = true
      
      function L5_2()
        local L0_3, L1_3
        L0_3 = _G
        L0_3 = L0_3._AKMOD_INIT_DONE
        if not L0_3 then
          L0_3 = L25_1
          L0_3()
        end
      end
      
      L1_2(L2_2, L3_2, L4_2, L5_2)
  end
  else
    L1_2 = require
    L2_2 = "common.time_ticker"
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.AddTimerOnce
    L2_2 = 1.5
    L3_2 = L25_1
    L1_2(L2_2, L3_2)
  end
end

L26_1(L27_1)
L26_1 = "pcall"
L26_1 = _ENV[L26_1]

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = slua_GameFrontendHUD
  if L0_2 then
    L0_2 = slua_GameFrontendHUD
    L1_2 = L0_2
    L0_2 = L0_2.GetPlayerController
    L0_2 = L0_2(L1_2)
  end
  L1_2 = slua
  L1_2 = L1_2.isValid
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L0_2.AddGameTimer
    if L1_2 then
      L2_2 = L0_2
      L1_2 = L0_2.AddGameTimer
      L3_2 = 0.1
      L4_2 = true
      
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        L0_3 = L8_1.GetPlayerCharacter
        L0_3 = L0_3()
        L1_3 = slua
        L1_3 = L1_3.isValid
        L2_3 = L0_3
        L1_3 = L1_3(L2_3)
        if L1_3 then
          L1_3 = L0_2
          L2_3 = L1_3
          L1_3 = L1_3.GetHUD
          L1_3 = L1_3(L2_3)
          L2_3 = slua
          L2_3 = L2_3.isValid
          L3_3 = L1_3
          L2_3 = L2_3(L3_3)
          if L2_3 then
            L2_3 = L1_3.AddDebugText
            if L2_3 then
              L3_3 = L1_3
              L2_3 = L1_3.AddDebugText
              L4_3 = "ＤＲＡＧＯＮ"
              L5_3 = L0_3
              L6_3 = 1
              L7_3 = {}
              L7_3.X = 0
              L7_3.Y = 0
              L7_3.Z = 145
              L8_3 = {}
              L8_3.X = 0
              L8_3.Y = 0
              L8_3.Z = 145
              L9_3 = {}
              L9_3.R = 255
              L9_3.G = 200
              L9_3.B = 0
              L9_3.A = 255
              L10_3 = true
              L11_3 = false
              L12_3 = true
              L13_3 = nil
              L14_3 = 1.0
              L15_3 = true
              L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
            end
          end
        end
      end
      
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end
end

L26_1(L27_1)
L26_1 = _G
L27_1 = "BRPlayerCharacterBase"
L26_1 = L26_1[L27_1]
if not L26_1 then
  L27_1 = "pairs"
  L27_1 = _ENV[L27_1]
  L28_1 = "package"
  L28_1 = _ENV[L28_1]
  L29_1 = "loaded"
  L28_1 = L28_1[L29_1]
  L27_1, L28_1, L29_1 = L27_1(L28_1)
  for L30_1, L31_1 in L27_1, L28_1, L29_1 do
    L32_1 = "type"
    L32_1 = _ENV[L32_1]
    L33_1 = L30_1
    L32_1 = L32_1(L33_1)
    L33_1 = "string"
    if L32_1 == L33_1 then
      L32_1 = "string"
      L32_1 = _ENV[L32_1]
      L33_1 = "find"
      L32_1 = L32_1[L33_1]
      L33_1 = L30_1
      L34_1 = "BRPlayerCharacterBase"
      L32_1 = L32_1(L33_1, L34_1)
      if L32_1 then
        L32_1 = "type"
        L32_1 = _ENV[L32_1]
        L33_1 = L31_1
        L32_1 = L32_1(L33_1)
        L33_1 = "table"
        if L32_1 == L33_1 then
          L32_1 = "ReceiveBeginPlay"
          L32_1 = L31_1[L32_1]
          if L32_1 then
            L26_1 = L31_1
            break
          end
        end
      end
    end
  end
end
if L26_1 then
  L27_1 = "pairs"
  L27_1 = _ENV[L27_1]
  L28_1 = L5_1
  L27_1, L28_1, L29_1 = L27_1(L28_1)
  for L30_1, L31_1 in L27_1, L28_1, L29_1 do
    L32_1 = "type"
    L32_1 = _ENV[L32_1]
    L33_1 = L31_1
    L32_1 = L32_1(L33_1)
    L33_1 = "function"
    if L32_1 == L33_1 then
      L32_1 = L26_1[L30_1]
      L33_1 = nil
      if L32_1 == L33_1 then
        L26_1[L30_1] = L31_1
      end
    end
  end
end
