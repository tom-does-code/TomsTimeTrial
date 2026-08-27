wait(4)
local originPosition = workspace.CameraPart.Position + workspace.CameraPart.CFrame.LookVector
local targetPosition = workspace.CameraPart.Position

local camera = workspace.CurrentCamera
camera.CameraType = Enum.CameraType.Scriptable
camera.CFrame = CFrame.new(originPosition,targetPosition)