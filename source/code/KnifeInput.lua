import "code/GameplayTuning"
KnifeInput = {}
KnifeInput.__index = KnifeInput
function KnifeInput.new(boardLeft,boardRight)
    return setmetatable({
        boardLeft=boardLeft,boardRight=boardRight,
        direction=0,held=0,neutralAngle=0,
    },KnifeInput)
end

local function sideAngle(x,y,z)
    if not x or (x==0 and y==0 and z==0) then return nil end
    return math.deg(math.atan(x,math.sqrt(y*y+z*z)))
end

function KnifeInput:resetButtons()
    self.direction,self.held,self.buttonAngle=0,0,nil
end

function KnifeInput:centerTilt(x,y,z)
    local angle=sideAngle(x,y,z)
    if angle==nil then return end
    self.neutralAngle,self.angle=angle,angle
    self:resetButtons()
end

function KnifeInput:sampleTilt(x,y,z,dt)
    local angle=sideAngle(x,y,z)
    if angle==nil then return end
    local previous=self.angle or angle
    self.angle=previous+(angle-previous)*(1-math.exp(-dt*GameplayTuning.TILT_FILTER_SPEED))
end

function KnifeInput:tiltPosition()
    local degrees=GameplayTuning.TILT_BOARD_EDGE_DEGREES
    local angle=(self.angle or self.neutralAngle)-self.neutralAngle
    local travel=math.max(-1,math.min(1,angle/degrees))
    return self.boardLeft+(self.boardRight-self.boardLeft)*(travel+1)/2
end

function KnifeInput:aim(currentX,left,right,dt)
    local t=GameplayTuning
    local angle=self.angle or self.neutralAngle
    local direction=(right and 1 or 0)-(left and 1 or 0)
    if left or right then
        if direction~=self.direction then self.held=0 end
        self.direction=direction
        self.held=self.held+dt
        local ramp=math.max(0,math.min(1,(self.held-t.AIM_FINE_SECONDS)/t.AIM_ACCEL_SECONDS))
        local speed=t.AIM_FINE_SPEED+(t.AIM_MAX_SPEED-t.AIM_FINE_SPEED)*ramp
        self.buttonAngle=angle
        return math.max(self.boardLeft,math.min(self.boardRight,currentX+direction*speed*dt))
    end
    self.direction,self.held=0,0
    -- Keep arrow aim after release so the player can use the crank.
    if self.buttonAngle and math.abs(angle-self.buttonAngle)<t.TILT_BUTTON_OVERRIDE_DEGREES then
        return currentX
    end
    self.buttonAngle=nil
    return self:tiltPosition()
end
