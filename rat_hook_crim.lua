
if not LPH_OBFUSCATED then
LPH_NO_VIRTUALIZE=function(a)return a end
LPH_JIT=function(a)return a end
LPH_JIT_MAX=function(a)return a end
LPH_NO_UPVALUES=function(a)return a end
LPH_ENCSTR=function(a)return a end
LPH_ENCNUM=function(a)return a end
end

local a={}

local b={
"hookmetamethod","hookfunction","getnamecallmethod","setnamecallmethod",
"newcclosure","getrawmetatable","setrawmetatable","checkcaller",
"getgenv","getsenv","getrenv","getmenv","gettenv","getgc","getreg",
"getregistry","getconnections","getloadedmodules","getnilinstances",
"identifyexecutor","setfflag","getfflag","gethui","isreadonly",
"setreadonly","isfile","writefile","appendfile","delfile","readfile",
"loadfile","isfolder","makefolder","delfolder","listfiles",
"getcustomasset","getsynasset","cloneref","clonefunction",
"setclipboard","getupvalues","getupvalue","setupvalue","getconstants",
"getconstant","setconstant","getprotos","getproto","getstack",
"setstack","firesignal","firetouchinterest","fireclickdetector",
"fireproximityprompt","sethiddenproperty","gethiddenproperty",
"setscriptable","islclosure","getscriptclosure","getscripthash",
"getcallingscript","saveinstance","httpget","messagebox","protect_gui",
"unprotect_gui","queue_on_teleport","replicatesignal","hooksignal",
"getspecialinfo","setthreadcontext","dumpstring","secure_call",
}

local function rat_hookScrub(c)
c=tostring(c)
local d=c:lower()

for e,f in ipairs(b)do
local g=1
while true do
local h=string.find(d,f,g,true)
if not h then break end

local i=h+2
c=c:sub(1,i-1).."."..c:sub(i)
d=c:lower()
g=i+#f
end
end

return c
end

local function rat_hookBootDump(c)
a[#a+1]=c
if type(writefile)=="function"then
pcall(writefile,"rat_hook_boot.txt",table.concat(a,"\n"))
end
end

local function rat_hookReportFail(c,d)
local e=rat_hookScrub(d)
local f=string.format("[rat_hook] %s failed: %s",tostring(c),e)
print(f)
warn(f)
rat_hookBootDump(string.format("FAIL %s: %s",tostring(c),e))
end
local c=(function()
local c={}
local d={}

c["中文"]=function()
local e=[==[
Infinite	无限
Are we serious?	你认真的吗？
Show watermark	显示水印
Watermark text	水印文字
Script name	脚本名称
Title alignment	标题对齐
Tab alignment	标签页对齐
Tab spacing	标签页间距
Custom domain color	自定义域名颜色
Show keybinds	显示按键绑定
Visible touch binds	显示触控按键
Mobile menu button	移动端菜单按钮
Title glow	标题发光
Title gradient	标题渐变
Gradient rotation	渐变旋转
Gradient spin	渐变旋转动画
Spin speed	旋转速度
Theme list	主题列表
Custom theme name	自定义主题名称
Custom themes	自定义主题
Config name	配置名称
Config list	配置列表
Enabled	启用
Fake Pos	虚假位置
Distance	距离
Yaw Speed	偏航速度
Pitch Speed	俯仰速度
Keep Awake	保持活跃
Sender Rate Spoof	发送频率伪装
Clamp Fake Pos	限制虚假位置
Visualize	可视化
Marker Material	标记材质
Yaw Mode	偏航模式
Pitch Mode	俯仰模式
Force Up	强制向上
Animation	动画
Yaw	偏航
Pitch	俯仰
Mode	模式
Speed	速度
Chaos pitch rate	混乱俯仰速率
Chaos yaw rate	混乱偏航速率
Chaos roll rate	混乱翻滚速率
Roll	翻滚
Method	方式
Range	范围
Perlin Detail	柏林噪声细节
Yaw Offset	偏航偏移
Play Animation	播放动画
Custom Id	自定义 ID
Freeze At	冻结于
Head Mode	头部模式
Head Enabled	启用头部
Anim ID	动画 ID
Anim Freeze Pos	动画冻结位置
Custom Yaw Angle	自定义偏航角
Arms Mode	手臂模式
Arms Enabled	启用手臂
Force Stance	强制姿态
Force Sprint	强制冲刺
Spoof Footsteps	伪造脚步声
Reported Speed	上报速度
Enable Silent Aim	启用静默自瞄
Hitscan Priority	命中扫描优先级
Hitscan Hitboxes	命中扫描部位
Hitscan Accuracy	命中扫描精度
Point Scale	点位缩放
Spread	散布
Switch Delay	切换延迟
FOV	视野范围
Max Distance	最大距离
Hit Chance	命中率
Adjust for Target Movement	预判目标移动
Adjust for Bullet Drop	补偿子弹下坠
Show FOV Circle	显示视野圈
Wall Check	墙体检查
Check Downed	检查倒地
Dead Check	检查死亡
Force Shield Check	检查护盾
Check Friendly	检查友军
Enable Aimbot	启用自瞄
Aimbot	自瞄
Show FOV	显示视野范围
Smoothing	平滑度
Jump Track Delay	跳跃追踪延迟
Jump Release	跳跃释放
Jump Hold	跳跃保持
Flick Delay Min	甩枪最小延迟
Flick Delay Max	甩枪最大延迟
Flick Time Min	甩枪最短时间
Flick Time Max	甩枪最长时间
Enemy Switch Delay	敌人切换延迟
Accuracy	精度
Hitscan Points	命中扫描点
Triggerbot	自动扳机
Reaction Time	反应时间
Triggerbot Hitboxes	自动扳机命中部位
Magnet	磁吸
Magnet FOV	磁吸视野范围
Magnet Speed	磁吸速度
Magnet Accuracy	磁吸精度
Magnet Priority	磁吸优先级
Search Item	搜索物品
Use ESP	使用透视
Use Searched Item As Name	使用搜索物品作为名称
Find Stock	查找库存
Clear Stock ESP	清除库存透视
Public Name Spoof	公开名称伪装
Fake Name	虚假名称
Fake Display Name	虚假显示名称
Spoof XP Bar	伪造经验条
XP Text	经验文字
Spoof Level HUD	伪造等级界面
Level Text	等级文字
Leaderboard Level	排行榜等级
Level Value	等级数值
Path Indicator	路径指示器
Live Trail	实时轨迹
Impact Marker	落点标记
Bounce Points	反弹点数
Rail Thickness	轨道粗细
Rail Material	轨道材质
ForceField Animation	力场动画
Indicator Speed	指示器速度
Prediction Time	预测时间
Grenade Helper	手雷辅助
Maximum FOV	最大视野范围
Automatic Aim	自动瞄准
Adjust For Target Movement	预判目标移动
Finish Aura	终结光环
Melee Aura	近战光环
Aura Range	光环范围
Aura Delay	光环延迟
Aura Min HP	光环最低生命值
Melee Silent	近战静默
Melee Hitbox	近战判定框
No Camera Bobbing	禁用镜头晃动
Projectile Control	弹道控制
Auto Teleport	自动传送
Teleport Debug	传送调试
Priority Only	仅优先目标
Teleport Target	传送目标
Target Radius	目标半径
Auto Activate	自动激活
Projectile Noclip	弹道穿墙
Fly Speed	飞行速度
Teleport Into	传送进入
Rocket Gap	火箭间隙
No Wire Damage	无电线伤害
No Fall Damage	无摔落伤害
Teleport Walk	传送行走
Teleport Walk Speed	传送行走速度
Speed Value	速度值
Fly	飞行
Fly Mode	飞行模式
Instant Pickup	瞬间拾取
Infinity Stamina	无限体力
Noclip	穿墙
No Fail Lockpick	开锁不失败
Auto Pickup Money	自动拾取金钱
No Barriers	无屏障
Auto Refill Ammo	自动补充弹药
Auto Buy Item	自动购买物品
Auto Buy	自动购买
Auto Claim Allowance	自动领取津贴
Auto Block	自动格挡
Invisible	隐身
Duration	持续时间
Max Chams	最大染色数
Fade	淡出
Fade Delay	淡出延迟
Fade Style	淡出样式
Ragebot	暴力自瞄
Auto Reload	自动换弹
Hitboxes	命中部位
Hitbox Bias	命中部位偏好
Sticky Target	锁定目标
Switch Margin	切换阈值
Target Selection	目标选择
Maximum Distance	最大距离
Spectate Target	观战目标
Spectate Mode	观战模式
Target Line	目标连线
Fire Rate	射速
Per-Weapon Fire Rate	按武器射速
Surface Data	表面数据
Hit Log	命中日志
Hit Log Method	命中日志方式
Hit Log Cache Tag	命中日志缓存标签
Hitmarker	命中标记
FOV Limit	视野限制
FOV Radius	视野半径
Check Dead	检查死亡
Check Team	检查队伍
Check ForceField	检查力场
Scan Types	扫描类型
Origin Shift Range	起点偏移范围
Target Shift Range	目标偏移范围
Origin Scans	起点扫描数
Hit Scans	命中扫描数
Candidates	候选数量
Server Slack	服务器容差
Slack Distance	容差距离
Scale With Target Speed	随目标速度缩放
Server Ray Rules	服务器射线规则
Wall Thickness	墙体厚度
Wall Count	墙体数量
Wall Learning	墙体学习
Adaptive Wallbang	自适应穿墙
Reset Wall Learning	重置墙体学习
Ray Budget	射线预算
Shot History	射击历史
History Size	历史数量
History Tolerance	历史容差
Ping Lead	延迟提前量
Lead Scale	提前量缩放
Max Shots Per Path	每条路径最大射击数
Scanning Rate	扫描频率
Scan Time Per Frame	每帧扫描时间
Hitsound Method	命中音效方式
Sound Type	音效类型
Volume	音量
Preview Hitsound	预览命中音效
No Recoil	无后坐力
Reduce %	减少 %
Texture	纹理
Type	类型
Thickness	粗细
Lifetime	永久
Material (Part)	材质（部件）
Smooth Fade	平滑淡出
Fade Speed	淡出速度
Enable ESP	启用透视
ESP toggle	透视开关
Enable ESP keybind	启用透视按键
Players	玩家
Only enemy ESP	仅敌人透视
Include local player	包含本地玩家
ESP FPS limit	透视帧率限制
ESP max distance	透视最大距离
Dynamic boxes	动态方框
Drawing mode	绘制模式
Cheap dynamic boxes	低开销动态方框
Include all body parts	包含所有身体部位
Boxes	方框
Box type	方框类型
Box thickness	方框粗细
Outline style	描边样式
Outline thickness	描边粗细
Box fill	方框填充
Fill gradient	填充渐变
Animate gradient	渐变动画
Gradient speed	渐变速度
Gradient direction	渐变方向
Names	名称
Text size	文字大小
Font	字体
Text outline	文字描边
Text outline style	文字描边样式
Text gap	文字间距
Team indicator	队伍标识
Team position	队伍位置
Use Roblox team color	使用 Roblox 队伍颜色
Compact team name	精简队伍名称
Team text size	队伍文字大小
Friendly indicator	友军标识
Friendly by team	按队伍判定友军
Friendly by friends	按好友判定友军
Friendly position	友军位置
Friendly tag	友军标签
Weapon text	武器文字
Weapon gap	武器间距
Weapon font	武器字体
Weapon outline	武器描边
Weapon text size	武器文字大小
Use equipped tool fallback	使用当前手持工具作为备选
Distance unit	距离单位
Studs per meter	每米格数
Distance gap	距离间距
Distance outline	距离描边
Distance font	距离字体
Distance text size	距离文字大小
Healthbar	血条
Position	位置
Side gap	侧边间距
Width	宽度
Show health text	显示生命值文字
Text follows bar	文字跟随血条
Hide at full health	满血时隐藏
Gradient health text	生命值文字渐变
Health gradient	生命值渐变
Health outline	生命值描边
Health font	生命值字体
Health text size	生命值文字大小
Armorbar	护甲条
Show armor text	显示护甲文字
Hide text at full armor	满甲时隐藏文字
Gradient armor text	护甲文字渐变
Armor gradient	护甲渐变
Armor outline	护甲描边
Armor font	护甲字体
Armor text size	护甲文字大小
ESP flags	透视状态标记
Idle flag	静止标记
Moving flag	移动标记
Jumping flag	跳跃标记
Swimming flag	游泳标记
ForceField flag	力场标记
Exploiting flag	作弊标记
Downed flag	倒地标记
Flags position	标记位置
Flags font	标记字体
Flags text size	标记文字大小
Flag row gap	标记行间距
Flag side gap	标记侧边间距
Flag text gap	标记文字间距
Flags outline	标记描边
Skeleton	骨骼
Skeleton thickness	骨骼粗细
Skeleton joints	骨骼关节
Skeleton joint size	骨骼关节大小
Skeleton outline	骨骼描边
Skeleton gradient	骨骼渐变
Offscreen arrows	屏幕外箭头
Arrow size	箭头大小
Orbit radius	环绕半径
Arrow mode	箭头模式
Arrow outline	箭头描边
Arrow names	箭头名称
Arrow name font	箭头名称字体
Arrow name size	箭头名称大小
Arrow name outline	箭头名称描边
Arrow name side	箭头名称位置
Arrow name gap	箭头名称间距
Arrow distance	箭头距离
Arrow distance font	箭头距离字体
Arrow distance size	箭头距离大小
Arrow distance outline	箭头距离描边
Arrow distance side	箭头距离位置
Arrow distance gap	箭头距离间距
Chams	染色
Chams type	染色类型
3D chams refresh rate	3D 染色刷新率
Highlight visible check	高亮可见性检查
Visible chams	可见染色
Visible size increase	可见层放大
Round head	圆形头部
R6 round head width	R6 圆形头部宽度
XRay adornment glow	X 光附着发光
Glow intensity	发光强度
Glow size increase	发光放大
Invisible highlight	不可见高亮
Visible highlight	可见高亮
Clone material	克隆材质
Clone size	克隆大小
Clone accessories	克隆配饰
Keep clone textures	保留克隆纹理
Clone highlight	克隆高亮
Clone highlight visible check	克隆高亮可见性检查
Mesh visible check	网格可见性检查
Custom Camera FOV	自定义镜头视野
Disable On Aim	瞄准时禁用
Custom Aiming FOV	自定义瞄准视野
Aiming FOV	瞄准视野
Smooth FOV Transition	平滑视野过渡
Transition Time	过渡时间
Zoom	缩放
Zoom Multiplier	缩放倍率
Fade time	淡出时间
Remove scope blur	移除瞄镜模糊
Dot	圆点
Dot size	圆点大小
Dot outline	圆点描边
Dot outline thickness	圆点描边粗细
Lines	线条
Line length	线条长度
Line thickness	线条粗细
Line gap	线条间隙
Line angle	线条角度
Line outline	线条描边
Line outline thickness	线条描边粗细
Spin	旋转
Spin easing	旋转缓动
Spin direction	旋转方向
Pulse	脉冲
Pulse speed	脉冲速度
Pulse minimum	脉冲最小值
Pulse maximum	脉冲最大值
Pulse easing	脉冲缓动
Pulse direction	脉冲方向
State	状态
Offset X	X 偏移
Offset Y	Y 偏移
Offset Z	Z 偏移
Fullbright	全亮
Custom Ambience	自定义环境光
Custom Colorshift	自定义色偏
Custom Exposure	自定义曝光
Exposure Amount	曝光量
Custom Time	自定义时间
Time	时间
No Shadows	无阴影
Bloom	泛光
Bloom Intensity	泛光强度
Bloom Size	泛光大小
Bloom Threshold	泛光阈值
Custom Light Tech	自定义光照技术
Lighting Technology	光照技术
Custom Skybox	自定义天空盒
Skybox	天空盒
Skybox Spin	天空盒旋转
Spin Speed	旋转速度
Density	密度
Offset	偏移
Haze	雾霾
Glare	眩光
Material	材质
Outline	描边
Left Arm	左臂
Left Arm Material	左臂材质
Left ForceField Animation	左臂力场动画
Right Arm	右臂
Right Arm Material	右臂材质
Right ForceField Animation	右臂力场动画
Bar Width	条宽度
Bar Height	条高度
Rounded	圆角
Gradient	渐变
Gradient Angle	渐变角度
Show Count	显示数量
Show Reserve	显示备弹
Text Position	文字位置
Text Size	文字大小
Workspace path / raw URL (auto)	工作区路径 / 原始链接（自动）
Image scaling	图片缩放
Image transparency	图片透明度
Panel transparency	面板透明度
Apply / reload	应用 / 重新加载
Disable	禁用
Menu keybind	菜单按键
Unload script	卸载脚本
Cheat detect	作弊检测
Safe mode	安全模式
You cannot assign a priority to the local player.	不能给本地玩家设置优先级。
Changes the title displayed at the top of the menu.	更改菜单顶部显示的标题。
Aligns the complete window title, including domain color, glow and gradient layers.	对齐整个窗口标题，包括域名颜色、发光和渐变层。
Aligns the row of page-selection tabs.	对齐页面选择标签行。
Sets the distance between page-selection tabs.	设置页面选择标签之间的间距。
Colors only the first dot and domain token, stopping at whitespace.	仅为第一个点和域名部分着色，遇到空白字符即停止。
Continuously rotates the title gradient and updates the rotation slider.	持续旋转标题渐变，并同步更新旋转滑块。
Copy Default.json in rat.hook/Languages, translate the values and save it under a new name.	复制 rat.hook/Languages 中的 Default.json，翻译其中的值，并以新名称保存。
Replicates your character at an offset position while keeping the local view in place.	在偏移位置复制你的角色，同时保持本地视角不变。
How far the replicated position sits from your real one.	复制位置与你真实位置之间的距离。
Keeps the character assembly replicating while you stand still. Without it the desync only works while moving.	静止时也保持角色组件持续复制。否则不同步只在移动时有效。
Raises the physics send rate so the fake position actually sticks. Lasts until rejoin.	提高物理发送频率，使虚假位置真正生效。持续到重新加入游戏。
Stops the fake offset at walls instead of pushing it through them.	让虚假偏移在墙体处停止，而不是穿过墙体。
Draws a torso-sized box where the server sees you.	在服务器看到你的位置绘制一个躯干大小的方框。
Random moves the point 30 times a second on both axes at once.	随机模式每秒 30 次同时在两个轴上移动该点。
Sway goes up and down, Always Up and Always Down hold one side.	摇摆为上下移动，始终向上和始终向下则固定在一侧。
Easing curve used by Sway. Linear is constant speed, the rest slow down at the edges.	摇摆使用的缓动曲线。线性为匀速，其余在两端减速。
Replicates your character rotated. Works with or without Fake Pos.	复制旋转后的角色。可与虚假位置配合使用，也可单独使用。
Static holds the sliders as-is.	静态模式下滑块数值保持不变。
Chaos mode only. Multiplies Speed for the pitch axis.	仅混乱模式。为俯仰轴放大速度倍率。
Chaos mode only. Multiplies Speed for the yaw axis.	仅混乱模式。为偏航轴放大速度倍率。
Chaos mode only. Multiplies Speed for the roll axis.	仅混乱模式。为翻滚轴放大速度倍率。
Tips the body onto its side. 90 lays it flat.	使身体侧倾。90 为完全平躺。
Turns the body away from where you are actually facing.	使身体转向与你实际朝向相反的方向。
Leans the body forward or back.	使身体前倾或后仰。
Holds the body turned so it actually replicates. Turns off Humanoid AutoRotate while active.	保持身体的转向以便被复制。启用期间会关闭 Humanoid AutoRotate。
Perlin is smooth noise with no repeating pattern.	柏林噪声是没有重复规律的平滑噪声。
Shapes Spin and Sway. Perlin ignores it, its curve comes from the noise.	影响旋转和摇摆。柏林模式忽略此项，其曲线由噪声决定。
Width used by Perlin, Sway and Jitter.	柏林、摇摆和抖动使用的宽度。
Noise octaves. 1 is a slow drift, higher adds sharper twitches on top.	噪声倍频数。1 为缓慢漂移，更高会叠加更尖锐的抖动。
Sends a different body yaw for one frame and restores it. The turn never renders locally.	为一帧发送不同的身体偏航并随后恢复。该转向不会在本地渲染。
Backwards and Sideways hold a fixed turn. Spin, Sway and Jitter move over time. Random rerolls every tick.	向后和侧向保持固定转向。旋转、摇摆和抖动随时间变化。随机模式每个周期重新随机。
Shapes Spin and Sway. Linear is constant speed, the rest slow down at the edges.	影响旋转和摇摆。线性为匀速，其余在两端减速。
Width used by Sway and Jitter.	摇摆和抖动使用的宽度。
Holds a game animation while the desync runs so the offset reads as movement instead of a position jump.	在不同步运行期间保持游戏动画，使偏移看起来像移动而不是位置跳变。
Hide Body and Invis reuse the poses those features already play. Custom takes the id below.	隐藏身体和隐身复用这些功能已播放的姿势。自定义使用下方的 ID。
Holds the animation at this timestamp. Zero lets it play through instead.	将动画保持在此时间点。为零则让动画正常播放。
Added on top of whatever the method produces.	叠加在该方式产生的结果之上。
Hide Head sinks the head into the torso and stops your look angle from replicating.	隐藏头部会把头沉入躯干，并阻止你的视角角度被复制。
Toggles the selected head mode on/off.	开启或关闭所选的头部模式。
Animation ID for Custom Anim.	自定义动画的动画 ID。
Animation freeze position (% of its length).	动画冻结位置（占其长度的百分比）。
Neck angle for Custom Yaw.	自定义偏航的颈部角度。
Arm angle comes from one vertical value, so these modes push it past its limits.	手臂角度来自单一的垂直值，因此这些模式会使其超出限制。
Applies Arms Mode to your shoulders, so the arm hitboxes move with it.	将手臂模式应用到你的肩部，使手臂判定框随之移动。
Overrides the crouch flag that goes out with your movement.	覆盖随你的移动一起发送的蹲下标记。
Same idea for the sprint flag.	冲刺标记同理。
Replaces the movement speed you report.	替换你上报的移动速度。
0 reports standing still, which mutes the steps others hear. Values above 50 stop getting louder because of their own cap.	0 表示上报为静止，这会让他人听不到脚步声。大于 50 的值因自身上限不会再变大声。
While the target is airborne the vertical aim stays put, then flicks back after a pause.	目标在空中时垂直瞄准保持不动，停顿后再甩回。
What ends the hold: the target landing, or a fixed time in the air.	决定何时结束保持：目标落地，或在空中经过固定时间。
Air time before the release, used by After Delay only.	释放前的空中时间，仅用于延迟后释放。
The wait is picked at random between min and max on every jump.	每次跳跃时，等待时间会在最小值与最大值之间随机选取。
The flick length is picked at random between min and max, lower is sharper.	甩枪时长在最小值与最大值之间随机选取，越小越锐利。
Swings the equipped melee at the nearest valid target in range.	对范围内最近的有效目标挥动手持近战武器。
Minimum gap between swings.	两次挥击之间的最短间隔。
Ignores targets at or below this health, so the aura does not waste swings on someone already going down.	忽略生命值不高于此值的目标，避免光环把挥击浪费在已经倒下的人身上。
Registers melee hits on the chosen hitbox instead of the part you actually hit.	把近战命中登记在选定的判定框上，而不是你实际击中的部位。
Take over rockets and C4 in flight, fly them with WASD and the mouse	接管飞行中的火箭和 C4，用 WASD 和鼠标操控飞行
Warp the round onto the closest target the moment it is taken over	接管后立即将弹体传送到最近的目标
Reports why a teleport did or did not happen. Turn it on when the round refuses to warp	报告传送发生或未发生的原因。弹体拒绝传送时请开启
Only targets players marked as Enemy in the player list.	仅以玩家列表中标记为敌人的玩家为目标。
Crosshair takes whoever sits closest to your aim. Nearest ignores aim and takes the closest player.	准星模式选择离你瞄准点最近的目标。最近模式忽略瞄准，直接选择最近的玩家。
How far from the crosshair a target may sit in Crosshair mode. Lower values make the pick more deliberate	准星模式下目标可以离准星多远。数值越小，选择越谨慎
Ignores targets farther than this.	忽略比此值更远的目标。
Detonate C4 automatically instead of waiting for a click	自动引爆 C4，而不是等待点击
Lets rounds pass through the map. Turn it off to actually hit players	让弹体穿过地图。关闭后才能真正击中玩家
Where the round is placed on the target.	弹体落在目标的哪个位置。
How far behind the target rockets are dropped so they still collide	火箭落在目标身后多远，仍能产生碰撞
Automatically refills ammo near a compatible store.	在兼容的商店附近自动补充弹药。
Automatically buys the selected item near a store.	在商店附近自动购买所选物品。
R6 only. Drops the character flat for one frame each tick so the pose replicates, no animation is played.	仅限 R6。每个周期让角色平躺一帧以复制姿势，不播放动画。
Requires both target HP loss and the game's HitmarkerSound before drawing hit chams.	绘制命中染色前，要求目标生命值减少且游戏触发 HitmarkerSound。
Total hit-chams lifetime. 125 = 1.25 seconds.	命中染色的总存活时间。125 = 1.25 秒。
Maximum number of hit-chams snapshots visible at the same time. Oldest snapshots are removed first.	同时可见的命中染色快照最大数量。最旧的快照最先移除。
Smoothly fade the frozen pose.	平滑淡出冻结的姿势。
Time kept at the selected alpha before fading. 10 = 0.10 seconds.	淡出前保持在所选透明度的时间。10 = 0.10 秒。
Automatically selects a valid target and fires when a configured path is available.	自动选择有效目标，并在存在已配置路径时开火。
On Empty reloads like a normal player. Spam asks the server for ammo every 100 ms.	空弹时像普通玩家一样换弹。刷屏每 100 毫秒向服务器请求弹药。
R6 bones the scan may aim at.	扫描可以瞄准的 R6 骨骼。
How the scan budget is split across the selected hitboxes.	扫描预算如何在所选命中部位之间分配。
Sticks to the current target instead of re-picking one every frame.	保持当前目标，而不是每帧重新选择。
How much better a rival must rank before it steals focus from the current target.	竞争目标的排名需要高出多少才能夺走当前目标的焦点。
Chooses targets by screen distance, world distance, or lowest current health after all filters are applied.	应用所有过滤条件后，按屏幕距离、世界距离或当前最低生命值选择目标。
Completely excludes targets farther than this distance before target sorting and path finding.	在目标排序和寻路之前，完全排除比此距离更远的目标。
Spectates the player selected by the configured Spectate Mode.	观战由观战模式配置所选的玩家。
Follows the Ragebot target, the nearest Enemy, or your player list pick.	跟随暴力自瞄目标、最近的敌人，或你在玩家列表中选择的玩家。
Draws a line from the cursor to the current Ragebot target.	从光标到当前暴力自瞄目标绘制一条线。
Controls the delay between shot start and hit confirmation.	控制射击开始到命中确认之间的延迟。
Paces shots at the exact rate the weapon fires at, which looks like normal shooting.	按武器的精确射速射击，看起来像正常射击。
Face and UV coordinate reported with every hit.	随每次命中上报的表面与 UV 坐标。
Notifies on every confirmed hit with the damage dealt and which Path Finding method landed it.	每次确认命中时通知，并显示造成的伤害和命中的寻路方式。
Appends the scan type that found the path.	附加发现该路径的扫描类型。
Marks whether the path came from the cache or was scanned fresh.	标注路径来自缓存还是新扫描。
Fires the equipped tool hitmarker after a confirmed Ragebot shot.	暴力自瞄确认命中后触发手持工具的命中标记。
Restricts automatic target selection to the configured screen radius.	将自动目标选择限制在配置的屏幕半径内。
Displays the target-selection radius around the cursor.	在光标周围显示目标选择半径。
Sets the maximum screen-space distance for target selection.	设置目标选择的最大屏幕空间距离。
Ignores targets whose humanoid has no health.	忽略 Humanoid 没有生命值的目标。
Ignores targets marked as downed by the game.	忽略被游戏标记为倒地的目标。
Ignores players on the same Roblox team.	忽略处于同一 Roblox 队伍的玩家。
Ignores targets protected by a ForceField.	忽略受力场保护的目标。
Point patterns used to search for a clear line. Each enabled type gets its own candidate budget.	用于寻找通畅视线的点位模式。每种启用的类型都有独立的候选预算。
Maximum origin shift used by Path Finding methods.	寻路方式使用的最大起点偏移。
Target-side shift; after the update the server rejects hits more than 3-4 st from the part.	目标侧偏移；更新后服务器会拒绝距离部件超过 3-4 st 的命中。
Origin-side point count. Fixed and Bounce use their source fixed patterns and ignore this.	起点侧点数。固定和弹跳使用其自带的固定模式，忽略此项。
Target-side point count. Applies to every Scan Type except Fixed, which uses its source fixed pattern.	目标侧点数。适用于除固定以外的所有扫描类型，固定使用其自带的固定模式。
Path-check budget per enabled Scan Type. 2 types can scan up to 2x this amount, 3 types up to 3x, etc.	每种启用的扫描类型的路径检查预算。2 种类型最多扫描此值的 2 倍，3 种最多 3 倍，依此类推。
Accepts a blocked line if the gap to the target is under this value.	如果与目标之间的间隙小于此值，则接受被阻挡的视线。
Leftover distance the server tolerates.	服务器容忍的剩余距离。
Adds the target's own speed to the slack, exactly like the server does.	把目标自身的速度加入容差，与服务器的做法完全一致。
Ignores the same parts the server ignores when it checks a hit.	忽略服务器在检查命中时忽略的相同部件。
When no clear line exists, shoots the least blocked one if the cover measures thin enough.	没有通畅视线时，如果掩体足够薄，则对阻挡最少的路径射击。
Maximum total cover thickness a wallbang shot may pass through.	穿墙射击可穿过的掩体总厚度上限。
Maximum number of separate parts a wallbang shot may pass through.	穿墙射击可穿过的独立部件数量上限。
Records every wallbang shot and whether it dealt damage, per weapon and cover material.	按武器和掩体材质记录每次穿墙射击以及是否造成伤害。
Uses the learned thickness limit for the held weapon and cover material instead of the slider.	使用所持武器和掩体材质的已学习厚度上限，而不是滑块值。
Clears every learned bucket and the recorded samples.	清除所有已学习的分组和已记录的样本。
Hard ceiling on path checks shared by every target per scan. Targets left over resume on the next scan.	每次扫描中所有目标共享的路径检查硬上限。剩余目标在下次扫描继续。
Keeps the origin and hit point of past shots on a target and retries them before running a fresh scan.	保存对目标过去射击的起点和命中点，并在新扫描前重试。
How many past shots to keep per target. Newest first, older pairs drop off the end.	每个目标保留多少次过去的射击。最新的在前，较旧的组合会被丢弃。
How far you and the target may drift before a remembered pair is considered stale.	你与目标漂移多远后，记住的组合会被视为过期。
Aims where the target will be when the packet lands, not where it is now.	瞄准数据包到达时目标将在的位置，而不是它现在的位置。
100% leads by exactly your ping. Lower it if shots land in front of the target, raise it if they trail behind.	100% 恰好按你的延迟提前。射击落在目标前方时调低，落在目标后方时调高。
Drops a remembered path after this many shots went through it and forces a fresh scan.	在一条记住的路径被使用这么多次后丢弃它，并强制重新扫描。
Path Finding refresh rate: 5% = 3 Hz, 40% = 24 Hz, 100% = 60 Hz.	寻路刷新率：5% = 3 Hz，40% = 24 Hz，100% = 60 Hz。
A scan that does not fit continues next frame, so a big Ray Budget no longer drops fps.	放不下的扫描会在下一帧继续，因此较大的射线预算不再降低帧率。
Trail uses Camera.Bullets and preserves the real curved projectile path.	轨迹使用 Camera.Bullets，并保留真实的弹道曲线。
Shows the MolotovExplosion hitbox/radius through walls.	透过墙体显示 MolotovExplosion 的判定框/半径。
Shows only players manually marked Enemy in the Player List.	仅显示在玩家列表中手动标记为敌人的玩家。
0 = every frame. Set it below your actual frame rate or it does nothing.	0 = 每帧。请设置得低于你的实际帧率，否则无效。
Skips all drawing work for targets past this range. 0 = no limit.	对超出此范围的目标跳过所有绘制工作。0 = 不限制。
Renders box, names, distance, weapon, bars and flags with Drawing instead of GUI frames. Gradients and team/friendly tags are dropped	使用 Drawing 而不是 GUI 框体来渲染方框、名称、距离、武器、条和标记。渐变与队伍/友军标签将被省略
Big FPS win. Turn off only if box edges look slightly loose	大幅提升帧率。仅当方框边缘看起来略微松散时才关闭
Flags players once a known exploit animation is seen. Stays for the session.	一旦发现已知的作弊动画就标记该玩家。在本次会话中保持。
Highlight is the cheapest. MeshChams looks best but rebuilds shells on respawn	高亮开销最低。网格染色效果最好，但会在重生时重建外壳
How many studs / 100 the visible layer is larger than the invisible layer.	可见层比不可见层大多少 stud / 100。
Uses a correctly oriented CylinderHandleAdornment for the head.	为头部使用方向正确的 CylinderHandleAdornment。
Width of the round R6 head relative to the original cylinder size.	圆形 R6 头部相对于原始圆柱体大小的宽度。
Slightly enlarges the copied geometry to prevent z-fighting.	略微放大复制的几何体以防止 Z 轴冲突。
Includes accessory Handles, MeshParts and SpecialMeshes.	包含配饰的 Handle、MeshPart 和 SpecialMesh。
Keeps MeshPart, SpecialMesh, decal and SurfaceAppearance textures.	保留 MeshPart、SpecialMesh、贴花和 SurfaceAppearance 的纹理。
Overrides Disable On Aim while aiming.	瞄准时覆盖「瞄准时禁用」。
Continuously rotates the custom skybox around the vertical axis.	持续围绕垂直轴旋转自定义天空盒。
Sets how fast the custom skybox rotates.	设置自定义天空盒的旋转速度。
Draws a magazine bar with the live round count. Reads the same values the game HUD does.	绘制带有实时子弹数的弹匣条。读取的数值与游戏界面相同。
Magazine pins the bar to your magazine, otherwise it sits in the center.	弹匣模式把条固定在你的弹匣上，否则位于屏幕中央。
On, the bar runs from the low colour to the high colour across its own length.	开启时，条在自身长度上从低色渐变到高色。
Appends the spare ammo you carry in brackets.	在括号中附加你携带的备用弹药。
http(s) is detected as a raw URL. Every other value is treated as an executor workspace path.	http(s) 会被识别为原始链接。其他任何值都视为执行器的工作区路径。
Marks players in the player list when they play a known cheat animation.	当玩家播放已知的作弊动画时，在玩家列表中标记该玩家。
Blocks every feature marked with a warning: ragebot, desync, fly, noclip, invisible.	阻止所有带警告标记的功能：暴力自瞄、不同步、飞行、穿墙、隐身。
No title	无标题
Domain color	域名颜色
Gradient start	渐变起始
Gradient end	渐变结束
Marker Color	标记颜色
FOV Color	视野圈颜色
ESP Name Color	透视名称颜色
Trajectory color	轨迹颜色
Inner path color	内部路径颜色
Impact color	落点颜色
Indicator color	指示器颜色
Live trail color	实时轨迹颜色
Hit Chams Color	命中染色颜色
Target Line Color	目标连线颜色
Tracer Color	曳光颜色
Radius color	半径颜色
Box color	方框颜色
Outline color	描边颜色
Fill color	填充颜色
Gradient top	渐变顶部
Gradient middle	渐变中部
Gradient bottom	渐变底部
Text color	文字颜色
Team color	队伍颜色
Friendly color	友军颜色
Weapon text color	武器文字颜色
Distance color	距离颜色
High health	高生命值
Middle health	中生命值
Low health	低生命值
Health outline color	生命值描边颜色
High armor	高护甲
Middle armor	中护甲
Low armor	低护甲
Armor outline color	护甲描边颜色
Skeleton color	骨骼颜色
Skeleton gradient start	骨骼渐变起始
Skeleton gradient end	骨骼渐变结束
Arrow color	箭头颜色
Arrow name color	箭头名称颜色
Arrow distance color	箭头距离颜色
Highlight fill	高亮填充
Highlight outline	高亮描边
Invisible chams	不可见染色
Invisible highlight fill	不可见高亮填充
Invisible highlight outline	不可见高亮描边
Visible highlight fill	可见高亮填充
Visible highlight outline	可见高亮描边
Character clone	角色克隆
Clone highlight fill	克隆高亮填充
Clone highlight outline	克隆高亮描边
Mesh fill	网格填充
Mesh outline	网格描边
Ambient Color	环境色
Outdoor Ambient	室外环境色
Shift Top	顶部色偏
Shift Bottom	底部色偏
Fog Color	雾颜色
Fog Decay	雾衰减
Color	颜色
Outline Color	描边颜色
Left Arm Color	左臂颜色
Right Arm Color	右臂颜色
Low Ammo Color	低弹药颜色
Background Color	背景颜色
High Ammo Color	高弹药颜色
Text Color	文字颜色
Target name color	目标名称颜色
Friendly name color	友军名称颜色
rbxassetid:// or plain number	rbxassetid:// 或纯数字
Neutral	中立
Friendly	友军
Enemy	敌人
Left	左
Center	居中
Right	右
Compact D	精简 D
Text button	文字按钮
Random	随机
Sway	摇摆
Jitter	抖动
Static	静态
Hide Head	隐藏头部
Break Neck	折断脖子
Custom Anim	自定义动画
Custom Yaw	自定义偏航
Hands Up	举手
Arms Down	手臂下垂
Arms Out	手臂外展
Frozen	冻结
Break Arms	折断手臂
Off	关闭
Crouched	蹲下
Standing	站立
Sprinting	冲刺
Walking	行走
Module	模块
Raycast	射线
Remote	远程
Closest	最近
Head	头部
Body	身体
Arms	手臂
Legs	腿部
Linear	线性
Exponential	指数
On Land	落地时
After Delay	延迟后
Torso	躯干
Right Leg	右腿
Left Leg	左腿
Custom	自定义
Reflective	反光
Crosshair	准星
Nearest	最近
Ground	地面
Root	根部
Block Remote	拦截远程
Normal	正常
Ragdoll	布娃娃
Smooth	平滑
On Empty	空弹时
Spam	刷屏
Cursor	光标
Lowest HP	最低生命值
Rage Target	暴力自瞄目标
Nearest Enemy	最近的敌人
Manual Enemy	手动标记的敌人
None	无
Direct	直接
Hit Check	命中检查
ID Swap	ID 交换
Remove Recoil & Spread	移除后坐力与散布
Reduce Recoil	减少后坐力
Lightning	闪电
Straight	直线
Taser	电击枪
Edge	边缘
Energy	能量
Trail	轨迹
Beam	光束
Part	部件
Corner	角落
Full	完整
Meters	米
Studs	Stud（格）
Top	顶部
Bottom	底部
Camera	摄像机
Default	默认
Aiming	瞄准中
Nebula	星云
Blue Nebula	蓝色星云
Setting Hills	落日山丘
Blue Aurora	蓝色极光
Red Aurora	红色极光
Pink Vision	粉色幻境
Twilight	暮光
Distopia	反乌托邦
Peaceful	宁静
Crop	裁剪
Fit	适应
Stretch	拉伸
Background color	背景颜色
Main color	主颜色
Accent color	强调色
Font color	字体颜色
Current autoload config: none	当前自动加载配置：无
Core color	核心颜色
Dot color	圆点颜色
Dot outline color	圆点描边颜色
Line color	线条颜色
Line outline color	线条描边颜色
Detected source: Workspace file	检测到的来源：工作区文件
Target name	目标名称
Friendly name	友军名称
Set as default	设为默认
Save theme	保存主题
Load theme	加载主题
Refresh list	刷新列表
Create config	创建配置
Load config	加载配置
Overwrite config	覆盖配置
Set as autoload	设为自动加载
Clear autoload	清除自动加载
Main	主页
Settings	设置
Legit	合法
Visuals	视觉
View	视角
World	世界
Misc	杂项
Desync	不同步
Themes	主题
Filter	过滤
Hitsounds	命中音效
Silent Aim	静默自瞄
Security	安全
Gun Adjustment	枪械调整
Reduce Settings	降低设置
General	通用
Text & Indicators	文字与指示器
Flags & Skeleton	标记与骨骼
Molotov ESP	燃烧瓶透视
Gun Chams	枪械染色
Gun Highlight Settings	枪械高亮设置
Custom Background	自定义背景
Priority	优先级
LocalPlayer	本地玩家
Movement	移动
Boxes & Fill	方框与填充
Offscreen	屏幕外
Player Chams	玩家染色
Fog	雾
rat.hook is already loaded	rat.hook 已加载
projectile tp: 	弹道传送：
Hex color	十六进制颜色
RGB color	RGB 颜色
Copied color!	已复制颜色！
You have not copied a color!	你还没有复制颜色！
Copied hex code to clipboard!	已将十六进制代码复制到剪贴板！
Copied RGB values to clipboard!	已将 RGB 值复制到剪贴板！
Touch	触控
Are you sure?	确定吗？
Keybinds	按键绑定
Search here	在此搜索
Refresh	刷新
Name	名称
UserId	用户 ID
Invalid file name for theme (empty)	主题文件名无效（为空）
Invalid config name (empty)	配置名称无效（为空）
Select a config first	请先选择一个配置
Failed to clear autoload: file removal is unavailable	清除自动加载失败：无法删除文件
Autoload config cleared	已清除自动加载配置
Anti Hit: hook API unavailable, server-side arms won't work	反命中：钩子 API 不可用，服务器端手臂将无法生效
Silent Aim: Module method is unavailable on this executor/game build; use Raycast or Remote.	静默自瞄：当前执行器/游戏版本不支持模块方式；请使用射线或远程。
Silent Aim: Raycast needs metamethod hooks; use Module or Remote.	静默自瞄：射线需要元方法钩子；请使用模块或远程。
Stock Finder: enter an item name	库存查找：请输入物品名称
Stock Finder: Shopz not found	库存查找：未找到 Shopz
wall learning reset	已重置墙体学习
Adornment glow is disabled on mobile for stability.	为保证稳定，移动端禁用附着发光。
Ammo HUD: could not create the overlay	弹药界面：无法创建覆盖层
rat.hook loaded successfully	rat.hook 加载成功
callback errored: %s	回调出错：%s
Speed: %.2fx	速度：%.2fx
Public: %s	公开名称：%s
Username: %s	用户名：%s
UserId: %s	用户 ID：%s
Set default theme to %q	已将默认主题设为 %q
config loaded with %d warnings	配置已加载，有 %d 条警告
Failed to load autoload config: %s	加载自动加载配置失败：%s
Auto loaded config %q in %.1fs	已自动加载配置 %q，用时 %.1f 秒
Failed to save config: %s	保存配置失败：%s
Created config %q	已创建配置 %q
Loading config %q...	正在加载配置 %q...
Failed to load config: %s	加载配置失败：%s
Loaded config %q in %.1fs	已加载配置 %q，用时 %.1f 秒
Failed to overwrite config: %s	覆盖配置失败：%s
Overwrote config %q	已覆盖配置 %q
Failed to set autoload: %s	设置自动加载失败：%s
Current autoload config: %s	当前自动加载配置：%s
Set %q to auto load	已将 %q 设为自动加载
Failed to clear autoload: %s	清除自动加载失败：%s
Language file %s could not be read, it was skipped	语言文件 %s 无法读取，已跳过
Moved %d files, %d failed	已移动 %d 个文件，%d 个失败
Moved %d old files	已移动 %d 个旧文件
Method: %s	方式：%s
Stock Finder: no stock found for %s	库存查找：未找到 %s 的库存
Stock Finder: found %d location(s)	库存查找：找到 %d 处位置
%s is exploiting	%s 正在作弊
Custom scope: %s	自定义瞄镜：%s
Custom Background: %s	自定义背景：%s
Detected source: %s	检测到的来源：%s
Safe mode: %s is blocked	安全模式：已阻止 %s
Copy color	复制颜色
Paste color	粘贴颜色
Copy HEX	复制 HEX
Copy RGB	复制 RGB
Info	信息
Options	选项
Language	语言
Welcome	欢迎
Ver	版本
Updated	更新于
Expires	到期
Status	状态
days	天
Load	加载
Exit	退出
Working	可用
Outdated - use at own risk	已过期 - 风险自负
Loading...	加载中...
]==]
local f={}
for g in string.gmatch(e,"[^\n]+")do
local h,i=string.match(g,"^(.-)\t(.+)$")
if h then f[h]=i end
end
return f
end

local e={}
for f,g in pairs(c)do
e[f]=function()
if not d[f]then d[f]=g()end
local h={}
for i,j in pairs(d[f])do h[i]=j end
return h
end
end
return e
end)()

local function runrat_hook()
pcall(function()
local d=game:GetService"UserInputService"
if setfflag and not d.TouchEnabled then
setfflag("AdornShadingAPI","true")
end
end)

local d=os.clock()
local e="start"

local function rat_hookBootLog(f)
f=rat_hookScrub(f)
e=f
local g=os.clock()-d
local h=string.format("rat_hook boot: %s (%.1fs)",f,g)
print(h)
rat_hookBootDump(h)
end

local function rat_hookWaitPlayerGui(f)
local g=game:GetService"Players".LocalPlayer
if not g then return nil end
local h=g:FindFirstChildOfClass"PlayerGui"
if h then return h end
return g:WaitForChild("PlayerGui",f or 10)
end

rat_hookBootLog"start"

if not game:IsLoaded()then
rat_hookBootLog"waiting for game.Loaded"
local f=os.clock()+20
repeat task.wait(0.1)until game:IsLoaded()or os.clock()>f
end

rat_hookBootLog"game loaded"


do
getgenv().rat_hook_guard={Done=false,Patched=0,Hits={count=0}}

local f,g=pcall(function()
local f=getgenv().rat_hook_guard

if getgenv().rat_hook_skip_guard then
rat_hookBootLog"guard skipped by flag"
return
end

if type(getgc)~="function"then
rat_hookBootLog"guard skipped: no memory access"
return
end

local g=getgc(true)
local h=#g
rat_hookBootLog("guard scanning "..tostring(h))


local function calm()return false end
local function park()
f.Hits.count+=1
return task.wait(9e9)
end

local i=0.006
local j=os.clock()
local k=j+12
local l=0
local m=0

for n=1,h do
local o=g[n]

if typeof(o)=="table"
and(rawget(o,"indexInstance")
or rawget(o,"newindexInstance")
or rawget(o,"newIndexInstance"))then
local p=pcall(function()

for p,q in pairs(o)do
if type(q)=="table"
and type(q[1])=="string"
and type(q[2])=="function"then
q[2]=calm
end
end

o.hbx={"kick",park}
end)
if p then l+=1 end
end

if n%512==0 then
local p=os.clock()
if p>=k then
m=n
break
end
if p-j>=i then
task.wait()
j=os.clock()
end
end
end

g=nil
f.Patched=l
f.Done=true

if m>0 then
rat_hookBootLog(string.format("guard hit the time cap at %d of %d, patched %d",
m,h,l))
else
rat_hookBootLog(string.format("guard patched %d of %d",l,h))
end


if l==0 then
rat_hookBootLog"guard found nothing, avoid features that need metamethod hooks"
end
end)

if not f then
rat_hookReportFail("guard",g)
end
end

rat_hookBootLog"entering main"

local f='singlefile-2026-10-01-release'
local g=getgenv()


local function rat_hookUiAlive(h)
if type(h)~='table'then return false end
local i=h.ScreenGui
if typeof(i)~='Instance'then return false end
local j,k=pcall(function()return i.Parent end)
return j and k~=nil
end

if g.rat_hook_loaded and g.rat_hook_build==f and rat_hookUiAlive(g.Library)then
rat_hookBootLog"already loaded, reset rat_hook_loaded to force a reload"
local h=g.Library
if type(h.Notify)=='function'then
pcall(function()
h:Notify('rat.hook is already loaded',5)
end)
end
return
end

if g.rat_hook_loaded then
rat_hookBootLog"stale session detected, reloading"
end

if type(g.rat_hookCursorDrawings)=='table'then
for h,i in ipairs(g.rat_hookCursorDrawings)do
pcall(function()
i.Visible=false
i:Remove()
end)
end
end
g.rat_hookCursorDrawings=nil

if g.rat_hook_loaded then

if type(g.rat_hookRagebotCleanup)=='function'then
pcall(g.rat_hookRagebotCleanup)
g.rat_hookRagebotCleanup=nil
end

if type(g.rat_hookLegitAimbotCleanup)=='function'then
pcall(g.rat_hookLegitAimbotCleanup)
g.rat_hookLegitAimbotCleanup=nil
end

if type(g.rat_hookSilentAimCleanup)=='function'then
pcall(g.rat_hookSilentAimCleanup)
g.rat_hookSilentAimCleanup=nil
end

if type(g.rat_hookBulletTracerCleanup)=='function'then
pcall(g.rat_hookBulletTracerCleanup)
g.rat_hookBulletTracerCleanup=nil
end


local h=g.Library
if h and type(h.Unload)=='function'then
pcall(function()
h:Unload()
end)
end

g.rat_hook_loaded=false
g.rat_hook_build=nil
end

local aa,ab=xpcall(function()

local aa=(function()
local h=game:GetService'UserInputService';
local i=game:GetService'TextService';
local j=game:GetService'CoreGui';
local k=game:GetService'Teams';
local l=game:GetService'Players';
local m=game:GetService'RunService'
local n=game:GetService'Stats';
local o=game:GetService'TweenService';
local p=game:GetService'Workspace';
local q=m.RenderStepped;
local r=l.LocalPlayer;
local s=r:GetMouse();

local t=Instance.new'ScreenGui'
t.Name='rat.hook'
t.ResetOnSpawn=false
t.ZIndexBehavior=Enum.ZIndexBehavior.Global

local u=rat_hookWaitPlayerGui(10)
local v=false
if u then
v=pcall(function()t.Parent=u end)
end
if not v then
rat_hookBootLog"PlayerGui unavailable, falling back to CoreGui"
v=pcall(function()t.Parent=j end)
end
if not v then
rat_hookBootLog"FATAL: nowhere to parent the ui"
error('rat_hook: could not parent the ui to PlayerGui or CoreGui',0)
end
rat_hookBootLog"ui root ready"

local w={};
local x={};

getgenv().Toggles=w;
getgenv().Options=x;

local y={
Registry={};
RegistryMap={};

HudRegistry={};

FontColor=Color3.fromRGB(255,255,255);
MainColor=Color3.fromRGB(30,10,10);
BackgroundColor=Color3.fromRGB(15,5,5);
AccentColor=Color3.fromRGB(255,30,30);
OutlineColor=Color3.fromRGB(80,20,20);
RiskColor=Color3.fromRGB(255,50,50),
WarnColor=Color3.fromRGB(255,200,0),

Black=Color3.new(0,0,0);
Font=Enum.Font.Gotham,

OpenedFrames={};
DependencyBoxes={};

Signals={};
UnloadCallbacks={};
ScreenGui=t;

NotifyOnError=true;
WatermarkEnabled=false;
WatermarkTemplate='rat.hook | {fps} FPS | {ping} ms';
CurrentFPS=0;
CurrentPing=0;
DragUpdateRate=1.6666666666666665E-2;
MenuOpen=false;
MobileBindButtons={};
MobileBindButtonCount=0;
ActivePointerOwner=nil;
ActivePointerInput=nil;
TouchMoveThreshold=10;
CustomBackgroundEnabled=false;
CustomBackgroundAsset='';
CustomBackgroundTransparency=0.35;
CustomBackgroundPanelTransparency=0.2;
CustomBackgroundScaleType='Crop';
CustomBackgroundPanels=setmetatable({},{__mode='k'});
CustomBackgroundImage=nil;


Strings={};
SeenStrings={};
};


function y.Translate(z,A,B)
if type(A)~='string'or A==''then
return A
end;

if not B and not y.SeenStrings[A]and string.find(A,'%a')then
y.SeenStrings[A]=true;
if y.OnNewString then
y.OnNewString();
end;
end;

return y.Strings[A]or A
end;

function y.TranslateFormat(z,A,...)
local B=y:Translate(A);

if B~=A then

local C,D=pcall(string.format,B,...);
if C then
return D
end;
end;

return string.format(A,...)
end;

local z;
pcall(function()
z=h:GetPlatform();
end);

local A=z==Enum.Platform.Android or z==Enum.Platform.IOS;
y.IsTouchDevice=h.TouchEnabled;
y.IsMobile=y.IsTouchDevice and(A or not h.KeyboardEnabled);
y.Platform=z;
y.MobileControlHeight=28;

if y.IsMobile then
local B=Instance.new'ScreenGui';
B.Name='rat_hookMobileFov';
B.IgnoreGuiInset=true;
B.ResetOnSpawn=false;
B.DisplayOrder=999;
B.ZIndexBehavior=Enum.ZIndexBehavior.Global;
local C=rat_hookWaitPlayerGui(10)
local D=false
if C then
D=pcall(function()B.Parent=C end)
end
if not D then
D=pcall(function()B.Parent=j end)
end
if not D then
rat_hookBootLog"mobile fov gui could not be parented, skipping"
B:Destroy()
B=nil
end;

y.MobileFovGui=B;
end;

function y.GetViewportSize(B)
local C=p.CurrentCamera;
return C and C.ViewportSize or Vector2.new(1920,1080)
end;

function y.RefreshDeviceClass(B)
if not y.IsMobile then
y.DeviceClass='Desktop';
return y.DeviceClass
end;

local C=y:GetViewportSize();
local D=math.min(C.X,C.Y);
local E=math.max(C.X,C.Y);
local F=E/math.max(D,1);
y.DeviceClass=(D<=760 or F>=1.75)and'Phone'or'Tablet';
return y.DeviceClass
end;

function y.RegisterCustomBackgroundPanel(B,C)
if typeof(C)~='Instance'or not C:IsA'GuiObject'then
return
end;

if y.CustomBackgroundPanels[C]==nil then
y.CustomBackgroundPanels[C]=C.BackgroundTransparency;
end;

C.BackgroundTransparency=y.CustomBackgroundEnabled
and y.CustomBackgroundPanelTransparency
or y.CustomBackgroundPanels[C];
end;

function y.RefreshCustomBackground(B)
local C=y.CustomBackgroundImage;
local D=type(y.CustomBackgroundAsset)=='string'
and y.CustomBackgroundAsset~='';

if C and C.Parent then
C.Image=D and y.CustomBackgroundAsset or'';
C.ImageTransparency=math.clamp(y.CustomBackgroundTransparency or 0.35,0,1);
C.ScaleType=Enum.ScaleType[y.CustomBackgroundScaleType]or Enum.ScaleType.Crop;
C.Visible=y.CustomBackgroundEnabled and D;
end;

for E,F in pairs(y.CustomBackgroundPanels)do
if E and E.Parent then
E.BackgroundTransparency=y.CustomBackgroundEnabled and D
and math.clamp(y.CustomBackgroundPanelTransparency or 0.2,0,1)
or F;
else
y.CustomBackgroundPanels[E]=nil;
end;
end;
end;

function y.SetCustomBackgroundAsset(B,C)
y.CustomBackgroundAsset=type(C)=='string'and C or'';
y:RefreshCustomBackground();
end;

function y.SetCustomBackgroundEnabled(B,C)
y.CustomBackgroundEnabled=C==true;
y:RefreshCustomBackground();
end;

function y.SetCustomBackgroundTransparency(B,C)
y.CustomBackgroundTransparency=math.clamp(tonumber(C)or 0.35,0,1);
y:RefreshCustomBackground();
end;

function y.SetCustomBackgroundPanelTransparency(B,C)
y.CustomBackgroundPanelTransparency=math.clamp(tonumber(C)or 0.2,0,1);
y:RefreshCustomBackground();
end;

function y.SetCustomBackgroundScaleType(B,C)
y.CustomBackgroundScaleType=Enum.ScaleType[tostring(C)]and tostring(C)or'Crop';
y:RefreshCustomBackground();
end;

function y.IsPrimaryInput(B,C)
if not C then return false end;

return C.UserInputType==Enum.UserInputType.MouseButton1
or(y.IsTouchDevice and C.UserInputType==Enum.UserInputType.Touch)
end;

function y.GetRawPointerPosition(B,C)
if C and C.UserInputType==Enum.UserInputType.Touch and C.Position then
return Vector2.new(C.Position.X,C.Position.Y)
end;

return h:GetMouseLocation()
end;

function y.GetInputPosition(B,C)
local D=y:GetRawPointerPosition(C);
if C and C.UserInputType==Enum.UserInputType.Touch then
return D
end;

if not t.IgnoreGuiInset then
local E=game:GetService'GuiService':GetGuiInset();
D=D-Vector2.new(E.X,E.Y);
end;

return D
end;

function y.IsInputActive(B,C)
if not C then return false end;

if C.UserInputType==Enum.UserInputType.Touch then
return C.UserInputState~=Enum.UserInputState.End
and C.UserInputState~=Enum.UserInputState.Cancel
end;

if C.UserInputType==Enum.UserInputType.MouseButton1 then
return h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
end;

return false
end;

function y.IsSameInput(B,C,D)
if not C or not D then return false end;
if C==D then return true end;

return C.UserInputType==Enum.UserInputType.MouseButton1
and D.UserInputType==Enum.UserInputType.MouseButton1
end;

function y.ClaimPointer(B,C,D)
if not C or not y:IsPrimaryInput(D)then return false end;

if y.ActivePointerOwner then
if y.ActivePointerOwner==C
and y:IsSameInput(D,y.ActivePointerInput)then
return true
end;

if y:IsInputActive(y.ActivePointerInput)then
return false
end;
end;

y.ActivePointerOwner=C;
y.ActivePointerInput=D;
return true
end;

function y.ReleasePointer(B,C,D)
if y.ActivePointerOwner~=C then return end;
if D and not y:IsSameInput(D,y.ActivePointerInput)then return end;

y.ActivePointerOwner=nil;
y.ActivePointerInput=nil;
end;

function y.BindClick(B,C,D)
C.Active=true;


local E=false
C.MouseEnter:Connect(function()
if C.BackgroundColor3==y.MainColor then
E=true
game:GetService"TweenService":Create(
C,
TweenInfo.new(0.15,Enum.EasingStyle.Linear),
{BackgroundColor3=y.OutlineColor}
):Play()
end
end)

C.MouseLeave:Connect(function()
if E then
E=false
game:GetService"TweenService":Create(
C,
TweenInfo.new(0.15,Enum.EasingStyle.Linear),
{BackgroundColor3=y.MainColor}
):Play()
end
end)

local F={};
local G;
local H;

C.InputBegan:Connect(function(I)
if not y:IsPrimaryInput(I)then return end;
if not y:ClaimPointer(F,I)then return end;

G=I;
H=y:GetInputPosition(I);

if I.UserInputType~=Enum.UserInputType.Touch then
y:SafeCallback(D,I);
end;
end);

y:GiveSignal(h.InputEnded:Connect(function(I)
if not y:IsSameInput(I,G)then return end;

if I.UserInputType==Enum.UserInputType.Touch
and y.ActivePointerOwner==F then

local J=y:GetInputPosition(I);
local K=(J-H).Magnitude;
if K<=y.TouchMoveThreshold and y:IsMouseOverFrame(C,I)then
y:SafeCallback(D,I);
end;
end;

G=nil;
H=nil;
y:ReleasePointer(F,I);
end));

return F
end;

function y.ClampPopupPosition(B,C,D,E,F)
local G=y:GetViewportSize();
local H=C.AbsoluteSize;
local I=H.X>0 and H.X or C.Size.X.Offset;
local J=H.Y>0 and H.Y or C.Size.Y.Offset;
local K=F or 6;

return UDim2.fromOffset(
math.clamp(D,K,math.max(K,G.X-I-K)),
math.clamp(E,K,math.max(K,G.Y-J-K))
)
end;

y:RefreshDeviceClass();

local B=0
local C=0

y.AnimatedColorPickers=setmetatable({},{__mode='k'});
local D=0;

table.insert(y.Signals,q:Connect(function(E)
B=B+E

if B>=(1.6666666666666665E-2)then
B=0

C=C+(2.5E-3);

if C>1 then
C=0;
end;

y.CurrentRainbowHue=C;
y.CurrentRainbowColor=Color3.fromHSV(C,0.8,1);
end

D=D+E;
if D>=(3.333333333333333E-2)then
D=0;
local F=os.clock();

for G in next,y.AnimatedColorPickers do
if G.AnimationMode~='Static'and G.AnimationTick then
if not G.DisplayFrame or not G.DisplayFrame.Parent then
y.AnimatedColorPickers[G]=nil;
else
local H=pcall(G.AnimationTick,G,F);
if not H then
y.AnimatedColorPickers[G]=nil;
end;
end;
end;
end;
end;
end))

local function getPlayersString()
local E=l:GetPlayers();

for F=1,#E do
E[F]=E[F].Name;
end;

table.sort(E,function(F,G)return F<G end);

return E
end;

local function getTeamsString()
local E=k:GetTeams();

for F=1,#E do
E[F]=E[F].Name;
end;

table.sort(E,function(F,G)return F<G end);

return E
end;

function y.SafeCallback(E,F,...)
if(not F)then
return
end;


local G=g.rat_hookESPConfigDirty;
if G then
G();
end;

if not y.NotifyOnError then
return F(...)
end;

local H,I=pcall(F,...);

if not H then
local J=tostring(I);
y:Notify(y:TranslateFormat('callback errored: %s',J),5);local

K, L=J:find":%d+: ";
if L then
J=J:sub(L+1);
end;

pcall(function()
y:Notify(J,6);
end);
end;
end;

function y.AttemptSave(E)
if y.SaveManager then
y.SaveManager:Save();
end;
end;

function y.Create(E,F,G)
local H=F;

if type(F)=='string'then
H=Instance.new(F);
end;

for I,J in next,G do
H[I]=J;
end;

return H
end;

function y.ApplyTextStroke(E,F)
F.TextStrokeTransparency=1;

y:Create('UIStroke',{
Color=Color3.new(0,0,0);
Thickness=1;
LineJoinMode=Enum.LineJoinMode.Miter;
Parent=F;
});
end;

function y.CreateLabel(E,F,G)
local H=y:Create('TextLabel',{
BackgroundTransparency=1;
Font=y.Font;
TextColor3=y.FontColor;
TextSize=16;
TextStrokeTransparency=0;
});

y:ApplyTextStroke(H);

y:AddToRegistry(H,{
TextColor3='FontColor';
},G);

return y:Create(H,F)
end;

function y.MakeDraggable(E,F,G)
F.Active=true;

local H=G or 40;
local I={};
local J=false;
local K=0;
local L;
local M;
local N;
local O;

local P=y:Create('TextButton',{
Name='DragHandle';
Active=true;
AutoButtonColor=false;
BackgroundTransparency=1;
BorderSizePixel=0;
Modal=false;
Selectable=false;
Size=UDim2.new(1,0,0,H);
Text='';
TextTransparency=1;
ZIndex=F.ZIndex+10;
Parent=F;
});

P.InputBegan:Connect(function(Q)
if not y:IsPrimaryInput(Q)then return end;
if not y:ClaimPointer(I,Q)then return end;

L=y:GetInputPosition(Q);
M=F.AbsolutePosition;
K=y.DragUpdateRate;
N=nil;
O=Q;
J=true;
end);

y:GiveSignal(h.InputEnded:Connect(function(Q)
if y:IsSameInput(Q,O)then
J=false;
O=nil;
y:ReleasePointer(I,Q);
end;
end));

y:GiveSignal(q:Connect(function(Q)
if not J then
return
end;

K=K+Q;
if K<y.DragUpdateRate then
return
end;
K=K%y.DragUpdateRate;

local R=y:GetInputPosition(O);
local S=Vector2.new(
math.floor(R.X-L.X+0.5),
math.floor(R.Y-L.Y+0.5)
);

if S==N then
return
end;

N=S;
local T=y:GetViewportSize();
local U=F.AbsoluteSize;
local V=math.clamp(M.X+S.X,0,math.max(0,T.X-U.X));
local W=math.clamp(M.Y+S.Y,0,math.max(0,T.Y-U.Y));
local X=F.AnchorPoint;

F.Position=UDim2.fromOffset(
math.floor(V+U.X*X.X+0.5),
math.floor(W+U.Y*X.Y+0.5)
);
end));

return P
end;

function y.AddToolTip(E,F,G)
F=y:Translate(F);

if y.IsMobile then
return
end;

local H,I=y:GetTextBounds(F,y.Font,14);
local J=y:Create('Frame',{
BackgroundColor3=y.MainColor,
BorderColor3=y.OutlineColor,

Size=UDim2.fromOffset(H+5,I+4),
ZIndex=100,
Parent=y.ScreenGui,

Visible=false,
})

local K=y:CreateLabel{
Position=UDim2.fromOffset(3,1),
Size=UDim2.fromOffset(H,I);
TextSize=14;
Text=F,
TextColor3=y.FontColor,
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=J.ZIndex+1,

Parent=J;
};

y:AddToRegistry(J,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

y:AddToRegistry(K,{
TextColor3='FontColor',
});

local L=false

G.MouseEnter:Connect(function()
if y:MouseIsOverOpenedFrame()then
return
end

L=true

J.Position=UDim2.fromOffset(s.X+15,s.Y+12)
J.Visible=true

while L do
m.Heartbeat:Wait()
J.Position=UDim2.fromOffset(s.X+15,s.Y+12)
end
end)

G.MouseLeave:Connect(function()
L=false
J.Visible=false
end)
end

function y.OnHighlight(E,F,G,H,I)
F.MouseEnter:Connect(function()
local J=y.RegistryMap[G];

for K,L in next,H do
G[K]=y[L]or L;

if J and J.Properties[K]then
J.Properties[K]=L;
end;
end;
end)

F.MouseLeave:Connect(function()
local J=y.RegistryMap[G];

for K,L in next,I do
G[K]=y[L]or L;

if J and J.Properties[K]then
J.Properties[K]=L;
end;
end;
end)
end;

function y.MouseIsOverOpenedFrame(E,F)
local G=y:GetInputPosition(F);

for H,I in next,y.OpenedFrames do
local J,K=H.AbsolutePosition,H.AbsoluteSize;

if G.X>=J.X and G.X<=J.X+K.X
and G.Y>=J.Y and G.Y<=J.Y+K.Y then

return true
end;
end;
end;

function y.CloseOpenedFrames(E,F)
local G={};

for H,I in next,y.OpenedFrames do
if H~=F then
table.insert(G,{H,I});
end;
end;

for H,I in next,G do
local J=I[1];
local K=I[2];

if type(K)=='function'then
y:SafeCallback(K);
else
J.Visible=false;
y.OpenedFrames[J]=nil;
end;
end;
end;

function y.IsMouseOverFrame(E,F,G)
local H=y:GetInputPosition(G);
local I,J=F.AbsolutePosition,F.AbsoluteSize;

if H.X>=I.X and H.X<=I.X+J.X
and H.Y>=I.Y and H.Y<=I.Y+J.Y then

return true
end;
end;

function y.UpdateDependencyBoxes(E)
if y.DeferDependencyUpdates then
y.DependencyUpdatePending=true;
return
end;

for F,G in next,y.DependencyBoxes do
G:Update();
end;
end;

function y.MapValue(E,F,G,H,I,J)
return(1-((F-G)/(H-G)))*I+((F-G)/(H-G))*J
end;

function y.GetTextBounds(E,F,G,H,I)
local J=i:GetTextSize(F,H,G,I or Vector2.new(1920,1080))
return J.X,J.Y
end;

function y.GetDarkerColor(E,F)
local G,H,I=Color3.toHSV(F);
return Color3.fromHSV(G,H,I/1.5)
end;
y.AccentColorDark=y:GetDarkerColor(y.AccentColor);

function y.AddToRegistry(E,F,G,H)
if not F then return end;
local I=#y.Registry+1;
local J={
Instance=F;
Properties=G;
Idx=I;
};

table.insert(y.Registry,J);
y.RegistryMap[F]=J;

if H then
table.insert(y.HudRegistry,J);
end;
end;

function y.RemoveFromRegistry(E,F)
local G=y.RegistryMap[F];

if G then
for H=#y.Registry,1,-1 do
if y.Registry[H]==G then
table.remove(y.Registry,H);
end;
end;

for H=#y.HudRegistry,1,-1 do
if y.HudRegistry[H]==G then
table.remove(y.HudRegistry,H);
end;
end;

y.RegistryMap[F]=nil;
end;
end;


function y.PurgeRegistry(E,F)
if next(F)==nil then return end;

for G,H in ipairs{y.Registry,y.HudRegistry}do
local I=0;
for J=1,#H do
local K=H[J];
if not F[K.Instance]then
I=I+1;
H[I]=K;
end;
end;
for J=#H,I+1,-1 do
H[J]=nil;
end;
end;

for G in next,F do
y.RegistryMap[G]=nil;
end;
end;

function y.UpdateColorsUsingRegistry(E)
for F,G in next,y.Registry do
for H,I in next,G.Properties do
if type(I)=='string'then
G.Instance[H]=y[I];
elseif type(I)=='function'then
G.Instance[H]=I()
end
end;
end;
end;

function y.GiveSignal(E,F)
table.insert(y.Signals,F)
end

function y.ClampMobileBindButton(E,F,G)
local H=y:GetViewportSize();
local I=F.AbsoluteSize;
local J=I.X>0 and I.X or F.Size.X.Offset;
local K=I.Y>0 and I.Y or F.Size.Y.Offset;
local L=G and G.X.Offset or F.Position.X.Offset;
local M=G and G.Y.Offset or F.Position.Y.Offset;
local N=8;

F.Position=UDim2.fromOffset(
math.clamp(L,N,math.max(N,H.X-J-N)),
math.clamp(M,N,math.max(N,H.Y-K-N))
);
end;

function y.RefreshMobileBindButtonBounds(E)
if y.LoadedMobileBindLayouts then
y:ApplyCurrentMobileBindLayout();
return
end;

for F,G in ipairs(y.MobileBindButtons)do
y:ClampMobileBindButton(G.Outer);
end;
end;

function y.GetMobileBindResolution(E)
local F=y:GetViewportSize();
local G=math.floor(F.X+0.5);
local H=math.floor(F.Y+0.5);
return G,H,string.format('%dx%d',G,H)
end;

function y.CaptureMobileBindLayout(E)
if not y.IsMobile then return nil end;

local F,G,H=y:GetMobileBindResolution();
local I={};

for J,K in ipairs(y.MobileBindButtons)do
local L=K.Outer.Position;
I[tostring(K.Idx)]={
x=math.floor(L.X.Offset+0.5);
y=math.floor(L.Y.Offset+0.5);
};
end;

return H,{
schema=1;
width=F;
height=G;
deviceClass=y.DeviceClass;
buttons=I;
}
end;

function y.ResetMobileBindButtonPositions(E)
for F,G in ipairs(y.MobileBindButtons)do
if G.DefaultPosition then
y:ClampMobileBindButton(G.Outer,G.DefaultPosition);
else
y:ClampMobileBindButton(G.Outer);
end;
end;
end;

function y.ApplyCurrentMobileBindLayout(E)
if not y.IsMobile or type(y.LoadedMobileBindLayouts)~='table'then
return false
end;

local F,G,H=y:GetMobileBindResolution();
local I=y.LoadedMobileBindLayouts[H];

if type(I)~='table'
or tonumber(I.width)~=F
or tonumber(I.height)~=G
or type(I.buttons)~='table'then

y:ResetMobileBindButtonPositions();
return false
end;

y:ResetMobileBindButtonPositions();

for J,K in ipairs(y.MobileBindButtons)do
local L=I.buttons[tostring(K.Idx)];
if type(L)=='table'
and type(L.x)=='number'
and type(L.y)=='number'then

y:ClampMobileBindButton(
K.Outer,
UDim2.fromOffset(L.x,L.y)
);
end;
end;

return true
end;

function y.SetMobileBindLayouts(E,F)
y.LoadedMobileBindLayouts=type(F)=='table'and F or nil;
if y.LoadedMobileBindLayouts then
return y:ApplyCurrentMobileBindLayout()
end;
return false
end;

function y.SaveCurrentMobileBindLayout(E)
if not y.IsMobile then return end;

local F=y.MobileLayoutSaveManager;
local G=F and F.CurrentConfig;
if G then
F:Save(G);
end;
end;

function y.GetMobileBindOptions(E)
local F={};
for G,H in ipairs(y.MobileBindButtons)do
table.insert(F,H.OptionName);
end;
return F
end;

function y.SetVisibleMobileBinds(E,F)
F=type(F)=='table'and F or{};

for G,H in ipairs(y.MobileBindButtons)do
H:SetVisible(F[H.OptionName]==true);
end;
end;

function y.SetMobileBindEditing(E,F)
y.MenuOpen=not not F;

for G,H in ipairs(y.MobileBindButtons)do
H:SetEditing(y.MenuOpen);
end;
end;

function y.CreateMobileBindButton(E,F,G,H)
if not y.IsMobile or H.NoUI or H.MobileButton==false then
return nil
end;

y.MobileBindButtonCount=y.MobileBindButtonCount+1;
local I=y.MobileBindButtonCount;
local J=160;
local K=34;
local L=8;
local M=y:GetViewportSize();
local N=M.X>=540 and 3 or(M.X>=350 and 2 or 1);
local O=math.min(
J,
math.max(112,math.floor((M.X-24-(N-1)*L)/N))
);
local P=(I-1)%N;
local Q=math.floor((I-1)/N);
local R=tostring(H.Text or F or'Bind');
local S={};
local T={};

local U=y:Create('Frame',{
Name='MobileBind_'..tostring(F);
Active=true;
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(12+P*(O+L),58+Q*(K+L));
Size=UDim2.fromOffset(O,K);
ZIndex=230;
Parent=t;
});

local V=y:Create('TextButton',{
AutoButtonColor=false;
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Font=y.Font;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
Text=y:Translate(R);
TextColor3=y.FontColor;
TextSize=14;
TextStrokeTransparency=0;
TextTruncate=Enum.TextTruncate.AtEnd;
ZIndex=231;
Parent=U;
});
y:ApplyTextStroke(V);

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212));
};
Rotation=90;
Parent=V;
});

local W=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=232;
Parent=V;
});

local X=y:Create('Frame',{
AnchorPoint=Vector2.new(0,0.5);
BackgroundColor3=y.OutlineColor;
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,7,0.5,1);
Size=UDim2.fromOffset(6,6);
ZIndex=233;
Parent=V;
});

local Y=y:CreateLabel{
Position=UDim2.new(1,-18,0,2);
Size=UDim2.new(0,16,1,-2);
Text='<>';
TextSize=13;
Visible=y.MenuOpen;
ZIndex=233;
Parent=V;
};

local Z=y:CreateLabel{
Position=UDim2.new(1,-43,0,2);
Size=UDim2.new(0,22,1,-2);
Text='T';
TextSize=13;
TextXAlignment=Enum.TextXAlignment.Center;
ZIndex=233;
Parent=V;
};

y:AddToRegistry(V,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
TextColor3='FontColor';
});
y:AddToRegistry(W,{BackgroundColor3='AccentColor';});
y:AddToRegistry(X,{BackgroundColor3='OutlineColor';});

local _=false;
local aa;
local ab;
local ac;
local ad;

local function releaseBind()
if not ad then return end;
ad=nil;

if G.Mode=='Hold'and G.Toggled then
G.Toggled=false;
G:DoClick();
G:Update();
end;
end;

function S.Update(ae)
local af=G:GetDisplayState();
local ag=y.MenuOpen;
local ah=ag and'AccentColor'or(af and'AccentColorDark'or'OutlineColor');
local ai=af and'AccentColor'or'OutlineColor';

V.BorderColor3=y[ah];
X.BackgroundColor3=y[ai];
Y.Visible=ag;
Z.Text=G.Mode=='Hold'and'H'
or(G.Mode=='Always'and'A'or'T');
Z.TextColor3=ag and y.AccentColor or y.FontColor;
y.RegistryMap[V].Properties.BorderColor3=ah;
y.RegistryMap[X].Properties.BackgroundColor3=ai;
y.RegistryMap[Z].Properties.TextColor3=ag and'AccentColor'or'FontColor';
end;

function S.CycleMode(ae)
local af=G.Mode=='Hold'and'Toggle'or'Hold';
if type(G.SetMode)=='function'then
G:SetMode(af,true);
else
G.Mode=af;
G:Update();
y:AttemptSave();
end;
end;

function S.SetEditing(ae,af)
if af then
releaseBind();
else
_=false;
aa=nil;
end;

S:Update();
end;

function S.SetVisible(ae,af)
S.UserVisible=not not af;
U.Visible=S.UserVisible;
if not S.UserVisible then
releaseBind();
_=false;
aa=nil;
y:ReleasePointer(T);
end;
end;

V.InputBegan:Connect(function(ae)
if not y:IsPrimaryInput(ae)then return end;
if not y:ClaimPointer(T,ae)then return end;

if y.MenuOpen then
_=true;
aa=ae;
ab=y:GetInputPosition(ae);
ac=U.Position;
return
end;

ad=ae;
if G.Mode=='Hold'then
if not G.Toggled then
G.Toggled=true;
G:DoClick();
end;
elseif G.Mode~='Always'then
G.Toggled=not G.Toggled;
G:DoClick();
ad=nil;
end;

G:Update();
end);

y:GiveSignal(q:Connect(function()
if not _ then return end;
if not y.MenuOpen or not y:IsInputActive(aa)then
_=false;
aa=nil;
return
end;

local ae=y:GetInputPosition(aa);
local af=ae-ab;
y:ClampMobileBindButton(U,UDim2.fromOffset(
ac.X.Offset+af.X,
ac.Y.Offset+af.Y
));
end));

y:GiveSignal(h.InputEnded:Connect(function(ae)
if y:IsSameInput(ae,aa)then
local af=(y:GetInputPosition(ae)-ab).Magnitude;
_=false;
aa=nil;
if y.MenuOpen and af<=y.TouchMoveThreshold then
S:CycleMode();
end;
if y.MenuOpen then
task.defer(y.SaveCurrentMobileBindLayout);
end;
end;

if y:IsSameInput(ae,ad)then
releaseBind();
end;

y:ReleasePointer(T,ae);
end));

S.Outer=U;
S.Button=V;
S.State=X;
S.ModeLabel=Z;
S.KeyPicker=G;
S.Idx=F;
S.Name=R;
S.OptionName=string.format('%s [%s]',R,tostring(F));
S.DefaultPosition=U.Position;
S.UserVisible=true;
table.insert(y.MobileBindButtons,S);
task.defer(function()
if y.LoadedMobileBindLayouts then
y:ApplyCurrentMobileBindLayout();
else
y:ClampMobileBindButton(U);
end;
S:Update();
end);

return S
end;

function y.Unload(aa)
for ab=#y.Signals,1,-1 do
local ac=table.remove(y.Signals,ab)
ac:Disconnect()
end

for ab=#y.UnloadCallbacks,1,-1 do
local ac=table.remove(y.UnloadCallbacks,ab)
pcall(ac)
end

for ab,ac in ipairs(y.CursorDrawings or{})do
pcall(function()
ac.Visible=false
ac:Remove()
end)
end
y.CursorDrawings=nil
g.rat_hookCursorDrawings=nil

pcall(function()
game:GetService'UserInputService'.MouseIconEnabled=true
end)

if y.MobileFovGui then
y.MobileFovGui:Destroy()
y.MobileFovGui=nil
end

t:Destroy()


y.Unloaded=true
g.rat_hook_loaded=false
g.rat_hook_build=nil
end

function y.OnUnload(aa,ab)
table.insert(y.UnloadCallbacks,ab)
end

do
local aa=game:GetService"CoreGui"
local ab=setmetatable({},{__mode="k"})

local function afProcessRow(ac)
if not ac or not ac.Parent then return end
local ad=ac:FindFirstChildOfClass"TextLabel"
if ad and ad.Text and string.find(string.lower(ad.Text),"rat_hook boot",1,true)then
ac:Destroy()
end
end

local function afSetupClientLog(ac)

if ab[ac]then return end
ab[ac]=true

for ad,ae in ipairs(ac:GetChildren())do
pcall(afProcessRow,ae)
end

y:GiveSignal(ac.ChildAdded:Connect(function(ad)
task.defer(function()
if ad and ad.Parent then
pcall(afProcessRow,ad)
end
end)
end))
end

local function afClearAll()
local ac=aa:FindFirstChild"DevConsoleMaster"
if not ac then return end
local ad=ac:FindFirstChild("ClientLog",true)
if not ad then return end
for ae,af in ipairs(ad:GetChildren())do
pcall(afProcessRow,af)
end
end

local function afAttachConsole(ac)
local ad=ac:FindFirstChild("ClientLog",true)
if ad then
afSetupClientLog(ad)
end
y:GiveSignal(ac.DescendantAdded:Connect(function(ae)
if ae.Name=="ClientLog"then
afSetupClientLog(ae)
end
end))
end

local ac=aa:FindFirstChild"DevConsoleMaster"
if ac then
afAttachConsole(ac)
end

y:GiveSignal(aa.ChildAdded:Connect(function(ad)
if ad.Name=="DevConsoleMaster"then
afAttachConsole(ad)
end
end))

y:OnUnload(function()
afClearAll()
end)
end

y:GiveSignal(t.DescendantRemoving:Connect(function(aa)
if y.RegistryMap[aa]then
y:RemoveFromRegistry(aa);
end;
end))

local aa={};

do
local ab={};

function ab.AddColorPicker(ac,ad,ae)
local af=ac.TextLabel;
assert(ae.Default,'AddColorPicker: Missing default value.');

local ag=ae.Transparency~=nil;

local ah={
Value=ae.Default;
Transparency=ae.Transparency or 0;
Color1=ae.Default;
Transparency1=ae.Transparency or 0;
Color2=ae.SecondColor or ae.Default;
Transparency2=ae.SecondTransparency or ae.Transparency or 0;
AnimationMode='Static';
AnimationSpeed=1;
EditingAnimationColor=1;
EditorTransparency=ae.Transparency or 0;
SupportsTransparency=ag;
Type='ColorPicker';
Title=y:Translate(type(ae.Title)=='string'and ae.Title or'Color picker'),
Callback=ae.Callback or function(ah)end;
};

function ah.SetHSVFromRGB(ai,E)
local F,G,H=Color3.toHSV(E);

ah.Hue=F;
ah.Sat=G;
ah.Vib=H;
end;

ah:SetHSVFromRGB(ah.Value);

local ai=y.IsMobile and 170 or 200;
local E=y.IsMobile and 22 or 15;
local F=y.IsMobile and y.MobileControlHeight or 20;
local G=y.IsMobile and 22 or 13;
local H=25+F+3;
local I=H+ai+3;
local J=4+ai+4+E+7;
local K=I+(ag and 43 or 25);
local L=4;
local M=4;
local N=12+(F*3)
+(L*3)+G;

local O=y:Create('TextButton',{
Active=true;
AutoButtonColor=false;
BackgroundColor3=ah.Value;
BorderColor3=y:GetDarkerColor(ah.Value);
BorderMode=Enum.BorderMode.Inset;
LayoutOrder=20;
Size=y.IsMobile and UDim2.new(0,44,0,18)or UDim2.new(0,28,0,14);
Text='';
ZIndex=10;
Parent=af;
});


y:Create('ImageLabel',{
BorderSizePixel=0;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=11;
Image='http://www.roblox.com/asset/?id=12977615774';
Visible=ag;
Parent=O;
});

local P=y:Create('Frame',{
BackgroundColor3=ah.Value;
BackgroundTransparency=ah.Transparency;
BorderSizePixel=0;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=12;
Parent=O;
});


local Q=y:Create('Frame',{
Name='Color';
Active=true;
BackgroundColor3=Color3.new(1,1,1);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(O.AbsolutePosition.X,O.AbsolutePosition.Y+18),
Size=UDim2.fromOffset(J,K);
Visible=false;
ZIndex=15;
Parent=t,
});

local function updatePickerPosition()
Q.Position=y:ClampPopupPosition(
Q,
O.AbsolutePosition.X,
O.AbsolutePosition.Y+O.AbsoluteSize.Y+4
);
end;

local R;
Q:GetPropertyChangedSignal'Visible':Connect(function()
if Q.Visible then
updatePickerPosition();
if not R then
R=O:GetPropertyChangedSignal'AbsolutePosition':Connect(updatePickerPosition);
end;
elseif R then
R:Disconnect();
R=nil;
end;
end)

local S=y:Create('Frame',{
Active=true;
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=16;
Parent=Q;
});

local T=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=17;
Parent=S;
});

local U=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,4,0,H);
Size=UDim2.fromOffset(ai,ai);
ZIndex=17;
Parent=S;
});

local V=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Parent=U;
});

local W=y:Create('ImageLabel',{
Active=true;
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Image='rbxassetid://4155801252';
Parent=V;
});

local X=y:Create('ImageLabel',{
AnchorPoint=Vector2.new(0.5,0.5);
Size=UDim2.new(0,6,0,6);
BackgroundTransparency=1;
Image='http://www.roblox.com/asset/?id=9619665977';
ImageColor3=Color3.new(0,0,0);
ZIndex=19;
Parent=W;
});

y:Create('ImageLabel',{
Size=UDim2.new(0,X.Size.X.Offset-2,0,X.Size.Y.Offset-2);
Position=UDim2.new(0,1,0,1);
BackgroundTransparency=1;
Image='http://www.roblox.com/asset/?id=9619665977';
ZIndex=20;
Parent=X;
})

local Y=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(8+ai,H);
Size=UDim2.fromOffset(E,ai);
ZIndex=17;
Parent=S;
});

local Z=y:Create('Frame',{
Active=true;
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=18;
Parent=Y;
});

local _=y:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
AnchorPoint=Vector2.new(0,0.5);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,0,0,y.IsMobile and 3 or 1);
ZIndex=18;
Parent=Z;
});

local aj=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(4,I),
Size=UDim2.new(0.5,-6,0,20),
ZIndex=18,
Parent=S;
});

local ak=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=18,
Parent=aj;
});

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
};
Rotation=90;
Parent=ak;
});

local al=y:Create('TextBox',{
BackgroundTransparency=1;
Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);
Font=y.Font;
PlaceholderColor3=Color3.fromRGB(190,190,190);
PlaceholderText=y:Translate'Hex color',
Text='#FFFFFF',
TextColor3=y.FontColor;
TextSize=14;
TextStrokeTransparency=0;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=20,
Parent=ak;
});

y:ApplyTextStroke(al);

local am=y:Create(aj:Clone(),{
Position=UDim2.new(0.5,2,0,I),
Size=UDim2.new(0.5,-6,0,20),
Parent=S
});

local an=y:Create(am.Frame:FindFirstChild'TextBox',{
Text='255, 255, 255',
PlaceholderText=y:Translate'RGB color',
TextColor3=y.FontColor
});

local ao,ap,aq;

if ag then
ao=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(4,I+23);
Size=UDim2.new(1,-8,0,15);
ZIndex=19;
Parent=S;
});

ap=y:Create('Frame',{
Active=true;
BackgroundColor3=ah.Value;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=19;
Parent=ao;
});

y:AddToRegistry(ap,{BorderColor3='OutlineColor'});

y:Create('ImageLabel',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,0);
Image='http://www.roblox.com/asset/?id=12978095818';
ZIndex=20;
Parent=ap;
});

aq=y:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
AnchorPoint=Vector2.new(0.5,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(0,1,1,0);
ZIndex=21;
Parent=ap;
});
end;

y:CreateLabel{
Size=UDim2.new(1,-10,0,14);
Position=UDim2.fromOffset(5,5);
TextXAlignment=Enum.TextXAlignment.Left;
TextSize=14;
Text=ah.Title;
TextTruncate=Enum.TextTruncate.AtEnd;
TextWrapped=false;
ZIndex=16;
Parent=S;
};

local ar='Color';
local as={};
local at={};
local au={};

local function createPickerStyleButton(av,aw,ax,ay,az)
local aA={
Selected=false;
Hovering=false;
};

aA.Outer=y:Create('Frame',{
Active=true;
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
BorderSizePixel=1;
Position=ax;
Size=ay;
ZIndex=19;
Parent=aw;
});

aA.Inner=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
BorderSizePixel=1;
Size=UDim2.new(1,0,1,0);
ZIndex=20;
Parent=aA.Outer;
});

aA.Label=y:CreateLabel{
Size=UDim2.new(1,0,1,0);
Text=y:Translate(av);
TextSize=az or 14;
TextXAlignment=Enum.TextXAlignment.Center;
TextYAlignment=Enum.TextYAlignment.Center;
ZIndex=21;
Parent=aA.Inner;
};

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
};
Rotation=90;
Parent=aA.Inner;
});

y:AddToRegistry(aA.Outer,{BorderColor3='Black';});
y:AddToRegistry(aA.Inner,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

function aA.RefreshBorder(aB)
local aC=(aA.Selected or aA.Hovering)and'AccentColor'or'Black';
aA.Outer.BorderColor3=y[aC];

local aD=y.RegistryMap[aA.Outer];
if aD then
aD.Properties.BorderColor3=aC;
end;
end;

function aA.SetSelected(aB,aC)
aA.Selected=aC==true;
aA.Inner.BackgroundColor3=y.MainColor;
aA.Label.TextColor3=y.FontColor;

local aD=y.RegistryMap[aA.Inner];
if aD then
aD.Properties.BackgroundColor3='MainColor';
end;

local aE=y.RegistryMap[aA.Label];
if aE then
aE.Properties.TextColor3='FontColor';
end;

aA:RefreshBorder();
end;

aA.Outer.MouseEnter:Connect(function()
aA.Hovering=true;
aA:RefreshBorder();
end);

aA.Outer.MouseLeave:Connect(function()
aA.Hovering=false;
aA:RefreshBorder();
end);

return aA
end;

local av=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.fromOffset(4,24);
Size=UDim2.fromOffset(J-8,F);
ZIndex=18;
Parent=S;
});

local aw=((J-8)%2==0)and 4 or 5;
local ax=J-8-aw;
local ay=math.floor(ax/2);
local az=ax-ay;
local aA=createPickerStyleButton(
'Color',
av,
UDim2.fromOffset(0,0),
UDim2.fromOffset(ay,F),
14
);
local aB=createPickerStyleButton(
'Animation',
av,
UDim2.fromOffset(ay+aw,0),
UDim2.fromOffset(az,F),
14
);

local aC=y:Create('Frame',{
BackgroundTransparency=1;
BorderSizePixel=0;
Position=UDim2.fromOffset(0,K-1);
Size=UDim2.new(1,0,0,N-4);
Visible=false;
ZIndex=18;
Parent=S;
});

local aD={'Static','Rainbow','Fading','Flash'};
local aE=math.floor((J-8-aw)/2);

for aF,aG in ipairs(aD)do
local aH=aG;
local aI=(aF-1)%2;
local aJ=math.floor((aF-1)/2);
local aK=createPickerStyleButton(
aH,
aC,
UDim2.fromOffset(
M+(aI*(aE+aw)),
M+(aJ*(F+L))
),
UDim2.fromOffset(aE,F),
14
);
as[aH]=aK;

y:BindClick(aK.Outer,function()
ah:SetAnimationMode(aH,true);
end);
end;

local aF=M+((F+L)*2);

for aG=1,2 do
local aH=aG;
local aI=createPickerStyleButton(
'Color '..tostring(aH),
aC,
UDim2.fromOffset(
M+((aH-1)*(aE+aw)),
aF
),
UDim2.fromOffset(aE,F),
14
);
aI.Label.Position=UDim2.fromOffset(0,0);
aI.Label.Size=UDim2.new(1,0,1,0);

local aJ=y:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
BorderMode=Enum.BorderMode.Inset;
BorderSizePixel=1;
Position=UDim2.fromOffset(4,math.floor((F-12)/2));
Size=UDim2.fromOffset(12,12);
ZIndex=22;
Parent=aI.Inner;
});

y:Create('ImageLabel',{
BackgroundTransparency=1;
BorderSizePixel=0;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
Image='http://www.roblox.com/asset/?id=12977615774';
Visible=ag;
ZIndex=23;
Parent=aJ;
});

local aK=y:Create('Frame',{
BackgroundColor3=aH==1 and ah.Color1 or ah.Color2;
BackgroundTransparency=aH==1 and ah.Transparency1 or ah.Transparency2;
BorderSizePixel=0;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=24;
Parent=aJ;
});

at[aH]=aI;
au[aH]=aK;

y:BindClick(aI.Outer,function()
ah:SetEditingAnimationColor(aH);
end);
end;

local aG=y:Create('Frame',{
Active=true;
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(
M,
aF+F+L
);
Size=UDim2.new(1,-(M*2),0,G);
ZIndex=19;
Parent=aC;
});
y:AddToRegistry(aG,{BorderColor3='Black';});

local aH=y:Create('Frame',{
Active=true;
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=20;
Parent=aG;
});
y:AddToRegistry(aH,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});

local aI=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderColor3=y.AccentColorDark;
Size=UDim2.new(0,0,1,0);
ZIndex=21;
Parent=aH;
});
y:AddToRegistry(aI,{
BackgroundColor3='AccentColor';
BorderColor3='AccentColorDark';
});

local aJ=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Position=UDim2.new(1,0,0,0);
Size=UDim2.new(0,1,1,0);
ZIndex=22;
Parent=aI;
});
y:AddToRegistry(aJ,{BackgroundColor3='AccentColor';});

local aK=y:CreateLabel{
Active=false;
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,0);
Text=y:TranslateFormat('Speed: %.2fx',1);
TextSize=14;
ZIndex=23;
Parent=aH;
};

y:OnHighlight(aG,aG,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

local function setButtonSelected(aL,aM)
aL:SetSelected(aM);
end;

local function updateSpeedVisual()
local aL=math.max(aH.AbsoluteSize.X,1);
local aM=math.clamp((ah.AnimationSpeed-0.1)/4.9,0,1);
local aN=math.clamp(math.ceil(aM*aL),0,aL);
aI.Size=UDim2.new(0,aN,1,0);
aJ.Visible=not(aN==0 or aN==aL);
aK.Text=y:TranslateFormat('Speed: %.2fx',ah.AnimationSpeed);
end;

local function updateAnimationControls()
for aL,aM in pairs(as)do
setButtonSelected(aM,ah.AnimationMode==aL);
end;

for aL,aM in pairs(at)do
setButtonSelected(aM,ah.EditingAnimationColor==aL);
end;

au[1].BackgroundColor3=ah.Color1;
au[1].BackgroundTransparency=ag and ah.Transparency1 or 0;
au[2].BackgroundColor3=ah.Color2;
au[2].BackgroundTransparency=ag and ah.Transparency2 or 0;

updateSpeedVisual();

local aL=ar=='Animation';
aC.Visible=aL;
Q.Size=UDim2.fromOffset(
J,
K+(aL and N or 0)
);

setButtonSelected(aA,not aL);
setButtonSelected(aB,aL);

if Q.Visible then
updatePickerPosition();
end;
end;

aH:GetPropertyChangedSignal'AbsoluteSize':Connect(updateSpeedVisual);

y:BindClick(aA.Outer,function()
ah:SetPickerPage'Color';
end);

y:BindClick(aB.Outer,function()
ah:SetPickerPage'Animation';
end);


local aL={}
do
aL.Options={}
aL.Container=y:Create('Frame',{
BorderColor3=Color3.new(),
ZIndex=14,

Visible=false,
Parent=t
})

aL.Inner=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.fromScale(1,1);
ZIndex=15;
Parent=aL.Container;
});

y:Create('UIListLayout',{
Name='Layout',
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aL.Inner;
});

y:Create('UIPadding',{
Name='Padding',
PaddingLeft=UDim.new(0,4),
Parent=aL.Inner,
});

local function updateMenuPosition()
aL.Container.Position=y:ClampPopupPosition(
aL.Container,
(O.AbsolutePosition.X+O.AbsoluteSize.X)+4,
O.AbsolutePosition.Y+1
);
end

local function updateMenuSize()
local aM=60
for aN,aO in next,aL.Inner:GetChildren()do
if aO:IsA'TextLabel'then
aM=math.max(aM,aO.TextBounds.X)
end
end

aL.Container.Size=UDim2.fromOffset(
aM+8,
aL.Inner.Layout.AbsoluteContentSize.Y+4
)
end

local aM
aL.Container:GetPropertyChangedSignal'Visible':Connect(function()
if aL.Container.Visible then
updateMenuPosition();
if not aM then
aM=O:GetPropertyChangedSignal'AbsolutePosition':Connect(updateMenuPosition)
end
elseif aM then
aM:Disconnect()
aM=nil
end;
end)
aL.Inner.Layout:GetPropertyChangedSignal'AbsoluteContentSize':Connect(updateMenuSize)

task.spawn(updateMenuPosition)
task.spawn(updateMenuSize)

y:AddToRegistry(aL.Inner,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

function aL.Show(aN)
updateMenuPosition()
aN.Container.Visible=true
end

function aL.Hide(aN)
aN.Container.Visible=false
end

function aL.AddOption(aN,aO,aP)
if type(aP)~='function'then
aP=function()end
end

local aQ=y:CreateLabel{
Active=true;
Size=UDim2.new(1,0,0,15);
TextSize=13;
Text=y:Translate(aO);
ZIndex=16;
Parent=aN.Inner;
TextXAlignment=Enum.TextXAlignment.Left,
};

y:OnHighlight(aQ,aQ,
{TextColor3='AccentColor'},
{TextColor3='FontColor'}
);

y:BindClick(aQ,function()
aP()
end)
end

aL:AddOption('Copy color',function()
y.ColorClipboard=ah.Value
y:Notify(y:Translate'Copied color!',2)
end)

aL:AddOption('Paste color',function()
if not y.ColorClipboard then
return y:Notify(y:Translate'You have not copied a color!',2)
end
ah:SetEditorValueRGB(y.ColorClipboard)
y:AttemptSave();
end)


aL:AddOption('Copy HEX',function()
pcall(setclipboard,ah.Value:ToHex())
y:Notify(y:Translate'Copied hex code to clipboard!',2)
end)

aL:AddOption('Copy RGB',function()
pcall(setclipboard,table.concat({math.floor(ah.Value.R*255),math.floor(ah.Value.G*255),math.floor(ah.Value.B*255)},', '))
y:Notify(y:Translate'Copied RGB values to clipboard!',2)
end)

end

y:AddToRegistry(S,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});
y:AddToRegistry(T,{BackgroundColor3='AccentColor';});
y:AddToRegistry(V,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});

y:AddToRegistry(ak,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});
y:AddToRegistry(am.Frame,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});
y:AddToRegistry(an,{TextColor3='FontColor',});
y:AddToRegistry(al,{TextColor3='FontColor',});

local aM={};

for aN=0,1,0.1 do
table.insert(aM,ColorSequenceKeypoint.new(aN,Color3.fromHSV(aN,1,1)));
end;

y:Create('UIGradient',{
Color=ColorSequence.new(aM);
Rotation=90;
Parent=Z;
});

al.FocusLost:Connect(function(aN)
if aN then
local aO,aP=pcall(Color3.fromHex,al.Text)
if aO and typeof(aP)=='Color3'then
ah.Hue,ah.Sat,ah.Vib=Color3.toHSV(aP)
end
end

ah:Display()
y:AttemptSave();
end)

an.FocusLost:Connect(function(aN)
if aN then
local aO,aP,aQ=an.Text:match'(%d+),%s*(%d+),%s*(%d+)'
if aO and aP and aQ then
ah.Hue,ah.Sat,ah.Vib=Color3.toHSV(Color3.fromRGB(aO,aP,aQ))
end
end

ah:Display()
y:AttemptSave();
end)

local function resolveAnimationColor(aN,aO)
if typeof(aN)=='Color3'then
return aN
end;

if type(aN)=='string'then
local aP,aQ=pcall(Color3.fromHex,aN);
if aP and typeof(aQ)=='Color3'then
return aQ
end;
end;

return aO
end;

local function clampTransparency(aN,aO)
if not ag then
return 0
end;

return math.clamp(tonumber(aN)or aO or 0,0,1)
end;

function ah.GetEditorSlot(aN)
return ar=='Animation'and ah.EditingAnimationColor or 1
end;

function ah.UpdateEditorVisuals(aN)
local aO=Color3.fromHSV(ah.Hue,ah.Sat,ah.Vib);
W.BackgroundColor3=Color3.fromHSV(ah.Hue,1,1);

if ap then
ap.BackgroundColor3=aO;
aq.Position=UDim2.new(1-ah.EditorTransparency,0,0,0);
end;

X.Position=UDim2.new(ah.Sat,0,1-ah.Vib,0);
_.Position=UDim2.new(0,0,ah.Hue,0);
al.Text='#'..aO:ToHex();
an.Text=table.concat({
math.floor(aO.R*255),
math.floor(aO.G*255),
math.floor(aO.B*255)
},', ');
end;

function ah.LoadEditorFromSlot(aN)
local aO=ah:GetEditorSlot();
local aP=aO==2 and ah.Color2 or ah.Color1;
local aQ=aO==2 and ah.Transparency2 or ah.Transparency1;

ah.EditorTransparency=clampTransparency(aQ,0);
ah:SetHSVFromRGB(aP);
ah:UpdateEditorVisuals();
end;

function ah.GetAnimationOutput(aN,aO)
local aP=ah.AnimationMode;
local aQ=ah.Color1;
local aR=ah.Color2;
local aS=ah.Transparency1;
local aT=ah.Transparency2;

if aP=='Static'then
return aQ,aS
end;

local aU=(((aO or os.clock())*ah.AnimationSpeed)%1);
local aV=0.5-(math.cos(aU*math.pi*2)*0.5);

if aP=='Rainbow'then
local aW,aX,aY=Color3.toHSV(aQ);local
aZ, a_, a0=Color3.toHSV(aR);
local a1=math.max(0.65,aX+((a_-aX)*aV));
local a2=math.max(0.15,aY+((a0-aY)*aV));
local a3=Color3.fromHSV((aW+aU)%1,a1,a2);
return a3,aS+((aT-aS)*aV)
end;

if aP=='Flash'then
if aU<0.5 then
return aQ,aS
end;

return aR,aT
end;

return aQ:Lerp(aR,aV),aS+((aT-aS)*aV)
end;

function ah.ApplyOutput(aN,aO,aP,aQ)
ah.Value=aO;
ah.Transparency=clampTransparency(aP,0);

O.BackgroundColor3=Color3.new(0,0,0);
O.BackgroundTransparency=0;
O.BorderColor3=y:GetDarkerColor(ah.Value);
P.BackgroundColor3=ah.Value;
P.BackgroundTransparency=ah.Transparency;

if aQ~=false then
y:SafeCallback(ah.Callback,ah.Value,ah.Transparency);
y:SafeCallback(ah.Changed,ah.Value,ah.Transparency);
end;
end;

function ah.RefreshOutput(aN,aO,aP)
local aQ,aR=ah:GetAnimationOutput(aP);
ah:ApplyOutput(aQ,aR,aO);
end;

function ah.Display(aN)
local aO=Color3.fromHSV(ah.Hue,ah.Sat,ah.Vib);
local aP=ah:GetEditorSlot();

if aP==2 then
ah.Color2=aO;
ah.Transparency2=clampTransparency(ah.EditorTransparency,ah.Transparency2);
else
ah.Color1=aO;
ah.Transparency1=clampTransparency(ah.EditorTransparency,ah.Transparency1);
end;

ah:UpdateEditorVisuals();
ah:RefreshOutput(true);
updateAnimationControls();
end;

function ah.AnimationTick(aN,aO)
ah:RefreshOutput(true,aO);
end;

function ah.SetPickerPage(aN,aO)
ar=aO=='Animation'and'Animation'or'Color';
ah:LoadEditorFromSlot();
updateAnimationControls();
end;

function ah.SetEditingAnimationColor(aN,aO)
ah.EditingAnimationColor=aO==2 and 2 or 1;
ah:LoadEditorFromSlot();
updateAnimationControls();
end;

function ah.SetAnimationMode(aN,aO,aP)
if aO~='Static'and aO~='Rainbow'and aO~='Fading'and aO~='Flash'then
aO='Static';
end;

ah.AnimationMode=aO;
ah:RefreshOutput(true);
updateAnimationControls();

if aP then
y:AttemptSave();
end;
end;

function ah.SetAnimationSpeed(aN,aO,aP)
ah.AnimationSpeed=math.clamp(tonumber(aO)or 1,0.1,5);
ah:RefreshOutput(true);
updateAnimationControls();

if aP then
y:AttemptSave();
end;
end;

function ah.GetAnimationState(aN)
return{
Mode=ah.AnimationMode;
Speed=ah.AnimationSpeed;
Color1=ah.Color1;
Transparency1=ah.Transparency1;
Color2=ah.Color2;
Transparency2=ah.Transparency2;
}
end;

function ah.SetAnimationState(aN,aO)
aO=type(aO)=='table'and aO or{};

ah.Color1=resolveAnimationColor(aO.Color1 or aO.color1 or aO.Value or aO.value,ah.Color1);
ah.Color2=resolveAnimationColor(aO.Color2 or aO.color2,ah.Color2);
ah.Transparency1=clampTransparency(
aO.Transparency1 or aO.transparency1 or aO.Alpha1 or aO.alpha1 or aO.Transparency or aO.transparency,
ah.Transparency1
);
ah.Transparency2=clampTransparency(
aO.Transparency2 or aO.transparency2 or aO.Alpha2 or aO.alpha2,
ah.Transparency2
);
ah.AnimationSpeed=math.clamp(tonumber(aO.Speed or aO.speed)or ah.AnimationSpeed,0.1,5);

local aP=aO.Mode or aO.mode or'Static';
if aP~='Static'and aP~='Rainbow'and aP~='Fading'and aP~='Flash'then
aP='Static';
end;
ah.AnimationMode=aP;

ah:LoadEditorFromSlot();
ah:RefreshOutput(true);
updateAnimationControls();
end;

function ah.OnChanged(aN,aO)
ah.Changed=aO;
aO(ah.Value,ah.Transparency)
end;

function ah.Show(aN)
y:CloseOpenedFrames(Q);
updatePickerPosition();
Q.Visible=true;
y.OpenedFrames[Q]=function()
ah:Hide();
end;
end;

function ah.Hide(aN)
Q.Visible=false;
y.OpenedFrames[Q]=nil;
end;

function ah.SetValue(aN,aO,aP)
local aQ=Color3.fromHSV(aO[1],aO[2],aO[3]);
ah:SetValueRGB(aQ,aP);
end;

function ah.SetValueRGB(aN,aO,aP)
if typeof(aO)~='Color3'then return end;

ah.Color1=aO;
ah.Transparency1=clampTransparency(aP,0);

if ah:GetEditorSlot()==1 then
ah:LoadEditorFromSlot();
end;

ah:RefreshOutput(true);
updateAnimationControls();
end;

function ah.SetEditorValueRGB(aN,aO,aP)
if typeof(aO)~='Color3'then return end;

ah:SetHSVFromRGB(aO);
if aP~=nil then
ah.EditorTransparency=clampTransparency(aP,ah.EditorTransparency);
end;
ah:Display();
end;

W.InputBegan:Connect(function(aN)
if y:IsPrimaryInput(aN)then
repeat
local aO=W.AbsolutePosition.X;
local aP=aO+W.AbsoluteSize.X;
local aQ=y:GetInputPosition(aN);
local aR=math.clamp(aQ.X,aO,aP);

local aS=W.AbsolutePosition.Y;
local aT=aS+W.AbsoluteSize.Y;
local aU=math.clamp(aQ.Y,aS,aT);

ah.Sat=(aR-aO)/(aP-aO);
ah.Vib=1-((aU-aS)/(aT-aS));
ah:Display();

q:Wait();
until not y:IsInputActive(aN);

y:AttemptSave();
end;
end);

Z.InputBegan:Connect(function(aN)
if y:IsPrimaryInput(aN)then
repeat
local aO=Z.AbsolutePosition.Y;
local aP=aO+Z.AbsoluteSize.Y;
local aQ=y:GetInputPosition(aN);
local aR=math.clamp(aQ.Y,aO,aP);

ah.Hue=((aR-aO)/(aP-aO));
ah:Display();

q:Wait();
until not y:IsInputActive(aN);

y:AttemptSave();
end;
end);

y:BindClick(O,function(aN)
if not y:MouseIsOverOpenedFrame(aN)then
if Q.Visible then
ah:Hide()
else
aL:Hide()
ah:Show()
end;
end;
end);

O.InputBegan:Connect(function(aN)
if aN.UserInputType==Enum.UserInputType.MouseButton2 and not y:MouseIsOverOpenedFrame(aN)then
aL:Show()
ah:Hide()
end
end);

if ap then
ap.InputBegan:Connect(function(aN)
if y:IsPrimaryInput(aN)then
repeat
local aO=ap.AbsolutePosition.X;
local aP=aO+ap.AbsoluteSize.X;
local aQ=y:GetInputPosition(aN);
local aR=math.clamp(aQ.X,aO,aP);

ah.EditorTransparency=1-((aR-aO)/(aP-aO));

ah:Display();

q:Wait();
until not y:IsInputActive(aN);

y:AttemptSave();
end;
end);
end;

aH.InputBegan:Connect(function(aN)
if y:IsPrimaryInput(aN)then
repeat
local aO=aH.AbsolutePosition.X;
local aP=aO+aH.AbsoluteSize.X;
local aQ=y:GetInputPosition(aN);
local aR=math.clamp(aQ.X,aO,aP);
local aS=(aR-aO)/math.max(aP-aO,1);
local aT=0.1+(aS*4.9);
aT=math.floor((aT*100)+0.5)/100;

ah:SetAnimationSpeed(aT,false);
q:Wait();
until not y:IsInputActive(aN);

y:AttemptSave();
end;
end);

y:GiveSignal(h.InputBegan:Connect(function(aN)
if y:IsPrimaryInput(aN)then
local aO,aP=Q.AbsolutePosition,Q.AbsoluteSize;
local aQ=y:GetInputPosition(aN);

if(aQ.X<aO.X or aQ.X>aO.X+aP.X
or aQ.Y<(aO.Y-20-1)or aQ.Y>aO.Y+aP.Y)
and not y:IsMouseOverFrame(O,aN)then

ah:Hide();
end;

if not y:IsMouseOverFrame(aL.Container,aN)then
aL:Hide()
end
end;

if aN.UserInputType==Enum.UserInputType.MouseButton2 and aL.Container.Visible then
if not y:IsMouseOverFrame(aL.Container,aN)and not y:IsMouseOverFrame(O,aN)then
aL:Hide()
end
end
end))

ah.DisplayFrame=O;
ah:LoadEditorFromSlot();
ah:RefreshOutput(true);
updateAnimationControls();
y.AnimatedColorPickers[ah]=true;

x[ad]=ah;

return ac
end;

function ab.AddKeyPicker(ac,ad,ae)
local af=ac;
local ag=ac.TextLabel;local ah=
ac.Container;

assert(ae.Default,'AddKeyPicker: Missing default value.');

local ai=y:Translate(ae.Text);

local aj={
Value=ae.Default;
Toggled=false;
Mode=ae.Mode or'Toggle';
Type='KeyPicker';
Callback=ae.Callback or function(aj)end;
ChangedCallback=ae.ChangedCallback or function(aj)end;

SyncToggleState=ae.SyncToggleState or false;
};

if aj.SyncToggleState then
ae.Modes={'Toggle'}
ae.Mode='Toggle'
end

local ak=y:Create('Frame',{
Active=true;
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=y.IsMobile and UDim2.new(0,38,0,20)or UDim2.new(0,28,0,15);
LayoutOrder=30;
ZIndex=10;
Parent=ag;
});

local al=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=11;
Parent=ak;
});

y:AddToRegistry(al,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

local am=y:CreateLabel{
Size=UDim2.new(1,0,1,0);
TextSize=13;
Text=ae.Default;
TextWrapped=true;
ZIndex=12;
Parent=al;
};

local an=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.fromOffset(ag.AbsolutePosition.X+ag.AbsoluteSize.X+4,ag.AbsolutePosition.Y+1);
Size=UDim2.new(0,60,0,47);
Visible=false;
ZIndex=14;
Parent=t;
});

local function updateModeSelectPosition()
an.Position=y:ClampPopupPosition(
an,
ag.AbsolutePosition.X+ag.AbsoluteSize.X+4,
ag.AbsolutePosition.Y+1
);
end;

local ao;
an:GetPropertyChangedSignal'Visible':Connect(function()
if an.Visible then
updateModeSelectPosition();
if not ao then
ao=ag:GetPropertyChangedSignal'AbsolutePosition':Connect(updateModeSelectPosition);
end;
elseif ao then
ao:Disconnect();
ao=nil;
end;
end);

local ap=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=15;
Parent=an;
});

y:AddToRegistry(ap,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ap;
});

local aq=y:CreateLabel({
TextXAlignment=Enum.TextXAlignment.Left;
Size=UDim2.new(1,0,0,18);
TextSize=13;
Visible=false;
ZIndex=110;
Parent=y.KeybindContainer;
},true);

local ar=ae.Modes or{'Always','Toggle','Hold'};
local as={};

for at,au in next,ar do
local av={};

local aw=y:CreateLabel{
Active=true;
Size=UDim2.new(1,0,0,15);
TextSize=13;
Text=y:Translate(au);
ZIndex=16;
Parent=ap;
};

function av.Select(ax)
for ay,az in next,as do
az:Deselect();
end;

aj.Mode=au;

aw.TextColor3=y.AccentColor;
y.RegistryMap[aw].Properties.TextColor3='AccentColor';

an.Visible=false;
if aj.MobileButton then aj.MobileButton:Update();end;
end;

function av.Deselect(ax)
aj.Mode=nil;

aw.TextColor3=y.FontColor;
y.RegistryMap[aw].Properties.TextColor3='FontColor';
end;

y:BindClick(aw,function()
av:Select();
y:AttemptSave();
end);

if au==aj.Mode then
av:Select();
end;

as[au]=av;
end;


local at=60;
for au,av in next,ar do
at=math.max(at,y:GetTextBounds(y:Translate(av,true),y.Font,13)+8);
end;
an.Size=UDim2.new(0,at,0,47);

function aj.GetDisplayState(au)
return af.Type=='Toggle'and af.Value or aj:GetState()
end;

function aj.Update(au)
if ae.NoUI then
return
end;

local av=aj:GetDisplayState();

local aw=y.IsMobile and aj.MobileButton and y:Translate'Touch'or aj.Value;
am.Text=aw;
aq.Text=string.format('[%s] %s (%s)',aw,ai,y:Translate(aj.Mode,true));

aq.Visible=av;
aq.TextColor3=av and y.AccentColor or y.FontColor;

y.RegistryMap[aq].Properties.TextColor3=av and'AccentColor'or'FontColor';
if y.RefreshKeybindFrame then y:RefreshKeybindFrame();end;
if aj.MobileButton then aj.MobileButton:Update();end;
end;

function aj.SetMode(au,av,aw)
local ax=as[av];
if not ax then return false end;

ax:Select();
aj:Update();
if aw then y:AttemptSave();end;
return true
end;

function aj.GetState(au)
if aj.Mode=='Always'then
return true
elseif aj.Mode=='Hold'then
if aj.Value=='None'then
return false
end

local av=aj.Value;

if av=='MB1'or av=='MB2'then
return av=='MB1'and h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
or av=='MB2'and h:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
else
return h:IsKeyDown(Enum.KeyCode[aj.Value])
end;
else
return aj.Toggled
end;
end;

function aj.SetValue(au,av)
local aw,ax=av[1],av[2];
am.Text=aw;
aj.Value=aw;
if not aj:SetMode(ax)then
aj:SetMode'Toggle';
end;
aj:Update();
end;

function aj.OnClick(au,av)
aj.Clicked=av
end

function aj.OnChanged(au,av)
aj.Changed=av
av(aj.Value)
end

if af.Addons then
table.insert(af.Addons,aj)
end

function aj.DoClick(au)
if af.Type=='Toggle'and aj.SyncToggleState then
af:SetValue(not af.Value)
end

y:SafeCallback(aj.Callback,aj.Toggled)
y:SafeCallback(aj.Clicked,aj.Toggled)
end

local au=false;

y:BindClick(ak,function(av)
if y.IsMobile and av.UserInputType==Enum.UserInputType.Touch then
updateModeSelectPosition();
an.Visible=not an.Visible;
return
end;

if av.UserInputType==Enum.UserInputType.MouseButton1 and not y:MouseIsOverOpenedFrame(av)then
au=true;

am.Text='';

local aw;
local ax='';

task.spawn(function()
while(not aw)do
if ax=='...'then
ax='';
end;

ax=ax..'.';
am.Text=ax;

wait(0.4);
end;
end);

wait(0.2);

local ay;
ay=h.InputBegan:Connect(function(az)
local aA;

if az.UserInputType==Enum.UserInputType.Keyboard then
aA=az.KeyCode.Name;
elseif az.UserInputType==Enum.UserInputType.MouseButton1 then
aA='MB1';
elseif az.UserInputType==Enum.UserInputType.MouseButton2 then
aA='MB2';
end;

if not aA then return end;

aw=true;
au=false;

am.Text=aA;
aj.Value=aA;

y:SafeCallback(aj.ChangedCallback,az.KeyCode or az.UserInputType)
y:SafeCallback(aj.Changed,az.KeyCode or az.UserInputType)

y:AttemptSave();

ay:Disconnect();
end);
end;
end);

ak.InputBegan:Connect(function(av)
if av.UserInputType==Enum.UserInputType.MouseButton2 and not y:MouseIsOverOpenedFrame(av)then
updateModeSelectPosition();
an.Visible=true;
end;
end);

y:GiveSignal(h.InputBegan:Connect(function(av)
if(not au)then
if aj.Mode=='Toggle'then
local aw=aj.Value;

if aw=='MB1'or aw=='MB2'then
if aw=='MB1'and av.UserInputType==Enum.UserInputType.MouseButton1
or aw=='MB2'and av.UserInputType==Enum.UserInputType.MouseButton2 then
aj.Toggled=not aj.Toggled
aj:DoClick()
end;
elseif av.UserInputType==Enum.UserInputType.Keyboard then
if av.KeyCode.Name==aw then
aj.Toggled=not aj.Toggled;
aj:DoClick()
end;
end;
elseif aj.Mode=='Hold'then
local aw=aj.Value;
local ax=(aw=='MB1'and av.UserInputType==Enum.UserInputType.MouseButton1)
or(aw=='MB2'and av.UserInputType==Enum.UserInputType.MouseButton2)
or(av.UserInputType==Enum.UserInputType.Keyboard and av.KeyCode.Name==aw);

if ax and not aj.Toggled then
aj.Toggled=true;
aj:DoClick();
end;
end;

aj:Update();
end;

if y:IsPrimaryInput(av)then
local aw,ax=an.AbsolutePosition,an.AbsoluteSize;
local ay=y:GetInputPosition(av);

if(ay.X<aw.X or ay.X>aw.X+ax.X
or ay.Y<(aw.Y-20-1)or ay.Y>aw.Y+ax.Y)
and not y:IsMouseOverFrame(ak,av)then

an.Visible=false;
end;
end;
end))

y:GiveSignal(h.InputEnded:Connect(function(av)
if(not au)then
if aj.Mode=='Hold'and aj.Toggled then
local aw=aj.Value;
local ax=(aw=='MB1'and av.UserInputType==Enum.UserInputType.MouseButton1)
or(aw=='MB2'and av.UserInputType==Enum.UserInputType.MouseButton2)
or(av.UserInputType==Enum.UserInputType.Keyboard and av.KeyCode.Name==aw);

if ax then
aj.Toggled=false;
aj:DoClick();
end;
end;

aj:Update();
end;
end))

aj.MobileButton=y:CreateMobileBindButton(ad,aj,ae);
aj:Update();

x[ad]=aj;

return ac
end;

aa.__index=ab;
aa.__namecall=function(ac,ad,...)
return ab[ad](...)
end;
end;

local ab={};

do
local ac={};

function ac.AddBlank(ad,ae)
local af=ad;
local ag=af.Container;

y:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,0,ae);
ZIndex=1;
Parent=ag;
});
end;

function ac.AddLabel(ad,ae,af)
ae=y:Translate(ae);

local ag={};

local ah=ad;
local ai=ah.Container;

local aj=y:CreateLabel{
Size=UDim2.new(1,-4,0,y.IsMobile and 22 or 15);
TextSize=14;
Text=ae;
TextWrapped=af or false,
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=ai;
};

if af then
local ak=select(2,y:GetTextBounds(ae,y.Font,14,Vector2.new(aj.AbsoluteSize.X,math.huge)))
aj.Size=UDim2.new(1,-4,0,ak)
else
y:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Right;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aj;
});
end

ag.TextLabel=aj;
ag.Container=ai;

function ag.SetText(ak,al)
al=y:Translate(al,true)
aj.Text=al

if af then
local am=select(2,y:GetTextBounds(al,y.Font,14,Vector2.new(aj.AbsoluteSize.X,math.huge)))
aj.Size=UDim2.new(1,-4,0,am)
end

ah:Resize();
end

if(not af)then
setmetatable(ag,aa);
end

ah:AddBlank(5);
ah:Resize();

return ag
end;

function ac.AddButton(ad,...)
local ae={};
local function processButtonParams(af,ag,...)
local ah=select(1,...)
if type(ah)=='table'then
ag.Text=y:Translate(ah.Text)
ag.Func=ah.Func
ag.DoubleClick=ah.DoubleClick
ag.Tooltip=ah.Tooltip
else
ag.Text=y:Translate((select(1,...)))
ag.Func=select(2,...)
end

assert(type(ag.Func)=='function','AddButton: `Func` callback is missing.');
end

processButtonParams('Button',ae,...)

local af=ad;
local ag=af.Container;

local function createBaseButton(ah)
local ai=y:Create('Frame',{
Active=true;
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,-4,0,y.IsMobile and y.MobileControlHeight or 24);
ZIndex=5;
});
local aj=Instance.new('UICorner',ai)
aj.CornerRadius=UDim.new(0,6)

local ak=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,-2,1,-2);
Position=UDim2.fromOffset(1,1);
ZIndex=6;
Parent=ai;
});
local al=Instance.new('UICorner',ak)
al.CornerRadius=UDim.new(0,5)

local am=y:CreateLabel{
Size=UDim2.new(1,0,1,0);
TextSize=14;
Text=ah.Text;
ZIndex=7;
Parent=ak;
};

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
};
Rotation=90;
Parent=ak;
});

y:AddToRegistry(ai,{
BorderColor3='Black';
});

y:AddToRegistry(ak,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

y:OnHighlight(ai,ai,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

return ai,ak,am
end

local function initEvents(ah)
local function validateClick(ai)
if y:MouseIsOverOpenedFrame(ai)then
return false
end

if not y:IsPrimaryInput(ai)then
return false
end

return true
end

local ai=0
local function resetConfirmation()
y:RemoveFromRegistry(ah.Label)
y:AddToRegistry(ah.Label,{TextColor3='FontColor'})
ah.Label.TextColor3=y.FontColor
ah.Label.Text=ah.Text
ah.Locked=false
end

y:BindClick(ah.Outer,function(aj)
if not validateClick(aj)then return end

if ah.DoubleClick then
if ah.Locked then
ai+=1
resetConfirmation()
y:SafeCallback(ah.Func)
return
end

y:RemoveFromRegistry(ah.Label)
y:AddToRegistry(ah.Label,{TextColor3='AccentColor'})
ah.Label.TextColor3=y.AccentColor
ah.Label.Text=y:Translate'Are you sure?'
ah.Locked=true

ai+=1
local ak=ai
task.delay(0.5,function()
if ah.Locked and ai==ak then
resetConfirmation()
end
end)

return
end

y:SafeCallback(ah.Func);
end)
end

ae.Outer,ae.Inner,ae.Label=createBaseButton(ae)
ae.Outer:SetAttribute("SearchText",string.lower(ae.Text))
ae.Outer.Parent=ag

initEvents(ae)

function ae.AddTooltip(ah,ai)
if type(ai)=='string'then
y:AddToolTip(ai,ah.Outer)
end
return ah
end


function ae.AddButton(ah,...)
local ai={}

processButtonParams('SubButton',ai,...)

ah.Outer.Size=UDim2.new(0.5,-2,0,20)

ai.Outer,ai.Inner,ai.Label=createBaseButton(ai)

ai.Outer.Position=UDim2.new(1,3,0,0)
ai.Outer.Size=UDim2.fromOffset(ah.Outer.AbsoluteSize.X-2,ah.Outer.AbsoluteSize.Y)
ai.Outer.Parent=ah.Outer

function ai.AddTooltip(aj,ak)
if type(ak)=='string'then
y:AddToolTip(ak,aj.Outer)
end
return ai
end

if type(ai.Tooltip)=='string'then
ai:AddTooltip(ai.Tooltip)
end

initEvents(ai)
return ai
end

if type(ae.Tooltip)=='string'then
ae:AddTooltip(ae.Tooltip)
end

af:AddBlank(5);
af:Resize();

return ae
end;

function ac.AddDivider(ad)
local ae=ad;
local af=ad.Container





ae:AddBlank(2);
local ag=y:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,5);
ZIndex=5;
Parent=af;
});

local ah=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ag;
});

y:AddToRegistry(ag,{
BorderColor3='Black';
});

y:AddToRegistry(ah,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

ae:AddBlank(9);
ae:Resize();
end

function ac.AddInput(ad,ae,af)
assert(af.Text,'AddInput: Missing `Text` string.')
af.Text=y:Translate(af.Text);

local ag={
Value=af.Default or'';
Numeric=af.Numeric or false;
Finished=af.Finished or false;
Type='Input';
Callback=af.Callback or function(ag)end;
};

local ah=ad;
local ai=ah.Container;

local aj=y:CreateLabel{
Size=UDim2.new(1,0,0,15);
TextSize=14;
Text=af.Text;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=ai;
};
aj:SetAttribute("SearchText",string.lower(af.Text));

ah:AddBlank(1);

local ak=y:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-4,0,20);
ZIndex=5;
Parent=ai;
});
ak:SetAttribute("SearchText",string.lower(af.Text));

local al=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=ak;
});

y:AddToRegistry(al,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

y:OnHighlight(ak,ak,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

if type(af.Tooltip)=='string'then
y:AddToolTip(af.Tooltip,ak)
end

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
};
Rotation=90;
Parent=al;
});

local am=y:Create('Frame',{
BackgroundTransparency=1;
ClipsDescendants=true;

Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);

ZIndex=7;
Parent=al;
})

local an=y:Create('TextBox',{
BackgroundTransparency=1;

Position=UDim2.fromOffset(0,0),
Size=UDim2.fromScale(1,1),

Font=y.Font;
PlaceholderColor3=Color3.fromRGB(190,190,190);
PlaceholderText=y:Translate(af.Placeholder or'');

Text=af.Default or'';
TextColor3=y.FontColor;
TextSize=14;
TextStrokeTransparency=0;
TextXAlignment=Enum.TextXAlignment.Left;

ZIndex=7;
Parent=am;
});

y:ApplyTextStroke(an);

function ag.SetValue(ao,ap)
if af.MaxLength and#ap>af.MaxLength then
ap=ap:sub(1,af.MaxLength);
end;

if ag.Numeric then
if(not tonumber(ap))and ap:len()>0 then
ap=ag.Value
end
end

ag.Value=ap;


if an.Text~=ap then
an.Text=ap;
end;

y:SafeCallback(ag.Callback,ag.Value);
y:SafeCallback(ag.Changed,ag.Value);
end;

if ag.Finished then
an.FocusLost:Connect(function(ao)
if not ao then return end

ag:SetValue(an.Text);
y:AttemptSave();
end)
else
an:GetPropertyChangedSignal'Text':Connect(function()
ag:SetValue(an.Text);
y:AttemptSave();
end);
end


local function update()
local ao=2
local ap=am.AbsoluteSize.X

if not an:IsFocused()or an.TextBounds.X<=ap-2*ao then

an.Position=UDim2.new(0,ao,0,0)
else

local aq=an.CursorPosition
if aq~=-1 then

local ar=string.sub(an.Text,1,aq-1)
local as=i:GetTextSize(ar,an.TextSize,an.Font,Vector2.new(math.huge,math.huge)).X


local at=an.Position.X.Offset+as


if at<ao then
an.Position=UDim2.fromOffset(ao-as,0)
elseif at>ap-ao-1 then
an.Position=UDim2.fromOffset(ap-as-ao-1,0)
end
end
end
end

task.spawn(update)

an:GetPropertyChangedSignal'Text':Connect(update)
an:GetPropertyChangedSignal'CursorPosition':Connect(update)
an.FocusLost:Connect(update)
an.Focused:Connect(update)

y:AddToRegistry(an,{
TextColor3='FontColor';
});

function ag.OnChanged(ao,ap)
ag.Changed=ap;
ap(ag.Value);
end;

ah:AddBlank(5);
ah:Resize();

ag.UIElement=ak;
ag.SearchText=string.lower(af.Text);
x[ae]=ag;

return ag
end;

function ac.AddToggle(ad,ae,af)
assert(af.Text,'AddInput: Missing `Text` string.')
af.Text=y:Translate(af.Text);

local ag={
Value=af.Default or false;
Type='Toggle';

Callback=af.Callback or function(ag)end;
Addons={},
Risky=af.Risky,
Warn=af.Warn,
};

local ah=ad;
local aj=ah.Container;
local ak=y.IsMobile and 20 or 13;

local al=y:Create('Frame',{
BackgroundColor3=Color3.fromRGB(42,21,21);
BorderSizePixel=0;
Size=UDim2.new(0,ak,0,ak);
ZIndex=5;
Parent=aj;
});
local am=Instance.new('UICorner',al)
am.CornerRadius=UDim.new(1,0)

y:AddToRegistry(al,{
BorderColor3='Black';
});

local an=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=al;
});
local ao=Instance.new('UICorner',an)
ao.CornerRadius=UDim.new(1,0)

y:AddToRegistry(an,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

local ap=y:CreateLabel{
Size=UDim2.new(0,math.max(aj.AbsoluteSize.X-ak-10,0),1,0);
Position=UDim2.new(1,6,0,0);
TextSize=14;
Text=af.Text;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=9;
Parent=an;
};

y:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Right;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=ap;
});

local aq=y:Create('Frame',{
Active=true;
BackgroundTransparency=1;
Size=UDim2.new(0,math.max(aj.AbsoluteSize.X,ak),1,0);
ZIndex=8;
Parent=al;
});

local function updateToggleLayout()
ap.Size=UDim2.new(0,math.max(aj.AbsoluteSize.X-ak-10,0),1,0);
aq.Size=UDim2.new(0,math.max(aj.AbsoluteSize.X,ak),1,0);
end;

aj:GetPropertyChangedSignal'AbsoluteSize':Connect(updateToggleLayout);
task.defer(updateToggleLayout);

y:OnHighlight(aq,al,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

function ag.UpdateColors(ar)
ag:Display();
end;

if type(af.Tooltip)=='string'then
y:AddToolTip(af.Tooltip,aq)
end

function ag.Display(ar)
local as=ag.Value and y.AccentColor or y.MainColor;
local at=ag.Value and y.AccentColorDark or y.OutlineColor;


game:GetService"TweenService":Create(
an,
TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
{BackgroundColor3=as,BorderColor3=at}
):Play()

y.RegistryMap[an].Properties.BackgroundColor3=ag.Value and'AccentColor'or'MainColor';
y.RegistryMap[an].Properties.BorderColor3=ag.Value and'AccentColorDark'or'OutlineColor';
end;

function ag.OnChanged(ar,as)
ag.Changed=as;
as(ag.Value);
end;

function ag.SetValue(ar,as)
as=(not not as);

ag.Value=as;
ag:Display();

for at,au in next,ag.Addons do
if au.Type=='KeyPicker'then
if au.SyncToggleState then au.Toggled=as end
au:Update()
end
end

y:SafeCallback(ag.Callback,ag.Value);
y:SafeCallback(ag.Changed,ag.Value);
y:UpdateDependencyBoxes();
end;

y:BindClick(aq,function(ar)
if not y:MouseIsOverOpenedFrame(ar)then
ag:SetValue(not ag.Value)
y:AttemptSave();
end;
end);

if ag.Risky then
y:RemoveFromRegistry(ap)
ap.TextColor3=y.RiskColor
y:AddToRegistry(ap,{TextColor3='RiskColor'})
elseif ag.Warn then
y:RemoveFromRegistry(ap)
ap.TextColor3=y.WarnColor
y:AddToRegistry(ap,{TextColor3='WarnColor'})
end

ag:Display();
ah:AddBlank(af.BlankSize or 7);
ah:Resize();

ag.TextLabel=ap;
ag.Container=aj;
al:SetAttribute("SearchText",string.lower(af.Text));
setmetatable(ag,aa);

w[ae]=ag;

y:UpdateDependencyBoxes();

return ag
end;

function ac.AddSlider(ad,ae,af)
assert(af.Default,'AddSlider: Missing default value.');
assert(af.Text,'AddSlider: Missing slider text.');
assert(af.Min,'AddSlider: Missing minimum value.');
assert(af.Max,'AddSlider: Missing maximum value.');
assert(af.Rounding,'AddSlider: Missing rounding value.');
af.Text=y:Translate(af.Text);
af.Suffix=y:Translate(af.Suffix);

local ag={
Value=af.Default;
Min=af.Min;
Max=af.Max;
Rounding=af.Rounding;
MaxSize=1;
Type='Slider';
Callback=af.Callback or function(ag)end;
};

local ah=ad;
local aj=ah.Container;
local ak={};

for al,am in next,aj:GetChildren()do
ak[am]=true;
end;

if not af.Compact then
y:CreateLabel{
Size=UDim2.new(1,0,0,10);
TextSize=14;
Text=af.Text;
TextXAlignment=Enum.TextXAlignment.Left;
TextYAlignment=Enum.TextYAlignment.Bottom;
ZIndex=5;
Parent=aj;
};

ah:AddBlank(3);
end

local al=y:Create('Frame',{
BackgroundColor3=Color3.fromRGB(42,21,21);
BorderSizePixel=0;
Size=UDim2.new(1,-4,0,y.IsMobile and 22 or 8);
ZIndex=5;
Parent=aj;
});
local am=Instance.new('UICorner',al)
am.CornerRadius=UDim.new(1,0)

y:AddToRegistry(al,{
BorderColor3='Black';
});

local an=y:Create('Frame',{
Active=true;
BackgroundColor3=Color3.fromRGB(42,21,21);
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=al;
});
local ao=Instance.new('UICorner',an)
ao.CornerRadius=UDim.new(1,0)

y:AddToRegistry(an,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

local ap=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(0,0,1,0);
ZIndex=7;
Parent=an;
});
local aq=Instance.new('UICorner',ap)
aq.CornerRadius=UDim.new(1,0)

y:AddToRegistry(ap,{
BackgroundColor3='AccentColor';
BorderColor3='AccentColorDark';
});

local ar=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Position=UDim2.new(1,0,0,0);
Size=UDim2.new(0,1,1,0);
ZIndex=8;
Parent=ap;
});

y:AddToRegistry(ar,{
BackgroundColor3='AccentColor';
});

local as=y:CreateLabel{
Size=UDim2.new(1,0,1,0);
TextSize=14;
Text='Infinite';
ZIndex=9;
Parent=an;
};
y:ApplyTextStroke(as);


local at=y:Create('TextBox',{
BackgroundColor3=y.BackgroundColor,
Size=UDim2.new(1,0,1,0),
ZIndex=10,
Visible=false,
Font=y.Font,
TextSize=14,
TextColor3=y.AccentColor,
Text="",
Parent=an
})

an.InputBegan:Connect(function(au)
if au.UserInputType==Enum.UserInputType.MouseButton2 then
at.Visible=true
at.Text=tostring(ag.Value)
at:CaptureFocus()
end
end)

at.FocusLost:Connect(function()
at.Visible=false
local au=tonumber(at.Text)
if au then
ag:SetValue(au)
end
end)

y:OnHighlight(al,al,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

if type(af.Tooltip)=='string'then
y:AddToolTip(af.Tooltip,al)
end

function ag.UpdateColors(au)
ap.BackgroundColor3=y.AccentColor;
ap.BorderColor3=y.AccentColorDark;
end;

function ag.GetMaxSize(au)
ag.MaxSize=math.max(an.AbsoluteSize.X,1);
return ag.MaxSize
end;

function ag.Display(au)
local av=af.Suffix or'';

if af.Compact then
as.Text=af.Text..': '..tostring(ag.Value)..av
elseif af.HideMax then
as.Text=tostring(ag.Value)..av
else
as.Text=tostring(ag.Value)..av.." / "..tostring(ag.Max)..av;
end

local aw=ag:GetMaxSize();
local ax=math.clamp(math.ceil(y:MapValue(ag.Value,ag.Min,ag.Max,0,aw)),0,aw);
ap.Size=UDim2.new(0,ax,1,0);

ar.Visible=not(ax==aw or ax==0);
end;

function ag.OnChanged(au,av)
ag.Changed=av;
av(ag.Value);
end;

local function round(au)
if ag.Rounding==0 then
return math.floor(au)
end;


return tonumber(string.format('%.'..ag.Rounding..'f',au))
end;

function ag.GetValueFromXOffset(au,av)
return round(y:MapValue(av,0,ag:GetMaxSize(),ag.Min,ag.Max))
end;

function ag.SetValue(au,av)
local aw=tonumber(av);

if(not aw)then
return
end;

aw=math.clamp(aw,ag.Min,ag.Max);

ag.Value=aw;
ag:Display();

y:SafeCallback(ag.Callback,ag.Value);
y:SafeCallback(ag.Changed,ag.Value);
end;

local au={};
local function updateSliderFromInput(av)
local aw=y:GetInputPosition(av);
local ax=math.clamp(aw.X-an.AbsolutePosition.X,0,ag:GetMaxSize());
local ay=ag:GetValueFromXOffset(ax);
local az=ag.Value;
ag.Value=ay;
ag:Display();

if ay~=az then
y:SafeCallback(ag.Callback,ag.Value);
y:SafeCallback(ag.Changed,ag.Value);
end;
end;
an.InputBegan:Connect(function(av)
if not y:IsPrimaryInput(av)or y:MouseIsOverOpenedFrame(av)then return end;
if not y:ClaimPointer(au,av)then return end;

if av.UserInputType==Enum.UserInputType.Touch then
local aw=y:GetInputPosition(av);
local ax;

while y:IsInputActive(av)do
local ay=y:GetInputPosition(av)-aw;
if ay.Magnitude>=y.TouchMoveThreshold then
ax=math.abs(ay.X)>=math.abs(ay.Y)and'Slider'or'Scroll';
break
end;
q:Wait();
end;

if ax=='Scroll'then
y:ReleasePointer(au,av);
return
elseif not y:IsInputActive(av)then
updateSliderFromInput(av);
y:AttemptSave();
y:ReleasePointer(au,av);
return
end;
end;

repeat
updateSliderFromInput(av);
q:Wait();
until not y:IsInputActive(av);

y:AttemptSave();
y:ReleasePointer(au,av);
end);

an:GetPropertyChangedSignal'AbsoluteSize':Connect(function()
ag:Display();
end);

ag:Display();
ah:AddBlank(af.BlankSize or 6);
ah:Resize();

ag.Elements={};
for av,aw in next,aj:GetChildren()do
if not ak[aw]and aw:IsA'GuiObject'then
table.insert(ag.Elements,aw);
aw:SetAttribute("SearchText",string.lower(af.Text));
end;
end;

function ag.SetVisibility(av,aw)
aw=not not aw;
for ax,ay in next,ag.Elements do
ay.Visible=aw;
end;
ah:Resize();
end;

x[ae]=ag;

return ag
end;

function y.ActivateMobileDropdownScroll(ad,ae,af)
if not y.IsMobile then return end;

y.ActiveMobileDropdownScroll={
ListOuter=ae;
Scrolling=af;
Input=nil;
Start=nil;
CanvasStart=nil;
Velocity=0;
LastCanvasY=af.CanvasPosition.Y;
LastTime=0;
};
end;

function y.DeactivateMobileDropdownScroll(ad,ae)
local af=y.ActiveMobileDropdownScroll;
if af and(ae==nil or af.ListOuter==ae)then
y.ActiveMobileDropdownScroll=nil;
end;
end;

if y.IsMobile and not y.MobileDropdownScrollInitialized then
y.MobileDropdownScrollInitialized=true;

y:GiveSignal(h.InputBegan:Connect(function(ad)
local ae=y.ActiveMobileDropdownScroll;
if not ae
or ad.UserInputType~=Enum.UserInputType.Touch
or not ae.ListOuter.Visible
or not y:IsMouseOverFrame(ae.Scrolling,ad)then
return
end;

ae.Input=ad;
ae.Start=y:GetInputPosition(ad);
ae.CanvasStart=ae.Scrolling.CanvasPosition;
ae.Velocity=0;
ae.LastCanvasY=ae.Scrolling.CanvasPosition.Y;
ae.LastTime=os.clock();
end));

y:GiveSignal(h.InputEnded:Connect(function(ad)
local ae=y.ActiveMobileDropdownScroll;
if ae and y:IsSameInput(ad,ae.Input)then
ae.Input=nil;
end;
end));

y:GiveSignal(q:Connect(function()
local ad=y.ActiveMobileDropdownScroll;
if not ad then return end;
if not ad.ListOuter.Visible or not ad.Scrolling.Parent then
y.ActiveMobileDropdownScroll=nil;
return
end;
if not ad.Input and math.abs(ad.Velocity)<=2 then
ad.Velocity=0;
return
end;

local ae=ad.Scrolling;
local af=math.max(0,ae.CanvasSize.Y.Offset-ae.AbsoluteSize.Y);
local ag=os.clock();
local ah=math.clamp(ag-(ad.LastTime>0 and ad.LastTime or ag),4.166666666666667E-3,0.05);

if ad.Input and y:IsInputActive(ad.Input)then
local aj=y:GetInputPosition(ad.Input);
local ak=aj.Y-ad.Start.Y;
local al=math.clamp(ad.CanvasStart.Y-ak*1.15,0,af);
ad.Velocity=(al-ad.LastCanvasY)/ah;
ad.LastCanvasY=al;
ad.LastTime=ag;
ae.CanvasPosition=Vector2.new(0,al);
else
ad.Input=nil;
local aj=ae.CanvasPosition.Y;
local ak=math.clamp(aj+ad.Velocity*ah,0,af);
ae.CanvasPosition=Vector2.new(0,ak);
ad.LastCanvasY=ak;
ad.LastTime=ag;
if ak==0 or ak==af then
ad.Velocity=0;
else
ad.Velocity=ad.Velocity*math.exp(-9*ah);
end;
end;
end));
end;

function ac.AddDropdown(ad,ae,af)
if af.SpecialType=='Player'then
af.Values=getPlayersString();
af.AllowNull=true;
elseif af.SpecialType=='Team'then
af.Values=getTeamsString();
af.AllowNull=true;
end;

assert(af.Values,'AddDropdown: Missing dropdown value list.');
assert(af.AllowNull or af.Default,'AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional.')

if(not af.Text)then
af.Compact=true;
end;

af.Text=y:Translate(af.Text);


local ag=not af.SpecialType and af.Translate~=false;
local function showValue(ah)
if af.FormatValue then
return af.FormatValue(ah)
end;
return if ag then y:Translate(ah,true)else ah
end;

if ag and not af.FormatValue then
for ah,aj in next,af.Values do
y:Translate(aj);
end;
end;

local ah={
Values=af.Values;
Value=af.Multi and{};
Multi=af.Multi;
Type='Dropdown';
SpecialType=af.SpecialType;
Callback=af.Callback or function(ah)end;
};

local aj=ad;
local ak=aj.Container;

local al=0;

if not af.Compact then
local am=y:CreateLabel{
Size=UDim2.new(1,0,0,10);
TextSize=14;
Text=af.Text;
TextXAlignment=Enum.TextXAlignment.Left;
TextYAlignment=Enum.TextYAlignment.Bottom;
ZIndex=5;
Parent=ak;
};
am:SetAttribute("SearchText",string.lower(af.Text));
aj:AddBlank(3);
end

for am,an in next,ak:GetChildren()do
if not an:IsA'UIListLayout'then
al=al+an.Size.Y.Offset;
end;
end;

local am=y:Create('Frame',{
Active=true;
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,-4,0,y.IsMobile and y.MobileControlHeight or 24);
ZIndex=5;
Parent=ak;
});
am:SetAttribute("SearchText",string.lower(af.Text or""));
local an=Instance.new('UICorner',am)
an.CornerRadius=UDim.new(0,6)

y:AddToRegistry(am,{
BorderColor3='Black';
});

local ao=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=6;
Parent=am;
});
local ap=Instance.new('UICorner',ao)
ap.CornerRadius=UDim.new(0,6)

y:AddToRegistry(ao,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212))
};
Rotation=90;
Parent=ao;
});

local aq=y:Create('ImageLabel',{
AnchorPoint=Vector2.new(0,0.5);
BackgroundTransparency=1;
Position=UDim2.new(1,-16,0.5,0);
Size=UDim2.new(0,12,0,12);
Image='http://www.roblox.com/asset/?id=6282522798';
ZIndex=8;
Parent=ao;
});

local ar=y:CreateLabel{
Position=UDim2.new(0,5,0,0);
Size=UDim2.new(1,-5,1,0);
TextSize=14;
Text='--';
TextXAlignment=Enum.TextXAlignment.Left;
TextWrapped=true;
ZIndex=7;
Parent=ao;
};

local as=y:Create('TextButton',{
Active=true;
AutoButtonColor=false;
BackgroundTransparency=1;
BorderSizePixel=0;
Modal=false;
Selectable=false;
Size=UDim2.new(1,0,1,0);
Text='';
TextTransparency=1;
ZIndex=9;
Parent=am;
});
local at=as.ZIndex;

y:OnHighlight(am,am,
{BorderColor3='AccentColor'},
{BorderColor3='Black'}
);

if type(af.Tooltip)=='string'then
y:AddToolTip(af.Tooltip,am)
end

local au=8;
local av=y.IsMobile and y.MobileControlHeight or 20;

local aw=y:Create('Frame',{
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
ZIndex=1000;
Visible=false;
Parent=t;
});

local ax=y:Create('TextButton',{
Active=true;
AutoButtonColor=false;
BackgroundTransparency=1;
BorderSizePixel=0;
Modal=false;
Position=UDim2.fromScale(0,0);
Selectable=false;
Size=UDim2.fromScale(1,1);
Text='';
TextTransparency=1;
Visible=false;
ZIndex=999;
Parent=t;
});

local function recalculateListPosition()
aw.Position=y:ClampPopupPosition(
aw,
am.AbsolutePosition.X,
am.AbsolutePosition.Y+am.AbsoluteSize.Y+1
);
end;

local function recalculateListSize(ay)
local az=ah.ListValuesCount or#ah.Values
local aA=math.clamp(az*av,0,au*av)+2
aw.Size=UDim2.fromOffset(am.AbsoluteSize.X,ay or aA)
end;

recalculateListPosition();
recalculateListSize();

local ay;

local az=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
BorderSizePixel=0;
Size=UDim2.new(1,0,1,0);
ZIndex=1001;
Parent=aw;
});

y:AddToRegistry(az,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

local aA=y:Create('ScrollingFrame',{
Active=true;
BackgroundTransparency=1;
BorderSizePixel=0;
CanvasSize=UDim2.new(0,0,0,0);
ElasticBehavior=y.IsMobile and Enum.ElasticBehavior.Never or Enum.ElasticBehavior.WhenScrollable;
ScrollingDirection=Enum.ScrollingDirection.Y;
ScrollingEnabled=not y.IsMobile;
Size=UDim2.new(1,0,1,0);
ZIndex=1002;
Parent=az;

TopImage='rbxasset://textures/ui/Scroll/scroll-middle.png',
BottomImage='rbxasset://textures/ui/Scroll/scroll-middle.png',

ScrollBarThickness=y.IsMobile and 5 or 3,
ScrollBarImageColor3=y.AccentColor,
});

y:AddToRegistry(aA,{
ScrollBarImageColor3='AccentColor'
})

y:Create('UIListLayout',{
Padding=UDim.new(0,0);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aA;
});

function ah.Display(aB)
local aC=ah.Values;
local aD='';

if af.Multi then
for aE,aF in next,aC do
if ah.Value[aF]then
aD=aD..showValue(aF)..', ';
end;
end;

aD=aD:sub(1,#aD-2);
else
aD=showValue(ah.Value or'');
end;

ar.Text=(aD==''and'--'or aD);
end;

function ah.GetActiveValues(aB)
if af.Multi then
local aC={};

for aD,aE in next,ah.Value do
table.insert(aC,aD);
end;

return aC
else
return ah.Value and 1 or 0
end;
end;

function ah.BuildDropdownList(aB)
local aC=ah.Values;
local aD={};
local aE={};
for aF,aG in next,aA:GetChildren()do
if not aG:IsA'UIListLayout'then
aE[aG]=true;
for aH,aI in next,aG:GetDescendants()do
aE[aI]=true;
end;
end;
end;
y:PurgeRegistry(aE);

for aF in next,aE do
if aF.Parent==aA then
aF:Destroy();
end;
end;

local aF=0;

for aG,aH in next,aC do
local aI={};

aF=aF+1;

local aJ=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Middle;
Size=UDim2.new(1,-1,0,av);
ZIndex=1003;
Active=true,
Parent=aA;
});

y:AddToRegistry(aJ,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});

local aK=y:CreateLabel{
Active=true;
Size=UDim2.new(1,-6,1,0);
Position=UDim2.new(0,6,0,0);
TextSize=14;
Text=showValue(aH);
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=1004;
Parent=aJ;
};

y:OnHighlight(aJ,aJ,
{BorderColor3='AccentColor',ZIndex=24},
{BorderColor3='OutlineColor',ZIndex=23}
);

local aL;

if af.Multi then
aL=ah.Value[aH];
else
aL=ah.Value==aH;
end;

function aI.UpdateButton(aM)
if af.Multi then
aL=ah.Value[aH];
else
aL=ah.Value==aH;
end;

aK.TextColor3=aL and y.AccentColor or y.FontColor;
y.RegistryMap[aK].Properties.TextColor3=aL and'AccentColor'or'FontColor';
end;

y:BindClick(aK,function()
local aM=not aL;

if ah:GetActiveValues()==1 and(not aM)and(not af.AllowNull)then
else
if af.Multi then
aL=aM;

if aL then
ah.Value[aH]=true;
else
ah.Value[aH]=nil;
end;
else
aL=aM;

if aL then
ah.Value=aH;
else
ah.Value=nil;
end;

for aN,aO in next,aD do
aO:UpdateButton();
end;
end;

aI:UpdateButton();
ah:Display();

y:SafeCallback(ah.Callback,ah.Value);
y:SafeCallback(ah.Changed,ah.Value);

y:AttemptSave();
if not af.Multi then
ah:CloseDropdown();
end;
end;
end);

aI:UpdateButton();

aD[aJ]=aI;
end;

ah:Display();

ah.ListButtons=aD;
ah.ListValuesRef=aC;
ah.ListValuesCount=aF;

aA.CanvasSize=UDim2.fromOffset(0,(aF*av)+1);
local aG=math.max(0,aA.CanvasSize.Y.Offset-aA.AbsoluteSize.Y);
aA.CanvasPosition=Vector2.new(0,math.clamp(aA.CanvasPosition.Y,0,aG));

local aH=math.clamp(aF*av,0,au*av)+2;
recalculateListSize(aH);
end;

function ah.SetValues(aB,aC)
if aC then
ah.Values=aC;
end;

ah:BuildDropdownList();
end;

function ah.OpenDropdown(aB)
y:CloseOpenedFrames(aw);
local aC=ah.ListValuesCount or#ah.Values
local aD=math.clamp(aC*av,0,au*av)+2
recalculateListSize(aD);
recalculateListPosition();
at=as.ZIndex;
ax.Visible=true;
as.ZIndex=math.max(at,1005);
aw.Visible=true;
y:ActivateMobileDropdownScroll(aw,aA);
if not ay then
ay=am:GetPropertyChangedSignal'AbsolutePosition':Connect(recalculateListPosition);
end;
y.OpenedFrames[aw]=function()
ah:CloseDropdown();
end;
aq.Rotation=180;
end;

function ah.CloseDropdown(aB)
y:DeactivateMobileDropdownScroll(aw);
aw.Visible=false;
ax.Visible=false;
as.ZIndex=at;
if ay then
ay:Disconnect();
ay=nil;
end;
y.OpenedFrames[aw]=nil;
aq.Rotation=0;
end;

function ah.OnChanged(aB,aC)
ah.Changed=aC;
aC(ah.Value);
end;

function ah.SetValue(aB,aC)
if ah.Multi then
local aD={};

for aE,aF in next,aC do
if table.find(ah.Values,aE)then
aD[aE]=true
end;
end;

ah.Value=aD;
else
if(not aC)then
ah.Value=nil;
elseif table.find(ah.Values,aC)then
ah.Value=aC;
end;
end;


local aD=ah.Values;
if ah.ListButtons
and ah.ListValuesRef==aD
and ah.ListValuesCount==#aD then
for aE,aF in next,ah.ListButtons do
aF:UpdateButton();
end;
ah:Display();
else
ah:BuildDropdownList();
end;

y:SafeCallback(ah.Callback,ah.Value);
y:SafeCallback(ah.Changed,ah.Value);
end;

y:BindClick(as,function()
if aw.Visible then
ah:CloseDropdown();
else
ah:OpenDropdown();
end;
end);

y:BindClick(ax,function()
ah:CloseDropdown();
end);

ah:BuildDropdownList();
ah:Display();

ah.UIElement=am;
ah.SearchText=string.lower(af.Text or"");

local aB={}

if type(af.Default)=='string'then
local aC=table.find(ah.Values,af.Default)
if aC then
table.insert(aB,aC)
end
elseif type(af.Default)=='table'then
for aC,aD in next,af.Default do
local aE=table.find(ah.Values,aD)
if aE then
table.insert(aB,aE)
end
end
elseif type(af.Default)=='number'and ah.Values[af.Default]~=nil then
table.insert(aB,af.Default)
end

if next(aB)then
for aC=1,#aB do
local aD=aB[aC]
if af.Multi then
ah.Value[ah.Values[aD] ]=true
else
ah.Value=ah.Values[aD];
end

if(not af.Multi)then break end
end

ah:BuildDropdownList();
ah:Display();
end

aj:AddBlank(af.BlankSize or 5);
aj:Resize();

x[ae]=ah;

return ah
end;

function ac.AddDependencyBox(ad)
local ae={
Dependencies={};
};

local af=ad;
local ag=af.Container;

local ah=y:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,0,0);
Visible=false;
Parent=ag;
});

local aj=y:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,0);
Visible=true;
Parent=ah;
});

local ak=y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aj;
});

function ae.Resize(al)
ah.Size=UDim2.new(1,0,0,ak.AbsoluteContentSize.Y);
af:Resize();
end;

ak:GetPropertyChangedSignal'AbsoluteContentSize':Connect(function()
ae:Resize();
end);

ah:GetPropertyChangedSignal'Visible':Connect(function()
ae:Resize();
end);

function ae.Update(al)
for am,an in next,ae.Dependencies do
local ao=an[1];
local ap=an[2];

if ao.Type=='Toggle'and ao.Value~=ap then
ah.Visible=false;
ae:Resize();
return
end;
end;

ah.Visible=true;
ae:Resize();
end;

function ae.SetupDependencies(al,am)
for an,ao in next,am do
assert(type(ao)=='table','SetupDependencies: Dependency is not of type `table`.');
assert(ao[1],'SetupDependencies: Dependency is missing element argument.');
assert(ao[2]~=nil,'SetupDependencies: Dependency is missing value argument.');
end;

ae.Dependencies=am;
ae:Update();
end;

ae.Container=aj;

setmetatable(ae,ab);

table.insert(y.DependencyBoxes,ae);

return ae
end;

ab.__index=ac;
ab.__namecall=function(ad,ae,...)
return ac[ae](...)
end;
end;

do
y.NotificationArea=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,0,0,40);
Size=UDim2.new(0,300,0,200);
ZIndex=100;
Parent=t;
});

y:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=y.NotificationArea;
});


local ac=Instance.new'Frame'
ac.Name="ModernWatermark"
ac.Parent=t
ac.BackgroundColor3=y.BackgroundColor
ac.BorderSizePixel=0
ac.Position=UDim2.fromOffset(15,15)
ac.Size=UDim2.fromOffset(200,28)
ac.ZIndex=200
ac.Visible=false

local ad=Instance.new('UICorner',ac)
ad.CornerRadius=UDim.new(0,6)

local ae=Instance.new('UIStroke',ac)
ae.Color=y.OutlineColor
ae.Thickness=1

local af=Instance.new('Frame',ac)
af.Size=UDim2.new(1,-2,1,-2)
af.Position=UDim2.new(0,1,0,1)
af.BackgroundColor3=y.MainColor
af.BorderSizePixel=0
af.ZIndex=201
local ag=Instance.new('UICorner',af)
ag.CornerRadius=UDim.new(0,5)

local ah=Instance.new('UIGradient',af)
ah.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,y.MainColor),
ColorSequenceKeypoint.new(1,Color3.fromRGB(30,10,10))
}
ah.Rotation=30


local aj=Instance.new('Frame',af)
aj.Size=UDim2.new(0,3,1,-8)
aj.Position=UDim2.new(0,4,0.5,0)
aj.AnchorPoint=Vector2.new(0,0.5)
aj.BackgroundColor3=y.AccentColor
aj.BorderSizePixel=0
aj.ZIndex=202
local ak=Instance.new('UICorner',aj)
ak.CornerRadius=UDim.new(1,0)


local al=Instance.new('TextLabel',af)
al.Name="Text"
al.BackgroundTransparency=1
al.Size=UDim2.new(1,-15,1,0)
al.Position=UDim2.new(0,12,0,0)
al.Font=Enum.Font.GothamMedium
al.TextSize=13
al.TextColor3=y.FontColor
al.TextXAlignment=Enum.TextXAlignment.Left
al.ZIndex=203
al.Text="rat.hook | 60 FPS | 0 ms"

y.Watermark=ac
y.WatermarkText=al


y:MakeDraggable(ac,28)


y:AddToRegistry(ac,{BackgroundColor3='BackgroundColor'})
y:AddToRegistry(af,{BackgroundColor3='MainColor'})
y:AddToRegistry(ae,{Color='OutlineColor'})
y:AddToRegistry(aj,{BackgroundColor3='AccentColor'})
y:AddToRegistry(al,{TextColor3='FontColor'})


local am=y:Create('Frame',{
AnchorPoint=Vector2.new(0,0.5);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,10,0.5,0);
Size=UDim2.new(0,210,0,20);
Visible=false;
ZIndex=100;
Parent=t;
});

local an=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=101;
Parent=am;
});

y:AddToRegistry(an,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
},true);

local ao=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=102;
Parent=an;
});

y:AddToRegistry(ao,{
BackgroundColor3='AccentColor';
},true);

local ap=y:CreateLabel{
Size=UDim2.new(1,0,0,20);
Position=UDim2.fromOffset(5,2),
TextXAlignment=Enum.TextXAlignment.Left,

Text=y:Translate'Keybinds';
ZIndex=104;
Parent=an;
};

local aq=y:Create('Frame',{
BackgroundTransparency=1;
Size=UDim2.new(1,0,1,-20);
Position=UDim2.new(0,0,0,20);
ZIndex=1;
Parent=an;
});

y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aq;
});

y:Create('UIPadding',{
PaddingLeft=UDim.new(0,5),
Parent=aq,
})

y.KeybindFrame=am;
y.KeybindLabel=ap;
y.KeybindContainer=aq;
y.KeybindFrameEnabled=false;
y:MakeDraggable(am,20);
end;

function y.RefreshKeybindFrame(ac)
local ad=0;
local ae=0;


if y.KeybindLabel then
y.KeybindLabel.Text=y:Translate('Keybinds',true);
end;

for af,ag in next,y.KeybindContainer:GetChildren()do
if ag:IsA'TextLabel'and ag.Visible then
ad=ad+18;
if ag.TextBounds.X>ae then ae=ag.TextBounds.X;end;
end;
end;

y.KeybindFrame.Size=UDim2.new(0,math.max(ae+10,210),0,ad+23);
y.KeybindFrame.Visible=y.KeybindFrameEnabled and ad>0;
end;

function y.SetWatermarkVisibility(ac,ad)
y.WatermarkEnabled=not not ad;
y.Watermark.Visible=y.WatermarkEnabled;

if y.WatermarkEnabled then
y:RefreshWatermark();
end;
end;

function y.SetKeybindVisibility(ac,ad)
y.KeybindFrameEnabled=not not ad;
y:RefreshKeybindFrame();
end;

function y.SetWindowTitleGlowVisibility(ac,ad)
y.WindowTitleGlowEnabled=not not ad;

for ae,af in ipairs(y.WindowTitleGlowLabels or{})do
af.Visible=y.WindowTitleGlowEnabled;
end;

y:RefreshWindowTitleDomain();
end;

local function normalizeHorizontalAlignment(ac,ad)
ac=tostring(ac or'');
if ac=='Left'or ac=='Center'or ac=='Right'then
return ac
end;
return ad or'Center'
end;

local function getHorizontalAlignmentEnum(ac)
ac=normalizeHorizontalAlignment(ac,'Center');
return ac=='Left'and Enum.HorizontalAlignment.Left
or ac=='Right'and Enum.HorizontalAlignment.Right
or Enum.HorizontalAlignment.Center
end;

function y.SetTabSpacing(ac,ad)
y.TabSpacing=math.clamp(math.floor((tonumber(ad)or 0)+0.5),0,50);
if y.TabListLayout then
y.TabListLayout.Padding=UDim.new(0,y.TabSpacing);
end;
if type(y.RefreshTabLayout)=='function'then
y:RefreshTabLayout();
end;
end;

function y.SetTabAlignment(ac,ad)
y.TabAlignment=normalizeHorizontalAlignment(ad,'Center');
if type(y.RefreshTabLayout)=='function'then
y:RefreshTabLayout();
elseif y.TabListLayout then
y.TabListLayout.HorizontalAlignment=getHorizontalAlignmentEnum(y.TabAlignment);
end;
end;

function y.SetWindowTitleAlignment(ac,ad)
y.WindowTitleAlignment=normalizeHorizontalAlignment(ad,'Center');
y:RefreshWindowTitleDomain();
end;

function y.RefreshWindowTitleDomain(ac)
local ad=tostring(y.WindowTitleText or'');
local ae=ad:find('.',1,true);
local af=ae~=nil and ae<#ad;
local ag=af and ad:sub(1,ae-1)or ad;
local ah=af and'.'or'';
local aj=af and ad:sub(ae+1)or'';
local ak=af and aj:find'%s'or nil;
local al=ak and aj:sub(1,ak-1)or aj;
local am=ak and aj:sub(ak)or'';
local an=y:GetTextBounds(ag,y.Font,16);
local ao=y:GetTextBounds(ah,y.Font,16);
local ap=y:GetTextBounds(al,y.Font,16);
local aq=y:GetTextBounds(am,y.Font,16);
local ar=an+ao+ap+aq;
local as=normalizeHorizontalAlignment(y.WindowTitleAlignment,'Center');
local at=0.5;
local au=math.floor(-ar*0.5+0.5);
if as=='Left'then
at=0;
au=7;
elseif as=='Right'then
at=1;
au=-ar-7;
end;
local av=y.WindowTitleDomainColorEnabled
and(y.WindowTitleDomainColor or y.AccentColor)
or y.FontColor;

for aw,ax in ipairs(y.WindowTitleLabels or{})do
local ay=not ax.IsGlow or y.WindowTitleGlowEnabled;

ax.PrefixLabel.Text=ag;
ax.PrefixLabel.Position=UDim2.new(at,au+ax.OffsetX,0,ax.OffsetY);
ax.PrefixLabel.Size=UDim2.new(0,an,0,25);
ax.PrefixLabel.Visible=ay;

ax.DotLabel.Text=ah;
ax.DotLabel.TextColor3=av;
ax.DotLabel.Position=UDim2.new(at,au+an+ax.OffsetX,0,ax.OffsetY);
ax.DotLabel.Size=UDim2.new(0,ao,0,25);
ax.DotLabel.Visible=af and ay;

ax.DomainLabel.Text=al;
ax.DomainLabel.TextColor3=av;
ax.DomainLabel.Position=UDim2.new(
at,
au+an+ao+ax.OffsetX,
0,
ax.OffsetY
);
ax.DomainLabel.Size=UDim2.new(0,ap,0,25);
ax.DomainLabel.Visible=af and ay;

ax.SuffixLabel.Text=am;
ax.SuffixLabel.TextColor3=y.FontColor;
ax.SuffixLabel.Position=UDim2.new(
at,
au+an+ao+ap+ax.OffsetX,
0,
ax.OffsetY
);
ax.SuffixLabel.Size=UDim2.new(0,aq,0,25);
ax.SuffixLabel.Visible=am~=''and ay;
end;
end;

function y.SetWindowTitleDomainColorVisibility(ac,ad)
y.WindowTitleDomainColorEnabled=not not ad;
y:RefreshWindowTitleDomain();
y:RefreshWindowTitleGradient();
y:UpdateColorsUsingRegistry();
end;

function y.SetWindowTitleDomainColor(ac,ad)
y.WindowTitleDomainColor=ad;
y:RefreshWindowTitleDomain();
end;

function y.RefreshWindowTitleGradient(ac)
local ad=y.WindowTitleGradientStart or Color3.new(1,1,1);
local ae=y.WindowTitleGradientEnd or y.AccentColor;
local af=y.WindowTitleGradientRotation or 0;

for ag,ah in ipairs(y.WindowTitleGradients or{})do
ah.Color=ColorSequence.new(ad,ae);
ah.Rotation=af;
ah.Enabled=y.WindowTitleGradientEnabled;
end;
end;

function y.SetWindowTitleGradientVisibility(ac,ad)
y.WindowTitleGradientEnabled=not not ad;
y:RefreshWindowTitleGradient();
y:UpdateColorsUsingRegistry();
end;

function y.SetWindowTitleGradientStart(ac,ad)
y.WindowTitleGradientStart=ad;
y:RefreshWindowTitleGradient();
end;

function y.SetWindowTitleGradientEnd(ac,ad)
y.WindowTitleGradientEnd=ad;
y:RefreshWindowTitleGradient();
end;

function y.SetWindowTitleGradientRotation(ac,ad)
y.WindowTitleGradientRotation=ad;
y:RefreshWindowTitleGradient();
end;

function y.SetWindowTitleGradientSpin(ac,ad)
y.WindowTitleGradientSpinEnabled=not not ad;
end;

function y.SetWindowTitleGradientSpinSpeed(ac,ad)
y.WindowTitleGradientSpinSpeed=ad;
end;

function y.GetWatermarkText(ac)
local ad=tostring(y.WatermarkTemplate or'');
local ae=tostring(y.CurrentFPS or 0);
local af=tostring(y.CurrentPing or 0);

ad=ad:gsub('{fps}',ae):gsub('{FPS}',ae);
ad=ad:gsub('{ping}',af):gsub('{PING}',af);

return ad
end;

function y.RefreshWatermark(ac)
local ad=y:GetWatermarkText();local

ae=y:GetTextBounds(ad,Enum.Font.GothamMedium,13);


game:GetService"TweenService":Create(
y.Watermark,
TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),
{Size=UDim2.fromOffset(ae+30,28)}
):Play()

y.WatermarkText.Text=ad;
end;

function y.SetWatermarkTemplate(ac,ad)
y.WatermarkTemplate=tostring(ad or'');

local ae=x and x.Settings_WatermarkText;
if ae and ae.Value~=y.WatermarkTemplate then
ae:SetValue(y.WatermarkTemplate);
end;

y:RefreshWatermark();
end;

function y.SetWatermark(ac,ad)
y:SetWatermarkTemplate(ad);
y:SetWatermarkVisibility(true);
end;

do
local ac=0;
local ad=0;

y:GiveSignal(q:Connect(function(ae)
if not y.WatermarkEnabled then
ac=0;
ad=0;
return
end;

ac=ac+1;
ad=ad+ae;

if ad<0.25 then
return
end;

y.CurrentFPS=math.floor((ac/ad)+0.5);

local af,ag=pcall(function()
return n.Network.ServerStatsItem['Data Ping']:GetValue()
end);

if not af then
af,ag=pcall(function()
return r:GetNetworkPing()*1000
end);
end;

y.CurrentPing=af and math.floor(ag+0.5)or 0;
ac=0;
ad=0;
y:RefreshWatermark();
end));
end;

local function colorToRichHex(ac)
return string.format('#%02X%02X%02X',
math.floor(ac.R*255+0.5),
math.floor(ac.G*255+0.5),
math.floor(ac.B*255+0.5)
)
end;

local function escapeRichText(ac)
return(tostring(ac)
:gsub('&','&amp;')
:gsub('<','&lt;')
:gsub('>','&gt;')
:gsub('"','&quot;')
:gsub("'",'&apos;'))
end;

function y.BuildRichText(ac,ad)
local ae={};
local af={};

for ag,ah in ipairs(ad)do
local aj=escapeRichText(ah[1]);
af[#af+1]=tostring(ah[1]);

local ak=ah[2];
local al=typeof(ak)=='Color3'and ak or(ak and y[ak]);

if al then
ae[#ae+1]=string.format('<font color="%s">%s</font>',colorToRichHex(al),aj);
else
ae[#ae+1]=aj;
end;
end;

return table.concat(ae),table.concat(af)
end;

function y.NotifyRich(ac,ad,ae)
if type(ad)~='table'then
return y:Notify(tostring(ad),ae)
end;

local af,ag=y:BuildRichText(ad);
return y:Notify(ag,ae,af)
end;

function y.Notify(ac,ad,ae,af)
if not af then
ad=y:Translate(ad,true);
end;

local ag,ah=y:GetTextBounds(ad,y.Font,14);

ah=ah+7

local aj=y:Create('Frame',{
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(0,100,0,10);
Size=UDim2.new(0,0,0,ah);
ClipsDescendants=true;
ZIndex=100;
Parent=y.NotificationArea;
});

local ak=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,1,0);
ZIndex=101;
Parent=aj;
});

y:AddToRegistry(ak,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
},true);

local al=y:Create('Frame',{
BackgroundColor3=Color3.new(1,1,1);
BorderSizePixel=0;
Position=UDim2.new(0,1,0,1);
Size=UDim2.new(1,-2,1,-2);
ZIndex=102;
Parent=ak;
});

local am=y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,y:GetDarkerColor(y.MainColor)),
ColorSequenceKeypoint.new(1,y.MainColor),
};
Rotation=-90;
Parent=al;
});

y:AddToRegistry(am,{
Color=function()
return ColorSequence.new{
ColorSequenceKeypoint.new(0,y:GetDarkerColor(y.MainColor)),
ColorSequenceKeypoint.new(1,y.MainColor),
}
end
});

local an=y:CreateLabel{
Position=UDim2.new(0,4,0,0);
Size=UDim2.new(1,-4,1,0);
Text=ad;
TextXAlignment=Enum.TextXAlignment.Left;
TextSize=14;
ZIndex=103;
Parent=al;
};

if af then
an.RichText=true;
an.Text=af;
end;

local ao=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Position=UDim2.new(0,-1,0,-1);
Size=UDim2.new(0,3,1,2);
ZIndex=104;
Parent=aj;
});

y:AddToRegistry(ao,{
BackgroundColor3='AccentColor';
},true);

pcall(aj.TweenSize,aj,UDim2.new(0,ag+8+4,0,ah),'Out','Quad',0.4,true);

task.spawn(function()
wait(ae or 5);

pcall(aj.TweenSize,aj,UDim2.new(0,0,0,ah),'Out','Quad',0.4,true);

wait(0.4);

aj:Destroy();
end);
end;

function y.CreateWindow(ac,...)
local ad={...}
local ae={AnchorPoint=Vector2.zero}

if type(...)=='table'then
ae=...;
else
ae.Title=ad[1]
ae.AutoShow=ad[2]or false;
end

if type(ae.Title)~='string'then ae.Title='No title'end
if type(ae.TabPadding)~='number'then ae.TabPadding=0 end
if type(ae.MenuFadeTime)~='number'then ae.MenuFadeTime=0.2 end

local af=y.IsMobile and ae.Mobile~=false;
y.MobileMode=af;

local ag=ae.Columns or ae.ColumnCount;
if type(ag)~='number'then ag=3 end
ae.Columns=af
and(y.DeviceClass=='Tablet'and math.clamp(math.floor(ag),1,3)
or(y:GetViewportSize().X>y:GetViewportSize().Y and math.clamp(math.floor(ae.PhoneColumns or 1),1,3)or 1))
or math.clamp(math.floor(ag),1,3);
if ae.AutoDistributeRight==nil then ae.AutoDistributeRight=ae.Columns==3 end

if typeof(ae.Position)~='UDim2'then ae.Position=UDim2.fromOffset(175,50)end
if typeof(ae.Size)~='UDim2'then
ae.Size=ae.Columns==3 and UDim2.fromOffset(760,520)or UDim2.fromOffset(550,600)
end

if ae.Center then
ae.AnchorPoint=Vector2.new(0.5,0.5)
ae.Position=UDim2.fromScale(0.5,0.5)
end

if af then
ae.AnchorPoint=Vector2.new(0.5,0.5);
ae.Position=UDim2.fromScale(0.5,0.5);
ae.AutoDistributeRight=y.DeviceClass=='Tablet'and ae.Columns==3;
ae.TabPadding=math.min(ae.TabPadding,4);
end;

y.TabSpacing=math.clamp(math.floor(ae.TabPadding+0.5),0,50);
y.TabAlignment=normalizeHorizontalAlignment(ae.TabAlignment or y.TabAlignment,'Center');
y.WindowTitleAlignment=normalizeHorizontalAlignment(
ae.TitleAlignment or y.WindowTitleAlignment,
'Center'
);

local ah={
Tabs={};
Columns=ae.Columns;
Baseline={};
};

for aj,ak in next,t:GetChildren()do
ah.Baseline[ak]=true;
end;

local aj=y:Create('CanvasGroup',{
AnchorPoint=ae.AnchorPoint,
BackgroundColor3=y.BackgroundColor;
BorderSizePixel=0;
GroupTransparency=1;
Position=ae.Position,
Size=ae.Size,
Visible=false;
ZIndex=1;
Parent=t;
});
local ak=Instance.new('UICorner',aj)
ak.CornerRadius=UDim.new(0,10)
local al=Instance.new('UIStroke',aj)
al.Color=y.OutlineColor
al.Transparency=0.5
al.Thickness=1

local am;
local function updateMobileWindowSize()
if not af then return end;

local an=y:GetViewportSize();
if an==am then return end;
am=an;
y:RefreshDeviceClass();
ah.DeviceClass=y.DeviceClass;

local ao=0.85;
local ap=0.72;
local aq=math.max(1,an.X-16);
local ar=math.max(1,an.Y-24);
local as=math.min(240,aq);
local at=math.min(260,ar);
local au=math.max(as,math.min(math.floor(an.X*ao),aq));
local av=math.max(at,math.min(math.floor(an.Y*ap),ar));
aj.AnchorPoint=Vector2.new(0.5,0.5);
aj.Position=UDim2.fromScale(0.5,0.5);
aj.Size=UDim2.fromOffset(au,av);
y:RefreshMobileBindButtonBounds();
end;

local an;
local function bindMobileViewport()
if an then
an:Disconnect();
an=nil;
end;
if ah.Destroyed then return end;

local ao=p.CurrentCamera;
if ao then
an=ao:GetPropertyChangedSignal'ViewportSize':Connect(updateMobileWindowSize);
end;
updateMobileWindowSize();
end;

if af then
y:GiveSignal(p:GetPropertyChangedSignal'CurrentCamera':Connect(bindMobileViewport));
y:OnUnload(function()
if an then
an:Disconnect();
an=nil;
end;
end);
bindMobileViewport();
end;

y:MakeDraggable(aj,25);

local ao=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
ZIndex=1;
Parent=aj;
});
local ap=Instance.new('UICorner',ao)
ap.CornerRadius=UDim.new(0,8)
local aq=Instance.new('UICorner',ao)
aq.CornerRadius=UDim.new(0,8)


local ar=Instance.new"Frame"
ar.Size=UDim2.new(1,0,0,2)
ar.BackgroundColor3=Color3.fromRGB(255,255,255)
ar.BorderSizePixel=0
ar.ZIndex=2
ar.Parent=ao
local as=Instance.new("UICorner",ar)
as.CornerRadius=UDim.new(0,2)

local at=Instance.new("UIGradient",ar)
at.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,y.BackgroundColor),
ColorSequenceKeypoint.new(0.5,y.AccentColor),
ColorSequenceKeypoint.new(1,y.BackgroundColor)
}

y:AddToRegistry(ao,{
BackgroundColor3='MainColor';
BorderColor3='AccentColor';
});
y:AddToRegistry(ao,{
BackgroundColor3='MainColor';
BorderColor3='AccentColor';
});

local au=y:Create('ImageLabel',{
BackgroundTransparency=1;
BorderSizePixel=0;
Image='';
ImageColor3=Color3.new(1,1,1);
ImageTransparency=y.CustomBackgroundTransparency;
Position=UDim2.new(0,8,0,25);
ScaleType=Enum.ScaleType[y.CustomBackgroundScaleType]or Enum.ScaleType.Crop;
Size=UDim2.new(1,-16,1,-33);
Visible=false;
ZIndex=1;
Parent=ao;
});

y.CustomBackgroundImage=au;
y:RegisterCustomBackgroundPanel(ao);

y.WindowTitleGlowEnabled=y.WindowTitleGlowEnabled==true;
y.WindowTitleGlowLabels={};
y.WindowTitleLabels={};
y.WindowTitleText=ae.Title or'';
y.WindowTitleDomainColorEnabled=y.WindowTitleDomainColorEnabled==true;
y.WindowTitleDomainColor=y.WindowTitleDomainColor or y.AccentColor;
y.WindowTitleGradientEnabled=y.WindowTitleGradientEnabled==true;
y.WindowTitleGradientStart=y.WindowTitleGradientStart or Color3.new(1,1,1);
y.WindowTitleGradientEnd=y.WindowTitleGradientEnd or y.AccentColor;
y.WindowTitleGradientRotation=y.WindowTitleGradientRotation or 0;
y.WindowTitleGradientSpinEnabled=y.WindowTitleGradientSpinEnabled==true;
y.WindowTitleGradientSpinSpeed=y.WindowTitleGradientSpinSpeed or 90;
y.WindowTitleGradients={};

local function addWindowTitleGradient(av)
local aw=y:Create('UIGradient',{
Color=ColorSequence.new(y.WindowTitleGradientStart,y.WindowTitleGradientEnd);
Enabled=y.WindowTitleGradientEnabled;
Rotation=y.WindowTitleGradientRotation;
Parent=av;
});

table.insert(y.WindowTitleGradients,aw);
end;

local av={
{X=0,Y=0,TextTransparency=0.42,StrokeTransparency=0.22};
{X=-1,Y=0,TextTransparency=0.62,StrokeTransparency=0.58};
{X=1,Y=0,TextTransparency=0.62,StrokeTransparency=0.58};
{X=0,Y=-1,TextTransparency=0.62,StrokeTransparency=0.58};
{X=0,Y=1,TextTransparency=0.62,StrokeTransparency=0.58};
};

for aw,ax in ipairs(av)do
local ay=y:Create('TextLabel',{
BackgroundTransparency=1;
Font=y.Font;
Position=UDim2.new(0.5,ax.X,0,ax.Y);
Size=UDim2.new(0,0,0,25);
Text='';
TextColor3=y.FontColor;
TextSize=16;
TextTransparency=ax.TextTransparency;
TextStrokeColor3=y.FontColor;
TextStrokeTransparency=ax.StrokeTransparency;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=y.WindowTitleGlowEnabled;
ZIndex=1;
Parent=ao;
});

local az=y:Create('TextLabel',{
BackgroundTransparency=1;
Font=y.Font;
Position=UDim2.new(0.5,ax.X,0,ax.Y);
Size=UDim2.new(0,0,0,25);
Text='';
TextColor3=y.FontColor;
TextSize=16;
TextTransparency=ax.TextTransparency;
TextStrokeColor3=y.FontColor;
TextStrokeTransparency=ax.StrokeTransparency;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=1;
Parent=ao;
});

local aA=y:Create('TextLabel',{
BackgroundTransparency=1;
Font=y.Font;
Position=UDim2.new(0.5,ax.X,0,ax.Y);
Size=UDim2.new(0,0,0,25);
Text='';
TextColor3=y.WindowTitleDomainColor;
TextSize=16;
TextTransparency=ax.TextTransparency;
TextStrokeColor3=y.FontColor;
TextStrokeTransparency=ax.StrokeTransparency;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=1;
Parent=ao;
});

local aB=y:Create('TextLabel',{
BackgroundTransparency=1;
Font=y.Font;
Position=UDim2.new(0.5,ax.X,0,ax.Y);
Size=UDim2.new(0,0,0,25);
Text='';
TextColor3=y.FontColor;
TextSize=16;
TextTransparency=ax.TextTransparency;
TextStrokeColor3=y.FontColor;
TextStrokeTransparency=ax.StrokeTransparency;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=1;
Parent=ao;
});

y:AddToRegistry(ay,{
TextColor3=function()
return y.WindowTitleGradientEnabled and Color3.new(1,1,1)or y.FontColor
end;
TextStrokeColor3=function()
return y.WindowTitleGradientEnabled and Color3.new(1,1,1)or y.FontColor
end;
});

y:AddToRegistry(az,{
TextColor3=function()
return y.WindowTitleDomainColorEnabled
and(y.WindowTitleDomainColor or y.AccentColor)
or y.FontColor
end;
TextStrokeColor3='FontColor';
});

y:AddToRegistry(aA,{
TextColor3=function()
return y.WindowTitleDomainColorEnabled
and(y.WindowTitleDomainColor or y.AccentColor)
or y.FontColor
end;
TextStrokeColor3='FontColor';
});

y:AddToRegistry(aB,{
TextColor3='FontColor';
TextStrokeColor3='FontColor';
});

table.insert(y.WindowTitleGlowLabels,ay);
table.insert(y.WindowTitleGlowLabels,az);
table.insert(y.WindowTitleGlowLabels,aA);
table.insert(y.WindowTitleGlowLabels,aB);
table.insert(y.WindowTitleLabels,{
PrefixLabel=ay;
DotLabel=az;
DomainLabel=aA;
SuffixLabel=aB;
OffsetX=ax.X;
OffsetY=ax.Y;
IsGlow=true;
});
addWindowTitleGradient(ay);
end;

local aw=y:CreateLabel{
Position=UDim2.new(0.5,0,0,0);
Size=UDim2.new(0,0,0,25);
Text='';
TextSize=16;
TextStrokeTransparency=0.55;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=2;
Parent=ao;
};

local ax=y:CreateLabel{
Position=UDim2.new(0.5,0,0,0);
Size=UDim2.new(0,0,0,25);
Text='';
TextSize=16;
TextStrokeTransparency=0.55;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=2;
Parent=ao;
};

local ay=y:CreateLabel{
Position=UDim2.new(0.5,0,0,0);
Size=UDim2.new(0,0,0,25);
Text='';
TextSize=16;
TextStrokeTransparency=0.55;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=2;
Parent=ao;
};

local az=y:CreateLabel{
Position=UDim2.new(0.5,0,0,0);
Size=UDim2.new(0,0,0,25);
Text='';
TextSize=16;
TextStrokeTransparency=0.55;
TextXAlignment=Enum.TextXAlignment.Left;
Visible=false;
ZIndex=2;
Parent=ao;
};

y.RegistryMap[aw].Properties.TextColor3=function()
return y.WindowTitleGradientEnabled and Color3.new(1,1,1)or y.FontColor
end;
y.RegistryMap[ay].Properties.TextColor3=function()
return y.WindowTitleDomainColorEnabled
and(y.WindowTitleDomainColor or y.AccentColor)
or y.FontColor
end;
y.RegistryMap[ax].Properties.TextColor3=function()
return y.WindowTitleDomainColorEnabled
and(y.WindowTitleDomainColor or y.AccentColor)
or y.FontColor
end;
table.insert(y.WindowTitleLabels,{
PrefixLabel=aw;
DotLabel=ax;
DomainLabel=ay;
SuffixLabel=az;
OffsetX=0;
OffsetY=0;
IsGlow=false;
});
addWindowTitleGradient(aw);
y:RefreshWindowTitleDomain();

local aA=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
Position=UDim2.new(0,8,0,25);
Size=UDim2.new(1,-16,1,-33);
ZIndex=1;
Parent=ao;
});

y:AddToRegistry(aA,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
y:RegisterCustomBackgroundPanel(aA);

local aB=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
BorderMode=Enum.BorderMode.Inset;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
ZIndex=1;
Parent=aA;
});

y:AddToRegistry(aB,{
BackgroundColor3='BackgroundColor';
});
y:RegisterCustomBackgroundPanel(aB);


local aC=y:Create(af and'ScrollingFrame'or'Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,8,0,32);
Size=UDim2.new(0,130,1,-40);
ZIndex=1;
Parent=aB;
});

if af then
y:Create(aC,{
Active=true;
BorderSizePixel=0;
BottomImage='';
CanvasSize=UDim2.fromOffset(0,0);
ElasticBehavior=Enum.ElasticBehavior.WhenScrollable;
ScrollBarImageColor3=y.AccentColor;
ScrollBarThickness=2;
ScrollingDirection=Enum.ScrollingDirection.X;
TopImage='';
});
y:AddToRegistry(aC,{ScrollBarImageColor3='AccentColor';});
end;

local aD=y:Create('UIListLayout',{
Padding=UDim.new(0,4);
FillDirection=Enum.FillDirection.Vertical;
HorizontalAlignment=Enum.HorizontalAlignment.Center;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aC;
});

y.TabArea=aC;
y.TabListLayout=aD;

local function refreshTabLayout()
if not aC.Parent or not aD.Parent then return end;

aD.Padding=UDim.new(0,y.TabSpacing or 0);
local aE=aD.AbsoluteContentSize.X;
local aF=aC.AbsoluteSize.X;
local aG=getHorizontalAlignmentEnum(y.TabAlignment);

if af and aE>aF then
aG=Enum.HorizontalAlignment.Left;
end;
aD.HorizontalAlignment=aG;

if af then
aC.CanvasSize=UDim2.fromOffset(math.max(aE+4,aF),0);
end;
end;

y.RefreshTabLayout=refreshTabLayout;

if af then
aD:GetPropertyChangedSignal'AbsoluteContentSize':Connect(refreshTabLayout);
aC:GetPropertyChangedSignal'AbsoluteSize':Connect(refreshTabLayout);
end;
task.defer(refreshTabLayout);

local aE=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderSizePixel=0;
Position=UDim2.new(0,144,0,32);
Size=UDim2.new(1,-152,1,-40);
ZIndex=2;
Parent=aB;
});


y:AddToRegistry(aE,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
});
y:RegisterCustomBackgroundPanel(aE);

function ah.SetWindowTitle(aF,aG)
aG=tostring(aG or'');
y.WindowTitleText=aG;
y:RefreshWindowTitleDomain();
end;

function ah.AddTab(aF,aG,aH)
local aI=type(aG)=='string'
and(aG:lower()=='ui settings'or aG:lower()=='settings')
and not aH;
local aJ=y:Translate((aI or aH)and'Settings'or aG);
local aK={
Groupboxes={};
Tabboxes={};
};

local aL=af and 14 or 16;
y:GetTextBounds(aJ,y.Font,aL);

local aM=y:Create('Frame',{
Active=true;
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Size=UDim2.new(1,-8,0,30);
ZIndex=1;
Parent=aC;
});
local aN=Instance.new('UICorner',aM)
aN.CornerRadius=UDim.new(0,6)

y:AddToRegistry(aM,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});

y:CreateLabel{
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,-1);
Text=aJ;
TextSize=aL;
ZIndex=1;
Parent=aM;
};

local aO=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,1,0);
Size=UDim2.new(1,0,0,1);
BackgroundTransparency=1;
ZIndex=3;
Parent=aM;
});

y:AddToRegistry(aO,{
BackgroundColor3='MainColor';
});

local aP=y:Create('Frame',{
Name='TabFrame',
BackgroundTransparency=1;
Position=UDim2.new(0,0,0,0);
Size=UDim2.new(1,0,1,0);
Visible=false;
ZIndex=2;
Parent=aE;
});
aK.TabFrame=aP;

local aQ=8;
local aR=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,7,0,7);
Size=UDim2.new(1,-14,1,-14);
ZIndex=2;
Parent=aP;
});

y:Create('UIListLayout',{
Padding=UDim.new(0,aQ);
FillDirection=Enum.FillDirection.Horizontal;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=aR;
});

local aS={};
local aT=-((ae.Columns-1)*aQ)/ae.Columns;

for aU=1,ae.Columns do
local aV=y:Create('ScrollingFrame',{
BackgroundTransparency=1;
BorderSizePixel=0;
Size=UDim2.new(1/ae.Columns,aT,1,0);
CanvasSize=UDim2.new(0,0,0,0);
BottomImage='';
TopImage='';
ScrollBarThickness=af and 3 or 0;
ScrollBarImageColor3=y.AccentColor;
LayoutOrder=aU;
ZIndex=2;
Parent=aR;
});

if af then
y:AddToRegistry(aV,{ScrollBarImageColor3='AccentColor';});
end;

y:Create('UIListLayout',{
Padding=UDim.new(0,ae.GroupboxPadding or 8);
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
HorizontalAlignment=Enum.HorizontalAlignment.Center;
Parent=aV;
});

aV.UIListLayout:GetPropertyChangedSignal'AbsoluteContentSize':Connect(function()
aV.CanvasSize=UDim2.fromOffset(0,aV.UIListLayout.AbsoluteContentSize.Y);
end);

aS[aU]=aV;
end;

local aU=math.min(2,ae.Columns);

local function resolveColumn(aV)
if type(aV)~='number'then
return 1
end;

return math.clamp(math.floor(aV),1,ae.Columns)
end;

local function getNextRightColumn()
if ae.Columns<3 or not ae.AutoDistributeRight then
return ae.Columns
end;

local aV=aU;
aU=aU+1;
if aU>ae.Columns then
aU=2;
end;

return aV
end;

aK.Columns=aS;
function aK.ShowTab(aV)

for aW,aX in next,ah.Tabs do
aX:HideTab();
end;

aO.BackgroundTransparency=0;
aM.BackgroundColor3=y.MainColor;
y.RegistryMap[aM].Properties.BackgroundColor3='MainColor';
aP.Visible=true;
end;

function aK.ShowTab(aV)
for aW,aX in next,ah.Tabs do
aX:HideTab();
end;

aO.BackgroundTransparency=0;
aM.BackgroundColor3=y.MainColor;
y.RegistryMap[aM].Properties.BackgroundColor3='MainColor';


aP.Visible=true;
aP.Position=UDim2.new(0,15,0,0);

game:GetService"TweenService":Create(
aP,
TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
{Position=UDim2.new(0,0,0,0)}
):Play()
end;

function aK.HideTab(aV)
aO.BackgroundTransparency=1;
aM.BackgroundColor3=y.BackgroundColor;
y.RegistryMap[aM].Properties.BackgroundColor3='BackgroundColor';
aP.Visible=false;
end;

function aK.SetLayoutOrder(aV,aW)
aM.LayoutOrder=aW;
aD:ApplyLayout();
end;

function aK.AddGroupbox(aV,aW)
local aX={};
local aY=resolveColumn(aW.Side);

local aZ=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,0,24);
ZIndex=2;
Parent=aS[aY];
});

y:AddToRegistry(aZ,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
y:RegisterCustomBackgroundPanel(aZ);

local a_=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-2,1,-2);
Position=UDim2.new(0,1,0,1);
ZIndex=4;
Parent=aZ;
});

y:AddToRegistry(a_,{
BackgroundColor3='BackgroundColor';
});
y:RegisterCustomBackgroundPanel(a_);

local a0=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=5;
Parent=a_;
});

y:AddToRegistry(a0,{
BackgroundColor3='AccentColor';
});

y:CreateLabel{
Size=UDim2.new(1,0,0,18);
Position=UDim2.new(0,4,0,2);
TextSize=14;
Text=y:Translate(aW.Name);
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=a_;
};

local a1=y:CreateLabel{
Size=UDim2.new(0,20,0,18),
Position=UDim2.new(1,-20,0,2),
TextSize=14,
Text="▼",
TextXAlignment=Enum.TextXAlignment.Right,
ZIndex=6,
Parent=a_
}

local a2=false
local a3=y:Create('TextButton',{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,20),
Position=UDim2.new(0,0,0,0),
Text="",
ZIndex=10,
Parent=a_
})

a3.MouseButton1Click:Connect(function()
a2=not a2
a1.Text=a2 and"▲"or"▼"

local E=game:GetService"TweenService"
local F=TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)

if a2 then

aX.Container.Visible=false


E:Create(aZ,F,{
Size=UDim2.new(1,0,0,24)
}):Play()
else

aX.Container.Visible=true


aX:Resize()
local G=aZ.Size


aZ.Size=UDim2.new(1,0,0,24)
E:Create(aZ,F,{
Size=G
}):Play()
end
end)

local E=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,4,0,20);
Size=UDim2.new(1,-4,1,-20);
ZIndex=1;
Parent=a_;
});

y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=E;
});

function aX.Resize(F)
local G=0;

for H,I in next,aX.Container:GetChildren()do
if(not I:IsA'UIListLayout')and I.Visible then
G=G+I.Size.Y.Offset;
end;
end;

aZ.Size=UDim2.new(1,0,0,20+G+2+2);
end;

aX.Container=E;
aX.Holder=aZ;
setmetatable(aX,ab);

aX:AddBlank(3);
aX:Resize();

aK.Groupboxes[aW.Name]=aX;

return aX
end;

function aK.AddLeftGroupbox(aV,aW)
return aK:AddGroupbox{Side=1;Name=aW;}
end;

function aK.AddCenterGroupbox(aV,aW)
return aK:AddGroupbox{Side=math.min(2,ae.Columns);Name=aW;}
end;

function aK.AddMiddleGroupbox(aV,aW)
return aK:AddCenterGroupbox(aW)
end;

function aK.AddColumnGroupbox(aV,aW,aX)
return aK:AddGroupbox{Side=aW;Name=aX;}
end;

function aK.AddRightGroupbox(aV,aW)
return aK:AddGroupbox{Side=getNextRightColumn();Name=aW;}
end;

function aK.AddPlayerList(aV,aW)
aW=aW or{};

aR.Visible=false;

local aX={Players={};Items={};Rows={};};
local aY=af and y.DeviceClass=='Phone';
local aZ;
local a_=0;

local a0=y:Create('Frame',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Position=UDim2.fromOffset(7,7);
Size=UDim2.new(1,-14,1,-14);
ZIndex=3;
Parent=aP;
});
y:AddToRegistry(a0,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});

local a1=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
Position=UDim2.fromOffset(6,6);
Size=UDim2.new(1,-84,0,21);
ZIndex=4;
Parent=a0;
});
y:AddToRegistry(a1,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});

local a2=y:Create('TextBox',{
BackgroundTransparency=1;
ClearTextOnFocus=false;
Font=y.Font;
PlaceholderText=y:Translate'Search here';
PlaceholderColor3=Color3.fromRGB(125,125,125);
Position=UDim2.fromOffset(5,0);
Size=UDim2.new(1,-10,1,0);
Text='';
TextColor3=y.FontColor;
TextSize=14;
TextXAlignment=Enum.TextXAlignment.Left;
ZIndex=5;
Parent=a1;
});
y:AddToRegistry(a2,{TextColor3='FontColor';});

if aY then
a2.Text='';
a1.Visible=false;
end;

local a3=y:Create('TextButton',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
Position=UDim2.new(1,-72,0,6);
Size=UDim2.fromOffset(66,21);
AutoButtonColor=false;
Font=y.Font;
Text=y:Translate'Refresh';
TextColor3=y.FontColor;
TextSize=14;
ZIndex=5;
Parent=a0;
});
if aY then
a3.Position=UDim2.fromOffset(6,6);
a3.Size=UDim2.new(1,-12,0,25);
end;
y:AddToRegistry(a3,{
BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';TextColor3='FontColor';
});

local E=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
Position=UDim2.fromOffset(6,aY and 35 or 32);
Size=UDim2.new(1,-12,0,20);
ZIndex=4;
Parent=a0;
});
y:AddToRegistry(E,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});

local function addLabel(F,G,H,I,J)
return y:CreateLabel{
Position=H;
Size=I;
Text=G;
TextSize=14;
TextTruncate=Enum.TextTruncate.AtEnd;
TextXAlignment=J or Enum.TextXAlignment.Left;
ZIndex=9;
Parent=F;
}
end;

addLabel(
E,
y:Translate'Name',
UDim2.fromScale(0,0),
aY and UDim2.new(0.7,0,1,0)or UDim2.new(0.5,0,1,0),
Enum.TextXAlignment.Center
);
local F=addLabel(E,y:Translate'UserId',UDim2.fromScale(0.5,0),UDim2.new(0.25,0,1,0),Enum.TextXAlignment.Center);
addLabel(
E,
y:Translate'Priority',
aY and UDim2.fromScale(0.7,0)or UDim2.fromScale(0.75,0),
aY and UDim2.new(0.3,0,1,0)or UDim2.new(0.25,0,1,0),
Enum.TextXAlignment.Center
);
F.Visible=not aY;

local G=y:Create('ScrollingFrame',{
BackgroundColor3=y.BackgroundColor;
BackgroundTransparency=0;
BorderColor3=y.OutlineColor;
Position=UDim2.fromOffset(6,aY and 55 or 52);
Size=aY
and UDim2.new(1,-12,1,-133)
or UDim2.new(1,-12,1,-174);
BottomImage='';
TopImage='';
ScrollBarThickness=2;
CanvasSize=UDim2.fromOffset(0,0);
ZIndex=4;
Parent=a0;
});
y:AddToRegistry(G,{
BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';ScrollBarImageColor3='AccentColor';
});

local H=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
Position=aY
and UDim2.new(0,6,1,-70)
or UDim2.new(0,6,1,-116);
Size=aY
and UDim2.new(1,-12,0,64)
or UDim2.new(1,-12,0,110);
ZIndex=7;
Parent=a0;
});
y:AddToRegistry(H,{BackgroundColor3='BackgroundColor';BorderColor3='OutlineColor';});

local I=y:Create('ImageLabel',{
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
Position=UDim2.fromOffset(8,18);
Size=UDim2.fromOffset(74,74);
Image='';
Visible=not aY;
ZIndex=8;
Parent=H;
});
y:AddToRegistry(I,{BackgroundColor3='MainColor';BorderColor3='OutlineColor';});

local J=aY and 8 or 90;
local K=aY
and UDim2.new(0.53,-12,0,18)
or UDim2.new(0.48,-92,0,18);
local L=addLabel(H,y:TranslateFormat('Public: %s','???'),UDim2.fromOffset(J,aY and 4 or 26),K);
local M=addLabel(H,y:TranslateFormat('Username: %s','???'),UDim2.fromOffset(J,aY and 22 or 46),K);
local N=addLabel(H,y:TranslateFormat('UserId: %s','???'),UDim2.fromOffset(J,aY and 40 or 66),K);

local function priorityColor(O)
local P=y.PlayerStatusColors;
if O=='Enemy'then return P and P.Target or Color3.fromRGB(255,220,0)end;
if O=='Friendly'then return P and P.Friendly or Color3.fromRGB(0,255,0)end;
if O=='LocalPlayer'then return Color3.fromRGB(130,130,130)end;
return y.FontColor
end;

local function unregisterTree(O)
y:RemoveFromRegistry(O);
for P,Q in ipairs(O:GetDescendants())do
y:RemoveFromRegistry(Q);
end;
end;

local O;
local P;
local Q;
local R=false;

local function setPriority(S,T)
local U=S and aX.Players[S];
if not U then return end;
if U.Player==r then
O();
return
end;
if T~='Neutral'and T~='Friendly'and T~='Enemy'then return end;
U.Priority.Text=T;
O();
P();
if type(aW.PriorityChanged)=='function'then
y:SafeCallback(aW.PriorityChanged,U.Player,T);
end;
end;

local S=aK:AddRightGroupbox'Priority';
local T=aY and 7
or((af and y.DeviceClass=='Tablet')and 24 or 30);
Q=S:AddDropdown('PlayerList_Priority',{
Values={'Neutral','Friendly','Enemy'};
Default='Neutral';
Callback=function(U)
if not R then setPriority(aZ,U);end;
end;
});
S.Holder.Parent=H;
S.Holder.Position=UDim2.new(0.55,0,0,T);
S.Holder.Size=UDim2.new(0.45,-8,0,49);
S.Holder.ZIndex=11;
for U,V in ipairs(S.Holder:GetDescendants())do
if V:IsA'GuiObject'then V.ZIndex=math.max(V.ZIndex,12);end;
end;

local U=aK:AddRightGroupbox'LocalPlayer';
local V=U:AddToggle('PlayerList_AreWeSerious',{
Text='Are we serious?';
Default=false;
Tooltip='You cannot assign a priority to the local player.';
Callback=function()end;
});
U.Holder.Parent=H;
U.Holder.Position=UDim2.new(0.55,0,0,T);
U.Holder.Size=UDim2.new(0.45,-8,0,49);
U.Holder.Visible=false;
U.Holder.ZIndex=11;
for W,X in ipairs(U.Holder:GetDescendants())do
if X:IsA'GuiObject'then X.ZIndex=math.max(X.ZIndex,12);end;
end;

local function syncPriorityDropdown(W)
R=true;
Q:SetValue(W=='LocalPlayer'and'Neutral'or W);
R=false;
end;

O=function()
local W=aZ and aX.Players[aZ];
if not W then
L.Text=y:TranslateFormat('Public: %s','???');M.Text=y:TranslateFormat('Username: %s','???');N.Text=y:TranslateFormat('UserId: %s','???');
I.Image='';
S.Holder.Visible=true;
U.Holder.Visible=false;
syncPriorityDropdown'Neutral';
return
end;

local X=W.Player;
local Y=X==r;
S.Holder.Visible=not Y;
U.Holder.Visible=Y;
L.Text=y:TranslateFormat('Public: %s',X.DisplayName);
M.Text=y:TranslateFormat('Username: %s',X.Name);
N.Text=y:TranslateFormat('UserId: %s',tostring(X.UserId));
syncPriorityDropdown(W.Priority.Text);

a_=a_+1;
local Z=a_;
I.Image='';
task.spawn(function()
local _,a4=pcall(function()
return l:GetUserThumbnailAsync(X.UserId,Enum.ThumbnailType.AvatarBust,Enum.ThumbnailSize.Size100x100)
end);
if _ and Z==a_ and aZ==X.Name then I.Image=a4;end;
end);
end;

local function selectPlayer(a4)
if not aX.Players[a4]then return end;
aZ=a4;
O();
P();
end;

P=function()
for a4,W in ipairs(aX.Rows)do unregisterTree(W);W:Destroy();end;
table.clear(aX.Rows);

local a4=aY and''or a2.Text:lower();
local W={};
for X,Y in next,aX.Players do
local Z=Y.Player;
local _=(X..' '..Z.DisplayName..' '..tostring(Z.UserId)):lower();
if a4==''or _:find(a4,1,true)then table.insert(W,X);end;
end;
table.sort(W,function(X,Y)return X:lower()<Y:lower()end);

local X=aY and 26 or 20;
for Y,Z in ipairs(W)do
local _=aX.Players[Z];
local a5=y:Create('Frame',{
BackgroundColor3=Z==aZ and y.AccentColorDark or y.BackgroundColor;
BackgroundTransparency=Z==aZ and 0 or 1;
BorderSizePixel=0;
Position=UDim2.fromOffset(0,(Y-1)*X);
Size=UDim2.new(1,-2,0,X);
ZIndex=5;
Parent=G;
});
y:AddToRegistry(a5,{BackgroundColor3=function()
return Z==aZ and y.AccentColorDark or y.BackgroundColor
end;});
local a6=addLabel(
a5,
Z,
UDim2.fromOffset(5,0),
aY and UDim2.new(0.7,-5,1,0)or UDim2.new(0.5,-5,1,0)
);
local a7=y.ExploitFlags;
if a7 and a7[_.Player.UserId]then
a6.RichText=true;
a6.Text=Z..' <font color="#ff2d2d">(!)</font>';
end;
if not aY then
addLabel(a5,tostring(_.Player.UserId),UDim2.fromScale(0.5,0),UDim2.new(0.25,0,1,0),Enum.TextXAlignment.Center);
end;
local a8=addLabel(
a5,
y:Translate(_.Priority.Text),
aY and UDim2.fromScale(0.7,0)or UDim2.fromScale(0.75,0),
aY and UDim2.new(0.3,-5,1,0)or UDim2.new(0.25,-5,1,0),
Enum.TextXAlignment.Right
);
a8.TextColor3=priorityColor(_.Priority.Text);
local a9=y:Create('TextButton',{
Active=true;
AutoButtonColor=false;
BackgroundTransparency=1;
Size=UDim2.fromScale(1,1);
Text='';
ZIndex=10;
Parent=a5;
});
if aY then
y:GiveSignal(a9.Activated:Connect(function()
selectPlayer(Z);
end));
else
y:BindClick(a9,function()selectPlayer(Z);end);
end;
table.insert(aX.Rows,a5);
_.Background=a5;
end;
G.CanvasSize=UDim2.fromOffset(0,#W*X);
end;

function aX.AddPlayer(a4,a5)
if not a5 or a4.Players[a5.Name]then return end;
a4.Players[a5.Name]={
Player=a5;
Priority={Text=a5==r and'LocalPlayer'or'Neutral'};
};
if not aZ then aZ=a5.Name;end;
O();P();
end;

function aX.RemovePlayer(a4,a5)
local a6=type(a5)=='string'and a5 or a5 and a5.Name;
if not a6 or not a4.Players[a6]then return end;
a4.Players[a6]=nil;
if aZ==a6 then aZ=next(a4.Players);end;
O();P();
end;

function aX.Sync(a4)
local a5={};
for a6,a7 in ipairs(l:GetPlayers())do
a5[a7.Name]=true;
if not a4.Players[a7.Name]then
a4.Players[a7.Name]={
Player=a7;
Priority={Text=a7==r and'LocalPlayer'or'Neutral'};
};
end;
end;
for a6 in next,a4.Players do if not a5[a6]then a4.Players[a6]=nil;end;end;
if not aZ or not a4.Players[aZ]then aZ=next(a4.Players);end;
O();P();
end;

function aX.SetPriority(a4,a5,a6)
local a7=type(a5)=='string'and a5 or a5 and a5.Name;
setPriority(a7,a6);
end;

function aX.GetPriority(a4,a5)
local a6=type(a5)=='string'and a5 or a5 and a5.Name;
local a7=a6 and a4.Players[a6];
return a7 and a7.Priority.Text or'Neutral'
end;

function aX.GetSelectedPlayer(a4)
local a5=aZ and a4.Players[aZ];
return a5 and a5.Player or nil
end;

function aX.Refresh(a4)
O();
P();
end;

a2:GetPropertyChangedSignal'Text':Connect(P);

local a4=Instance.new'BindableEvent';
y:BindClick(a3,function()aX:Sync();a4:Fire();end);
aX.Items.Refresh={Button=a3;MouseButton1Click=a4.Event;};
aX.Items.Search=a2;
aX.Items.Priority=Q;
aX.Items.LocalPlayerToggle=V;
aX.Holder=a0;

aX:Sync();
y:GiveSignal(l.PlayerAdded:Connect(function(a5)aX:AddPlayer(a5);end));
y:GiveSignal(l.PlayerRemoving:Connect(function(a5)aX:RemovePlayer(a5);end));

return aX
end;

function aK.AddTabbox(aV,aW)
local aX={
Tabs={};
};
local aY=resolveColumn(aW.Side);

local aZ=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Size=UDim2.new(1,0,0,0);
ZIndex=2;
Parent=aS[aY];
});

y:AddToRegistry(aZ,{
BackgroundColor3='BackgroundColor';
BorderColor3='OutlineColor';
});
y:RegisterCustomBackgroundPanel(aZ);

local a_=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(1,-2,1,-2);
Position=UDim2.new(0,1,0,1);
ZIndex=4;
Parent=aZ;
});

y:AddToRegistry(a_,{
BackgroundColor3='BackgroundColor';
});
y:RegisterCustomBackgroundPanel(a_);

local a0=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=10;
Parent=a_;
});

y:AddToRegistry(a0,{
BackgroundColor3='AccentColor';
});

local a1=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,0,0,1);
Size=UDim2.new(1,0,0,18);
ZIndex=5;
Parent=a_;
});

y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Horizontal;
HorizontalAlignment=Enum.HorizontalAlignment.Left;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=a1;
});

function aX.AddTab(a2,a3)
local a4={};

local a5=y:Create('Frame',{
Active=true;
BackgroundColor3=y.MainColor;
BorderColor3=Color3.new(0,0,0);
Size=UDim2.new(0.5,0,1,0);
ZIndex=6;
Parent=a1;
});

y:AddToRegistry(a5,{
BackgroundColor3='MainColor';
});

y:CreateLabel{
Size=UDim2.new(1,0,1,0);
TextSize=14;
Text=y:Translate(a3);
TextXAlignment=Enum.TextXAlignment.Center;
ZIndex=7;
Parent=a5;
};

local a6=y:Create('Frame',{
BackgroundColor3=y.BackgroundColor;
BorderSizePixel=0;
Position=UDim2.new(0,0,1,0);
Size=UDim2.new(1,0,0,1);
Visible=false;
ZIndex=9;
Parent=a5;
});

y:AddToRegistry(a6,{
BackgroundColor3='BackgroundColor';
});

local a7=y:Create('Frame',{
BackgroundTransparency=1;
Position=UDim2.new(0,4,0,20);
Size=UDim2.new(1,-4,1,-20);
ZIndex=1;
Visible=false;
Parent=a_;
});

y:Create('UIListLayout',{
FillDirection=Enum.FillDirection.Vertical;
SortOrder=Enum.SortOrder.LayoutOrder;
Parent=a7;
});

function a4.Show(a8)
for a9,E in next,aX.Tabs do
E:Hide();
end;

a7.Visible=true;
a6.Visible=true;

a5.BackgroundColor3=y.BackgroundColor;
y.RegistryMap[a5].Properties.BackgroundColor3='BackgroundColor';

a4:Resize();
end;

function a4.Hide(a8)
a7.Visible=false;
a6.Visible=false;

a5.BackgroundColor3=y.MainColor;
y.RegistryMap[a5].Properties.BackgroundColor3='MainColor';
end;

function a4.Resize(a8)
local a9=0;

for E,F in next,aX.Tabs do
a9=a9+1;
end;

for E,F in next,a1:GetChildren()do
if not F:IsA'UIListLayout'then
F.Size=UDim2.new(1/a9,0,1,0);
end;
end;

if(not a7.Visible)then
return
end;

local E=0;

for F,G in next,a4.Container:GetChildren()do
if(not G:IsA'UIListLayout')and G.Visible then
E=E+G.Size.Y.Offset;
end;
end;

aZ.Size=UDim2.new(1,0,0,20+E+2+2);
end;

y:BindClick(a5,function(a8)
if not y:MouseIsOverOpenedFrame(a8)then
a4:Show();
a4:Resize();
end;
end);

a4.Container=a7;
aX.Tabs[a3]=a4;

setmetatable(a4,ab);

a4:AddBlank(3);
a4:Resize();


if#a1:GetChildren()==2 then
a4:Show();
end;

return a4
end;

aK.Tabboxes[aW.Name or'']=aX;

return aX
end;

function aK.AddLeftTabbox(aV,aW)
return aK:AddTabbox{Name=aW,Side=1;}
end;

function aK.AddCenterTabbox(aV,aW)
return aK:AddTabbox{Name=aW,Side=math.min(2,ae.Columns);}
end;

function aK.AddMiddleTabbox(aV,aW)
return aK:AddCenterTabbox(aW)
end;

function aK.AddColumnTabbox(aV,aW,aX)
return aK:AddTabbox{Name=aX,Side=aW;}
end;

function aK.AddRightTabbox(aV,aW)
return aK:AddTabbox{Name=aW,Side=getNextRightColumn();}
end;

y:BindClick(aM,function()
aK:ShowTab();
end);


if#aE:GetChildren()==1 then
aK:ShowTab();
end;

if aI then
local aV=aK:AddCenterGroupbox'Interface';

aV:AddToggle('Settings_ShowWatermark',{
Text='Show watermark';
Default=false;
Callback=function(aW)
y:SetWatermarkVisibility(aW);
end;
});

aV:AddInput('Settings_WatermarkText',{
Text='Watermark text';
Default=y.WatermarkTemplate;
Callback=function(aW)
y:SetWatermarkTemplate(aW);
end;
});

aV:AddInput('Settings_CustomScriptName',{
Text='Script name';
Default=y.WindowTitleText;
MaxLength=64;
Tooltip='Changes the title displayed at the top of the menu.';
Callback=function(aW)
ah:SetWindowTitle(aW);
end;
});

aV:AddDropdown('Settings_WindowTitleAlignment',{
Text='Title alignment';
Values={'Left','Center','Right'};
Default=y.WindowTitleAlignment;
Multi=false;
Tooltip='Aligns the complete window title, including domain color, glow and gradient layers.';
Callback=function(aW)
y:SetWindowTitleAlignment(aW);
end;
});

aV:AddDropdown('Settings_TabAlignment',{
Text='Tab alignment';
Values={'Left','Center','Right'};
Default=y.TabAlignment;
Multi=false;
Tooltip='Aligns the row of page-selection tabs.';
Callback=function(aW)
y:SetTabAlignment(aW);
end;
});

aV:AddSlider('Settings_TabSpacing',{
Text='Tab spacing';
Min=0;
Max=30;
Default=y.TabSpacing;
Rounding=0;
Suffix=' px';
Tooltip='Sets the distance between page-selection tabs.';
Callback=function(aW)
y:SetTabSpacing(aW);
end;
});

local aW=aV:AddToggle('Settings_WindowTitleDomainColor',{
Text='Custom domain color';
Default=false;
Tooltip='Colors only the first dot and domain token, stopping at whitespace.';
Callback=function(aW)
y:SetWindowTitleDomainColorVisibility(aW);
end;
});

aW:AddColorPicker('Settings_WindowTitleDomainColorValue',{
Default=y.WindowTitleDomainColor;
Title='Domain color';
Callback=function(aX)
y:SetWindowTitleDomainColor(aX);
end;
});

aV:AddToggle('Settings_ShowKeybinds',{
Text='Show keybinds';
Default=false;
Callback=function(aX)
y:SetKeybindVisibility(aX);
end;
});

if af then
local aX=y:GetMobileBindOptions();
if#aX>0 then
aV:AddDropdown('Settings_VisibleMobileBinds',{
Text='Visible touch binds';
Values=aX;
Default=aX;
Multi=true;
AllowNull=true;
FormatValue=function(aY)
local aZ,a_=string.match(tostring(aY),'^(.*) %[([^%]]*)%]$');
if not aZ then return aY end;
return string.format('%s [%s]',y:Translate(aZ,true),a_)
end;
Callback=function(aY)
y:SetVisibleMobileBinds(aY);
end;
});
end;

aV:AddDropdown('Settings_MobileMenuButtonStyle',{
Text='Mobile menu button';
Values={'Compact D','Text button'};
Default='Compact D';
Multi=false;
Callback=function(aY)
y:SetMobileToggleStyle(aY);
end;
});
end;

aV:AddToggle('Settings_WindowTitleGlow',{
Text='Title glow';
Default=false;
Callback=function(aX)
y:SetWindowTitleGlowVisibility(aX);
end;
});

local aX=aV:AddToggle('Settings_WindowTitleGradient',{
Text='Title gradient';
Default=false;
Callback=function(aX)
y:SetWindowTitleGradientVisibility(aX);
end;
});

aX:AddColorPicker('Settings_WindowTitleGradientStart',{
Default=y.WindowTitleGradientStart;
Title='Gradient start';
Callback=function(aY)
y:SetWindowTitleGradientStart(aY);
end;
});

aV:AddLabel'Gradient end':AddColorPicker('Settings_WindowTitleGradientEnd',{
Default=y.WindowTitleGradientEnd;
Title='Gradient end';
Callback=function(aY)
y:SetWindowTitleGradientEnd(aY);
end;
});

local aY=aV:AddSlider('Settings_WindowTitleGradientRotation',{
Text='Gradient rotation';
Min=0;
Max=360;
Default=0;
Rounding=0;
Suffix='°';
Callback=function(aY)
y:SetWindowTitleGradientRotation(aY);
end;
});

aV:AddToggle('Settings_WindowTitleGradientSpin',{
Text='Gradient spin';
Default=false;
Tooltip='Continuously rotates the title gradient and updates the rotation slider.';
Callback=function(aZ)
y:SetWindowTitleGradientSpin(aZ);

if aZ and not aX.Value then
aX:SetValue(true);
end;
end;
});

aV:AddSlider('Settings_WindowTitleGradientSpinSpeed',{
Text='Spin speed';
Min=10;
Max=360;
Default=90;
Rounding=0;
Suffix='°/s';
Callback=function(aZ)
y:SetWindowTitleGradientSpinSpeed(aZ);
end;
});

local aZ=0;
y:GiveSignal(q:Connect(function(a_)
if not y.WindowTitleGradientSpinEnabled then
aZ=0;
return
end;

aZ=aZ+a_;
if aZ<3.333333333333333E-2 then return end;

local a0=math.floor(
((y.WindowTitleGradientRotation or 0)
+aZ*y.WindowTitleGradientSpinSpeed)%360+0.5
);
aZ=0;
aY:SetValue(a0);
end));

end;

ah.Tabs[aG]=aK;
return aK
end;

local aF=y:Create('TextButton',{
BackgroundTransparency=1;
Size=UDim2.new(0,0,0,0);
Visible=true;
Text='';
Modal=false;
Parent=t;
});

local aG;
local aH;
if af then
aG=y:Create('Frame',{
AnchorPoint=Vector2.new(1,0);
BackgroundColor3=Color3.new(0,0,0);
BorderColor3=Color3.new(0,0,0);
Position=UDim2.new(1,-12,0,12);
Size=UDim2.fromOffset(38,38);
ZIndex=250;
Parent=t;
});

aH=y:Create('TextButton',{
AutoButtonColor=false;
BackgroundColor3=y.MainColor;
BorderColor3=y.OutlineColor;
BorderMode=Enum.BorderMode.Inset;
Font=y.Font;
Position=UDim2.fromOffset(1,1);
Size=UDim2.new(1,-2,1,-2);
Text='d';
TextColor3=y.FontColor;
TextSize=18;
TextStrokeTransparency=0;
ZIndex=251;
Parent=aG;
});
y:ApplyTextStroke(aH);

y:Create('UIGradient',{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1));
ColorSequenceKeypoint.new(1,Color3.fromRGB(212,212,212));
};
Rotation=90;
Parent=aH;
});

local aI=y:Create('Frame',{
BackgroundColor3=y.AccentColor;
BorderSizePixel=0;
Size=UDim2.new(1,0,0,2);
ZIndex=252;
Parent=aH;
});

y:AddToRegistry(aH,{
BackgroundColor3='MainColor';
BorderColor3='OutlineColor';
TextColor3='FontColor';
});
y:AddToRegistry(aI,{BackgroundColor3='AccentColor';});
y.MobileToggle=aG;
end;

local aI=false;
local aJ=false;
local aK=true;
local aL;
local aM;
y.WindowFocused=true;

y.MobileToggleStyle=y.MobileToggleStyle or'Compact D';
function y.SetMobileToggleStyle(aN,aO)
if not aG or not aH then return end;

local aP=aO~='Text button';
y.MobileToggleStyle=aP and'Compact D'or'Text button';
aG.Size=aP and UDim2.fromOffset(38,38)or UDim2.fromOffset(92,32);
aH.TextSize=aP and 18 or 14;
aH.Text=aP
and'd'
or(aI and'rat_hook | hide'or'rat_hook | menu');
end;

y:SetMobileToggleStyle(y.MobileToggleStyle);

if not af then
local aN;

local function destroyCursorVisuals()
if aL then
pcall(function()
aL.Visible=false;
aM.Visible=false;
end);
end;
for aO,aP in ipairs(aN or{})do
pcall(function()aP:Destroy()end);
end;
aN=nil;
aL=nil;
aM=nil;
end;

local function buildDrawingCursor()
local aO,aP;
local aQ=pcall(function()
aO=Drawing.new'Triangle';
aO.Thickness=1;
aO.Filled=true;
aO.Visible=false;

aP=Drawing.new'Triangle';
aP.Thickness=1;
aP.Filled=false;
aP.Color=Color3.new(0,0,0);
aP.Visible=false;
end);

if aQ and aO and aP then
aL=aO;
aM=aP;

y.CursorDrawings=y.CursorDrawings or{};
table.insert(y.CursorDrawings,aL);
table.insert(y.CursorDrawings,aM);
g.rat_hookCursorDrawings=y.CursorDrawings;
return true
end;


local aR,aS=pcall(buildGuiCursor);
if aR and aS then
aL=aS;
aM=aS;
return true
end;

return false
end;

local function buildGuiCursor()
local aO=y.MobileFovGui;
if not aO or not aO.Parent then
aO=Instance.new'ScreenGui';
aO.Name='rat_hookCursorGui';
aO.IgnoreGuiInset=true;
aO.ResetOnSpawn=false;
aO.DisplayOrder=1000;
aO.ZIndexBehavior=Enum.ZIndexBehavior.Global;

local aP=false;
local aQ=game:GetService'Players'.LocalPlayer;
local aR=aQ and aQ:FindFirstChildOfClass'PlayerGui';
if aR then
aP=pcall(function()aO.Parent=aR end);
end;
if not aP then
aP=pcall(function()aO.Parent=game:GetService'CoreGui'end);
end;
if not aP then
return nil
end;
y.MobileFovGui=aO;
end;

local aP=Instance.new'Frame';
aP.AnchorPoint=Vector2.new(0.5,0.5);
aP.Size=UDim2.fromOffset(16,16);
aP.BackgroundColor3=Color3.new(0,0,0);
aP.BackgroundTransparency=0;
aP.BorderSizePixel=0;
aP.Rotation=45;
aP.Visible=false;
aP.ZIndex=10001;
aP.Parent=aO;

local aQ=Instance.new'Frame';
aQ.AnchorPoint=Vector2.new(0.5,0.5);
aQ.Size=UDim2.fromOffset(12,12);
aQ.BackgroundColor3=Color3.new(1,1,1);
aQ.BackgroundTransparency=0;
aQ.BorderSizePixel=0;
aQ.Rotation=45;
aQ.Visible=false;
aQ.ZIndex=10002;
aQ.Parent=aO;

aN={aP,aQ};

local aR={
A=Vector2.new(0,0),
B=Vector2.new(0,0),
C=Vector2.new(0,0),
};

local function reposition()
local aS=(aR.A.X+aR.B.X+aR.C.X)/3;
local aT=(aR.A.Y+aR.B.Y+aR.C.Y)/3;
local aU=UDim2.fromOffset(aS,aT);
aP.Position=aU;
aQ.Position=aU;
end;

return setmetatable({
Remove=function()
aP:Destroy();
aQ:Destroy();
end;
},{
__index=function(aS,aT)
if aT=='PointA'then return aR.A end;
if aT=='PointB'then return aR.B end;
if aT=='PointC'then return aR.C end;
return nil
end;
__newindex=function(aS,aT,aU)
if aT=='Visible'then
local aV=aU==true;
aP.Visible=aV;
aQ.Visible=aV;
elseif aT=='Color'then
aQ.BackgroundColor3=aU;
elseif aT=='PointA'then
aR.A=aU;
reposition();
elseif aT=='PointB'then
aR.B=aU;
reposition();
elseif aT=='PointC'then
aR.C=aU;
reposition();
end;
end;
})
end;

function y.RebuildCursor(aO)
destroyCursorVisuals();

if y.ForceGuiFov then
local aP,aQ=pcall(buildGuiCursor);
if aP and aQ then
aL=aQ;
aM=aQ;
return
end;
end;

buildDrawingCursor();
end;

buildDrawingCursor();

pcall(function()
y:GiveSignal(h.WindowFocusReleased:Connect(function()
y.WindowFocused=false;
if aL then
aL.Visible=false;
aM.Visible=false;
end;
h.MouseIconEnabled=aK;
end));
end);

pcall(function()
y:GiveSignal(h.WindowFocused:Connect(function()
y.WindowFocused=true;
end));
end);
end;


function y.Toggle(aN)
if aJ then
return
end;

local aO=ae.MenuFadeTime;
aJ=true;
aI=(not aI);
if not aI then
getgenv().rat_hook_savedWinPos=aj.Position;
y:CloseOpenedFrames();
y.ActivePointerOwner=nil;
y.ActivePointerInput=nil;
end;
y:SetMobileBindEditing(aI);
aF.Modal=aI;

if aI then

aj.Visible=true;
if not af and aL then
aK=h.MouseIconEnabled;
h.MouseIconEnabled=false;
aL.Visible=true;
aM.Visible=true;
end;
else
if not af and aL then
h.MouseIconEnabled=aK;
aL.Visible=false;
aM.Visible=false;
end;
end;

if aH then
aH.Text=y.MobileToggleStyle=='Text button'
and(aI and'rat_hook | hide'or'rat_hook | menu')
or'd';
end;

local aP=o:Create(
aj,
TweenInfo.new(aO,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
{GroupTransparency=aI and 0 or 1}
);
aP:Play();

task.wait(aO);

aj.Visible=aI;
h.MouseIconEnabled=true;
aJ=false;
end

if aH then
y:GiveSignal(aH.Activated:Connect(function()
task.spawn(y.Toggle);
end));
end;

y:GiveSignal(h.InputBegan:Connect(function(aN,aO)
if ah.Destroyed then return end
if type(y.ToggleKeybind)=='table'and y.ToggleKeybind.Type=='KeyPicker'then
if aN.UserInputType==Enum.UserInputType.Keyboard and aN.KeyCode.Name==y.ToggleKeybind.Value then
task.spawn(y.Toggle)
end
elseif aN.KeyCode==Enum.KeyCode.RightControl or(aN.KeyCode==Enum.KeyCode.RightShift and(not aO))then
task.spawn(y.Toggle)
end
end))

if ae.AutoShow then task.spawn(y.Toggle)end

function ah.Destroy(aN)
if ah.Destroyed then return end;
ah.Destroyed=true;

y:CloseOpenedFrames();
y.ActivePointerOwner=nil;
y.ActivePointerInput=nil;

if aI and not af then
h.MouseIconEnabled=aK;
end;
aI=false;
aF.Modal=false;

for aO,aP in next,{aL,aM}do
local aQ=y.CursorDrawings and table.find(y.CursorDrawings,aP);
if aQ then table.remove(y.CursorDrawings,aQ);end;
pcall(function()
aP.Visible=false;
aP:Remove();
end);
end;
aL=nil;
aM=nil;

if an then
an:Disconnect();
an=nil;
end;

local aO={aj,aF,aG};
for aP,aQ in next,t:GetChildren()do
if not ah.Baseline[aQ]and not table.find(aO,aQ)then
table.insert(aO,aQ);
end;
end;

local aP={};
for aQ,aR in next,aO do
aP[aR]=true;
for aS,aT in next,aR:GetDescendants()do
aP[aT]=true;
end;
end;
y:PurgeRegistry(aP);

for aQ,aR in next,aO do
pcall(function()aR:Destroy();end);
end;
end;

ah.Holder=aj;
ah.MobileMode=af;
ah.DeviceClass=y.DeviceClass;
ah.MobileToggle=aG;

return ah
end;

local function onPlayerChange()
local ac=getPlayersString();

for ad,ae in next,x do
if ae.Type=='Dropdown'and ae.SpecialType=='Player'then
ae:SetValues(ac);
end;
end;
end;

l.PlayerAdded:Connect(onPlayerChange);
l.PlayerRemoving:Connect(onPlayerChange);

getgenv().Library=y
return y
end)()

local ab=(function()
local ab=game:GetService'HttpService'
local ac={}do
ac.Folder='LinoriaLibSettings'

ac.Library=nil
ac.BuiltInThemes={Default=
{1,ab:JSONDecode'{"FontColor":"ffffff","MainColor":"1e0a0a","AccentColor":"ff1e1e","BackgroundColor":"0f0505","OutlineColor":"501414"}'},
}

function ac.ApplyTheme(ad,ae)
local af=ad:GetCustomTheme(ae)
local ag=af or ad.BuiltInThemes[ae]

if not ag then return end

local ah=ag[2]
for aj,ak in next,af or ah do
ad.Library[aj]=Color3.fromHex(ak)

if Options[aj]then
Options[aj]:SetValueRGB(Color3.fromHex(ak))
end
end

ad:ThemeUpdate()
end

function ac.ThemeUpdate(ad)

local ae={"FontColor","MainColor","AccentColor","BackgroundColor","OutlineColor"}
for af,ag in next,ae do
if Options and Options[ag]then
ad.Library[ag]=Options[ag].Value
end
end

ad.Library.AccentColorDark=ad.Library:GetDarkerColor(ad.Library.AccentColor);
ad.Library:UpdateColorsUsingRegistry()
end

function ac.LoadDefault(ad)
local ae='Default'
local af=isfile(ad.Folder..'/Themes/default.txt')and readfile(ad.Folder..'/Themes/default.txt')

local ag=true
if af then
if ad.BuiltInThemes[af]then
ae=af
elseif ad:GetCustomTheme(af)then
ae=af
ag=false;
end
elseif ad.BuiltInThemes[ad.DefaultTheme]then
ae=ad.DefaultTheme
end

if ag then
Options.ThemeManager_ThemeList:SetValue(ae)
else
ad:ApplyTheme(ae)
end
end

function ac.SaveDefault(ad,ae)
writefile(ad.Folder..'/Themes/default.txt',ae)
end

function ac.CreateThemeManager(ad,ae)
ae:AddLabel'Background color':AddColorPicker('BackgroundColor',{Default=ad.Library.BackgroundColor});
ae:AddLabel'Main color':AddColorPicker('MainColor',{Default=ad.Library.MainColor});
ae:AddLabel'Accent color':AddColorPicker('AccentColor',{Default=ad.Library.AccentColor});
ae:AddLabel'Outline color':AddColorPicker('OutlineColor',{Default=ad.Library.OutlineColor});
ae:AddLabel'Font color':AddColorPicker('FontColor',{Default=ad.Library.FontColor});

local af={}
for ag,ah in next,ad.BuiltInThemes do
table.insert(af,ag)
end

table.sort(af,function(ag,ah)return ad.BuiltInThemes[ag][1]<ad.BuiltInThemes[ah][1]end)

ae:AddDivider()
ae:AddDropdown('ThemeManager_ThemeList',{Text='Theme list',Values=af,Default=1})

ae:AddButton('Set as default',function()
ad:SaveDefault(Options.ThemeManager_ThemeList.Value)
ad.Library:Notify(ad.Library:TranslateFormat('Set default theme to %q',Options.ThemeManager_ThemeList.Value))
end)

Options.ThemeManager_ThemeList:OnChanged(function()
ad:ApplyTheme(Options.ThemeManager_ThemeList.Value)
end)

ae:AddDivider()
ae:AddInput('ThemeManager_CustomThemeName',{Text='Custom theme name'})
ae:AddDropdown('ThemeManager_CustomThemeList',{Text='Custom themes',Values=ad:ReloadCustomThemes(),AllowNull=true,Default=1,Translate=false})
ae:AddDivider()

ae:AddButton('Save theme',function()
ad:SaveCustomTheme(Options.ThemeManager_CustomThemeName.Value)

Options.ThemeManager_CustomThemeList:SetValues(ad:ReloadCustomThemes())
Options.ThemeManager_CustomThemeList:SetValue(nil)
end):AddButton('Load theme',function()
ad:ApplyTheme(Options.ThemeManager_CustomThemeList.Value)
end)

ae:AddButton('Refresh list',function()
Options.ThemeManager_CustomThemeList:SetValues(ad:ReloadCustomThemes())
Options.ThemeManager_CustomThemeList:SetValue(nil)
end)

ae:AddButton('Set as default',function()
if Options.ThemeManager_CustomThemeList.Value~=nil and Options.ThemeManager_CustomThemeList.Value~=''then
ad:SaveDefault(Options.ThemeManager_CustomThemeList.Value)
ad.Library:Notify(ad.Library:TranslateFormat('Set default theme to %q',Options.ThemeManager_CustomThemeList.Value))
end
end)

ac:LoadDefault()

local function updateTheme()
ad:ThemeUpdate()
end

Options.BackgroundColor:OnChanged(updateTheme)
Options.MainColor:OnChanged(updateTheme)
Options.AccentColor:OnChanged(updateTheme)
Options.OutlineColor:OnChanged(updateTheme)
Options.FontColor:OnChanged(updateTheme)
end

function ac.GetCustomTheme(ad,ae)
local af=ad.Folder..'/Themes/'..ae
if not isfile(af)then
return nil
end

local ag=readfile(af)
local ah,aj=pcall(ab.JSONDecode,ab,ag)

if not ah then
return nil
end

return aj
end

function ac.SaveCustomTheme(ad,ae)
if ae:gsub(' ','')==''then
return ad.Library:Notify(ad.Library:Translate'Invalid file name for theme (empty)',3)
end

local af={}
local ag={"FontColor","MainColor","AccentColor","BackgroundColor","OutlineColor"}

for ah,aj in next,ag do
af[aj]=Options[aj].Value:ToHex()
end

writefile(ad.Folder..'/Themes/'..ae..'.json',ab:JSONEncode(af))
end

function ac.ReloadCustomThemes(ad)
local ae=listfiles(ad.Folder..'/Themes')

local af={}
for ag=1,#ae do
local ah=ae[ag]
if ah:sub(-5)=='.json'then
local aj=ah:find('.json',1,true)
local ak=ah:sub(aj,aj)

while ak~='/'and ak~='\\'and ak~=''do
aj=aj-1
ak=ah:sub(aj,aj)
end

if ak=='/'or ak=='\\'then
table.insert(af,ah:sub(aj+1))
end
end
end

return af
end

function ac.SetLibrary(ad,ae)
ad.Library=ae
end

function ac.BuildFolderTree(ad)
local ae={}


local af=ad.Folder:split'/'
for ag=1,#af do
ae[#ae+1]=table.concat(af,'/',1,ag)
end

table.insert(ae,ad.Folder..'/Themes')
table.insert(ae,ad.Folder..'/Configs')

for ag=1,#ae do
local ah=ae[ag]
if not isfolder(ah)then
makefolder(ah)
end
end
end

function ac.SetFolder(ad,ae)
ad.Folder=ae
ad:BuildFolderTree()
end

function ac.CreateGroupBox(ad,ae)
assert(ad.Library,'Must set ThemeManager.Library first!')
return ae:AddLeftGroupbox'Themes'
end

function ac.ApplyToTab(ad,ae)
assert(ad.Library,'Must set ThemeManager.Library first!')
local af=ad:CreateGroupBox(ae)
ad:CreateThemeManager(af)
end

function ac.ApplyToGroupbox(ad,ae)
assert(ad.Library,'Must set ThemeManager.Library first!')
ad:CreateThemeManager(ae)
end

ac:BuildFolderTree()
end

return ac
end)()

local ac=(function()
local ac=game:GetService'HttpService'

local ad={}do
ad.Folder='LinoriaLibSettings'
ad.Ignore={}
ad.Parser={
Toggle={
Save=function(ae,af)
return{type='Toggle',idx=ae,value=af.Value}
end,
Load=function(ae,af)
if Toggles[ae]then
Toggles[ae]:SetValue(af.value)
end
end,
},
Slider={
Save=function(ae,af)
return{type='Slider',idx=ae,value=af.Value}
end,
Load=function(ae,af)
if Options[ae]then

Options[ae]:SetValue(af.value)
end
end,
},
Dropdown={
Save=function(ae,af)
return{type='Dropdown',idx=ae,value=af.Value,multi=af.Multi}
end,
Load=function(ae,af)
if Options[ae]then
Options[ae]:SetValue(af.value)
end
end,
},
ColorPicker={
Save=function(ae,af)
local ag=af.GetAnimationState and af:GetAnimationState()or nil
local ah=ag and ag.Color1 or af.Value
local aj=ag and ag.Transparency1 or af.Transparency

local ak={
type='ColorPicker',
idx=ae,
value=ah:ToHex(),
transparency=aj
}

if ag then
ak.animation={
mode=ag.Mode,
speed=ag.Speed,
color1=ag.Color1:ToHex(),
transparency1=ag.Transparency1,
color2=ag.Color2:ToHex(),
transparency2=ag.Transparency2
}
end

return ak
end,
Load=function(ae,af)
if Options[ae]then
local ag=Options[ae]
local ah=type(af.animation)=='table'and af.animation or nil

if ah and ag.SetAnimationState then
ag:SetAnimationState{
Mode=ah.mode,
Speed=ah.speed,
Color1=Color3.fromHex(ah.color1 or af.value),
Transparency1=ah.transparency1~=nil and ah.transparency1 or af.transparency,
Color2=Color3.fromHex(ah.color2 or ah.color1 or af.value),
Transparency2=ah.transparency2~=nil and ah.transparency2 or af.transparency
}
elseif ag.SetAnimationState then
ag:SetAnimationState{
Mode='Static',
Color1=Color3.fromHex(af.value),
Transparency1=af.transparency,
Color2=Color3.fromHex(af.value),
Transparency2=af.transparency
}
else
ag:SetValueRGB(Color3.fromHex(af.value),af.transparency)
end
end
end,
},
KeyPicker={
Save=function(ae,af)
return{type='KeyPicker',idx=ae,mode=af.Mode,key=af.Value}
end,
Load=function(ae,af)
if Options[ae]then
Options[ae]:SetValue{af.key,af.mode}
end
end,
},

Input={
Save=function(ae,af)
return{type='Input',idx=ae,text=af.Value}
end,
Load=function(ae,af)
if Options[ae]and type(af.text)=='string'then
Options[ae]:SetValue(af.text)
end
end,
},
}

function ad.SetIgnoreIndexes(ae,af)
for ag,ah in next,af do
ae.Ignore[ah]=true
end
end

function ad.SetFolder(ae,af)
ae.Folder=af;
ae:BuildFolderTree()
end

function ad.Save(ae,af)
if(not af)then
return false,'no config file is selected'
end

if ae.Loading then
return false,'wait for the config to finish loading'
end

local ag=ae.Folder..'/Configs/'..af..'.json'

local ah={}

for aj,ak in next,Toggles do
if ae.Ignore[aj]then continue end
if not ae.Parser[ak.Type]then continue end

table.insert(ah,ae.Parser[ak.Type].Save(aj,ak))
end

for aj,ak in next,Options do
if not ae.Parser[ak.Type]then continue end
if ae.Ignore[aj]then continue end

table.insert(ah,ae.Parser[ak.Type].Save(aj,ak))
end

local aj={}
if isfile(ag)then
local ak,al=pcall(readfile,ag)
if ak then
local am,an=pcall(ac.JSONDecode,ac,al)
if am and type(an)=='table'then
aj=an
end
end
end

if type(aj.objects)=='table'then
local ak={}
for al,am in ipairs(ah)do
ak[tostring(am.idx)]=true
end

for al,am in ipairs(aj.objects)do
if type(am)=='table'and am.idx~=nil then
local an=tostring(am.idx)
if not ak[an]and not ae.Ignore[an]then
table.insert(ah,am)
ak[an]=true
end
end
end
end

table.sort(ah,function(ak,al)
local am=tostring(ak.idx or'')
local an=tostring(al.idx or'')

if am==an then
return tostring(ak.type or'')<tostring(al.type or'')
end

return am<an
end)

aj.version=math.max(tonumber(aj.version)or 0,2)
aj.objects=ah

if ae.Library and ae.Library.IsMobile then
local ak=type(aj.uiLayouts)=='table'and aj.uiLayouts or{}
local al=type(ak.mobile)=='table'and ak.mobile or{}

local am=type(aj.mobileBindLayout)=='table'and aj.mobileBindLayout
or(type(aj.mobile_bind_layout)=='table'and aj.mobile_bind_layout or nil)
if am and type(am.width)=='number'and type(am.height)=='number'then
local an=string.format('%dx%d',am.width,am.height)
if al[an]==nil then
al[an]=am
end
end

local an,ao=ae.Library:CaptureMobileBindLayout()
if an and ao then
al[an]=ao
end

ak.mobile=al
aj.uiLayouts=ak
ae.Library.LoadedMobileBindLayouts=al
end

local ak,al=pcall(ac.JSONEncode,ac,aj)
if not ak then
return false,'failed to encode data'
end

local am,an=pcall(writefile,ag,al)
if not am then
return false,'failed to write config: '..tostring(an)
end

ae.CurrentConfig=af
return true
end

function ad.Load(ae,af)
if(not af)then
return false,'no config file is selected'
end

if ae.Loading then
return false,'another config is still loading'
end

local ag=ae.Folder..'/Configs/'..af..'.json'
if not isfile(ag)then return false,'invalid file'end

local ah,aj=pcall(readfile,ag)
if not ah then
return false,'read error'
end

local ak,al=pcall(ac.JSONDecode,ac,aj)
if not ak then return false,'decode error'end

if type(al)~='table'or type(al.objects)~='table'then
return false,'invalid config structure'
end

local am={}
local an={}

for ao,aq in ipairs(al.objects)do
if type(aq)=='table'
and type(aq.idx)=='string'
and type(aq.type)=='string'
and ae.Parser[aq.type]then

if aq.type=='Toggle'then
table.insert(an,aq)
else
table.insert(am,aq)
end
end
end

local function stableSort(ao)
table.sort(ao,function(aq,ar)
local as=tostring(aq.idx or'')
local at=tostring(ar.idx or'')

if as==at then
return tostring(aq.type or'')<tostring(ar.type or'')
end

return as<at
end)
end

stableSort(am)
stableSort(an)

local ao={}
local aq=ae.Library
local ar=math.max(0.001,tonumber(ae.LoadFrameBudget)or 0.004)
local as=os.clock()
local at=as


local function applyObjects(au)
for av,aw in ipairs(au)do
local ax=ae.Parser[aw.type]

if ax and ax.Load then
local ay,az=pcall(ax.Load,aw.idx,aw)
if not ay then
table.insert(ao,tostring(aw.idx)..': '..tostring(az))
end
end

if os.clock()-as>=ar then
task.wait()
as=os.clock()
end
end
end

ae.Loading=true
if aq then
aq.DeferDependencyUpdates=true
aq.DependencyUpdatePending=false
end

local au,av=pcall(function()
applyObjects(am)
applyObjects(an)
end)

if aq then
aq.DeferDependencyUpdates=false
if aq.DependencyUpdatePending then
aq.DependencyUpdatePending=false
pcall(aq.UpdateDependencyBoxes,aq)
end
end
ae.Loading=false
ae.LastLoadTime=os.clock()-at

if not au then
table.insert(ao,'loader: '..tostring(av))
end

if ae.Library and ae.Library.IsMobile then
local aw=type(al.uiLayouts)=='table'
and type(al.uiLayouts.mobile)=='table'
and al.uiLayouts.mobile or nil

if not aw then
local ax=type(al.mobileBindLayout)=='table'and al.mobileBindLayout
or(type(al.mobile_bind_layout)=='table'and al.mobile_bind_layout or nil)
if ax and type(ax.width)=='number'and type(ax.height)=='number'then
local ay=string.format('%dx%d',ax.width,ax.height)
aw={[ay]=ax}
end
end

ae.Library:SetMobileBindLayouts(aw)
end

if#ao>0 then
if aq then aq:Notify(aq:TranslateFormat('config loaded with %d warnings',#ao),5)end
return false,string.format('config partially loaded (%d errors)',#ao)
end

ae.CurrentConfig=af
return true
end

function ad.IgnoreThemeSettings(ae)
ae:SetIgnoreIndexes{
"BackgroundColor","MainColor","AccentColor","OutlineColor","FontColor",
"ThemeManager_ThemeList",'ThemeManager_CustomThemeList','ThemeManager_CustomThemeName',
}
end

function ad.BuildFolderTree(ae)
local af={
ae.Folder,
ae.Folder..'/Themes',
ae.Folder..'/Configs'
}

for ag=1,#af do
local ah=af[ag]
if not isfolder(ah)then
makefolder(ah)
end
end
end

function ad.RefreshConfigList(ae)
local af=listfiles(ae.Folder..'/Configs')

local ag={}
for ah=1,#af do
local aj=af[ah]
if aj:sub(-5)=='.json'then
local ak=aj:find('.json',1,true)
local al=ak

local am=aj:sub(ak,ak)
while am~='/'and am~='\\'and am~=''do
ak=ak-1
am=aj:sub(ak,ak)
end

if am=='/'or am=='\\'then
table.insert(ag,aj:sub(ak+1,al-1))
end
end
end

return ag
end

function ad.SetLibrary(ae,af)
ae.Library=af
af.MobileLayoutSaveManager=ae
end

function ad.LoadAutoloadConfig(ae)
if isfile(ae.Folder..'/Configs/autoload.txt')then
local af=readfile(ae.Folder..'/Configs/autoload.txt')

local ag,ah=ae:Load(af)
if not ag then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to load autoload config: %s',ah))
end

ae.Library:Notify(ae.Library:TranslateFormat('Auto loaded config %q in %.1fs',af,ae.LastLoadTime or 0))
end
end


function ad.BuildConfigSection(ae,af)
assert(ae.Library,'Must set SaveManager.Library')

local ag=af:AddColumnGroupbox(3,'Configuration')

ag:AddInput('SaveManager_ConfigName',{Text='Config name'})
ag:AddDropdown('SaveManager_ConfigList',{Text='Config list',Values=ae:RefreshConfigList(),AllowNull=true,Translate=false})

ag:AddDivider()

ag:AddButton('Create config',function()
local ah=Options.SaveManager_ConfigName.Value

if ah:gsub(' ','')==''then
return ae.Library:Notify(ae.Library:Translate'Invalid config name (empty)',2)
end

local aj,ak=ae:Save(ah)
if not aj then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to save config: %s',ak))
end

ae.Library:Notify(ae.Library:TranslateFormat('Created config %q',ah))

Options.SaveManager_ConfigList:SetValues(ae:RefreshConfigList())
Options.SaveManager_ConfigList:SetValue(nil)
end):AddButton('Load config',function()
local ah=Options.SaveManager_ConfigList.Value
if type(ah)=='string'and not ae.Loading then
ae.Library:Notify(ae.Library:TranslateFormat('Loading config %q...',ah),2)
end

local aj,ak=ae:Load(ah)
if not aj then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to load config: %s',ak))
end

ae.Library:Notify(ae.Library:TranslateFormat('Loaded config %q in %.1fs',ah,ae.LastLoadTime or 0))
end)

ag:AddButton('Overwrite config',function()
local ah=Options.SaveManager_ConfigList.Value

local aj,ak=ae:Save(ah)
if not aj then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to overwrite config: %s',ak))
end

ae.Library:Notify(ae.Library:TranslateFormat('Overwrote config %q',ah))
end)

ag:AddButton('Refresh list',function()
Options.SaveManager_ConfigList:SetValues(ae:RefreshConfigList())
Options.SaveManager_ConfigList:SetValue(nil)
end)

ag:AddButton('Set as autoload',function()
local ah=Options.SaveManager_ConfigList.Value
if type(ah)~='string'or ah:gsub('%s+','')==''then
return ae.Library:Notify(ae.Library:Translate'Select a config first',2)
end

local aj,ak=pcall(writefile,ae.Folder..'/Configs/autoload.txt',ah)
if not aj then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to set autoload: %s',tostring(ak)),3)
end

ad.AutoloadLabel:SetText(ae.Library:TranslateFormat('Current autoload config: %s',ah))
ae.Library:Notify(ae.Library:TranslateFormat('Set %q to auto load',ah))
end):AddButton('Clear autoload',function()
local ah=ae.Folder..'/Configs/autoload.txt'

if isfile(ah)then
if type(delfile)~='function'then
return ae.Library:Notify(ae.Library:Translate'Failed to clear autoload: file removal is unavailable',3)
end

local aj,ak=pcall(delfile,ah)
if not aj then
return ae.Library:Notify(ae.Library:TranslateFormat('Failed to clear autoload: %s',tostring(ak)),3)
end
end

ad.AutoloadLabel:SetText(ae.Library:Translate'Current autoload config: none')
ae.Library:Notify(ae.Library:Translate'Autoload config cleared')
end)

ad.AutoloadLabel=ag:AddLabel('Current autoload config: none',true)

if isfile(ae.Folder..'/Configs/autoload.txt')then
local ah=readfile(ae.Folder..'/Configs/autoload.txt')
ad.AutoloadLabel:SetText(ae.Library:TranslateFormat('Current autoload config: %s',ah))
end

ad:SetIgnoreIndexes{'SaveManager_ConfigList','SaveManager_ConfigName'}
end

ad:BuildFolderTree()
end

return ad
end)()
local ad=getgenv().Toggles
local ae=getgenv().Options
































































































































































































local af=game:GetService"Players"
local ag=game:GetService"ReplicatedStorage"
local ah=game:GetService"RunService"
local aj=game:GetService"UserInputService"
local ak=game:GetService"Stats"
local al=af.LocalPlayer
local am=workspace.CurrentCamera

local function getAimScreenPosition(an)
local ao=workspace.CurrentCamera or am
if aa.IsMobile or an then
local aq=ao and ao.ViewportSize or Vector2.new(1920,1080)
return Vector2.new(aq.X*0.5,aq.Y*0.5)
end
return aj:GetMouseLocation()
end
































local function updateMobileFovCircle(an,ao,aq,ar,as,at)
if not an or not an.Frame then return end

local au=an.Frame
au.Visible=as==true
if not au.Visible then return end

local av=math.max(2,(tonumber(aq)or 1)*2)
au.Position=UDim2.fromOffset(math.floor(ao.X+0.5),math.floor(ao.Y+0.5))
au.Size=UDim2.fromOffset(av,av)

if an.Filled then
au.BackgroundColor3=ar
au.BackgroundTransparency=math.clamp(at or 0.15,0,1)
elseif an.Stroke then
an.Stroke.Color=ar
end
end

local function removeFovCircle(an)
if not an then return end

if type(an)=="table"and an.Frame then
an.Frame:Destroy()
else
pcall(function()
an:Remove()
end)
end
end

local function rat_hookGetFovGui()
if aa.MobileFovGui then return aa.MobileFovGui end

local an=Instance.new"ScreenGui"
an.Name="rat_hookFovFallback"
an.IgnoreGuiInset=true
an.ResetOnSpawn=false
an.DisplayOrder=999
an.ZIndexBehavior=Enum.ZIndexBehavior.Global

local ao=false
local aq=game:GetService"Players".LocalPlayer
if aq then
local ar=aq:FindFirstChildOfClass"PlayerGui"
if ar then
ao=pcall(function()an.Parent=ar end)
end
end
if not ao then
ao=pcall(function()an.Parent=game:GetService"CoreGui"end)
end
if not ao then
an:Destroy()
return nil
end

aa.MobileFovGui=an
return an
end

aa.ForceGuiFov=aa.ForceGuiFov or false

local function createFovCircle(an,ao,aq,ar)
if not aa.IsMobile and not aa.ForceGuiFov then
local as,at=pcall(function()
local as=Drawing.new"Circle"
as.Visible=false
as.Filled=ao and true or false
as.Thickness=1
as.NumSides=64
as.Radius=0
if ao and ar~=nil then
as.Transparency=ar
end
return as
end)
if as and at then
return at
end
end

local as=Instance.new"Frame"
as.Name=tostring(an)
as.AnchorPoint=Vector2.new(0.5,0.5)
as.BackgroundColor3=Color3.new(1,1,1)
as.BackgroundTransparency=ao and(ar or 0.15)or 1
as.BorderSizePixel=0
as.Size=UDim2.fromOffset(2,2)
as.Visible=false
as.ZIndex=aq or 10

local at=Instance.new"UICorner"
at.CornerRadius=UDim.new(1,0)
at.Parent=as

local au
if not ao then
au=Instance.new"UIStroke"
au.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
au.Thickness=1
au.Parent=as
end

local av=rat_hookGetFovGui()
if av then
as.Parent=av
end

return setmetatable({
Frame=as,
Filled=ao and true or false,
Visible=false,
Position=Vector2.zero,
Radius=0,
Color=Color3.new(1,1,1),
Transparency=ar or 1,
},{
__newindex=function(aw,ax,ay)
rawset(aw,ax,ay)
if ax=="Visible"then
as.Visible=ay==true
elseif ax=="Position"then
as.Position=UDim2.fromOffset(math.floor(ay.X+0.5),math.floor(ay.Y+0.5))
elseif ax=="Radius"then
local az=math.max(2,(tonumber(ay)or 1)*2)
as.Size=UDim2.fromOffset(az,az)
elseif ax=="Color"then
if aw.Filled then
as.BackgroundColor3=ay
elseif au then
au.Color=ay
end
elseif ax=="Transparency"and aw.Filled then
as.BackgroundTransparency=math.clamp(tonumber(ay)or 1,0,1)
end
end,
})
end

local an

local ao=LPH_NO_VIRTUALIZE(function(ao)
local aq=an and an.Players and an.Players[ao.Name]
if aq and aq.Priority then
return aq.Priority.Text
end
return"Neutral"
end)

local aq={
NoFallDamage=false,
NoFallDamageMethod="Block Remote",
NoFallDamageFF=nil,
NoFallDamageCharConn=nil,
}

local ar={
On=false,
Col=Color3.fromRGB(230,160,70),
Thick=0.1,
Life=2,
Type="Trail",
Trans=0.7,
Mat="ForceField",
ForceFieldAnimation="Off",
SmoothFade=false,
FadeSpeed=1,
Active={},
NextId=0,
CurTex="DNA",
CustomTex="rbxassetid://7071778278",
Conns={},
TrailRecords=setmetatable({},{__mode="k"}),
TrailFolder=nil,
TrailCamera=nil,
TrailFolderChildConnection=nil,
TrailFolderDescendantConnection=nil,
TrailCameraChildConnection=nil,
}

local as={Off=
"rbxassetid://0",Web=
"rbxassetid://301464986",Webbed=
"rbxassetid://2179243880",Scanning=
"rbxassetid://5843010904",Pixelated=
"rbxassetid://140652787",Swirl=
"rbxassetid://8133639623",Checkerboard=
"rbxassetid://5790215150",Christmas=
"rbxassetid://6853532738",Player=
"rbxassetid://4494641460",Shield=
"rbxassetid://361073795",Dots=
"rbxassetid://5830615971",Bubbles=
"rbxassetid://1461576423",Matrix=
"rbxassetid://10713189068",Honeycomb=
"rbxassetid://179898251",Groove=
"rbxassetid://10785404176",Cloud=
"rbxassetid://5176277457",Sky=
"rbxassetid://1494603972",Smudge=
"rbxassetid://6096634060",Scrapes=
"rbxassetid://6248583558",Galaxy=
"rbxassetid://1120738433",Galaxies=
"rbxassetid://5101923607",Stars=
"rbxassetid://598201818",Rainbow=
"rbxassetid://10037165803",Wires=
"rbxassetid://14127933",Camo=
"rbxassetid://3280937154",Hexagon=
"rbxassetid://6175083785",Particles=
"rbxassetid://1133822388",Triangular=
"rbxassetid://4504368932",Wall=
"rbxassetid://4271279",
}

local at={
"Off","Web","Webbed","Scanning","Pixelated","Swirl","Checkerboard",
"Christmas","Player","Shield","Dots","Bubbles","Matrix","Honeycomb",
"Groove","Cloud","Sky","Smudge","Scrapes","Galaxy","Galaxies",
"Stars","Rainbow","Wires","Camo","Hexagon","Particles","Triangular","Wall",
}

local au={
Custom=Enum.Material.SmoothPlastic,
Reflective=Enum.Material.Glass,
}

local function resolveVisualMaterial(av,aw)
return au[av]or Enum.Material[av]or aw or Enum.Material.SmoothPlastic
end

local function forcefieldAnimationTexture(av)
return as[av]or as.Off
end

local av={Obelus=
{Tex="rbxassetid://2382169232",Len=5,Spd=0,Mode="Stretch",Segs=1,W0=0.3,W1=0.3},Lightning=
{Tex="rbxassetid://7151778302",Len=1,Spd=1,Mode="Stretch",Segs=10,W0=1.2,W1=1.2},BoltBeam=
{Tex="rbxassetid://7151778302",Len=1,Spd=1,Mode="Stretch",Segs=10,W0=1.2,W1=1.2},DNA=
{Tex="rbxassetid://7071778278",Len=12,Spd=1,Mode="Wrap",Segs=1,W0=0.6,W1=0.6},Straight=
{Tex="rbxassetid://4595131819",Len=5,Spd=0,Mode="Stretch",Segs=1,W0=0.3,W1=0.3},Taser=
{Tex="rbxassetid://446111271",Len=8,Spd=1,Mode="Stretch",Segs=6,W0=0.8,W1=0.8},Edge=
{Tex="rbxassetid://9149045341",Len=6,Spd=1,Mode="Stretch",Segs=1,W0=0.6,W1=0.6},Energy=
{Tex="rbxassetid://6091341618",Len=10,Spd=1,Mode="Wrap",Segs=4,W0=0.9,W1=0.9},
}

local function addActiveTracer(aw)
ar.NextId=ar.NextId+1
ar.Active[ar.NextId]=aw
return ar.NextId
end

local function findMzl(aw)
if not aw or aw.Parent==nil then return nil end
local ax={"Muzzle","Flash","FirePoint","Handle","WeaponHandle"}
for ay,az in pairs(ax)do
local aA=aw:FindFirstChild(az)
if aA and aA:IsA"BasePart"then return aA end
end
return aw:FindFirstChildWhichIsA"BasePart"or aw
end

local function disconnectGameTrailSource()
if ar.TrailFolderChildConnection then
ar.TrailFolderChildConnection:Disconnect()
ar.TrailFolderChildConnection=nil
end
if ar.TrailFolderDescendantConnection then
ar.TrailFolderDescendantConnection:Disconnect()
ar.TrailFolderDescendantConnection=nil
end
if ar.TrailCameraChildConnection then
ar.TrailCameraChildConnection:Disconnect()
ar.TrailCameraChildConnection=nil
end
ar.TrailFolder=nil
ar.TrailCamera=nil
end

local function restoreGameTrail(aw)
local ax=ar.TrailRecords[aw]
if not ax then return end

if aw and aw.Parent then
for ay,az in pairs(ax)do
pcall(function()aw[ay]=az end)
end
end
ar.TrailRecords[aw]=nil
end

local function restoreAllGameTrails()
local aw={}
for ax in pairs(ar.TrailRecords)do
aw[#aw+1]=ax
end
for ax,ay in ipairs(aw)do
restoreGameTrail(ay)
end
end

local function styleGameTrail(aw)
if not ar.On or ar.Type~="Trail"or not aw or not aw:IsA"Trail"or not aw.Parent then
return
end

if not ar.TrailRecords[aw]then
ar.TrailRecords[aw]={
Enabled=aw.Enabled,
Color=aw.Color,
Transparency=aw.Transparency,
Lifetime=aw.Lifetime,
MinLength=aw.MinLength,
MaxLength=aw.MaxLength,
Texture=aw.Texture,
TextureLength=aw.TextureLength,
TextureMode=aw.TextureMode,
WidthScale=aw.WidthScale,
FaceCamera=aw.FaceCamera,
LightEmission=aw.LightEmission,
LightInfluence=aw.LightInfluence,
}
end

local ax=av[ar.CurTex]or av.DNA
local ay=math.clamp(tonumber(ar.Trans)or 0,0,1)
aw.Enabled=true
aw.Color=ColorSequence.new(ar.Col)
aw.Lifetime=math.max(tonumber(ar.Life)or 2,0.05)
aw.MinLength=0
aw.MaxLength=0
aw.Texture=ar.CurTex=="Custom"and ar.CustomTex or ax.Tex
aw.TextureLength=ax.Len or 5
aw.TextureMode=Enum.TextureMode[ax.Mode]or Enum.TextureMode.Wrap
local az=math.max(tonumber(ar.Thick)or 0.1,0.01)/0.1
local aA={}
for aB,aC in ipairs(ar.TrailRecords[aw].WidthScale.Keypoints)do
aA[#aA+1]=NumberSequenceKeypoint.new(
aC.Time,
math.clamp(aC.Value*az,0,1),
0
)
end
aw.WidthScale=NumberSequence.new(aA)
aw.FaceCamera=true
aw.LightEmission=1
aw.LightInfluence=0

if ar.SmoothFade then
local aB=math.clamp(
1-(math.max(tonumber(ar.FadeSpeed)or 1,0.01)/aw.Lifetime),
0.01,
0.99
)
aw.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,ay),
NumberSequenceKeypoint.new(aB,ay),
NumberSequenceKeypoint.new(1,1),
}
else
aw.Transparency=NumberSequence.new(ay)
end
end

local function scanGameTrailRoot(aw)
if not aw then return end
if aw:IsA"Trail"then
styleGameTrail(aw)
end
for ax,ay in ipairs(aw:GetDescendants())do
if ay:IsA"Trail"then
styleGameTrail(ay)
end
end
end

local function bindGameTrailFolder(aw)
if ar.TrailFolder and ar.TrailFolder~=aw then
restoreAllGameTrails()
end
if ar.TrailFolderChildConnection then
ar.TrailFolderChildConnection:Disconnect()
ar.TrailFolderChildConnection=nil
end
if ar.TrailFolderDescendantConnection then
ar.TrailFolderDescendantConnection:Disconnect()
ar.TrailFolderDescendantConnection=nil
end

ar.TrailFolder=aw
if not aw then return end

scanGameTrailRoot(aw)
ar.TrailFolderChildConnection=aw.ChildAdded:Connect(function(ax)
scanGameTrailRoot(ax)
task.defer(function()
if ar.On and ax.Parent then
scanGameTrailRoot(ax)
end
end)
end)
ar.TrailFolderDescendantConnection=aw.DescendantAdded:Connect(function(ax)
if ax:IsA"Trail"then
styleGameTrail(ax)
task.defer(function()
if ar.On and ax.Parent then
styleGameTrail(ax)
end
end)
end
end)
end

local function bindGameTrailCamera(aw)
if ar.TrailCamera and ar.TrailCamera~=aw then
restoreAllGameTrails()
end
if ar.TrailCameraChildConnection then
ar.TrailCameraChildConnection:Disconnect()
ar.TrailCameraChildConnection=nil
end

ar.TrailCamera=aw
if not aw then
bindGameTrailFolder(nil)
return
end

am=aw
bindGameTrailFolder(aw:FindFirstChild"Bullets")
ar.TrailCameraChildConnection=aw.ChildAdded:Connect(function(ax)
if ax.Name=="Bullets"then
bindGameTrailFolder(ax)
end
end)
end

local function refreshGameTrails()
if ar.Type~="Trail"then
restoreAllGameTrails()
return
end

local aw=workspace.CurrentCamera
if aw~=ar.TrailCamera then
bindGameTrailCamera(aw)
elseif ar.TrailFolder and ar.TrailFolder.Parent then
scanGameTrailRoot(ar.TrailFolder)
elseif aw then
bindGameTrailFolder(aw:FindFirstChild"Bullets")
end
end

local function updateGameTrails()
if ar.Type~="Trail"then
if next(ar.TrailRecords)then
restoreAllGameTrails()
end
return
end

for aw in pairs(ar.TrailRecords)do
if not aw or not aw.Parent then
ar.TrailRecords[aw]=nil
end
end
end

local function crBeam(aw,ax,ay)
if not ar.On or not aw or not ax then return nil end
local az,aA,aB local
aC=pcall(function()
az=Instance.new"Beam"
aA=Instance.new"Attachment"
aB=Instance.new"Attachment"
local aC=workspace:FindFirstChild"Terrain"or workspace
aA.Position=aw;aA.Parent=aC
aB.Position=ax;aB.Parent=aC
az.Attachment0=aA;az.Attachment1=aB
az.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,ay),ColorSequenceKeypoint.new(1,ay)}
local aD=av[ar.CurTex]or av.DNA
az.Width0=aD.W0 or ar.Thick
az.Width1=aD.W1 or(ar.Thick*0.5)
if ar.CurTex=="Custom"then az.Texture=ar.CustomTex else az.Texture=aD.Tex end
az.TextureLength=aD.Len;az.TextureSpeed=aD.Spd
az.TextureMode=Enum.TextureMode[aD.Mode]or Enum.TextureMode.Wrap
if aD.Segs then az.Segments=aD.Segs end
az.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,ar.Trans*0.5),
NumberSequenceKeypoint.new(0.5,ar.Trans),
NumberSequenceKeypoint.new(1,1)
}
az.FaceCamera=true;az.LightEmission=0.5;az.LightInfluence=0.1;az.Parent=aC
end)
if not aC then
if az then az:Destroy()end
if aA then aA:Destroy()end
if aB then aB:Destroy()end
return nil
end
return addActiveTracer{Beam=az,Atts={aA,aB},Created=tick(),Type="Beam"}
end

local function crAstralix(aw,ax,ay)
if not ar.On or not aw or not ax then return nil end
pcall(function()
local az=(ax-aw)
local aA=az.Magnitude
local aB=aw+az*0.5
local aC=CFrame.lookAt(aB,ax)*CFrame.Angles(0,math.rad(90),0)

local aD=Instance.new"Part"
aD.Name="RapidSting"
aD.Size=Vector3.new(aA,0.1,0.1)
aD.CFrame=aC
aD.Anchored=true
aD.CanCollide=false
aD.CanQuery=false
aD.CanTouch=false
aD.CastShadow=false
aD.Massless=true
aD.Transparency=1
aD.Parent=workspace

local aE=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}
local aF=NumberSequence.new{
NumberSequenceKeypoint.new(0,1.5),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1,0)
}
local aG=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.5),
NumberSequenceKeypoint.new(1,0)
}

local function mkSlash(aH,aI)
local aJ=Instance.new"ParticleEmitter"
aJ.Name=aH
aJ.Brightness=2
aJ.Color=ColorSequence.new(ay)
aJ.LightEmission=1;aJ.LightInfluence=0
aJ.Orientation=Enum.ParticleOrientation.VelocityParallel
aJ.Size=aF
aJ.Squash=aG
aJ.Texture=aI
aJ.Transparency=aE
aJ.ZOffset=0
aJ.EmissionDirection=Enum.NormalId.Back
aJ.Enabled=true
aJ.Lifetime=NumberRange.new(0.3,0.3)
aJ.Rate=10
aJ.Rotation=NumberRange.new(90,90)
aJ.RotSpeed=NumberRange.new(0,0)
aJ.Speed=NumberRange.new(40,40)
aJ.SpreadAngle=Vector2.new(0,0)
aJ.Shape=Enum.ParticleEmitterShape.Box
aJ.ShapeInOut=Enum.ParticleEmitterShapeInOut.Outward
aJ.ShapeStyle=Enum.ParticleEmitterShapeStyle.Surface
aJ.Drag=2
aJ.LockedToPart=false
aJ:SetAttribute("EmitCount",1)
aJ.Parent=aD
aJ:Emit(math.ceil(aA/2))
aJ.Enabled=false
return aJ
end

local aH=mkSlash("MainSlash1","http://www.roblox.com/asset/?id=6820821916")
local aI=mkSlash("MainSlash2","http://www.roblox.com/asset/?id=12684715885")

local aJ=Instance.new"Motor6D"
aJ.Name="Weld"
aJ.C0=CFrame.new(-aA*0.5-0.023,0,-6.5)
aJ.C1=CFrame.new(0,0,0)
aJ.Part1=aD
aJ.MaxVelocity=0
aJ.Parent=aD

addActiveTracer{Part=aD,Atts={aH,aI,aJ},Created=tick(),Type="Astralix"}
end)
end

local function updatePartTracerStyle(aw,ax)
local ay=aw and aw.Part
if not ay or not ay.Parent then return end

ax=math.clamp(tonumber(ax)or ar.Trans or 0,0,1)
if ar.Mat=="BoxHandleAdornment"then
if aw.ForceFieldMesh then
aw.ForceFieldMesh:Destroy()
aw.ForceFieldMesh=nil
end

local az=aw.Adornment
if not az or not az.Parent then
if az then az:Destroy()end
az=Instance.new"BoxHandleAdornment"
az.Name="rat_hookBulletTracerAdornment"
az.Adornee=ay
az.CFrame=CFrame.identity
az.AlwaysOnTop=true
az.ZIndex=10
az.Parent=ay
aw.Adornment=az
end

az.Size=ay.Size
az.Color3=ar.Col
az.Transparency=ax
az.Visible=true
ay.Transparency=1
else
if aw.Adornment then
aw.Adornment:Destroy()
aw.Adornment=nil
end
ay.Color=ar.Col
ay.Material=resolveVisualMaterial(ar.Mat,Enum.Material.ForceField)
ay.Transparency=ax

if ar.Mat=="ForceField"and ar.ForceFieldAnimation~="Off"then
local az=aw.ForceFieldMesh
if not az or not az.Parent then
az=Instance.new"SpecialMesh"
az.Name="rat_hookBulletTracerForceFieldMesh"
az.MeshType=Enum.MeshType.Brick
az.Scale=Vector3.new(1,1,1)
az.Parent=ay
aw.ForceFieldMesh=az
end
az.TextureId=forcefieldAnimationTexture(ar.ForceFieldAnimation)
elseif aw.ForceFieldMesh then
aw.ForceFieldMesh:Destroy()
aw.ForceFieldMesh=nil
end
end
end

local function crPart(aw,ax,ay)
local az
local aA=pcall(function()
local aA=(aw-ax).Magnitude
local aB=Instance.new"Part"
aB.Name="rat_hookBulletTracer"
aB.Anchored=true
aB.CanCollide=false
aB.CanQuery=false
aB.CanTouch=false
aB.CastShadow=false
aB.Massless=true
aB.Color=ay
aB.Transparency=1
local aC=ar.Thick or 0.1
aB.Size=Vector3.new(aC,aC,aA)
aB.CFrame=CFrame.lookAt(aw,ax)*CFrame.new(0,0,-aA/2)
aB.Parent=workspace

local aD={Part=aB,Created=tick(),Type="Part"}
updatePartTracerStyle(aD,ar.Trans)
az=addActiveTracer(aD)
end)
return aA and az or nil
end

local function crTracer(aw,ax,ay)
if not ar.On then return nil end
if not aw or not ax then return nil end
if ar.Type=="Trail"then
return nil
elseif ar.CurTex=="Astralix"then
return crAstralix(aw,ax,ay)
elseif ar.Type=="Part"then
return crPart(aw,ax,ay)
end
return crBeam(aw,ax,ay)
end

local function clrTracers()
for aw,ax in pairs(ar.Active)do
pcall(function()
if ax.Beam then ax.Beam:Destroy()
elseif ax.Part then ax.Part:Destroy()end
if ax.Atts then
for ay,az in ipairs(ax.Atts)do
if az and az.Parent then az:Destroy()end
end
end
end)
ar.Active[aw]=nil
end
ar.Active={}
end

local function setupBb()
local aw=ag:FindFirstChild"Events2"
if aw then
local ax=aw:FindFirstChild"Visualize"
if ax then
local az=ax.Event:Connect(function(ay,az,aA,aB,aC,aD,aE)
if not ar.On or not aE then return end
local aF=al.Character;if not aF then return end
local aG=aF:FindFirstChildOfClass"Tool";if aG~=aB then return end
local aH=findMzl(aB);local aI=aH and aH.Position or aD
for aJ,aK in pairs(aE)do
local aL=Ray.new(aI,aK*1000)
local aM,aN=workspace:FindPartOnRayWithIgnoreList(aL,{am,aF,aB})
local aO=aM and aN or aI+(aK*500)
crTracer(aI,aO,ar.Col)
end
end)
table.insert(ar.Conns,az)
end
end
local ax=ag:FindFirstChild"Events"
if ax then
local az=ax:FindFirstChild"GNX_S"
if az then
local aB=az.OnClientEvent:Connect(function(aB,aC,aD,aE,aF,aG,aH)
if not ar.On or not aG then return end
local aI=al.Character;if not aI then return end
local aJ=aI:FindFirstChildOfClass"Tool";if aJ~=aD then return end
local aK=findMzl(aD);local aL=aK and aK.Position or aF
for aM,aN in pairs(aG)do
local aO=Ray.new(aL,aN*1000)
local aP,aQ=workspace:FindPartOnRayWithIgnoreList(aO,{am,aI,aD})
local aR=aP and aQ or aL+(aN*500)
crTracer(aL,aR,ar.Col)
end
end)
table.insert(ar.Conns,aB)
end
end

bindGameTrailCamera(workspace.CurrentCamera)
table.insert(ar.Conns,workspace:GetPropertyChangedSignal"CurrentCamera":Connect(function()
bindGameTrailCamera(workspace.CurrentCamera)
end))
end

local function toggleBb(aw)
ar.On=aw
if ar.On then
clrTracers()
restoreAllGameTrails()
disconnectGameTrailSource()
for ax,az in pairs(ar.Conns)do if az then az:Disconnect()end end
ar.Conns={}
pcall(setupBb)

local ax=ah.RenderStepped:Connect(function()
updateGameTrails()
for ax,az in pairs(ar.Active)do
local aB=tick()-az.Created
local aC=math.max(ar.FadeSpeed or 1,0.01)
local aD=ar.SmoothFade and(ar.Life+aC)or ar.Life

if aB>aD then
pcall(function()
if az.Beam then az.Beam:Destroy()end
if az.Part then az.Part:Destroy()end
if az.Atts then
for aE,aF in ipairs(az.Atts)do
if aF and aF.Parent then aF:Destroy()end
end
end
end)
ar.Active[ax]=nil
continue
end

local aE=ar.Trans
if ar.SmoothFade and aB>ar.Life then
local aF=math.clamp((aB-ar.Life)/aC,0,1)
aE=ar.Trans+aF*(1-ar.Trans)
end

pcall(function()
if az.Type=="Beam"and az.Beam then
az.Beam.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,ar.Col),
ColorSequenceKeypoint.new(1,ar.Col)
}
az.Beam.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,aE*0.5),
NumberSequenceKeypoint.new(0.5,aE),
NumberSequenceKeypoint.new(1,1)
}
elseif az.Type=="Part"and az.Part then
updatePartTracerStyle(az,aE)
elseif az.Type=="Astralix"and az.Atts then
for aF=1,2 do
local aG=az.Atts[aF]
if aG then
aG.Color=ColorSequence.new(ar.Col)
aG.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,aE),
NumberSequenceKeypoint.new(1,1)
}
end
end
end
end)
end
end)
table.insert(ar.Conns,ax)

local az=al.CharacterAdded:Connect(function()
if not ar.On then return end
clrTracers()
task.defer(refreshGameTrails)
end)
table.insert(ar.Conns,az)
local aB=al.CharacterRemoving:Connect(function()if ar.On then clrTracers()end end)
table.insert(ar.Conns,aB)
else
clrTracers()
restoreAllGameTrails()
disconnectGameTrailSource()
for ax,az in pairs(ar.Conns)do if az then az:Disconnect()end end
ar.Conns={}
end
end

local function cleanupBulletTracers()
toggleBb(false)
if g.rat_hookBulletTracerCleanup==cleanupBulletTracers then
g.rat_hookBulletTracerCleanup=nil
end
end

g.rat_hookBulletTracerCleanup=cleanupBulletTracers
aa:OnUnload(cleanupBulletTracers)

rat_hookBootLog"library built"

do
local aw="rat.hook"
local ax={"Configs","Themes","Languages","Cache","Wallbang"}
local az="V2.7.8-D"
local aB="30.09.2026"
local aC=""
pcall(function()
local aD=game:GetService"MarketplaceService":GetProductInfo(game.PlaceId)
if aD and aD.IconImageAssetId and aD.IconImageAssetId~=0 then
aC="rbxassetid://"..tostring(aD.IconImageAssetId)
end
end)


if aC==""then
pcall(function()
local aD=game.GameId
if aD and aD~=0 then
aC="rbxthumb://type=GameIcon&id="..tostring(aD).."&w=150&h=150"
end
end)
end

local aD={
["loader.info"]="Info",
["loader.options"]="Options",
["loader.language"]="Language",
["loader.welcome"]="Welcome",
["loader.game"]="Criminality",
["loader.version"]="Ver",
["loader.updated"]="Updated",
["loader.expires"]="Expires",
["loader.status"]="Status",
["loader.lifetime"]="Lifetime",
["loader.days"]="days",
["loader.load"]="Load",
["loader.exit"]="Exit",
["loader.working"]="Working",
["loader.outdated"]="Outdated - use at own risk",
["loader.loading"]="Loading...",
}

local function t2(aE)
return aa:Translate(aD[aE]or aE)
end

local function hasFs()
return type(isfolder)=="function"and type(makefolder)=="function"
and type(writefile)=="function"and type(readfile)=="function"
end

if hasFs()then
if not isfolder(aw)then makefolder(aw)end
for aE,aF in ipairs(ax)do
local aG=aw.."/"..aF
if not isfolder(aG)then makefolder(aG)end
end
end

local function migrate(aE,aF)
if not hasFs()or not isfolder(aE)or type(listfiles)~="function"then return 0,0 end

local aG,aH=0,0
for aI,aJ in ipairs(listfiles(aE))do
local aK=string.match(aJ,"[^/\\]+$")
if not aK then
aH+=1
else
local aL,aM=pcall(readfile,aJ)
if aL and type(aM)=="string"then
local aN=aF.."/"..aK
local aO=pcall(writefile,aN,aM)
if aO and isfile(aN)and readfile(aN)==aM then
aG+=1
if type(delfile)=="function"then pcall(delfile,aJ)end
else
aH+=1
end
else
aH+=1
end
end
end


if aH==0 and type(delfolder)=="function"and#listfiles(aE)==0 then
pcall(delfolder,aE)
end

return aG,aH
end


local function relocate(aE,aF)
if not hasFs()or not isfile(aE)or isfile(aF)then return 0,0 end

local aG,aH=pcall(readfile,aE)
if not aG or type(aH)~="string"then return 0,1 end

local aI=pcall(writefile,aF,aH)
if aI and isfile(aF)and readfile(aF)==aH then
if type(delfile)=="function"then pcall(delfile,aE)end
return 1,0
end
return 0,1
end

local aE,aF=0,0
do
local aG,aH=migrate(aw.."/settings",aw.."/Configs")
local aI,aJ=migrate(aw.."/themes",aw.."/Themes")
aE,aF=aG+aI,aH+aJ

local aK={
{"/wallbang.json","/Wallbang/wallbang.json"},
{"/custom_background_cache.txt","/Cache/custom_background_cache.txt"},
{"/custom_background_cache.png","/Cache/custom_background_cache.png"},
{"/custom_background_cache.jpg","/Cache/custom_background_cache.jpg"},
{"/custom_background_cache.jpeg","/Cache/custom_background_cache.jpeg"},
{"/custom_background_cache.webp","/Cache/custom_background_cache.webp"},
}

for aL,aM in ipairs(aK)do
local aN,aO=relocate(aw..aM[1],aw..aM[2])
aE+=aN
aF+=aO
end
end

local aG={
Folder=aw.."/Languages",
List={"English","中文"},
Current="English",
TemplatePending=false,
}

aG.Read=function(aH)
local aI,aJ=pcall(function()
local aI=readfile(aH)
if string.sub(aI,1,3)=="\239\187\191"then
aI=string.sub(aI,4)
end
return game:GetService"HttpService":JSONDecode(aI)
end)
return if aI and type(aJ)=="table"then aJ else nil
end

aG.Json=function(aH)
return'"'..string.gsub(aH,'[%c"\\]',function(aI)
if aI=='"'then return'\\"'end
if aI=="\\"then return"\\\\"end
if aI=="\n"then return"\\n"end
if aI=="\r"then return"\\r"end
if aI=="\t"then return"\\t"end
return string.format("\\u%04x",string.byte(aI))
end)..'"'
end


aG.Apply=function(aH)
local aI=c[aH]
local aJ,aK=aI and aI()or{},true
local aL=aG.Folder.."/"..aH..".json"
if aH~="English"and hasFs()and isfile(aL)then
local aM=aG.Read(aL)
aK=aM~=nil
local aN={}
for aO,aP in pairs(aM or{})do
if type(aO)=="string"and type(aP)=="string"and aP~=""then
local aQ=aD[aO]
if aQ then
aN[aQ]=aP
else
aJ[aO]=aP
end
end
end
for aO,aP in pairs(aN)do
if aM[aO]==nil then aJ[aO]=aP end
end
end

aa.Strings=aJ
aG.Current=aH
if hasFs()then
pcall(writefile,aw.."/loader.json",'{"language":'..aG.Json(aH)..'}')
end
return aK
end

aG.SaveTemplate=function()
aG.TemplatePending=false
if not hasFs()then return end

local aH={}
for aI in pairs(aa.SeenStrings)do aH[#aH+1]=aI end
table.sort(aH)
for aI,aJ in ipairs(aH)do
local aK=aG.Json(aJ)
aH[aI]="  "..aK..": "..aK
end

local aI="{\n"..table.concat(aH,",\n").."\n}\n"
local aJ=aG.Folder.."/Default.json"
local aK,aL=pcall(readfile,aJ)
if aK and aL==aI then return end
pcall(writefile,aJ,aI)
end

aa.FinishLanguage=function()
aG.SaveTemplate()
aa.OnNewString=function()
if aG.TemplatePending then return end
aG.TemplatePending=true
task.delay(5,aG.SaveTemplate)
end
end
aa:OnUnload(function()aa.OnNewString=nil end)

if hasFs()then
local aH=isfile(aG.Folder.."/Default.json")and aG.Read(aG.Folder.."/Default.json")
for aI in pairs(aH or{})do
if type(aI)=="string"and not aD[aI]then
aa.SeenStrings[aI]=true
end
end

if type(listfiles)=="function"then
local aI,aJ=pcall(listfiles,aG.Folder)
local aK={}
for aL,aM in ipairs(aI and aJ or{})do
local aN=string.match(aM,'([^/\\"]+)%.json$')
if aN and aN~="Default"and not table.find(aG.List,aN)then
aK[#aK+1]=aN
end
end
table.sort(aK)
for aL,aM in ipairs(aK)do
aG.List[#aG.List+1]=aM
end
end

local aI=isfile(aw.."/loader.json")and aG.Read(aw.."/loader.json")
local aJ=aI and aI.language
if aJ=="Default"then aJ="English"end
if type(aJ)=="string"and table.find(aG.List,aJ)then
aG.Current=aJ
end
end

if not aG.Apply(aG.Current)then
aa:Notify(aa:TranslateFormat("Language file %s could not be read, it was skipped",aG.Current..".json"),6)
end

local function gameVersion()
local aH=al:FindFirstChild"PlayerGui"
local aI=aH and aH:FindFirstChild"CoreGUI"
local aJ=aI and aI:FindFirstChild"ServerInfo"
if not aJ then return nil end

local aK=aJ:IsA"TextLabel"and aJ.Text or nil
if not aK then
for aL,aM in ipairs(aJ:GetDescendants())do
if aM:IsA"TextLabel"and string.find(aM.Text,"|",1,true)then
aK=aM.Text
break
end
end
end
if not aK then return nil end

local aL={}
for aM in string.gmatch(aK,"[^|]+")do
aL[#aL+1]=string.match(aM,"^%s*(.-)%s*$")
end
return aL[2]
end

local aH=gameVersion()


local aI=al.DisplayName or al.Name
if#aI>16 then aI=string.sub(aI,1,13).."..."end

local aJ={Proceed=false,Aborted=false,Rebuild=false,Window=nil,SavedPosition=nil,SavedAnchor=nil}

aJ.Build=function()

local aK=t2"loader.lifetime"
do
local aL=getgenv and getgenv().LRM_UserData
local aM=type(aL)=="table"and tonumber(aL.auth_expire)or nil
if aM and aM>0 then
local aN=aM-os.time()
aK=aN>0 and(math.floor(aN/86400).." "..t2"loader.days")
or t2"loader.expires"
end
end

local aL={
Title="rat.hook",
Center=true,
AutoShow=true,
Columns=1,
PhoneColumns=2,
Size=UDim2.fromOffset(440,366),
TabPadding=8,
GroupboxPadding=14,
MenuFadeTime=0.2,
}

if aJ.SavedPosition then
aL.Center=false
aL.Position=aJ.SavedPosition
aL.AnchorPoint=aJ.SavedAnchor
end

local aM=aa:CreateWindow(aL)
aJ.Window=aM

local aN=aM.Holder
if aN then
aa:GiveSignal(aN:GetPropertyChangedSignal"Position":Connect(function()
aJ.SavedPosition=aN.Position
aJ.SavedAnchor=aN.AnchorPoint
end))
end

local aO=aM:AddTab"Main"

local aP=aM:AddTab("Settings",true)
pcall(function()
ab:SetLibrary(aa)
ab:SetFolder(aw)
ab:ApplyToTab(aP)
end)

local aQ=aO:AddLeftGroupbox(t2"loader.info")

pcall(function()
local aR=aQ.Container or aQ.Holder
if not aR then return end

local aS=aa:Create('Frame',{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,104),
ZIndex=5,
Parent=aR,
})

if aC~=""then
local aT=aa:Create('ImageLabel',{
BackgroundColor3=aa.MainColor,
BorderColor3=aa.OutlineColor,
BorderSizePixel=1,
Image=aC,
Position=UDim2.fromOffset(2,4),
Size=UDim2.fromOffset(96,96),
ScaleType=Enum.ScaleType.Fit,
ZIndex=6,
Parent=aS,
})

aa:AddToRegistry(aT,{
BackgroundColor3='MainColor',
BorderColor3='OutlineColor',
})
end

local aT={
t2"loader.welcome"..", "..aI.."!",
t2"loader.game",
t2"loader.version"..": "..(aH or az),
t2"loader.updated"..": "..aB,
t2"loader.expires"..": "..aK,
}

local aU=aC~=""and 106 or 2
local aV=4

for aW,aX in ipairs(aT)do
aa:CreateLabel{
Position=UDim2.new(0,aU,0,aV+(aW-1)*16),
Size=UDim2.new(1,-aU-2,0,16),
Text=aX,
TextSize=14,
TextColor3=aa.FontColor,
TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,
ZIndex=6,
Parent=aS,
}
end

if type(aQ.Resize)=="function"then aQ:Resize()end
end)

local aR=aO:AddColumnGroupbox(aM.Columns,t2"loader.options")
aR:AddButton{
Text=t2"loader.load",
Func=function()
aJ.Proceed=true
end,
}:AddButton{
Text=t2"loader.exit",
Func=function()
aJ.Aborted=true
end,
}

local aS=aO:AddColumnGroupbox(aM.Columns,t2"loader.language")
aS:AddDropdown('LoaderLanguage',{
Values=aG.List,
Default=aG.Current,
Multi=false,
Translate=false,
Tooltip="Copy Default.json in rat.hook/Languages, translate the values and save it under a new name.",
Callback=function(aT)
if aT==aG.Current then return end
if not aG.Apply(aT)then
aa:Notify(aa:TranslateFormat("Language file %s could not be read, it was skipped",aT..".json"),6)
end
aJ.Rebuild=true
end,
})

if aF>0 then
aS:AddLabel("",true):SetText(aa:TranslateFormat("Moved %d files, %d failed",aE,aF))
elseif aE>0 then
aS:AddLabel("",true):SetText(aa:TranslateFormat("Moved %d old files",aE))
end
end

aJ.Release=function()
if aJ.Window then
aJ.Window:Destroy()
end
ae.LoaderLanguage=nil
for aK in pairs(ae)do
if type(aK)=="string"and string.find(aK,"ThemeManager_",1,true)then
ae[aK]=nil
end
end
for aK in pairs(ad)do
if type(aK)=="string"and string.find(aK,"ThemeManager_",1,true)then
ad[aK]=nil
end
end
end

aJ.Proceed=true

aJ.Release()
if aJ.Aborted or aa.Unloaded then
aa:Unload()

pcall(function()
game:GetService"UserInputService".MouseIconEnabled=true
end)
if type(g.rat_hookCursorDrawings)=='table'then
for aK,aL in ipairs(g.rat_hookCursorDrawings)do
pcall(function()
aL.Visible=false
aL:Remove()
end)
end
g.rat_hookCursorDrawings=nil
end
return
end
if aJ.Rebuild then
aJ.Rebuild=false
aJ.Release()
aJ.Build()
end
task.wait()
end

local aw=getgenv().rat_hook_savedWinPos
local ax=aa:CreateWindow{
Title="rat.hook",
Center=aw==nil,
Position=aw or UDim2.fromScale(0.5,0.5),
AutoShow=true,
Columns=3,
Size=UDim2.fromOffset(760,520),
TabPadding=8,
MenuFadeTime=0.2,
}




local az=aa:Create('Frame',{
BackgroundColor3=aa.MainColor,
Position=UDim2.new(1,-154,0,6),
Size=UDim2.fromOffset(146,24),
ZIndex=100,
Parent=ax.Holder
})
local aB=Instance.new('UICorner',az)
aB.CornerRadius=UDim.new(0,6)

local aC=Instance.new('UIStroke',az)
aC.Color=aa.OutlineColor
aC.Thickness=1

local aD=aa:Create('TextBox',{
BackgroundTransparency=1,
Size=UDim2.new(1,-10,1,0),
Position=UDim2.fromOffset(5,0),
Font=aa.Font,
PlaceholderText="Search...",
PlaceholderColor3=Color3.fromRGB(120,120,120),
TextSize=13,
TextColor3=aa.FontColor,
Text="",
ZIndex=101,
Parent=az
})

local function resizeAllGroupboxes()
for aE,aF in pairs(ax.Tabs)do
if aF.Groupboxes then
for aG,aH in pairs(aF.Groupboxes)do
if aH.Resize then aH:Resize()end
end
end
end
end

aD:GetPropertyChangedSignal"Text":Connect(function()
local aE=string.lower(aD.Text)
local aF=#aE>0

local aG
local aH=false

for aI,aJ in pairs(ax.Tabs)do
local aK=false
if aJ.Groupboxes then
for aL,aM in pairs(aJ.Groupboxes)do
if aM.Holder and aM.Container then
local aN=false
local aO=aF and string.find(string.lower(aL),aE,1,true)~=nil

for aP,aQ in ipairs(aM.Container:GetChildren())do
if aQ:IsA"GuiObject"then
if not aF then
aQ.Visible=true
aN=true
else
local aR=aQ:GetAttribute"SearchText"
if aO or(aR and string.find(aR,aE,1,true))then
aQ.Visible=true
aN=true
aK=true
else
aQ.Visible=false
end
end
end
end

if aF then
aM.Holder.Visible=aN
else
aM.Holder.Visible=true
end
end
end
end


if aF and aK then
if not aG then
aG=aJ
end

if aJ.TabFrame and aJ.TabFrame.Visible then
aH=true
end
end
end


if aF and not aH and aG then
aG:ShowTab()
end

task.defer(resizeAllGroupboxes)
end)

local function notify(aE,aF,aG)
aa:Notify(aa:Translate(aE)..": "..aa:Translate(aF),aG)
end

local aE=ax:AddTab"Ragebot"
local aF=ax:AddTab"Legit"
local aG=ax:AddTab"ESP"
local aH=ax:AddTab"Visuals"
local aI=ax:AddTab"View"
local aJ=ax:AddTab"World"
local aK=ax:AddTab"Misc"
local aL=ax:AddTab"Players"

;(function()
local aM=ax:AddTab"Desync"
local aN=aM:AddLeftGroupbox"Fake Pos"
local aO=aM:AddCenterGroupbox"Motion"
local aP=aM:AddColumnGroupbox(1,"Desync")
local aQ=aM:AddColumnGroupbox(2,"Fake Angles")
local aR=aM:AddColumnGroupbox(3,"Anti Aim")

local aS={
Enabled=false,
YawSpeed=20,
PitchSpeed=15,
YawMode="Spin",
PitchMode="Sway",
Animation="Quint",
YawRange=90,
PitchRange=90,
Distance=4.00,
Visualize=false,
KeepAwake=true,
SpoofSenderRate=true,
ClampFakePos=true,
LastFFlagTime=0,
MarkerMaterial="Neon",
MarkerColor=nil,
MarkerAlpha=0.55,
Adornment=nil,

Angles={
Enabled=false,
Mode="Static",
Speed=20,
Yaw=0,
Pitch=0,
Roll=90,
Phase=0,
ChaosPitchRate=1,
ChaosYawRate=1.5,
ChaosRollRate=0.8,
ChaosPitch=0,
ChaosYaw=0,
ChaosRoll=0,
},

AntiAim={
Enabled=false,
Method="Backwards",
Animation="Linear",
Speed=30,
Range=60,
Offset=0,
Phase=0,
},

Anim={
Enabled=false,
Preset="Hide Body",
CustomId="",
Freeze=1.755,
Track=nil,
Object=nil,
Humanoid=nil,
Id=nil,
},

Rotate={
Enabled=false,
Method="Perlin",
Animation="Linear",
Speed=30,
Range=180,
Offset=0,
Octaves=3,
Phase=0,
Seed=0,
Humanoid=nil,
AutoRotate=nil,
},

YawPhase=0,
PitchPhase=0,
WakeSign=1,
RandomVec=Vector3.zero,
RandomTime=0,
Pending=nil,
Conn=nil,
Marker=nil,
Last=nil,
}


local aT={"Spin","Chaos","Sway","Jitter","Static"}
local aU={"Sway","Spin","Jitter","Always Up","Always Down","Static"}
local aV={"Linear","Sine","Quad","Cubic","Quart","Quint","Expo","Back"}
local aW={
"Backwards","Sideways","Spin","Sway","Jitter","Random","Static",
}
local aX={
"Perlin","Spin","Jitter","Sway","Backwards","Sideways","Static",
}

local aY={
["Hide Body"]="rbxassetid://282574440",Invis=
"rbxassetid://215384594",Chaos=
"rbxassetid://68339848",Custom=
nil,
}
local aZ={"Hide Body","Invis","Chaos","Custom"}

local function normalizeAsset(a_)
a_=tostring(a_ or""):gsub("%s","")
if a_==""then return""end
if a_:match"^%d+$"then return"rbxassetid://"..a_ end
return a_
end
local a_={
"Neon","ForceField","Glass","SmoothPlastic","Plastic",
"Metal","DiamondPlate","Foil","Ice","Custom","Reflective",
"BoxHandleAdornment",
}

local a0={Quad=2,Cubic=3,Quart=4,Quint=5}

local function easeValue(a1,a2)
if a2<=0 then return 0 end
if a2>=1 then return 1 end

local a3=a0[a1]
if a3 then
if a2<0.5 then return 0.5*(2*a2)^a3 end
return 1-0.5*(2-2*a2)^a3
end

if a1=="Sine"then
return 0.5-math.cos(math.pi*a2)*0.5
elseif a1=="Expo"then
if a2<0.5 then return 0.5*2^(20*a2-10)end
return 1-0.5*2^(-20*a2+10)
elseif a1=="Back"then
local a4=2.5949095
if a2<0.5 then
return 0.5*((2*a2)^2*((a4+1)*2*a2-a4))
end
local a5=2*a2-2
return 0.5*(a5^2*((a4+1)*a5+a4)+2)
end

return a2
end

local function triangle(a1)
local a2=a1%1
return a2<0.5 and a2*2 or(1-a2)*2
end

local function perlinSigned(a1,a2,a3)
local a4,a5,a6,a7=0,1,1,0

for a8=1,math.max(1,a3)do
a4+=math.noise(a1*a6,a2+a8*3.71,0)*a5
a7+=a5
a5*=0.5
a6*=2
end

if a7<=0 then return 0 end
return math.clamp(a4/a7*2,-1,1)
end

local function rotateYaw(a1,a2)
local a3=a1.Method

if a3=="Perlin"then
return a2+perlinSigned(a1.Phase*8,a1.Seed,a1.Octaves)*a1.Range+a1.Offset
elseif a3=="Spin"then
return a2+easeValue(a1.Animation,a1.Phase)*360+a1.Offset
elseif a3=="Jitter"then
local a4=(a1.Phase%1)<0.5 and-a1.Range or a1.Range
return a2+180+a4+a1.Offset
elseif a3=="Sway"then
local a4=-1+easeValue(a1.Animation,triangle(a1.Phase))*2
return a2+math.clamp(a1.Range*a4,-a1.Range,a1.Range)+a1.Offset
elseif a3=="Backwards"then
return a2+180+a1.Offset
elseif a3=="Sideways"then
return a2+90+a1.Offset
end

return a2+a1.Offset
end

local function antiAimYaw(a1,a2)
local a3=a1.Method

if a3=="Backwards"then
return a2+180+a1.Offset
elseif a3=="Sideways"then
return a2+90+a1.Offset
elseif a3=="Spin"then
return a2+easeValue(a1.Animation,a1.Phase)*360+a1.Offset
elseif a3=="Sway"then
local a4=-1+easeValue(a1.Animation,triangle(a1.Phase))*2
local a5=math.clamp(a1.Range*a4,-a1.Range,a1.Range)
return a2+a5+a1.Offset
elseif a3=="Jitter"then
local a4=(a1.Phase%1)<0.5 and-a1.Range or a1.Range
return a2+180+a4+a1.Offset
elseif a3=="Random"then
return a2+math.random(-180,180)+a1.Offset
end

return a2+a1.Offset
end

local function modeAngle(a1,a2,a3)
if a1=="Static"or a1=="Always Up"then
return a3
elseif a1=="Always Down"then
return-a3
elseif a1=="Spin"then
return(a2%1)*360
elseif a1=="Jitter"then
return(a2%1)<0.5 and-a3 or a3
end

local a4=-a3+easeValue(aS.Animation,triangle(a2))*a3*2
return math.clamp(a4,-a3,a3)
end

aS.ClearMarker=function()
if aS.Adornment then
pcall(function()aS.Adornment:Destroy()end)
aS.Adornment=nil
end
if aS.Marker then
pcall(function()aS.Marker:Destroy()end)
aS.Marker=nil
end
end

aS.Active=function()
return aS.Enabled or aS.Angles.Enabled or aS.AntiAim.Enabled
end

aS.PitchModeNow=function()
local a1=ae.DesyncFakePosUpKey
if a1 and a1.Value~="None"and a1:GetState()then
return"Always Up"
end
return aS.PitchMode
end

aS.UpdateMarker=function(a1)
if not aS.Visualize or not aS.Active()then
aS.ClearMarker()
return
end

local a2=aS.Marker
if not a2 or not a2.Parent then
a2=Instance.new"Part"
a2.Name="rat_hookFakePos"
a2.Size=Vector3.new(2,2,1)
a2.Anchored=true
a2.CanCollide=false
a2.CanQuery=false
a2.CanTouch=false
a2.CastShadow=false
a2.TopSurface=Enum.SurfaceType.Smooth
a2.BottomSurface=Enum.SurfaceType.Smooth
a2.Parent=workspace
aS.Marker=a2
end

local a3=aS.MarkerColor or aa.AccentColor

if aS.MarkerMaterial=="BoxHandleAdornment"then
local a4=aS.Adornment
if not a4 or not a4.Parent then
if a4 then a4:Destroy()end
a4=Instance.new"BoxHandleAdornment"
a4.Name="rat_hookFakePosAdornment"
a4.Adornee=a2
a4.CFrame=CFrame.identity
a4.AlwaysOnTop=true
a4.ZIndex=10
a4.Parent=a2
aS.Adornment=a4
end

a4.Size=a2.Size
if a4.Color3~=a3 then a4.Color3=a3 end
if a4.Transparency~=aS.MarkerAlpha then
a4.Transparency=aS.MarkerAlpha
end
if a2.Transparency~=1 then a2.Transparency=1 end
else
if aS.Adornment then
aS.Adornment:Destroy()
aS.Adornment=nil
end

local a4=resolveVisualMaterial(aS.MarkerMaterial,Enum.Material.Neon)
if a2.Color~=a3 then a2.Color=a3 end
if a2.Material~=a4 then a2.Material=a4 end
if a2.Transparency~=aS.MarkerAlpha then
a2.Transparency=aS.MarkerAlpha
end
end

a2.CFrame=a1
end

aS.Restore=function()
local a1=aS.Pending
if not a1 then return end
aS.Pending=nil

local a2=a1.Character
if al.Character~=a2 then return end

local a3=a2:FindFirstChild"HumanoidRootPart"
if not a3 then return end

local a4=a1.Frame
if aS.KeepAwake then
aS.WakeSign=-(aS.WakeSign or 1)
a4=a4+Vector3.new(0,aS.WakeSign*0.002,0)
end

a3.CFrame=a4
a3.AssemblyLinearVelocity=a1.Velocity
end

aS.AnimStop=function()
local a1=aS.Anim

if a1.Track then
pcall(function()
a1.Track:Stop()
a1.Track:Destroy()
end)
a1.Track=nil
end

if a1.Object then
pcall(function()a1.Object:Destroy()end)
a1.Object=nil
end

a1.Humanoid=nil
a1.Id=nil
end

aS.AnimApply=function()
local a1=aS.Anim
if not a1.Enabled or not aS.Active()then
if a1.Track then aS.AnimStop()end
return
end

local a2=al.Character
local a3=a2 and a2:FindFirstChildOfClass"Humanoid"
if not a3 then
if a1.Track then aS.AnimStop()end
return
end

local a4=a1.Preset=="Custom"
and normalizeAsset(a1.CustomId)
or aY[a1.Preset]

if not a4 or a4==""then
if a1.Track then aS.AnimStop()end
return
end

if a1.Track and a1.Track.Parent and a1.Humanoid==a3 and a1.Id==a4 then
if a1.Freeze>0 then
a1.Track.TimePosition=a1.Freeze
elseif not a1.Track.IsPlaying then
a1.Track:Play(0.1,1,0)
end
return
end

aS.AnimStop()

local a5=Instance.new"Animation"
a5.AnimationId=a4

local a6,a7=pcall(function()return a3:LoadAnimation(a5)end)
if not a6 or not a7 then
a5:Destroy()
return
end

a7.Looped=true
a7.Priority=Enum.AnimationPriority.Action4
a7:Play(0.1,1,0)

a1.Object=a5
a1.Track=a7
a1.Humanoid=a3
a1.Id=a4
end

aS.RotateRestore=function()
local a1=aS.Rotate
local a2=a1.Humanoid

if a2 and a2.Parent and a1.AutoRotate~=nil then
pcall(function()a2.AutoRotate=a1.AutoRotate end)
end

a1.Humanoid=nil
a1.AutoRotate=nil
end

aS.RotateStop=function()
pcall(function()ah:UnbindFromRenderStep"rat_hookAntiAimRotate"end)
aS.RotateRestore()
end

aS.RotateStart=function()
aS.RotateStop()

local a1=aS.Rotate
a1.Phase=0
a1.Seed=math.random()*4096

ah:BindToRenderStep("rat_hookAntiAimRotate",Enum.RenderPriority.Character.Value,function(a2)
if not a1.Enabled then return end

local a3=al.Character
local a4=a3 and a3:FindFirstChild"HumanoidRootPart"
local a5=a3 and a3:FindFirstChildOfClass"Humanoid"
if not a4 or not a5 then return end

if a1.Humanoid~=a5 then
aS.RotateRestore()
a1.Humanoid=a5
a1.AutoRotate=a5.AutoRotate
end

if a5.AutoRotate then a5.AutoRotate=false end

a1.Phase=(a1.Phase+a2*a1.Speed*0.05)%1

local a6=workspace.CurrentCamera
if not a6 then return end

local a7=a6.CFrame.LookVector
local a8=math.deg(math.atan2(-a7.X,-a7.Z))

a4.CFrame=CFrame.new(a4.CFrame.Position)
*CFrame.Angles(0,math.rad(rotateYaw(a1,a8)),0)
end)
end

aS.Stop=function()
if aS.Conn then
aS.Conn:Disconnect()
aS.Conn=nil
end

pcall(function()ah:UnbindFromRenderStep"rat_hookFakePosRestore"end)

aS.Restore()
aS.Pending=nil
aS.Last=nil
aS.ClearMarker()
aS.AnimStop()
end

local a1

aS.Start=function()
aS.Stop()
aS.YawPhase=0
aS.PitchPhase=0
aS.Angles.Phase=0
aS.Angles.ChaosPitch=0
aS.Angles.ChaosYaw=0
aS.Angles.ChaosRoll=0
aS.AntiAim.Phase=0
aS.WakeSign=1
aS.RandomTime=0
aS.RandomVec=Vector3.zero

ah:BindToRenderStep("rat_hookFakePosRestore",Enum.RenderPriority.First.Value,aS.Restore)

aS.Conn=ah.Heartbeat:Connect(function(a2)
if not aS.Active()then return end

aS.AnimApply()

if aS.SpoofSenderRate and setfflag and(os.clock()-aS.LastFFlagTime)>=1 then
aS.LastFFlagTime=os.clock()
pcall(setfflag,"S2PhysicsSenderRate","99999999")
end

if aS.Pending then
if(os.clock()-aS.Pending.Time)>0.25 then aS.Restore()end
return
end

if g.rat_hook_rage_shooting then return end

local a3=al.Character
local a4=a3 and a3:FindFirstChild"HumanoidRootPart"
if not a4 then return end

local a5=a4.CFrame
local a6=a5

if aS.Enabled then
if aS.YawMode=="Random"then
if(os.clock()-aS.RandomTime)>=0.0333 then
aS.RandomTime=os.clock()

local a7=aS.PitchModeNow()
local a8
if a7=="Always Up"then
a8=math.rad(aS.PitchRange)
elseif a7=="Always Down"then
a8=math.rad(-aS.PitchRange)
else
a8=math.rad(math.random()*aS.PitchRange*2-aS.PitchRange)
end

local a9=math.rad(math.random()*aS.YawRange*2-aS.YawRange)
local h=aS.Distance*math.random()
local i=math.cos(a8)*h

aS.RandomVec=Vector3.new(
math.sin(a9)*i,
math.sin(a8)*h,
math.cos(a9)*i
)
end

a6+=aS.RandomVec
else
aS.YawPhase=(aS.YawPhase+a2*aS.YawSpeed*0.05)%1
aS.PitchPhase=(aS.PitchPhase+a2*aS.PitchSpeed*0.05)%1

local a7=math.rad(modeAngle(aS.YawMode,aS.YawPhase,aS.YawRange))
local a8=math.rad(modeAngle(aS.PitchModeNow(),aS.PitchPhase,aS.PitchRange))

local a9=math.cos(a8)*aS.Distance
a6+=Vector3.new(
math.sin(a7)*a9,
math.sin(a8)*aS.Distance,
math.cos(a7)*a9
)
end
end

local a7=aS.AntiAim
if a7.Enabled then
a7.Phase=(a7.Phase+a2*a7.Speed*0.05)%1

local a8=a5.LookVector
local a9=math.deg(math.atan2(-a8.X,-a8.Z))

a6=CFrame.new(a6.Position)
*CFrame.Angles(0,math.rad(antiAimYaw(a7,a9)),0)
end

local a8=aS.Angles
if a8.Enabled then
a8.Phase=(a8.Phase+a2*a8.Speed*0.05)%1

local a9,h,i
if a8.Mode=="Spin"then
a9,h,i=a8.Phase*360,a8.Pitch,a8.Roll
elseif a8.Mode=="Chaos"then
local j=a2*a8.Speed*0.05
a8.ChaosPitch=(a8.ChaosPitch+j*a8.ChaosPitchRate)%1
a8.ChaosYaw=(a8.ChaosYaw+j*a8.ChaosYawRate)%1
a8.ChaosRoll=(a8.ChaosRoll+j*a8.ChaosRollRate)%1

h=a8.ChaosPitch*360
a9=a8.ChaosYaw*360
i=a8.ChaosRoll*360
else
local j=modeAngle(a8.Mode,a8.Phase,1)
a9,h,i=
a8.Yaw*j,a8.Pitch*j,a8.Roll*j
end

a6*=CFrame.Angles(
math.rad(h),math.rad(a9),math.rad(i)
)
end

if aS.ClampFakePos then
local a9=a6.Position-a5.Position
if a9.Magnitude>0.001 then
local h={a3}

if workspace.CurrentCamera then
table.insert(h,workspace.CurrentCamera)
end
if aS.Marker then
table.insert(h,aS.Marker)
end

local i=RaycastParams.new()
i.FilterDescendantsInstances=h
i.FilterType=Enum.RaycastFilterType.Exclude

local j=workspace:Raycast(a5.Position,a9,i)
if j then
a6=CFrame.new(j.Position+j.Normal*1.5)*a6.Rotation
end
end
end

aS.Pending={
Character=a3,
Frame=a5,
Velocity=a4.AssemblyLinearVelocity,
Time=os.clock(),
}

aS.Last=a6.Position
aS.UpdateMarker(a6)

a4.CFrame=a6
end)
end

a1=function()
if aS.Active()then
if not aS.Conn then aS.Start()end
else
aS.Stop()
end
end

local a2=aN:AddToggle('DesyncFakePos',{
Text="Enabled",
Default=false,
Warn=true,
Tooltip="Replicates your character at an offset position while keeping the local view in place.",
Callback=function(a2)
aS.Enabled=a2
a1()
end,
})

a2:AddKeyPicker('DesyncFakePosKey',{
Default='None',
Mode="Toggle",
Text="Fake Pos",
Callback=function(a3)
a2:SetValue(a3)
end,
})

aN:AddSlider('DesyncFakePosDistance',{
Text="Distance",
Min=0.50,
Max=150.00,
Default=4.00,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="How far the replicated position sits from your real one.",
Callback=function(a3)aS.Distance=a3 end,
})

aN:AddSlider('DesyncFakePosYawSpeed',{
Text="Yaw Speed",
Min=0,
Max=100,
Default=20,
Rounding=0,
Callback=function(a3)aS.YawSpeed=a3 end,
})

aN:AddSlider('DesyncFakePosPitchSpeed',{
Text="Pitch Speed",
Min=0,
Max=100,
Default=15,
Rounding=0,
Callback=function(a3)aS.PitchSpeed=a3 end,
})

aN:AddToggle('DesyncFakePosKeepAwake',{
Text="Keep Awake",
Default=true,
Tooltip="Keeps the character assembly replicating while you stand still. Without it the desync only works while moving.",
Callback=function(a3)aS.KeepAwake=a3 end,
})

aN:AddToggle('DesyncFakePosSenderRate',{
Text="Sender Rate Spoof",
Default=true,
Warn=true,
Tooltip="Raises the physics send rate so the fake position actually sticks. Lasts until rejoin.",
Callback=function(a3)aS.SpoofSenderRate=a3 end,
})

aN:AddToggle('DesyncFakePosClamp',{
Text="Clamp Fake Pos",
Default=true,
Tooltip="Stops the fake offset at walls instead of pushing it through them.",
Callback=function(a3)aS.ClampFakePos=a3 end,
})

aN:AddToggle('DesyncFakePosVisualize',{
Text="Visualize",
Default=false,
Tooltip="Draws a torso-sized box where the server sees you.",
Callback=function(a3)
aS.Visualize=a3
if not a3 then aS.ClearMarker()end
end,
}):AddColorPicker('DesyncFakePosMarkerColor',{
Title="Marker Color",
Default=aa.AccentColor,
Transparency=0.55,
Callback=function(a3,a4)
aS.MarkerColor=a3
if type(a4)=="number"then
aS.MarkerAlpha=math.clamp(a4,0,1)
end
end,
})

aN:AddDropdown('DesyncFakePosMarkerMaterial',{
Text="Marker Material",
Values=a_,
Default="Neon",
Multi=false,
Callback=function(a3)aS.MarkerMaterial=a3 end,
})

aO:AddDropdown('DesyncFakePosYawMode',{
Text="Yaw Mode",
Values={"Random","Spin","Sway","Jitter","Static"},
Default="Spin",
Multi=false,
Tooltip="Random moves the point 30 times a second on both axes at once.",
Callback=function(a3)aS.YawMode=a3 end,
})

aO:AddDropdown('DesyncFakePosPitchMode',{
Text="Pitch Mode",
Values=aU,
Default="Sway",
Multi=false,
Tooltip="Sway goes up and down, Always Up and Always Down hold one side.",
Callback=function(a3)aS.PitchMode=a3 end,
})

aO:AddLabel'Force Up':AddKeyPicker('DesyncFakePosUpKey',{
Default='None',
Mode="Hold",
Text="Force Up",
})

aO:AddDropdown('DesyncFakePosAnimation',{
Text="Animation",
Values=aV,
Default="Quint",
Multi=false,
Tooltip="Easing curve used by Sway. Linear is constant speed, the rest slow down at the edges.",
Callback=function(a3)aS.Animation=a3 end,
})

aO:AddSlider('DesyncFakePosYaw',{
Text="Yaw",
Min=0,
Max=180,
Default=90,
Rounding=0,
Suffix="°",
Callback=function(a3)aS.YawRange=a3 end,
})

aO:AddSlider('DesyncFakePosPitch',{
Text="Pitch",
Min=0,
Max=180,
Default=90,
Rounding=0,
Suffix="°",
Callback=function(a3)aS.PitchRange=a3 end,
})

aQ:AddToggle('DesyncFakeAng',{
Text="Enabled",
Default=false,
Warn=true,
Tooltip="Replicates your character rotated. Works with or without Fake Pos.",
Callback=function(a3)
aS.Angles.Enabled=a3
a1()
end,
})

aQ:AddDropdown('DesyncFakeAngMode',{
Text="Mode",
Values=aT,
Default="Static",
Multi=false,
Tooltip="Static holds the sliders as-is.",
Callback=function(a3)aS.Angles.Mode=a3 end,
})

aQ:AddSlider('DesyncFakeAngSpeed',{
Text="Speed",
Min=0,
Max=400,
Default=20,
Rounding=0,
Callback=function(a3)aS.Angles.Speed=a3 end,
})

aQ:AddSlider('DesyncFakeAngChaosPitch',{
Text="Chaos pitch rate",
Min=0,
Max=4.00,
Default=1.00,
Rounding=2,
FixedDecimals=true,
Suffix="x",
Tooltip="Chaos mode only. Multiplies Speed for the pitch axis.",
Callback=function(a3)aS.Angles.ChaosPitchRate=a3 end,
})

aQ:AddSlider('DesyncFakeAngChaosYaw',{
Text="Chaos yaw rate",
Min=0,
Max=4.00,
Default=1.50,
Rounding=2,
FixedDecimals=true,
Suffix="x",
Tooltip="Chaos mode only. Multiplies Speed for the yaw axis.",
Callback=function(a3)aS.Angles.ChaosYawRate=a3 end,
})

aQ:AddSlider('DesyncFakeAngChaosRoll',{
Text="Chaos roll rate",
Min=0,
Max=4.00,
Default=0.80,
Rounding=2,
FixedDecimals=true,
Suffix="x",
Tooltip="Chaos mode only. Multiplies Speed for the roll axis.",
Callback=function(a3)aS.Angles.ChaosRollRate=a3 end,
})

aQ:AddSlider('DesyncFakeAngRoll',{
Text="Roll",
Min=-180,
Max=180,
Default=90,
Rounding=0,
Suffix="°",
Tooltip="Tips the body onto its side. 90 lays it flat.",
Callback=function(a3)aS.Angles.Roll=a3 end,
})

aQ:AddSlider('DesyncFakeAngYaw',{
Text="Yaw",
Min=-180,
Max=180,
Default=0,
Rounding=0,
Suffix="°",
Tooltip="Turns the body away from where you are actually facing.",
Callback=function(a3)aS.Angles.Yaw=a3 end,
})

aQ:AddSlider('DesyncFakeAngPitch',{
Text="Pitch",
Min=-180,
Max=180,
Default=0,
Rounding=0,
Suffix="°",
Tooltip="Leans the body forward or back.",
Callback=function(a3)aS.Angles.Pitch=a3 end,
})

aR:AddToggle('DesyncRotate',{
Text="Enabled",
Default=false,
Warn=true,
Tooltip="Holds the body turned so it actually replicates. Turns off Humanoid AutoRotate while active.",
Callback=function(a3)
aS.Rotate.Enabled=a3
if a3 then aS.RotateStart()else aS.RotateStop()end
end,
})

aR:AddDropdown('DesyncRotateMethod',{
Text="Method",
Values=aX,
Default="Perlin",
Multi=false,
Tooltip="Perlin is smooth noise with no repeating pattern.",
Callback=function(a3)aS.Rotate.Method=a3 end,
})

aR:AddDropdown('DesyncRotateAnimation',{
Text="Animation",
Values=aV,
Default="Linear",
Multi=false,
Tooltip="Shapes Spin and Sway. Perlin ignores it, its curve comes from the noise.",
Callback=function(a3)aS.Rotate.Animation=a3 end,
})

aR:AddSlider('DesyncRotateSpeed',{
Text="Speed",
Min=0,
Max=100,
Default=30,
Rounding=0,
Callback=function(a3)aS.Rotate.Speed=a3 end,
})

aR:AddSlider('DesyncRotateRange',{
Text="Range",
Min=0,
Max=180,
Default=180,
Rounding=0,
Suffix="°",
Tooltip="Width used by Perlin, Sway and Jitter.",
Callback=function(a3)aS.Rotate.Range=a3 end,
})

aR:AddSlider('DesyncRotateOctaves',{
Text="Perlin Detail",
Min=1,
Max=6,
Default=3,
Rounding=0,
Tooltip="Noise octaves. 1 is a slow drift, higher adds sharper twitches on top.",
Callback=function(a3)aS.Rotate.Octaves=a3 end,
})

aR:AddSlider('DesyncRotateOffset',{
Text="Yaw Offset",
Min=-180,
Max=180,
Default=0,
Rounding=0,
Suffix="°",
Callback=function(a3)aS.Rotate.Offset=a3 end,
})

aP:AddToggle('DesyncAntiAim',{
Text="Enabled",
Default=false,
Warn=true,
Tooltip="Sends a different body yaw for one frame and restores it. The turn never renders locally.",
Callback=function(a3)
aS.AntiAim.Enabled=a3
a1()
end,
})

aP:AddDropdown('DesyncAntiAimMethod',{
Text="Method",
Values=aW,
Default="Backwards",
Multi=false,
Tooltip="Backwards and Sideways hold a fixed turn. Spin, Sway and Jitter move over time. Random rerolls every tick.",
Callback=function(a3)aS.AntiAim.Method=a3 end,
})

aP:AddDropdown('DesyncAntiAimAnimation',{
Text="Animation",
Values=aV,
Default="Linear",
Multi=false,
Tooltip="Shapes Spin and Sway. Linear is constant speed, the rest slow down at the edges.",
Callback=function(a3)aS.AntiAim.Animation=a3 end,
})

aP:AddSlider('DesyncAntiAimSpeed',{
Text="Speed",
Min=0,
Max=100,
Default=30,
Rounding=0,
Callback=function(a3)aS.AntiAim.Speed=a3 end,
})

aP:AddSlider('DesyncAntiAimRange',{
Text="Range",
Min=0,
Max=180,
Default=60,
Rounding=0,
Suffix="°",
Tooltip="Width used by Sway and Jitter.",
Callback=function(a3)aS.AntiAim.Range=a3 end,
})

aP:AddToggle('DesyncAnim',{
Text="Play Animation",
Default=false,
Warn=true,
Tooltip="Holds a game animation while the desync runs so the offset reads as movement instead of a position jump.",
Callback=function(a3)
aS.Anim.Enabled=a3
if not a3 then aS.AnimStop()end
end,
})

aP:AddDropdown('DesyncAnimPreset',{
Text="Animation",
Values=aZ,
Default="Hide Body",
Multi=false,
Tooltip="Hide Body and Invis reuse the poses those features already play. Custom takes the id below.",
Callback=function(a3)
aS.Anim.Preset=a3
aS.AnimStop()
end,
})

aP:AddInput('DesyncAnimId',{
Text="Custom Id",
Default="",
Placeholder="rbxassetid:// or plain number",
Callback=function(a3)
aS.Anim.CustomId=a3
aS.AnimStop()
end,
})

aP:AddSlider('DesyncAnimFreeze',{
Text="Freeze At",
Min=0,
Max=5,
Default=1.755,
Rounding=3,
FixedDecimals=true,
Suffix="s",
Tooltip="Holds the animation at this timestamp. Zero lets it play through instead.",
Callback=function(a3)aS.Anim.Freeze=a3 end,
})

aP:AddSlider('DesyncAntiAimOffset',{
Text="Yaw Offset",
Min=-180,
Max=180,
Default=0,
Rounding=0,
Suffix="°",
Tooltip="Added on top of whatever the method produces.",
Callback=function(a3)aS.AntiAim.Offset=a3 end,
})

do
local a3=aM:AddColumnGroupbox(3,"Anti Hit")

local a4={
NeckC0=CFrame.new(0,0.4,0.3),
NeckC1=CFrame.new(0,-0.1,0.4)*CFrame.Angles(math.rad(90),math.rad(-180),0),
LShoulder=CFrame.new(-1,0.5,0,0.020794034,-7.74860382E-7,-0.999783635,-0.98459357,0.173654854,-2.0478159199999997E-2,0.173617214,0.984806538,0.00361025333),
RShoulder=CFrame.new(1,0.5,0,0.020793736,1.07288361e-06,0.999783933,0.984594166,0.173652649,-2.0478159199999997E-2,-0.173615277,0.984807134,0.00360971689),
Mag6D=CFrame.new(0.00922322646,0.729015231,-1.10657895,0.999783754,-6.51925802E-9,-2.07949243E-2,-2.04789862E-2,0.173652411,-0.984594107,0.00361109618,0.984807014,0.17361486),
Tool6D=CFrame.new(0.00922359806,0.729012489,-1.10657847,0.999783754,-2.79396772E-9,-2.07949281E-2,-2.04789862E-2,0.173653483,-0.984593868,0.00361111294,0.984806776,0.173615932),
}

local a5=Vector3.new(0,4096,0)

local a6=CFrame.new(0,1,0,-1,0,0,0,0,1,0,1,-0)


local a7={
down={
Left=CFrame.new(-1,0.5,0)*CFrame.Angles(-1.4,-1.55,0),
Right=CFrame.new(1,0.5,0)*CFrame.Angles(-1.4,1.55,0),
},
out={
Left=CFrame.new(-1,0.5,0)*CFrame.Angles(0,-1.55,math.rad(80)),
Right=CFrame.new(1,0.5,0)*CFrame.Angles(0,1.55,-math.rad(80)),
},
}

local a8={
["Hide Head"]="hide",
["Break Neck"]="break",
["Custom Anim"]="anim",
["Custom Yaw"]="custom",
}

local a9=Vector3.new(0.0062371133826673,-6,-0.181367501616478)
local h=0.34
local i={
["Hands Up"]="handsup",
["Arms Down"]="handsdown",
["Arms Out"]="openhands",Frozen=
"frozen",
["Break Arms"]="break",
}

local j={Off=
"off",Crouched=
"crouch",Standing=
"stand",
}

local k={Off=
"off",Sprinting=
"sprint",Walking=
"walk",
}

local l={
HeadEnabled=false,
HandsEnabled=false,
HeadMode=nil,
HandsMode=nil,
CustomYaw=30,
AnimId="282574440",
AnimFreeze=0.3,
AnimObj=Instance.new"Animation",
AnimTrack=nil,
OrigC0=nil,
OrigC1=nil,
LastChar=nil,
Conn=nil,
HookInstalled=false,
OldNamecall=nil,
MoveRemote=nil,
Tweak=nil,
TweakAt=0,
Stance="off",
Sprint="off",
SpoofSpeed=false,
SpeedValue=16,
}

local function ahSpoofing()
return l.HandsMode~=nil
or l.HeadMode~=nil
or l.Stance~="off"
or l.Sprint~="off"
or l.SpoofSpeed
end

local function ahFindTweak()
if l.Tweak~=nil then return l.Tweak end

if type(getgc)~="function"
or type(debug)~="table"
or type(debug.getinfo)~="function"then
l.Tweak=false
return false
end

for m,n in pairs(getgc(true))do
if type(n)=="function"then
local o,p=pcall(debug.getinfo,n)
if o and type(p)=="table"
and p.name=="DoTweak"
and p.numparams==11 then
l.Tweak=n
return n
end
end
end

l.Tweak=false
return false
end
l.AnimObj.AnimationId="rbxassetid://282574440"
l.OrigShoulders={}
l.OrigMotors={}

local function ahStopAnim()
if l.AnimTrack then
pcall(function()l.AnimTrack:Stop(0)end)
l.AnimTrack=nil
end
end

local function ahRestoreNeck()
local m=al.Character
if not m then
l.OrigC0=nil
l.OrigC1=nil
return
end

local n=m:FindFirstChild"Head"
local o=m:FindFirstChild"UpperTorso"or m:FindFirstChild"Torso"
local p=(n and n:FindFirstChild"Neck")
or(o and o:FindFirstChild"Neck")

if p and l.OrigC0 then
p.C0=l.OrigC0
p.C1=l.OrigC1
end

l.OrigC0=nil
l.OrigC1=nil
end

local function ahRestoreArms()
for m,n in pairs(l.OrigShoulders)do
if m.Parent then
pcall(function()m.C0=n end)
end
end
for m,n in pairs(l.OrigMotors)do
if m.Parent then
pcall(function()m.C0=n end)
end
end

l.OrigShoulders={}
l.OrigMotors={}
end

local function ahDisconnect()
if l.HeadMode==nil and l.HandsMode==nil then
if l.Conn then
l.Conn:Disconnect()
l.Conn=nil
end
ahStopAnim()
ahRestoreNeck()
ahRestoreArms()
end
end

local function ahConnect()
if l.Conn then return end

l.Conn=ah.RenderStepped:Connect(function()
local m=al.Character
if not m then return end


if m~=l.LastChar then
l.LastChar=m
l.OrigC0=nil
l.OrigC1=nil
l.OrigShoulders={}
l.OrigMotors={}
end

local n=m:FindFirstChild"UpperTorso"or m:FindFirstChild"Torso"
local o=m:FindFirstChild"Head"

if l.HeadMode=="hide"then
local p=(o and o:FindFirstChild"Neck")
or(n and n:FindFirstChild"Neck")
if p then
if not l.OrigC0 then
l.OrigC0=p.C0
l.OrigC1=p.C1
end
p.C0=a4.NeckC0
p.C1=a4.NeckC1
end

elseif l.HeadMode=="anim"then
local p=m:FindFirstChildOfClass"Humanoid"
if p then
if not l.AnimTrack or not l.AnimTrack.IsPlaying then
local q=p:FindFirstChildOfClass"Animator"or p
pcall(function()
l.AnimTrack=q:LoadAnimation(l.AnimObj)
l.AnimTrack.Priority=Enum.AnimationPriority.Action4
l.AnimTrack:Play(0)
end)
end
if l.AnimTrack then
pcall(function()
l.AnimTrack:AdjustSpeed(0)
l.AnimTrack.TimePosition=l.AnimFreeze
end)
end
end

elseif l.HeadMode=="custom"then
local p=(o and o:FindFirstChild"Neck")
or(n and n:FindFirstChild"Neck")
if p then
if not l.OrigC0 then
l.OrigC0=p.C0
l.OrigC1=p.C1
end
p.C0=a6*CFrame.Angles(math.rad(l.CustomYaw),0,0)
end

local q=m:FindFirstChild"HumanoidRootPart"
local r=l.Tweak
local s=os.clock()

if r and q and(s-l.TweakAt)>=h then
l.TweakAt=s
local t=CFrame.Angles(math.rad(l.CustomYaw),0,0).LookVector
pcall(
r,m,
q.Position+Vector3.new(0,10,0),q.Position,t,
true,false,true,true,true,9e9,true
)
end

else
ahStopAnim()
ahRestoreNeck()
end

if l.HandsMode and n then
local p=n:FindFirstChild"Left Shoulder"
local q=n:FindFirstChild"Right Shoulder"

if l.HandsMode=="handsup"then
if p then
l.OrigShoulders[p]=l.OrigShoulders[p]or p.C0
p.C0=a4.LShoulder
end
if q then
l.OrigShoulders[q]=l.OrigShoulders[q]or q.C0
q.C0=a4.RShoulder
end

local r=m:FindFirstChildOfClass"Tool"
if r then
for s,t in ipairs(r:GetDescendants())do
if t:IsA"Motor6D"then
if t.Name=="Mag6D_Torso"then
l.OrigMotors[t]=l.OrigMotors[t]or t.C0
t.C0=a4.Mag6D
elseif t.Name=="Tool6D_Torso"then
l.OrigMotors[t]=l.OrigMotors[t]or t.C0
t.C0=a4.Tool6D
end
end
end
end

else
local r=l.HandsMode=="handsdown"and a7.down
or l.HandsMode=="openhands"and a7.out
or nil

if r then
if p then
l.OrigShoulders[p]=l.OrigShoulders[p]or p.C0
p.C0=r.Left
end
if q then
l.OrigShoulders[q]=l.OrigShoulders[q]or q.C0
q.C0=r.Right
end
end
end

end
end)
end

local function ahInstallHook()
if l.HookInstalled then return end

if not(hookmetamethod and getnamecallmethod)then
aa:Notify(aa:Translate"Anti Hit: hook API unavailable, server-side arms won't work",5)
return
end

l.HookInstalled=true

local m=ag:FindFirstChild"Events"
l.MoveRemote=m and m:FindFirstChild(LPH_ENCSTR"MOVZREP")

local n=LPH_NO_VIRTUALIZE(function(n,...)
if ahSpoofing()
and n==l.MoveRemote
and getnamecallmethod()=="FireServer"
then
local o={...}
local p=o[1]
local q=type(p)=="table"and p[1]or nil

if type(q)=="table"then
pcall(function()
if l.Sprint~="off"then
p[2]=l.Sprint=="sprint"
end
if l.Stance~="off"then
p[3]=l.Stance=="crouch"
end
if l.SpoofSpeed then
p[4]=l.SpeedValue
end

local r=q[2]

if l.HandsMode and typeof(r)=="Vector3"then
if l.HandsMode=="handsup"then
q[1]=r+a5
elseif l.HandsMode=="handsdown"then
q[1]=r-a5
elseif l.HandsMode=="break"then

q[1]=r
elseif l.HandsMode=="frozen"then
q[5]=false
end
end

if l.HeadMode=="break"then
q[3]=a9
elseif l.HeadMode=="hide"then
q[4]=false
end
end)

return l.OldNamecall(n,table.unpack(o))
end
end

return l.OldNamecall(n,...)
end)

if newcclosure then n=newcclosure(n)end
l.OldNamecall=hookmetamethod(game,"__namecall",n)
end

a3:AddDropdown('AHHeadMode',{
Text="Head Mode",
Values={"Hide Head","Break Neck","Custom Anim","Custom Yaw"},
Default="Hide Head",
Multi=false,
Tooltip="Hide Head sinks the head into the torso and stops your look angle from replicating.",
Callback=function(m)
ahStopAnim()
ahRestoreNeck()

l.HeadMode=l.HeadEnabled and a8[m]or nil

if l.HeadMode then
if l.HeadMode=="custom"then ahFindTweak()end
ahInstallHook()
ahConnect()
else
ahDisconnect()
end
end,
})

local m=a3:AddToggle('AHHeadEnabled',{
Text="Head Enabled",
Default=false,
Tooltip="Toggles the selected head mode on/off.",
Callback=function(m)
l.HeadEnabled=m
ahStopAnim()
ahRestoreNeck()

if m then
l.HeadMode=a8[ae.AHHeadMode.Value]
if l.HeadMode then
if l.HeadMode=="custom"then ahFindTweak()end
ahInstallHook()
ahConnect()
end
else
l.HeadMode=nil
ahDisconnect()
end
end,
})

m:AddKeyPicker('AHHeadKey',{
Default="None",
Mode="Toggle",
Text="Head Mode",
Callback=function(n)ad.AHHeadEnabled:SetValue(n)end,
})

a3:AddInput('AHAnimId',{
Text="Anim ID",
Default="282574440",
Placeholder="rbxassetid:// or plain number",
Tooltip="Animation ID for Custom Anim.",
Callback=function(n)
local o=normalizeAsset(n)
if o~=""then
l.AnimId=o
l.AnimObj=Instance.new"Animation"
l.AnimObj.AnimationId=o
ahStopAnim()
end
end,
})

a3:AddSlider('AHAnimFreeze',{
Text="Anim Freeze Pos",
Default=30,
Min=0,
Max=100,
Rounding=0,
Suffix="%",
Tooltip="Animation freeze position (% of its length).",
Callback=function(n)l.AnimFreeze=n/100 end,
})

a3:AddSlider('AHCustomYaw',{
Text="Custom Yaw Angle",
Default=30,
Min=-90,
Max=90,
Rounding=0,
Suffix="°",
Tooltip="Neck angle for Custom Yaw.",
Callback=function(n)l.CustomYaw=n end,
})

a3:AddDivider()

a3:AddDropdown('AHHandsMode',{
Text="Arms Mode",
Values={"Hands Up","Arms Down","Arms Out","Frozen","Break Arms"},
Default="Hands Up",
Multi=false,
Tooltip="Arm angle comes from one vertical value, so these modes push it past its limits.",
Callback=function(n)
if not l.HandsEnabled then return end

l.HandsMode=i[n]

if not l.HandsMode then
ahRestoreArms()
ahDisconnect()
else
ahRestoreArms()
end
end,
})

local n=a3:AddToggle('AHHandsEnabled',{
Text="Arms Enabled",
Default=false,
Tooltip="Applies Arms Mode to your shoulders, so the arm hitboxes move with it.",
Callback=function(n)
l.HandsEnabled=n
ahRestoreArms()

if n then
l.HandsMode=i[ae.AHHandsMode.Value]or"handsup"
ahInstallHook()
ahConnect()
else
l.HandsMode=nil
ahDisconnect()
end
end,
})

n:AddKeyPicker('AHHandsKey',{
Default="None",
Mode="Toggle",
Text="Arms Mode",
Callback=function(o)ad.AHHandsEnabled:SetValue(o)end,
})

a3:AddDivider()

a3:AddDropdown('AHStance',{
Text="Force Stance",
Values={"Off","Crouched","Standing"},
Default="Off",
Multi=false,
Tooltip="Overrides the crouch flag that goes out with your movement.",
Callback=function(o)
l.Stance=j[o]or"off"
if l.Stance~="off"then ahInstallHook()end
end,
})

a3:AddDropdown('AHSprint',{
Text="Force Sprint",
Values={"Off","Sprinting","Walking"},
Default="Off",
Multi=false,
Tooltip="Same idea for the sprint flag.",
Callback=function(o)
l.Sprint=k[o]or"off"
if l.Sprint~="off"then ahInstallHook()end
end,
})

a3:AddToggle('AHSpoofSpeed',{
Text="Spoof Footsteps",
Default=false,
Tooltip="Replaces the movement speed you report.",
Callback=function(o)
l.SpoofSpeed=o
if o then ahInstallHook()end
end,
})

a3:AddSlider('AHSpoofSpeedValue',{
Text="Reported Speed",
Min=0,
Max=100,
Default=0,
Rounding=0,
Suffix=" st/s",
Tooltip="0 reports standing still, which mutes the steps others hear. Values above 50 stop getting louder because of their own cap.",
Callback=function(o)l.SpeedValue=o end,
})

aa:OnUnload(function()
l.HeadEnabled=false
l.HandsEnabled=false
l.HeadMode=nil
l.HandsMode=nil
l.Stance="off"
l.Sprint="off"
l.SpoofSpeed=false

if l.Conn then
l.Conn:Disconnect()
l.Conn=nil
end

ahStopAnim()
ahRestoreNeck()
ahRestoreArms()

if l.HookInstalled and l.OldNamecall then
pcall(function()hookmetamethod(game,"__namecall",l.OldNamecall)end)
end
end)
end

aa:OnUnload(function()
aS.Enabled=false
aS.Angles.Enabled=false
aS.AntiAim.Enabled=false
aS.Rotate.Enabled=false
aS.Anim.Enabled=false
aS.Stop()
aS.RotateStop()
aS.AnimStop()
end)

end)()


rat_hookBootLog"window built"


local aM=LPH_NO_VIRTUALIZE(function()

local aM=game:GetService"UserInputService"
local aN=game:GetService"RunService"
local aO=game:GetService"Players"
local aP=game:GetService"CoreGui"
local aQ=game:GetService"Workspace"
local aR=game:GetService"ReplicatedStorage"
local aS=game:GetService"HttpService"
local aT=aO.LocalPlayer
local aU=aQ.CurrentCamera
local aV=gethui and gethui()or aP
local aW=aO
local aX={}
local aY
local aZ
local a_
local a0
local a1
local a2
local a3
local a4={}
local a5=false
local a6=false
local a7=aS:GenerateGUID(false)

if getgenv().SensoryESP_Unload then
pcall(getgenv().SensoryESP_Unload)
end

local a8=aV:FindFirstChild"SensoryESP_Chams"
or aQ:FindFirstChild"SensoryESP_Chams"
if a8 then
pcall(function()a8:Destroy()end)
end

local a9=aQ:FindFirstChild"SensoryESP_MeshChams"
if a9 then
pcall(function()a9:Destroy()end)
end

local function isMeshChamArtifact(h)
if not h then
return false
end

if h:GetAttribute"SensoryESP_MeshCham"==true then
return true
end

if h:IsA"Model"and h.Name=="ChamShells"then
return true
end

if h:IsA"BasePart"and h.Name:match"^ChamShell_"then
return true
end

if h:IsA"Highlight"and h.Name=="ChamShellHighlight"then
return true
end

return false
end

local function cleanupMeshChams(h)
if not h then
return
end

for i,j in ipairs(h:GetDescendants())do
if isMeshChamArtifact(j)then
pcall(function()j:Destroy()end)
end
end
end

local function cleanupCharacterMeshChams(h)
if not h then
return
end

for i,j in ipairs(h:GetChildren())do
if isMeshChamArtifact(j)then
pcall(function()j:Destroy()end)
end
end
end

cleanupMeshChams(aQ)

for h,i in ipairs(aW:GetPlayers())do
cleanupCharacterMeshChams(i.Character)
end

local function ensureRootInstances()
if not aY or not aY.Parent then
aY=Instance.new"Folder"
aY.Name="SensoryESP_Chams"
aY.Parent=aa.IsMobile and aQ or aV
end

if not aZ or not aZ.Parent then
aZ=Instance.new"Folder"
aZ.Name="SensoryESP_MeshChams"
aZ.Parent=aQ
end

if not a_ or not a_.Parent then
a_=Instance.new"ScreenGui"
a_.Name="SensoryESP"
a_.ResetOnSpawn=false
a_.IgnoreGuiInset=true
a_.ZIndexBehavior=Enum.ZIndexBehavior.Global
getgenv().SensoryESP_UI=a_

local h=pcall(function()
a_.Parent=aP
end)
if not h then
local i=aT:FindFirstChildOfClass"PlayerGui"
or aT:WaitForChild("PlayerGui",10)
if i then
pcall(function()a_.Parent=i end)
end
end
end
end

local h=setmetatable({},{__mode="k"})
local i,j,k=0,0,0
local l,m,n=1,0,0
local o,p,q=0,1,0
local r,s,t=0,0,-1
local u,v=0,0
local w=1
local x,y=0,0
local z=0

local A=LPH_NO_VIRTUALIZE(function(A)
local B=A.CFrame
local C=B.Position
i,j,k=C.X,C.Y,C.Z

local D=B.RightVector
l,m,n=D.X,D.Y,D.Z

local E=B.UpVector
o,p,q=E.X,E.Y,E.Z

local F=B.LookVector
r,s,t=F.X,F.Y,F.Z

local G=A.ViewportSize
x,y=G.X,G.Y
u,v=G.X*0.5,G.Y*0.5
w=v/math.tan(math.rad(A.FieldOfView)*0.5)
end)

local B=LPH_NO_VIRTUALIZE(function(B)
local C=B.X-i
local D=B.Y-j
local E=B.Z-k

local F=C*r+D*s+E*t
if F<=0.05 then return 0,0,F end

local G=w/F
return u+(C*l+D*m+E*n)*G,
v-(C*o+D*p+E*q)*G,
F
end)

local C=LPH_NO_VIRTUALIZE(function(C)
local D,E,F=B(C)
return D,E,F>0 and D>=0 and D<=x and E>=0 and E<=y
end)

local D=LPH_NO_VIRTUALIZE(function(D,E,F)
if D and D[E]~=F then
D[E]=F
end
end)

local function applyTextOutline(E,F,G)
local H=h[E]or E:FindFirstChildOfClass"UIStroke"
if not H then return end

local I=F~="None"
D(H,"Enabled",I)
if I then
D(H,"Thickness",1)
D(H,"Color",G or Color3.fromRGB(0,0,0))
end
end

local function setThreeColorGradient(E,F,G,H,I,J)
local K=E.StyleCache[F]
if not K then
K={}
E.StyleCache[F]=K
end

if K.Color1~=H or K.Color2~=I or K.Color3~=J then
G.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,H),
ColorSequenceKeypoint.new(0.5,I),
ColorSequenceKeypoint.new(1,J),
}
K.Color1=H
K.Color2=I
K.Color3=J
end
end

LPH_NO_VIRTUALIZE(function(E,F,G,H,I)
local J=G-F
local K=J.Magnitude
local L=math.deg(math.atan2(J.Y,J.X))

E.Size=UDim2.new(0,math.floor(K+0.5),0,H)
E.Position=UDim2.new(0,math.floor(F.X+J.X/2-K/2+0.5),0,
math.floor(F.Y+J.Y/2-H/2+0.5))
E.Rotation=L
D(E,"BackgroundColor3",I)
D(E,"Visible",true)
end)

local function setCornerGeometry(E,F,G,H,I)
E.Position=UDim2.new(0,F,0,G)
E.Size=UDim2.new(0,H,0,I)
end

local function showEspFlag(E,F,G,H,I,J,K,L,M,N,O,
P,Q)
local R=E.FlagLabels[F]
if not R then return end

D(R,"Visible",true)
D(R,"Text",G)
D(R,"TextColor3",H)
D(R,"Font",I)
if J then
D(R,"FontFace",J)
end
D(R,"TextSize",K)
D(R,"TextXAlignment",L and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right)
R.Position=UDim2.new(0,M,0,N+(F-1)*(K+O))
applyTextOutline(R,P,Q)
end

local E={
Enabled=false,
Keybind={
Enabled=false,
Key=Enum.KeyCode.Insert,
},
Players=false,
OnlyEnemies=false,
LocalPlayer=false,
LimitFPS=0,
MaxDistance=0,
DynamicBoxes=true,
DynamicBoxesCheap=true,
DynamicBoxesIncludeAll=false,

Boxes=false,
BoxType="Normal",
BoxColor=Color3.fromRGB(255,255,255),
BoxThickness=1,
Outlines={
Style="Full",
Color=Color3.fromRGB(0,0,0),
Thickness=1,
},

BoxFill={
Enabled=false,
Color=Color3.fromRGB(255,255,255),
Transparency=0.9,
Gradient={
Enabled=false,
Color1=Color3.fromRGB(180,255,255),
Color2=Color3.fromRGB(0,255,255),
Color3=Color3.fromRGB(0,120,255),
Rotation=0,
Animated=false,
Speed=64,
Direction="Right",
}
},

HealthBar={
Enabled=false,
Position="Left",
SideGap=2,
Width=2,
ShowText=false,
TextFollowBar=false,
HideWhenFullHP=false,
FollowGradientColorText=false,
Font="Smallest Pixel-7",
TextSize=9,
Outline={
Style="Full",
Color=Color3.fromRGB(0,0,0),
},
Gradient={
Enabled=false,
Color1=Color3.fromRGB(0,255,0),
Color2=Color3.fromRGB(255,255,0),
Color3=Color3.fromRGB(255,0,0),
}
},

ArmorBar={
Enabled=false,
Position="Right",
SideGap=2,
Width=2,
ShowText=false,
TextFollowBar=false,
HideWhenFullArmor=false,
FollowGradientColorText=false,
Font="Smallest Pixel-7",
TextSize=9,
Outline={
Style="Full",
Color=Color3.fromRGB(0,0,0),
},
Gradient={
Enabled=false,
Color1=Color3.fromRGB(90,190,255),
Color2=Color3.fromRGB(45,125,235),
Color3=Color3.fromRGB(20,65,160),
}
},

DrawingMode=false,

Names=false,
TextSize=12,
TextColor=Color3.fromRGB(255,255,255),
TextOutline=false,
TextOutlineStyle="Full",
TextGap=3,
Font="Proggy Clean",
PlayerStatusColors={
Target=Color3.fromRGB(255,220,0),
Friendly=Color3.fromRGB(0,255,0),
},
TeamIndicator={
Enabled=false,
Position="Right",
UseTeamColor=false,
Color=Color3.fromRGB(255,255,255),
Compact=false,
TextSize=10,
},
FriendlyIndicator={
Enabled=false,
Position="Right",
CheckTeam=false,
CheckFriends=false,
Text="[F]",
Color=Color3.fromRGB(0,255,0),
},
Weapon={
Enabled=false,
Gap=1,
OutlineStyle="Full",
Font="Proggy Clean",
TextSize=12,
Color=Color3.fromRGB(255,255,255),
InventoryPath="ReplicatedStorage.Players.%NAME%.Inventory",
UseToolFallback=false,
},

Flags={
Enabled=false,
Position="Right",
Gap=2,
SideGap=4,
TextGap=2,
OutlineStyle="Full",
Font="Smallest Pixel-7",
TextSize=9,
Options={
Idle=false,
Moving=false,
Jumping=false,
Swimming=false,
ForceField=false,
Downed=false,
Exploiting=false,
},
Colors={
Idle=Color3.fromRGB(255,255,255),
Moving=Color3.fromRGB(255,255,255),
Jumping=Color3.fromRGB(255,255,255),
Swimming=Color3.fromRGB(65,65,255),
ForceField=Color3.fromRGB(0,140,255),
Downed=Color3.fromRGB(255,80,80),
Exploiting=Color3.fromRGB(255,45,45),
}
},

Skeleton={
Enabled=false,
Color=Color3.fromRGB(255,255,255),
Thickness=1.5,
Joints=true,
JointScale=1,
Outline=false,
OutlineColor=Color3.fromRGB(0,0,0),
Gradient={
Enabled=false,
Color1=Color3.fromRGB(255,255,255),
Color2=Color3.fromRGB(100,200,255),
},
},

OffScreenArrows={
Enabled=false,
Size=14,
Color=Color3.fromRGB(255,255,255),
OrbitRadius=100,
ArrowMode="Camera",
Outline=false,
OutlineColor=Color3.fromRGB(0,0,0),
Names={
Enabled=false,
Font="Smallest Pixel-7",
TextSize=9,
Color=Color3.fromRGB(255,255,255),
Outline=true,
OutlineColor=Color3.fromRGB(0,0,0),
Side="Bottom",
Gap=4,
},
Distance={
Enabled=false,
Font="Smallest Pixel-7",
TextSize=9,
Color=Color3.fromRGB(255,255,255),
Outline=false,
OutlineColor=Color3.fromRGB(0,0,0),
Side="Bottom",
Gap=2,
},
},

Distance={
Enabled=false,
Unit="Meters",
StudsPerMeter=3,
Ending="m",
Gap=3,
OutlineStyle="Full",
Font="Proggy Clean",
TextSize=12,
Color=Color3.fromRGB(255,255,255),
},

Chams={
Enabled=false,
Type="Highlight",
RefreshRate=0.1,

Highlight={
FillColor=Color3.fromRGB(255,255,255),
FillTransparency=1,
OutlineColor=Color3.fromRGB(255,255,255),
OutlineTransparency=0,
VisibleCheck=false,
},

Adornment={
VisibleSize=0.1,
RoundHead=false,
R6HeadScale=0.86,

Glow={
Enabled=false,
Color=Color3.fromRGB(59,144,204),
Intensity=5,
Size=0.03,
FallbackTransparency=0.72,
},

Invisible={
Color=Color3.fromRGB(59,144,204),
Transparency=0.7,
Highlight={
Enabled=false,
FillColor=Color3.fromRGB(59,144,204),
FillTransparency=1,
OutlineColor=Color3.fromRGB(59,144,204),
OutlineTransparency=0,
},
},

Visible={
Enabled=true,
Color=Color3.fromRGB(59,204,90),
Transparency=0.35,
Highlight={
Enabled=false,
FillColor=Color3.fromRGB(59,204,90),
FillTransparency=1,
OutlineColor=Color3.fromRGB(59,204,90),
OutlineTransparency=0,
},
},
},

CharacterClone={
Color=Color3.fromRGB(190,195,205),
Transparency=0.55,
Material="SmoothPlastic",
KeepTextures=false,
IncludeAccessories=true,
SizeScale=1.015,
Highlight={
Enabled=true,
FillColor=Color3.fromRGB(190,195,205),
FillTransparency=0.75,
OutlineColor=Color3.fromRGB(255,255,255),
OutlineTransparency=0.25,
VisibleCheck=false,
},
},

MeshChams={
FillColor=Color3.fromRGB(59,144,204),
FillTransparency=0.6,
OutlineColor=Color3.fromRGB(255,255,255),
OutlineTransparency=0,
VisibleCheck=false,
},
},

Directories={}
}

local function deepCopy(F)
if type(F)~="table"then
return F
end

local G={}
for H,I in pairs(F)do
G[H]=deepCopy(I)
end
return G
end

local function deepMerge(F,G)
if type(G)~="table"then
return F
end

for H,I in pairs(G)do
if type(I)=="table"and type(F[H])=="table"then
deepMerge(F[H],I)
else
F[H]=I
end
end

return F
end

local F=deepCopy(E)

local G={}
local H={}

local I=0
local J={}

local function bumpConfigRevision()
I+=1
table.clear(J)
end

g.rat_hookESPConfigDirty=bumpConfigRevision

local function getConfigPathKeys(K)
local L=G[K]
if not L then
L=string.split(K,".")
G[K]=L
end
return L
end

local K=LPH_NO_VIRTUALIZE(function(K,L)
local M=getConfigPathKeys(L)
local N=K
local O=true

for P,Q in ipairs(M)do
if type(N)=="table"and N[Q]~=nil then
N=N[Q]
else
O=false
break
end
end

if O then
return N
end

local P=J[L]
if P~=nil then
if P==H then
return nil
end
return P
end

N=E
for Q,R in ipairs(M)do
N=N[R]
end

J[L]=N==nil and H or N
return N
end)

local L=LPH_NO_VIRTUALIZE(function(L,M,N,O,P)
if K(L,"Names")then
return true
end
if M then
return false
end
if K(L,"Boxes")
or K(L,"Distance.Enabled")
or K(L,"Weapon.Enabled")then
return true
end

local Q=N:IsA"Model"and((P and P.Humanoid)or N:FindFirstChild"Humanoid")~=nil
if Q and(K(L,"HealthBar.Enabled")
or K(L,"ArmorBar.Enabled"))then
return true
end

if Q and not O and K(L,"Flags.Enabled")then
return K(L,"Flags.Options.Idle")
or K(L,"Flags.Options.Moving")
or K(L,"Flags.Options.Jumping")
or K(L,"Flags.Options.Swimming")
or K(L,"Flags.Options.ForceField")
or K(L,"Flags.Options.Downed")
or K(L,"Flags.Options.Exploiting")
end
return false
end)

local M=LPH_NO_VIRTUALIZE(function(M,N)
return(N and K(M,"Names"))
or K(M,"Distance.Enabled")
or(K(M,"OffScreenArrows.Enabled")
and K(M,"OffScreenArrows.Distance.Enabled"))
end)

local N={}
local function compactTeamName(O)
if type(O)~="string"or O==""then
return""
end

local P=N[O]
if P then return P end

local Q={}
for R in O:gmatch"[^%s%-_]+"do
if R~=""then
table.insert(Q,R)
end
end

if#Q==0 then
return O
end

if#Q==1 then
local R=Q[1]
if#R<=4 then
P=R:upper()
N[O]=P
return P
end
P=R:sub(1,1):upper()
N[O]=P
return P
end

local R={}
for S,T in ipairs(Q)do
table.insert(R,T:sub(1,1):upper())
end
P=table.concat(R)
N[O]=P
return P
end

local function colorToHex(O)
local P=math.clamp(math.floor(O.R*255+0.5),0,255)
local Q=math.clamp(math.floor(O.G*255+0.5),0,255)
local R=math.clamp(math.floor(O.B*255+0.5),0,255)
return string.format("#%02X%02X%02X",P,Q,R)
end
local O={
["Proggy Clean"]=Enum.Font.SourceSans,
["Smallest Pixel-7"]=Enum.Font.SourceSans,Tahoma=
Enum.Font.SourceSans,Minecraftia=
Enum.Font.SourceSans,
["Tahoma Modern Bold"]=Enum.Font.SourceSansBold,
}

local P={Tahoma=
{TTF="https://github.com/LuckyHub1/LuckyHub/raw/main/zekton_rg.ttf"},Minecraftia=
{TTF="https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Minecraftia.ttf"},
["Smallest Pixel-7"]={TTF="https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/smallest_pixel-7.ttf"},
["Proggy Clean"]={TTF="https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/ProggyClean.ttf"},
["Tahoma Modern Bold"]={TTF="https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf"},
}

local Q={Loaded={}}
local R=true

g.rat_hookESPFontFaces=Q.Loaded
g.rat_hookESPFontMap=O


local S={
{"Head","Neck"},
{"Neck","LeftShoulder"},
{"LeftShoulder","LeftElbow"},
{"LeftElbow","LeftHand"},
{"Neck","RightShoulder"},
{"RightShoulder","RightElbow"},
{"RightElbow","RightHand"},
{"Neck","Chest"},
{"Chest","Pelvis"},
{"Pelvis","LeftHip"},
{"LeftHip","LeftKnee"},
{"LeftKnee","LeftFoot"},
{"Pelvis","RightHip"},
{"RightHip","RightKnee"},
{"RightKnee","RightFoot"},
}

local T={
"Neck",
"LeftShoulder",
"LeftElbow",
"RightShoulder",
"RightElbow",
"Chest",
"Pelvis",
"LeftHip",
"LeftKnee",
"RightHip",
"RightKnee",
}

local function skeletonFindPart(U,...)
for V=1,select("#",...)do
local W=select(V,...)
local X=U:FindFirstChild(W)
if X and X:IsA"BasePart"then
return X
end
end
return nil
end

local function skeletonAttachmentPosition(U,...)
if not U then return nil end

for V=1,select("#",...)do
local W=select(V,...)
local X=U:FindFirstChild(W)
if X and X:IsA"Attachment"then
return X.WorldPosition
end
end

return nil
end

local function skeletonPartEnd(U,V)
if not U then return nil end
return(U.CFrame*CFrame.new(0,U.Size.Y*0.5*V,0)).Position
end

local ba=LPH_NO_VIRTUALIZE(function(U)
if not U or not U.Parent then return nil end

local V=U:FindFirstChildOfClass"Humanoid"
if not V then return nil end

local W=V.RigType==Enum.HumanoidRigType.R6

if W then
local X=skeletonFindPart(U,"Torso","UpperTorso","LowerTorso")
local Y=skeletonFindPart(U,"Head")
local Z=skeletonFindPart(U,"Left Arm","LeftArm")
local _=skeletonFindPart(U,"Right Arm","RightArm")
local ba=skeletonFindPart(U,"Left Leg","LeftLeg")
local bb=skeletonFindPart(U,"Right Leg","RightLeg")

if not X then return nil end

local bc=skeletonPartEnd(Z,1)
or(X.CFrame*CFrame.new(-X.Size.X*0.5,X.Size.Y*0.25,0)).Position

local bd=skeletonPartEnd(_,1)
or(X.CFrame*CFrame.new(X.Size.X*0.5,X.Size.Y*0.25,0)).Position

local be=skeletonPartEnd(Z,-1)or bc
local bf=skeletonPartEnd(_,-1)or bd
local bg=Z and Z.Position or((bc+be)*0.5)
local bh=_ and _.Position or((bd+bf)*0.5)

local bi=skeletonPartEnd(ba,1)
or(X.CFrame*CFrame.new(-X.Size.X*0.25,-X.Size.Y*0.5,0)).Position

local bj=skeletonPartEnd(bb,1)
or(X.CFrame*CFrame.new(X.Size.X*0.25,-X.Size.Y*0.5,0)).Position

local bk=skeletonPartEnd(ba,-1)
or(X.CFrame*CFrame.new(-0.5,-X.Size.Y*1.5,0)).Position

local bl=skeletonPartEnd(bb,-1)
or(X.CFrame*CFrame.new(0.5,-X.Size.Y*1.5,0)).Position

local bm=ba and ba.Position or((bi+bk)*0.5)
local bn=bb and bb.Position or((bj+bl)*0.5)
local bo=(bi+bj)*0.5
local bp=skeletonAttachmentPosition(X,"NeckAttachment","NeckRigAttachment")
or(X.CFrame*CFrame.new(0,X.Size.Y*0.5,0)).Position
local bq=Y and Y.Position or(bp+(X.CFrame.UpVector*0.65))

return{
Head=bq,
Neck=bp,
LeftShoulder=bc,
RightShoulder=bd,
LeftElbow=bg,
RightElbow=bh,
LeftHand=be,
RightHand=bf,
Chest=(bp+bo)*0.5,
Pelvis=bo,
LeftHip=bi,
RightHip=bj,
LeftKnee=bm,
RightKnee=bn,
LeftFoot=bk,
RightFoot=bl,
}
end

local ba=skeletonFindPart(U,"Head")
local bb=skeletonFindPart(U,"UpperTorso","Torso")
local bc=skeletonFindPart(U,"LowerTorso","Torso","HumanoidRootPart")

local bd=skeletonFindPart(U,"LeftUpperArm","Left Arm","LeftArm")
local be=skeletonFindPart(U,"RightUpperArm","Right Arm","RightArm")
local bf=skeletonFindPart(U,"LeftLowerArm","LeftUpperArm","Left Arm","LeftArm")
local bg=skeletonFindPart(U,"RightLowerArm","RightUpperArm","Right Arm","RightArm")
local bh=skeletonFindPart(U,"LeftHand")
local bi=skeletonFindPart(U,"RightHand")

local bj=skeletonFindPart(U,"LeftUpperLeg","Left Leg","LeftLeg")
local bk=skeletonFindPart(U,"RightUpperLeg","Right Leg","RightLeg")
local bl=skeletonFindPart(U,"LeftLowerLeg","LeftUpperLeg","Left Leg","LeftLeg")
local bm=skeletonFindPart(U,"RightLowerLeg","RightUpperLeg","Right Leg","RightLeg")
local bn=skeletonFindPart(U,"LeftFoot")
local bo=skeletonFindPart(U,"RightFoot")

if not bb or not bc then return nil end

local bp=
skeletonAttachmentPosition(bb,"LeftShoulderRigAttachment")
or skeletonAttachmentPosition(bd,"LeftShoulderRigAttachment")
or(bd and skeletonPartEnd(bd,1))
or(bb.CFrame*CFrame.new(-bb.Size.X*0.5,bb.Size.Y*0.2,0)).Position

local bq=
skeletonAttachmentPosition(bb,"RightShoulderRigAttachment")
or skeletonAttachmentPosition(be,"RightShoulderRigAttachment")
or(be and skeletonPartEnd(be,1))
or(bb.CFrame*CFrame.new(bb.Size.X*0.5,bb.Size.Y*0.2,0)).Position

local X=
skeletonAttachmentPosition(bc,"LeftHipRigAttachment")
or skeletonAttachmentPosition(bj,"LeftHipRigAttachment")
or(bj and skeletonPartEnd(bj,1))
or(bc.CFrame*CFrame.new(-bc.Size.X*0.25,-bc.Size.Y*0.35,0)).Position

local Y=
skeletonAttachmentPosition(bc,"RightHipRigAttachment")
or skeletonAttachmentPosition(bk,"RightHipRigAttachment")
or(bk and skeletonPartEnd(bk,1))
or(bc.CFrame*CFrame.new(bc.Size.X*0.25,-bc.Size.Y*0.35,0)).Position

local Z=(X+Y)*0.5
local _=skeletonAttachmentPosition(bb,"NeckRigAttachment","NeckAttachment")
or skeletonAttachmentPosition(ba,"NeckRigAttachment","NeckAttachment")
or(bb.CFrame*CFrame.new(0,bb.Size.Y*0.5,0)).Position

local br=ba and ba.Position or(_+(bb.CFrame.UpVector*0.6))
local bs=bh and bh.Position
or skeletonPartEnd(bf,-1)
or skeletonPartEnd(bd,-1)
or bp

local bt=bi and bi.Position
or skeletonPartEnd(bg,-1)
or skeletonPartEnd(be,-1)
or bq

local bu=skeletonAttachmentPosition(bd,"LeftElbowRigAttachment")
or skeletonAttachmentPosition(bf,"LeftElbowRigAttachment")
or skeletonPartEnd(bd,-1)
or(bp+bs)*0.5

local bv=skeletonAttachmentPosition(be,"RightElbowRigAttachment")
or skeletonAttachmentPosition(bg,"RightElbowRigAttachment")
or skeletonPartEnd(be,-1)
or(bq+bt)*0.5

local bw=bn and bn.Position
or skeletonPartEnd(bl,-1)
or skeletonPartEnd(bj,-1)
or X

local bx=bo and bo.Position
or skeletonPartEnd(bm,-1)
or skeletonPartEnd(bk,-1)
or Y

local by=skeletonAttachmentPosition(bj,"LeftKneeRigAttachment")
or skeletonAttachmentPosition(bl,"LeftKneeRigAttachment")
or skeletonPartEnd(bj,-1)
or(X+bw)*0.5

local bz=skeletonAttachmentPosition(bk,"RightKneeRigAttachment")
or skeletonAttachmentPosition(bm,"RightKneeRigAttachment")
or skeletonPartEnd(bk,-1)
or(Y+bx)*0.5

return{
Head=br,
Neck=_,
LeftShoulder=bp,
RightShoulder=bq,
LeftElbow=bu,
RightElbow=bv,
LeftHand=bs,
RightHand=bt,
Chest=bb.Position,
Pelvis=Z,
LeftHip=X,
RightHip=Y,
LeftKnee=by,
RightKnee=bz,
LeftFoot=bw,
RightFoot=bx,
}
end)

local function destroy3DSkeleton(bb)
if bb.Skeleton3DSegments then
for bc,bd in ipairs(bb.Skeleton3DSegments)do
if bd.Part then
pcall(function()bd.Part:Destroy()end)
end
end
end

if bb.Skeleton3DJoints then
for bc,bd in ipairs(bb.Skeleton3DJoints)do
if bd.Part then
pcall(function()bd.Part:Destroy()end)
end
end
end

if bb.Skeleton3DFolder then
pcall(function()bb.Skeleton3DFolder:Destroy()end)
end

bb.Skeleton3DSegments=nil
bb.Skeleton3DJoints=nil
bb.Skeleton3DFolder=nil
bb.Skeleton3DRoot=nil
end

local function ensure3DSkeleton(bb,bc)
if not bc or not bc.Parent then
destroy3DSkeleton(bb)
return nil
end

local bd=
bb.Skeleton3DRoot~=bc
or not bb.Skeleton3DFolder
or not bb.Skeleton3DFolder.Parent
or not bb.Skeleton3DSegments
or#bb.Skeleton3DSegments~=#S
or not bb.Skeleton3DJoints
or#bb.Skeleton3DJoints~=#T

if bd then
destroy3DSkeleton(bb)

local be=Instance.new"Folder"
be.Name="SensorySkeleton3D"
be.Parent=workspace

local bf={}

for bg=1,#S do
local bh=Instance.new"Part"
bh.Name="SensorySkeletonSegment"
bh.Anchored=true
bh.CanCollide=false
bh.CanTouch=false
bh.CanQuery=false
bh.CastShadow=false
bh.Transparency=1
bh.Size=Vector3.new(0.05,0.05,0.05)
bh.CFrame=CFrame.new(bc.Position)
bh.Parent=be

local bi=Instance.new"BoxHandleAdornment"
bi.Name="SensorySkeletonOutline"
bi.Adornee=bh
bi.CFrame=CFrame.identity
bi.AlwaysOnTop=true
bi.ZIndex=7
bi.Transparency=0
bi.Visible=false
bi.Parent=bh

local bj=Instance.new"BoxHandleAdornment"
bj.Name="SensorySkeleton"
bj.Adornee=bh
bj.CFrame=CFrame.identity
bj.AlwaysOnTop=true
bj.ZIndex=8
bj.Transparency=0
bj.Visible=false
bj.Parent=bh

bf[bg]={
Part=bh,
Main=bj,
Outline=bi,
}
end

local bg={}

for bh=1,#T do
local bi=Instance.new"Part"
bi.Name="SensorySkeletonJoint"
bi.Anchored=true
bi.CanCollide=false
bi.CanTouch=false
bi.CanQuery=false
bi.CastShadow=false
bi.Transparency=1
bi.Size=Vector3.new(0.03,0.03,0.03)
bi.CFrame=CFrame.new(bc.Position)
bi.Parent=be

local bj=Instance.new"SphereHandleAdornment"
bj.Name="SensorySkeletonJointOutline"
bj.Adornee=bi
bj.CFrame=CFrame.identity
bj.AlwaysOnTop=true
bj.ZIndex=7
bj.Transparency=0
bj.Radius=0.03
bj.Visible=false
bj.Parent=bi

local bk=Instance.new"SphereHandleAdornment"
bk.Name="SensorySkeletonJoint"
bk.Adornee=bi
bk.CFrame=CFrame.identity
bk.AlwaysOnTop=true
bk.ZIndex=9
bk.Transparency=0
bk.Radius=0.02
bk.Visible=false
bk.Parent=bi

bg[bh]={
Key=T[bh],
Part=bi,
Main=bk,
Outline=bj,
}
end

bb.Skeleton3DFolder=be
bb.Skeleton3DSegments=bf
bb.Skeleton3DJoints=bg
bb.Skeleton3DRoot=bc
end

return bb.Skeleton3DSegments,bb.Skeleton3DJoints
end

local function getSkeletonWorldScale(bb,bc)
local bd=aU
if not bd or not bb then
return 0.045,0.02
end

local be=math.max((bd.CFrame.Position-bb).Magnitude,0.1)
local bf=math.max(bd.ViewportSize.Y,1)
local bg=(2*be*math.tan(math.rad(bd.FieldOfView)*0.5))/bf
local bh=math.clamp(bg*math.clamp(tonumber(bc)or 1.5,0.5,5),0.018,0.22)
return bh,bg
end

local function set3DSkeletonSegment(
bb,
bc,
bd,
be,
bf,
bg,
bh,
bi
)
if not bb or not bb.Part or not bc or not bd then
return
end

local bj=bd-bc
local bk=bj.Magnitude

if bk<=0.001 then
D(bb.Main,"Visible",false)
D(bb.Outline,"Visible",false)
return
end

local bl=(bc+bd)*0.5


D(bb.Part,"CFrame",CFrame.lookAt(bl,bd))
D(bb.Part,"Size",Vector3.new(0.03,0.03,math.max(bk,0.03)))

D(bb.Main,"Size",Vector3.new(bh,bh,bk+(bh*0.35)))
D(bb.Main,"Color3",be)
D(bb.Main,"Transparency",0)
D(bb.Main,"AlwaysOnTop",true)
D(bb.Main,"Visible",true)

D(bb.Outline,"Size",Vector3.new(
bi,
bi,
bk+(bi*0.45)
))
D(bb.Outline,"Color3",bg)
D(bb.Outline,"Transparency",0)
D(bb.Outline,"AlwaysOnTop",true)
D(bb.Outline,"Visible",bf)
end

local function set3DSkeletonJoint(
bb,
bc,
bd,
be,
bf,
bg,
bh,
bi,
bj
)
if not bb or not bb.Part or not bc then
return
end

if not be then
D(bb.Main,"Visible",false)
D(bb.Outline,"Visible",false)
return
end

local bk=math.clamp(tonumber(bj)or 1,0.5,2)
D(bb.Part,"CFrame",CFrame.new(bc))
D(bb.Main,"Radius",bh*0.72*bk)
D(bb.Main,"Color3",bd)
D(bb.Main,"Transparency",0)
D(bb.Main,"AlwaysOnTop",true)
D(bb.Main,"Visible",true)

D(bb.Outline,"Radius",bi*0.72*bk)
D(bb.Outline,"Color3",bg)
D(bb.Outline,"Transparency",0)
D(bb.Outline,"AlwaysOnTop",true)
D(bb.Outline,"Visible",bf)
end

local bb=writefile and isfile and getcustomasset

local function registerCachedFont(bc,bd,be)
local bf=bd..".ttf"
local bg=bd..".ttf.json"
local bh,bi=pcall(isfile,bf)
if not bh or not bi then return false end

local bj,bk=pcall(isfile,bg)
if be or not bj or not bk then
local bl=pcall(function()
local bl={
name=bd,
faces={{name="Regular",weight=400,style="normal",assetId=getcustomasset(bf)}}
}
writefile(bg,aS:JSONEncode(bl))
end)
if not bl then return false end
end

local bl,bm=pcall(Font.new,getcustomasset(bg),Enum.FontWeight.Regular)
if bl and bm then
Q.Loaded[bc]=bm
return true
end
return false
end

local function loadCustomFont(bc,bd)
if not bb then return false end
local be=bc:gsub("%s+","")

if registerCachedFont(bc,be,false)or registerCachedFont(bc,be,true)then
return true
end

local bf,bg=pcall(function()return game:HttpGet(bd)end)
if not bf or not bg or bg==""then return false end
if not pcall(writefile,be..".ttf",bg)then return false end
return registerCachedFont(bc,be,true)
end

local function attemptLoadFonts()
if not bb then
R=false
return
end

for bc,bd in pairs(P)do
if not Q.Loaded[bc]then
task.spawn(loadCustomFont,bc,bd.TTF)
end
end

R=false
end

task.spawn(function()
task.wait(1)
if R then
attemptLoadFonts()
end
end)
local bc={}

local function newTrackedRuntime(bd,be)
local bf={
Instance=bd,
Player=be and be.Player or nil,
Humanoid=nil,
RootPart=nil,
Tool=nil,
Holding=nil,
PlayerStats=nil,
Connections={},
}

local function addConnection(bg)
bf.Connections[#bf.Connections+1]=bg
return bg
end

local function refreshPlayerStats()
local bg=bf.Player
local bh=aR:FindFirstChild"CharStats"
bf.PlayerStats=bg and bh and bh:FindFirstChild(bg.Name)or nil
end

local function bindCharStatsFolder(bg)
if not bf.Player or not bg or bg.Name~="CharStats"then return end
refreshPlayerStats()
addConnection(bg.ChildAdded:Connect(function(bh)
if bh.Name==bf.Player.Name then
bf.PlayerStats=bh
end
end))
addConnection(bg.ChildRemoved:Connect(function(bh)
if bh==bf.PlayerStats then
bf.PlayerStats=nil
end
end))
end

local function acceptChild(bg)
if not bg then return end
if bg:IsA"Humanoid"then
bf.Humanoid=bg
elseif bg:IsA"Tool"then
bf.Tool=bg
elseif bg:IsA"BasePart"then
if bg.Name=="HumanoidRootPart"then
bf.RootPart=bg
elseif not bf.RootPart and(bg.Name=="Torso"or bg.Name=="UpperTorso")then
bf.RootPart=bg
end
elseif bg.Name=="Holding"then
bf.Holding=bg
end
end

local function resolveModelRefs()
if not bd.Parent or not bd:IsA"Model"then return end
bf.RootPart=bd.PrimaryPart
or bd:FindFirstChild"HumanoidRootPart"
or bd:FindFirstChild"Torso"
or bd:FindFirstChild"UpperTorso"
or bd:FindFirstChildWhichIsA"BasePart"
bf.Humanoid=bd:FindFirstChildOfClass"Humanoid"
bf.Tool=bd:FindFirstChildWhichIsA"Tool"
bf.Holding=bd:FindFirstChild"Holding"
end

if bd:IsA"Model"then
if not bf.Player then
bf.Player=aO:GetPlayerFromCharacter(bd)
end

for bg,bh in ipairs(bd:GetChildren())do
acceptChild(bh)
end
resolveModelRefs()

addConnection(bd.ChildAdded:Connect(function(bg)
acceptChild(bg)
if bg:IsA"BasePart"and be and be.espObj then
be.espObj.BoundingPartsDirty=true
end
end))

addConnection(bd.ChildRemoved:Connect(function(bg)
local bh=false
if bg==bf.Humanoid then bf.Humanoid=nil;bh=true end
if bg==bf.RootPart then bf.RootPart=nil;bh=true end
if bg==bf.Tool then bf.Tool=nil;bh=true end
if bg==bf.Holding then bf.Holding=nil;bh=true end
if bg:IsA"BasePart"and be and be.espObj then
be.espObj.BoundingPartsDirty=true
end
if bh then
task.defer(resolveModelRefs)
end
end))

addConnection(bd:GetPropertyChangedSignal"PrimaryPart":Connect(function()
bf.RootPart=bd.PrimaryPart or bf.RootPart
end))
elseif bd:IsA"BasePart"then
bf.RootPart=bd
end

if bf.Player then
refreshPlayerStats()
local bg=aR:FindFirstChild"CharStats"
if bg then
bindCharStatsFolder(bg)
end
addConnection(aR.ChildAdded:Connect(function(bh)
if bh.Name=="CharStats"then
bindCharStatsFolder(bh)
end
end))
addConnection(aR.ChildRemoved:Connect(function(bh)
if bh.Name=="CharStats"then
bf.PlayerStats=nil
end
end))
end

return bf
end

local function destroyTrackedRuntime(bd)
local be=bd and bd.Runtime
if not be then return end
for bf=#be.Connections,1,-1 do
local bg=be.Connections[bf]
be.Connections[bf]=nil
pcall(function()bg:Disconnect()end)
end
bd.Runtime=nil
end

local function getInstanceFromPath(bd)
local be=string.split(bd,".")
local bf=game
for bg,bh in ipairs(be)do
if bf==game and(bh=="Workspace"or bh=="workspace")then
bf=aQ
elseif bf==game and bh=="Players"then
bf=aO
else
local bi=bf:FindFirstChild(bh)
if bi then
bf=bi
else
return nil
end
end
end
return bf~=game and bf or nil
end

local function createLine(bd)
local be=Instance.new"Frame"
be.BorderSizePixel=0
be.BackgroundColor3=E.BoxColor
be.Parent=bd

local bf=Instance.new"Frame"
bf.BorderSizePixel=0
bf.BackgroundColor3=E.Outlines.Color
bf.ZIndex=0
bf.Parent=be

return be,bf
end

local function destroyAdornmentRecordLayer(bd,be)
if not bd then
return
end

local bf=bd[be]
if bf then
bf:Destroy()
bd[be]=nil
end

bd[be.."Color"]=nil
bd[be.."Transparency"]=nil
bd[be.."PartSize"]=nil
bd[be.."SizeIncrease"]=nil
bd[be.."HeadScale"]=nil
bd[be.."Visible"]=nil
bd[be.."Intensity"]=nil
bd[be.."XRay"]=nil
end

local function destroyAdornmentRecord(bd)
if typeof(bd)=="Instance"then
bd:Destroy()
return
end

if not bd then
return
end

destroyAdornmentRecordLayer(bd,"Invisible")
destroyAdornmentRecordLayer(bd,"Visible")
destroyAdornmentRecordLayer(bd,"Glow")
end

local function destroyAdornmentRecords(bd)
for be,bf in pairs(bd.Adornments or{})do
destroyAdornmentRecord(bf)
bd.Adornments[be]=nil
end
end

local function setAdornmentRecordsVisible(bd,be)
for bf,bg in pairs(bd.Adornments or{})do
if typeof(bg)=="Instance"then
bg.Visible=be
else
if bg.Invisible and bg.InvisibleVisible~=be then
bg.Invisible.Visible=be
bg.InvisibleVisible=be
end
if bg.Visible and bg.VisibleVisible~=be then
bg.Visible.Visible=be
bg.VisibleVisible=be
end
if bg.Glow and bg.GlowVisible~=be then
bg.Glow.Visible=be
bg.GlowVisible=be
end
end
end
end

local function destroyAdornmentProxyPart(bd)
if bd and bd.Proxy then
bd.Proxy:Destroy()
end
end

local function destroyAdornmentProxyLayer(bd,be)
local bf=bd.AdornmentProxyLayers and bd.AdornmentProxyLayers[be]
if not bf then
return
end

if bf.Model then
bf.Model:Destroy()
end
bd.AdornmentProxyLayers[be]=nil
end

local function destroyAdornmentProxyLayers(bd)
for be in pairs(bd.AdornmentProxyLayers or{})do
destroyAdornmentProxyLayer(bd,be)
end
end

local function createHighlightRasterizer(bd)
local be=Instance.new"Humanoid"
be.Name="ChamProxyRasterizer"
be.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
be.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff
be.NameDisplayDistance=0
be.HealthDisplayDistance=0
be.BreakJointsOnDeath=false
be.RequiresNeck=false
be.AutoRotate=false
be.PlatformStand=true
pcall(function()
be.EvaluateStateMachine=false
end)
be.Parent=bd
return be
end

local function ensureAdornmentProxyLayer(bd,be)
local bf=bd.AdornmentProxyLayers[be]
if bf and(not bf.Model or not bf.Model.Parent)then
destroyAdornmentProxyLayer(bd,be)
bf=nil
end

if bf then
return bf
end

local bg=Instance.new"Model"
bg.Name="Cham"..be.."Proxy"
bg:SetAttribute("SensoryESP_MeshCham",true)
bg:SetAttribute("SensoryESP_RunId",a7)

local bh=createHighlightRasterizer(bg)

local bi=Instance.new"Highlight"
bi.Name="ChamProxyHighlight"
bi:SetAttribute("SensoryESP_MeshCham",true)
bi:SetAttribute("SensoryESP_RunId",a7)
bi.Adornee=bg
bi.Parent=bg
bg.Parent=aZ

bf={
Model=bg,
Highlight=bi,
Rasterizer=bh,
Parts={},
}
bd.AdornmentProxyLayers[be]=bf
return bf
end

local function getCylinderDimensions(bd,be,bf)
bf=math.clamp(tonumber(bf)or 1,0.5,1.25)
local bg=math.max(bd.X,bd.Z)*0.5*bf+be*0.5
local bh=bd.Y+be
return bg,bh
end

local bd=LPH_NO_VIRTUALIZE(function(bd,be,bf,bg)
local bh=bd.Parts[be]
local bi=bf.IsCylinder

if bh and(bh.IsCylinder~=bi or not bh.Proxy or not bh.Proxy.Parent)then
destroyAdornmentProxyPart(bh)
bh=nil
end

if not bh then
local bj=Instance.new"Part"
bj.Name="ChamProxy_"..be.Name
bj:SetAttribute("SensoryESP_MeshCham",true)
bj:SetAttribute("SensoryESP_RunId",a7)
bj.Shape=bi and Enum.PartType.Cylinder or Enum.PartType.Block
bj.Transparency=0.99
bj.CastShadow=false
bj.CanCollide=false
bj.CanQuery=false
bj.CanTouch=false
bj.Anchored=false
bj.Massless=true
bj.RootPriority=-127
bj.CFrame=bi
and(be.CFrame*CFrame.Angles(0,0,math.pi/2))
or be.CFrame
bj.Parent=bd.Model

local bk=Instance.new"WeldConstraint"
bk.Part0=bj
bk.Part1=be
bk.Parent=bj

bh={
Proxy=bj,
IsCylinder=bi,
}
bd.Parts[be]=bh
end

local bj
if bi then
local bk,bl=getCylinderDimensions(bf.PartSize,bg,bf.HeadScale)
bj=Vector3.new(bl,bk*2,bk*2)
else
bj=bf.PartSize+Vector3.new(bg,bg,bg)
end

if bh.Size~=bj then
bh.Proxy.Size=bj
bh.Size=bj
end
end)

local function createBodyAdornment(be,bf,bg,bh,bi)
local bj=Instance.new(bf and"CylinderHandleAdornment"or"BoxHandleAdornment")
bj.Name=bg
bj.Adornee=be
bj.CFrame=bf and CFrame.Angles(math.pi/2,0,0)or CFrame.identity
bj.AlwaysOnTop=bh
bj.ZIndex=bi
bj.Parent=aY
return bj
end

local be
pcall(function()
be=Enum.AdornShading.XRayShaded
end)

local function createAdornmentGlow(bf,bg)
local bh=createBodyAdornment(bf,bg,"ChamGlow",true,7)
local bi=false
if be then
bi=pcall(function()
bh.Shading=be
bh.Transparency=-1
end)
end
return bh,bi
end

local function applyAdornmentGlowLayer(bf,bg,bh,bi,bj,bk,bl)
local bm=bf.Glow
if not bm then
return
end

bj=math.clamp(tonumber(bj)or 5,1,10)
bk=math.clamp(tonumber(bk)or 0.72,0,1)
local bn=bf.GlowXRay==true
local bo=bn
and Color3.new(bi.R*bj,bi.G*bj,bi.B*bj)
or bi

if bf.GlowColor~=bo then
bm.Color3=bo
bf.GlowColor=bo
end
if bf.GlowIntensity~=bj then
bf.GlowIntensity=bj
end

local bp=bn and-1 or bk
if bf.GlowTransparency~=bp then
local bq=pcall(function()
bm.Transparency=bp
end)
if not bq and bn then
bf.GlowXRay=false
bm.Color3=bi
bf.GlowColor=bi
bp=bk
bm.Transparency=bp
end
bf.GlowTransparency=bp
end

bh=math.max(tonumber(bh)or 0.03,0)
if bf.GlowPartSize~=bg
or bf.GlowSizeIncrease~=bh
or bf.GlowHeadScale~=bl then
if bf.IsCylinder then
local bq,br=getCylinderDimensions(bg,bh,bl)
bm.Radius=bq
bm.Height=br
else
bm.Size=bg+Vector3.new(bh,bh,bh)
end

bf.GlowPartSize=bg
bf.GlowSizeIncrease=bh
bf.GlowHeadScale=bl
end

if bf.GlowVisible~=true then
bm.Visible=true
bf.GlowVisible=true
end
end

local bf=LPH_NO_VIRTUALIZE(function(bf,bg,bh,bi,bj,bk,bl)
local bm=bf[bg]
if not bm then
return
end

if bf[bg.."Color"]~=bj then
bm.Color3=bj
bf[bg.."Color"]=bj
end

bk=math.clamp(tonumber(bk)or 0,0,1)
if bf[bg.."Transparency"]~=bk then
bm.Transparency=bk
bf[bg.."Transparency"]=bk
end

bi=math.max(tonumber(bi)or 0,0)
if bf[bg.."PartSize"]~=bh
or bf[bg.."SizeIncrease"]~=bi
or bf[bg.."HeadScale"]~=bl then
if bf.IsCylinder then
local bn,bo=getCylinderDimensions(bh,bi,bl)
bm.Radius=bn
bm.Height=bo
else
bm.Size=bh+Vector3.new(bi,bi,bi)
end

bf[bg.."PartSize"]=bh
bf[bg.."SizeIncrease"]=bi
bf[bg.."HeadScale"]=bl
end

if bf[bg.."Visible"]~=true then
bm.Visible=true
bf[bg.."Visible"]=true
end
end)

local bg={
{
Key="Invisible",
EnabledPath="Chams.Adornment.Invisible.Highlight.Enabled",
FillColorPath="Chams.Adornment.Invisible.Highlight.FillColor",
FillTransparencyPath="Chams.Adornment.Invisible.Highlight.FillTransparency",
OutlineColorPath="Chams.Adornment.Invisible.Highlight.OutlineColor",
OutlineTransparencyPath="Chams.Adornment.Invisible.Highlight.OutlineTransparency",
DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,
},
{
Key="Visible",
EnabledPath="Chams.Adornment.Visible.Highlight.Enabled",
FillColorPath="Chams.Adornment.Visible.Highlight.FillColor",
FillTransparencyPath="Chams.Adornment.Visible.Highlight.FillTransparency",
OutlineColorPath="Chams.Adornment.Visible.Highlight.OutlineColor",
OutlineTransparencyPath="Chams.Adornment.Visible.Highlight.OutlineTransparency",
DepthMode=Enum.HighlightDepthMode.Occluded,
},
}

local bh={
SmoothPlastic=Enum.Material.SmoothPlastic,
ForceField=Enum.Material.ForceField,
Neon=Enum.Material.Neon,
Glass=Enum.Material.Glass,
}

local function destroyCharacterClonePart(bi)
if bi and bi.Proxy then
bi.Proxy:Destroy()
end
end

local function destroyCharacterCloneParts(bi)
for bj,bk in pairs(bi and bi.Parts or{})do
destroyCharacterClonePart(bk)
bi.Parts[bj]=nil
end
end

local function destroyCharacterClone(bi)
local bj=bi.CharacterClone
if not bj then
return
end

if bj.AddedConnection then
bj.AddedConnection:Disconnect()
end
if bj.RemovingConnection then
bj.RemovingConnection:Disconnect()
end
if bj.Model then
bj.Model:Destroy()
end
bi.CharacterClone=nil
end

local function isCharacterCloneSource(bi,bj,bk)
if not bj:IsA"BasePart"
or bj.Name=="HumanoidRootPart"
or bj:GetAttribute"SensoryESP_MeshCham"==true then
return false
end

if bj.Parent==bi then
return true
end

if not bk then
return false
end

local bl=bj.Parent
while bl and bl~=bi do
if bl:IsA"Accessory"then
return true
end
bl=bl.Parent
end
return false
end

local function cloneCharacterVisualPart(bi,bj,bk)
local bl
local bm=bi.Archivable
if not bm then
pcall(function()bi.Archivable=true end)
end
pcall(function()
bl=bi:Clone()
end)
if not bm then
pcall(function()bi.Archivable=false end)
end

if not bl then
bl=Instance.new(bi:IsA"MeshPart"and"MeshPart"or"Part")
if bi:IsA"Part"then
bl.Shape=bi.Shape
elseif bi:IsA"MeshPart"then
pcall(function()bl.MeshId=bi.MeshId end)
pcall(function()bl.TextureID=bi.TextureID end)
end
end

for bn,bo in ipairs(bl:GetChildren())do
local bp=bo:IsA"DataModelMesh"
or(bk.KeepTextures and(bo:IsA"Decal"
or bo:IsA"Texture"
or bo:IsA"SurfaceAppearance"))

if bp then
if bo:IsA"SpecialMesh"and not bk.KeepTextures then
bo.TextureId=""
end
else
bo:Destroy()
end
end

if bl:IsA"MeshPart"and not bk.KeepTextures then
pcall(function()bl.TextureID=""end)
end

bl.Name="ChamClone_"..bi.Name
bl:SetAttribute("SensoryESP_MeshCham",true)
bl:SetAttribute("SensoryESP_RunId",a7)
bl.CastShadow=false
bl.CanCollide=false
bl.CanQuery=false
bl.CanTouch=false
bl.Anchored=false
bl.Massless=true
bl.RootPriority=-127
bl.LocalTransparencyModifier=0
bl.CFrame=bi.CFrame
bl.Parent=bj.Model

local bn=Instance.new"WeldConstraint"
bn.Name="ChamCloneWeld"
bn.Part0=bl
bn.Part1=bi
bn.Parent=bl

local bo={
Proxy=bl,
Weld=bn,
}
bj.Parts[bi]=bo
return bo
end

local function applyCharacterClonePartStyle(bi,bj,bk)
local bl=bj.Proxy
if not bl or not bl.Parent then
return false
end

local bm=bi.Size*bk.SizeScale
if bj.Size~=bm then
bl.Size=bm
bj.Size=bm
end
if bj.Color~=bk.Color then
bl.Color=bk.Color
bj.Color=bk.Color
end
if bj.Material~=bk.Material then
bl.Material=bk.Material
bj.Material=bk.Material
end

local bn=bk.Transparency
if bk.HighlightEnabled then
bn=math.min(bn,0.99)
end
if bj.Transparency~=bn then
bl.Transparency=bn
bj.Transparency=bn
end
return true
end

local function syncCharacterCloneParts(bi,bj,bk)
local bl=bi.KeepTextures~=bk.KeepTextures
or bi.IncludeAccessories~=bk.IncludeAccessories
if bi.RebuildAll or bl then
destroyCharacterCloneParts(bi)
else
for bm in pairs(bi.PendingSources)do
local bn=bi.Parts[bm]
if bn then
destroyCharacterClonePart(bn)
bi.Parts[bm]=nil
end
end
end

bi.KeepTextures=bk.KeepTextures
bi.IncludeAccessories=bk.IncludeAccessories
bi.RebuildAll=false
for bm in pairs(bi.PendingSources)do
bi.PendingSources[bm]=nil
end

bi.ScanRevision=(bi.ScanRevision or 0)+1
local bm=bi.ScanRevision
for bn,bo in ipairs(bj:GetDescendants())do
if isCharacterCloneSource(bj,bo,bk.IncludeAccessories)then
local bp=bi.Parts[bo]
if not bp or not bp.Proxy or not bp.Proxy.Parent then
if bp then
destroyCharacterClonePart(bp)
end
bp=cloneCharacterVisualPart(bo,bi,bk)
end
bp.ScanRevision=bm
end
end

for bn,bo in pairs(bi.Parts)do
if bo.ScanRevision~=bm or not bn.Parent then
destroyCharacterClonePart(bo)
bi.Parts[bn]=nil
end
end
bi.Dirty=false
end

local function findCharacterCloneSource(bi,bj)
local bk=bj
while bk and bk~=bi do
if bk:IsA"BasePart"then
return bk
end
bk=bk.Parent
end
return nil
end

local function ensureCharacterClone(bi,bj)
local bk=bi.CharacterClone
if bk and(bk.Source~=bj or not bk.Model or not bk.Model.Parent)then
destroyCharacterClone(bi)
bk=nil
end

if bk then
return bk
end

local bl=Instance.new"Model"
bl.Name="ChamCharacterClone"
bl:SetAttribute("SensoryESP_MeshCham",true)
bl:SetAttribute("SensoryESP_RunId",a7)
bl.Parent=aZ

bk={
Source=bj,
Model=bl,
Parts={},
PendingSources={},
Dirty=true,
RebuildAll=true,
}
bk.AddedConnection=bj.DescendantAdded:Connect(function(bm)
local bn=findCharacterCloneSource(bj,bm)
if bn then
bk.PendingSources[bn]=true
end
bk.Dirty=true
end)
bk.RemovingConnection=bj.DescendantRemoving:Connect(function(bm)
local bn=findCharacterCloneSource(bj,bm)
if bn then
bk.PendingSources[bn]=true
end
bk.Dirty=true
end)
bi.CharacterClone=bk
return bk
end

local function applyCharacterCloneHighlight(bi,bj)
if not bj.HighlightEnabled then
if bi.Highlight then
bi.Highlight:Destroy()
bi.Highlight=nil
end
if bi.Rasterizer then
bi.Rasterizer:Destroy()
bi.Rasterizer=nil
end
return
end

if not bi.Rasterizer or not bi.Rasterizer.Parent then
bi.Rasterizer=createHighlightRasterizer(bi.Model)
end
if not bi.Highlight or not bi.Highlight.Parent then
local bk=Instance.new"Highlight"
bk.Name="ChamCharacterHighlight"
bk:SetAttribute("SensoryESP_MeshCham",true)
bk:SetAttribute("SensoryESP_RunId",a7)
bk.Adornee=bi.Model
bk.Parent=bi.Model
bi.Highlight=bk
end

local bk=bi.Highlight
D(bk,"FillColor",bj.HighlightFillColor)
D(bk,"FillTransparency",bj.HighlightFillTransparency)
D(bk,"OutlineColor",bj.HighlightOutlineColor)
D(bk,"OutlineTransparency",bj.HighlightOutlineTransparency)
D(bk,"DepthMode",bj.HighlightVisibleCheck
and Enum.HighlightDepthMode.Occluded
or Enum.HighlightDepthMode.AlwaysOnTop)
D(bk,"Enabled",true)
end

local function updateCharacterClone(bi,bj,bk,bl)
local bm=ensureCharacterClone(bi,bj)
local bn=bm.KeepTextures~=bk.KeepTextures
or bm.IncludeAccessories~=bk.IncludeAccessories
if bl or bm.Dirty or bn then
syncCharacterCloneParts(bm,bj,bk)
end

for bo,bp in pairs(bm.Parts)do
if not bo.Parent or not applyCharacterClonePartStyle(bo,bp,bk)then
destroyCharacterClonePart(bp)
bm.Parts[bo]=nil
bm.Dirty=true
end
end
applyCharacterCloneHighlight(bm,bk)
end

local bi,bj

local bk=0
local bl=LPH_NO_VIRTUALIZE(function(bl)
bk+=1
local bm={
RefreshPhase=(bk%16)/16,
Visible=false,
Lines={},
Outlines={},
CornerLines={},
CornerOutlines={},
StyleCache={},
FrameConfigCache={},
ConfigRevisionRef=-1,
BoundingParts={},
BoundingPartsDirty=true,
BoundingSource=nil,
BoundingAddedConnection=nil,
BoundingRemovedConnection=nil,
CharacterCloneStyle={},
ActiveAdornmentParts={},
AdornmentPartInfo={},
FlagLabels={},
}

local bn=Instance.new"Frame"
bn.BackgroundTransparency=1
bn.Name="ESPObj"
bn.Parent=a_
bm.Container=bn

local bo=Instance.new"Frame"
bo.BorderSizePixel=0
bo.ZIndex=0
bo.Visible=false
bo.Parent=bn
bm.BoxFill=bo

local bp=Instance.new"UIGradient"
bp.Parent=bo
bm.BoxFillGradient=bp

for bq=1,4 do
local br,bs=createLine(bn)
bm.Lines[bq]=br
bm.Outlines[bq]=bs
end

for bq=1,8 do
local br,bs=createLine(bn)
br.Visible=false
bs.Visible=false
bm.CornerLines[bq]=br
bm.CornerOutlines[bq]=bs
end

local function setupLabel(bq)
bq.BackgroundTransparency=1
bq.Size=UDim2.new(0,100,0,E.TextSize)
bq.Font=O[E.Font]or Enum.Font.Code
if Q.Loaded[E.Font]then
bq.FontFace=Q.Loaded[E.Font]
end
bq.TextSize=E.TextSize
bq.TextColor3=E.TextColor
bq.TextStrokeTransparency=1
bq.ZIndex=2
bq.Parent=bn

local br=Instance.new"UIStroke"
br.Thickness=1
br.Color=E.TextOutlineColor or E.Outlines.Color
br.LineJoinMode=Enum.LineJoinMode.Miter
br.Enabled=E.TextOutline
br.Parent=bq
h[bq]=br
end

local bq=Instance.new"TextLabel"
setupLabel(bq)
bq.TextYAlignment=Enum.TextYAlignment.Bottom
bq.RichText=true
bq.Text=bl
bq.Visible=E.Names
bm.Text=bq

bm.TeamText=nil
bm.TeamTextStroke=nil
bm.FriendlyText=nil
bm.FriendlyTextStroke=nil

local br=Instance.new"TextLabel"
setupLabel(br)
br.TextYAlignment=Enum.TextYAlignment.Top
br.Visible=false
bm.DistanceText=br

local bs=Instance.new"TextLabel"
setupLabel(bs)
bs.TextYAlignment=Enum.TextYAlignment.Top
bs.Visible=false
bm.WeaponText=bs

local bt=Instance.new"Frame"
bt.BackgroundColor3=E.Outlines.Color
bt.BorderSizePixel=0
bt.Visible=false
bt.ZIndex=1
bt.Parent=bn
bm.HealthBarOutline=bt

local bu=Instance.new"Frame"
bu.BackgroundTransparency=1
bu.ClipsDescendants=true
bu.BorderSizePixel=0
bu.ZIndex=2
bu.Parent=bt
bm.HealthBarContainer=bu

local bv=Instance.new"Frame"
bv.BackgroundColor3=Color3.fromRGB(255,255,255)
bv.BorderSizePixel=0
bv.ZIndex=2
bv.Parent=bu
bm.HealthBar=bv

local bw=Instance.new"UIGradient"
bw.Enabled=E.HealthBar.Gradient.Enabled
bw.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,E.HealthBar.Gradient.Color1),
ColorSequenceKeypoint.new(0.5,E.HealthBar.Gradient.Color2),
ColorSequenceKeypoint.new(1,E.HealthBar.Gradient.Color3)
}
bw.Parent=bv
bm.HealthGradient=bw

local bx=Instance.new"TextLabel"
setupLabel(bx)
bx.TextYAlignment=Enum.TextYAlignment.Center
bx.ZIndex=3
bx.Visible=false
bm.HealthText=bx

local by=Instance.new"Frame"
by.BackgroundColor3=E.Outlines.Color
by.BorderSizePixel=0
by.Visible=false
by.ZIndex=1
by.Parent=bn
bm.ArmorBarOutline=by

local bz=Instance.new"Frame"
bz.BackgroundTransparency=1
bz.ClipsDescendants=true
bz.BorderSizePixel=0
bz.ZIndex=2
bz.Parent=by
bm.ArmorBarContainer=bz

local U=Instance.new"Frame"
U.BackgroundColor3=Color3.fromRGB(90,190,255)
U.BorderSizePixel=0
U.ZIndex=2
U.Parent=bz
bm.ArmorBar=U

local V=Instance.new"UIGradient"
V.Enabled=E.ArmorBar.Gradient.Enabled
V.Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,E.ArmorBar.Gradient.Color1),
ColorSequenceKeypoint.new(0.5,E.ArmorBar.Gradient.Color2),
ColorSequenceKeypoint.new(1,E.ArmorBar.Gradient.Color3)
}
V.Parent=U
bm.ArmorGradient=V

local W=Instance.new"TextLabel"
setupLabel(W)
W.TextYAlignment=Enum.TextYAlignment.Center
W.ZIndex=3
W.Visible=false
bm.ArmorText=W

for X=1,5 do
local Y=Instance.new"TextLabel"
setupLabel(Y)
Y.TextSize=E.Flags.TextSize
Y.Font=O[E.Flags.Font]or Enum.Font.Code
if Q.Loaded[E.Flags.Font]then
Y.FontFace=Q.Loaded[E.Flags.Font]
end
Y.Visible=false
bm.FlagLabels[X]=Y
end


bm.Skeleton3DSegments=nil
bm.Skeleton3DJoints=nil
bm.Skeleton3DFolder=nil
bm.Skeleton3DRoot=nil

local X=Instance.new"TextLabel"
X.BackgroundTransparency=1
X.Text="▲"
X.TextColor3=E.OffScreenArrows.Color
X.TextSize=E.OffScreenArrows.Size
X.Font=Enum.Font.SourceSans
X.Size=UDim2.new(0,E.OffScreenArrows.Size*2,0,E.OffScreenArrows.Size*2)
X.ZIndex=100
X.Visible=false
X.Parent=a_
bm.ArrowInner=X

local Y=Instance.new"TextLabel"
Y.BackgroundTransparency=1
Y.Text="▲"
Y.TextColor3=E.OffScreenArrows.OutlineColor
Y.TextSize=E.OffScreenArrows.Size+2
Y.Font=Enum.Font.SourceSans
Y.Size=UDim2.new(0,(E.OffScreenArrows.Size+2)*2,0,(E.OffScreenArrows.Size+2)*2)
Y.ZIndex=99
Y.Visible=false
Y.Parent=a_
bm.ArrowOutline=Y

local function makeArrowLabel()
local Z=Instance.new"TextLabel"
Z.BackgroundTransparency=1
Z.Size=UDim2.new(0,150,0,12)
Z.TextStrokeTransparency=1
Z.ZIndex=110
Z.TextColor3=Color3.fromRGB(255,255,255)
Z.Visible=false
Z.Parent=a_
local _=Instance.new"UIStroke"
_.Parent=Z
h[Z]=_
return Z
end
bm.ArrowName=makeArrowLabel()
bm.ArrowDist=makeArrowLabel()

bm.Adornments={}
bm.AdornmentProxyLayers={}
bm.CharacterClone=nil
bm.Highlight=nil

bm.Destroy=function()
destroy3DSkeleton(bm)
bj(bm)
if bm.BoundingAddedConnection then
bm.BoundingAddedConnection:Disconnect()
bm.BoundingAddedConnection=nil
end
if bm.BoundingRemovedConnection then
bm.BoundingRemovedConnection:Disconnect()
bm.BoundingRemovedConnection=nil
end
bn:Destroy()
if bm.Highlight then bm.Highlight:Destroy()end
if bm.MeshShell then bm.MeshShell:Destroy()end
destroyAdornmentRecords(bm)
destroyAdornmentProxyLayers(bm)
destroyCharacterClone(bm)
if bm.ArrowInner then bm.ArrowInner:Destroy()end
if bm.ArrowOutline then bm.ArrowOutline:Destroy()end
if bm.ArrowName then bm.ArrowName:Destroy()end
if bm.ArrowDist then bm.ArrowDist:Destroy()end
end

return bm
end)

local bm={"Armor","Armour","ArmorValue","ArmourValue"}
local bn={"MaxArmor","MaxArmour","ArmorMax","ArmourMax"}

local function findEspNumberSource(bo,bp)
if not bo then return nil end
for bq,br in ipairs(bp)do
local bs=bo:GetAttribute(br)
if type(bs)=="number"then
return{Kind="Attribute",Root=bo,Name=br}
end
local bt=bo:FindFirstChild(br)
if bt and bt:IsA"ValueBase"then
return{Kind="Value",Object=bt}
end
end
return nil
end

local function readEspNumberSource(bo)
if not bo then return nil end
if bo.Kind=="Attribute"then
local bp=bo.Root
if not bp or not bp.Parent then return nil end
local bq=bp:GetAttribute(bo.Name)
return type(bq)=="number"and bq or nil
end
local bp=bo.Object
if not bp or not bp.Parent then return nil end
local bq=bp.Value
if type(bq)=="number"then
return bq
elseif type(bq)=="boolean"then
return bq and 100 or 0
end
return nil
end

local function resolveArmorRuntime(bo,bp,bq)
if not bp then return nil end
local br=bp.ArmorCache
bq=bq or tick()
local bs=br and(
(br.ArmorSource and readEspNumberSource(br.ArmorSource)==nil)
or(br.MaxSource and readEspNumberSource(br.MaxSource)==nil)
or(br.Kevlar and not br.Kevlar.Parent)
)
if br and not bs and bq<(br.NextResolve or 0)then
return br
end

local bt=bp.Player
local bu=bp.PlayerStats
if bt and(not bu or not bu.Parent)then
local bv=aR:FindFirstChild"CharStats"
bu=bv and bv:FindFirstChild(bt.Name)or nil
bp.PlayerStats=bu
end

br=br or{}
br.ArmorSource=findEspNumberSource(bo,bm)
or findEspNumberSource(bt,bm)
or findEspNumberSource(bu,bm)
br.MaxSource=findEspNumberSource(bo,bn)
or findEspNumberSource(bt,bn)
or findEspNumberSource(bu,bn)
br.Kevlar=nil
if not br.ArmorSource then
br.Kevlar=bo:FindFirstChild("Kevlar",true)
or(bt and bt:FindFirstChild("Kevlar",true))
or(bu and bu:FindFirstChild("Kevlar",true))
end
br.NextResolve=bq+0.5
bp.ArmorCache=br
return br
end

local function readArmor(bo,bp)
if bp then
local bq=resolveArmorRuntime(bo,bp)
local br=bq and readEspNumberSource(bq.ArmorSource)or nil
local bs=bq and readEspNumberSource(bq.MaxSource)or nil
bs=tonumber(bs)or 100

if br==nil then
local bt=bq and bq.Kevlar
if bt then
local bu=bt:IsA"ValueBase"and bt.Value or nil
if type(bu)=="number"then
br=bu
elseif type(bu)=="boolean"then
br=bu and bs or 0
else
br=bs
end
else
br=0
end
end

bs=math.max(bs,1)
br=math.clamp(tonumber(br)or 0,0,bs)
return br,bs,br/bs
end

local bq=aO:GetPlayerFromCharacter(bo)
local br=aR:FindFirstChild"CharStats"
local bs=bq and br and br:FindFirstChild(bq.Name)
local bt=findEspNumberSource(bo,bm)
or findEspNumberSource(bq,bm)
or findEspNumberSource(bs,bm)
local bu=findEspNumberSource(bo,bn)
or findEspNumberSource(bq,bn)
or findEspNumberSource(bs,bn)
local bv=readEspNumberSource(bt)
local bw=readEspNumberSource(bu)or 100
if bv==nil then
local bx=bo:FindFirstChild("Kevlar",true)
or(bq and bq:FindFirstChild("Kevlar",true))
or(bs and bs:FindFirstChild("Kevlar",true))
if bx then
local by=bx:IsA"ValueBase"and bx.Value or nil
bv=type(by)=="number"and by or(type(by)=="boolean"and(by and bw or 0)or bw)
else
bv=0
end
end
bw=math.max(tonumber(bw)or 100,1)
bv=math.clamp(tonumber(bv)or 0,0,bw)
return bv,bw,bv/bw
end

local function isEspPlayerDowned(bo,bp)
if not bo then return false end
local bq=tick()
if bp then
local br=bp.DownedValue
if br and br.Parent then
return br.Value==true
end
if bq<(bp.NextDownedResolve or 0)then
return false
end
bp.NextDownedResolve=bq+0.5
local bs=bp.PlayerStats
if not bs or not bs.Parent then
local bt=aR:FindFirstChild"CharStats"
bs=bt and bt:FindFirstChild(bo.Name)or nil
bp.PlayerStats=bs
end
bp.DownedValue=bs and bs:FindFirstChild"Downed"or nil
return bp.DownedValue~=nil and bp.DownedValue.Value==true
end

local br=aR:FindFirstChild"CharStats"
local bs=br and br:FindFirstChild(bo.Name)
local bt=bs and bs:FindFirstChild"Downed"
return bt~=nil and bt.Value==true
end

local function isEspPlayerExploiting(bo)
if not bo then return false end
local bp=aa.ExploitFlags
return bp~=nil and bp[bo.UserId]==true
end

local bo={}
local function isCachedFriend(bp)
if not bp then return false end

local bq=bp.UserId
local br=bo[bq]
if br~=nil then
return br
end

local bs,bt=pcall(aT.IsFriendsWith,aT,bq)
br=bs and bt==true
bo[bq]=br
return br
end

local function getSkeletonGradientColor(bp,bq,br,bs,bt,bu,bv)
if not bp then
return bs
end
local bw=math.clamp((bt-bv)/bu,0,1)
return bq:Lerp(br,bw)
end

local bp=LPH_NO_VIRTUALIZE(function(bp,bq,br,bs)
local bt=tick()
if bp.LastSkeletonUpdate and(bt-bp.LastSkeletonUpdate)<0.03 then
return
end
bp.LastSkeletonUpdate=bt
if not br"Skeleton.Enabled"or not bq:IsA"Model"then
destroy3DSkeleton(bp)
return
end

local bu=bs and bs.Humanoid or bq:FindFirstChildOfClass"Humanoid"
local bv=bs and bs.RootPart or bq:FindFirstChild"HumanoidRootPart"
or bq:FindFirstChild"Torso"
or bq.PrimaryPart
or bq:FindFirstChildWhichIsA"BasePart"
local bw=bu and bv and ba(bq)

if not bw or not bv then
destroy3DSkeleton(bp)
return
end

local bx,by=ensure3DSkeleton(bp,bv)
if not bx then return end

local bz=br"Skeleton.Outline"
local U=br"Skeleton.Color"
local V=br"Skeleton.OutlineColor"
local W=br"Skeleton.Thickness"or 1.5
local X=br"Skeleton.Joints"~=false
local Y=br"Skeleton.JointScale"or 1
local Z=br"Skeleton.Gradient.Enabled"
local _=br"Skeleton.Gradient.Color1"
local bA=br"Skeleton.Gradient.Color2"
local bB=-math.huge
local bC=math.huge

for bD,bE in pairs(bw)do
if typeof(bE)=="Vector3"then
bB=math.max(bB,bE.Y)
bC=math.min(bC,bE.Y)
end
end

local bD=math.max(bB-bC,0.001)
local bE,bF=getSkeletonWorldScale(bv.Position,W)
local bG=bE+(bF*1.5)

for bH,bI in ipairs(S)do
local bJ=bw[bI[1] ]
local bK=bw[bI[2] ]
local bL=bx[bH]

if bJ and bK and bL then
set3DSkeletonSegment(
bL,
bJ,
bK,
getSkeletonGradientColor(Z,_,bA,U,
bB,bD,(bJ.Y+bK.Y)*0.5),
bz,
V,
bE,
bG
)
elseif bL then
D(bL.Main,"Visible",false)
D(bL.Outline,"Visible",false)
end
end

for bH,bI in ipairs(by or{})do
local bJ=bw[bI.Key]
if bJ then
set3DSkeletonJoint(
bI,
bJ,
getSkeletonGradientColor(Z,_,bA,U,
bB,bD,bJ.Y),
X,
bz,
V,
bE,
bG,
Y
)
else
D(bI.Main,"Visible",false)
D(bI.Outline,"Visible",false)
end
end
end)

local bq

local function shouldRunStaggeredRefresh(br,bs,bt,bu,bv)
local bw=br[bs]
if bv or not bw then
bw=bt+bu*(br.RefreshPhase or 0)
br[bs]=bw
end
if bt<bw then
return false
end
br[bs]=bt+bu
return true
end

local br=type(Drawing)=="table"or typeof(Drawing)=="table"
local bs=2
if br then
local bt=Drawing.Fonts
if type(bt)=="table"then
bs=bt.Plex or bt.Monospace or bt.UI or bt.System or 2
end
end

local function safeSetDraw(bt,bu,bv)
pcall(function()bt[bu]=bv end)
end

local function newDrawSquare(bt,bu,bv)
local bw=Drawing.new"Square"
bw.Visible=false
bw.Filled=bt and true or false
bw.Thickness=bu or 1
bw.Transparency=1
safeSetDraw(bw,"ZIndex",bv or 1)
return bw
end

local function newDrawLine(bt,bu)
local bv=Drawing.new"Line"
bv.Visible=false
bv.Thickness=bt or 1
bv.Transparency=1
safeSetDraw(bv,"ZIndex",bu or 1)
return bv
end

local function newDrawText(bt,bu,bv)
local bw=Drawing.new"Text"
bw.Visible=false
bw.Transparency=1
bw.Size=bt or 12
safeSetDraw(bw,"Font",bs)
safeSetDraw(bw,"Center",bu and true or false)
safeSetDraw(bw,"Centered",bu and true or false)
safeSetDraw(bw,"Outline",true)
safeSetDraw(bw,"Outlined",true)
safeSetDraw(bw,"OutlineColor",Color3.fromRGB(0,0,0))
safeSetDraw(bw,"ZIndex",bv or 5)
return bw
end

local function ensureDrawings(bt)
if bt.Draw then return bt.Draw end
if not br then return nil end

local bu={
BoxOutline=newDrawSquare(false,3,1),
Box=newDrawSquare(false,1,2),
Fill=newDrawSquare(true,1,0),
Corners={},
CornerOutlines={},
Name=newDrawText(12,true,6),
Dist=newDrawText(12,true,6),
Weapon=newDrawText(12,true,6),
HpBg=newDrawSquare(true,1,3),
HpBar=newDrawSquare(true,1,4),
HpText=newDrawText(9,true,6),
ArBg=newDrawSquare(true,1,3),
ArBar=newDrawSquare(true,1,4),
ArText=newDrawText(9,true,6),
Flags={},
}
for bv=1,8 do
bu.CornerOutlines[bv]=newDrawLine(3,1)
bu.Corners[bv]=newDrawLine(1,2)
end
for bv=1,5 do
bu.Flags[bv]=newDrawText(9,true,6)
end

bt.Draw=bu
return bu
end

function bi(bt)
local bu=bt and bt.Draw
if not bu then return end

bu.BoxOutline.Visible=false
bu.Box.Visible=false
bu.Fill.Visible=false
bu.Name.Visible=false
bu.Dist.Visible=false
bu.Weapon.Visible=false
bu.HpBg.Visible=false
bu.HpBar.Visible=false
bu.HpText.Visible=false
bu.ArBg.Visible=false
bu.ArBar.Visible=false
bu.ArText.Visible=false
for bv=1,8 do
bu.Corners[bv].Visible=false
bu.CornerOutlines[bv].Visible=false
end
for bv=1,5 do
bu.Flags[bv].Visible=false
end
end

function bj(bt)
local bu=bt and bt.Draw
if not bu then return end

local function kill(bv)
if bv then pcall(function()bv:Remove()end)end
end

kill(bu.BoxOutline);kill(bu.Box);kill(bu.Fill)
kill(bu.Name);kill(bu.Dist);kill(bu.Weapon)
kill(bu.HpBg);kill(bu.HpBar);kill(bu.HpText)
kill(bu.ArBg);kill(bu.ArBar);kill(bu.ArText)
for bv=1,8 do kill(bu.Corners[bv]);kill(bu.CornerOutlines[bv])end
for bv=1,5 do kill(bu.Flags[bv])end

bt.Draw=nil
end

local function drawDistanceValue(bt,bu)
if bt"Distance.Unit"=="Meters"then
return math.floor(bu/(bt"Distance.StudsPerMeter"or 3))
end
return math.floor(bu)
end

local function renderDrawingEsp(bt,bu,bv,bw,bx,by,bz,bA,
bB,bC,bD,bE,bF,bG,bH,bI,bJ,bK,
bL,U,V,W,X,Y,
Z,_,bM,bN)
local bO=ensureDrawings(bt)
if not bO then return end
bi(bt)

local bP=bu"Outlines.Color"or Color3.fromRGB(0,0,0)
local bQ=bu"Outlines.Style"~="None"and bu"Outlines.Enabled"~=false

if bz then
if bu"Names"then
bO.Name.Text=bx.." "..drawDistanceValue(bu,by)
..tostring(bu"Distance.Ending"or"")
bO.Name.Size=bI
bO.Name.Color=bJ
bO.Name.Position=Vector2.new(bG,bH-bI/2)
bO.Name.Visible=true
end
return
end

local bR=bu"Boxes"
local bS=bu"BoxThickness"or 1
local bT=(bu"BoxType"or"Normal")=="Corner"

if bR and not bT then
if bQ then
bO.BoxOutline.Position=Vector2.new(bC-1,bD-1)
bO.BoxOutline.Size=Vector2.new(bE+2,bF+2)
bO.BoxOutline.Thickness=bS+2
bO.BoxOutline.Color=bP
bO.BoxOutline.Visible=true
end
bO.Box.Position=Vector2.new(bC,bD)
bO.Box.Size=Vector2.new(bE,bF)
bO.Box.Thickness=bS
bO.Box.Color=bK
bO.Box.Visible=true
elseif bR and bT then
local bU=math.max(math.floor(bE*0.25),bS*3)
local bV=math.max(math.floor(bF*0.25),bS*3)
local bW={
{bC,bD,bC+bU,bD},
{bC,bD,bC,bD+bV},
{bC+bE-bU,bD,bC+bE,bD},
{bC+bE,bD,bC+bE,bD+bV},
{bC,bD+bF,bC+bU,bD+bF},
{bC,bD+bF-bV,bC,bD+bF},
{bC+bE-bU,bD+bF,bC+bE,bD+bF},
{bC+bE,bD+bF-bV,bC+bE,bD+bF},
}
for bX=1,8 do
local bY=bW[bX]
local bZ=Vector2.new(bY[1],bY[2])
local b_=Vector2.new(bY[3],bY[4])
if bQ then
local b0=bO.CornerOutlines[bX]
b0.From,b0.To=bZ,b_
b0.Thickness=bS+2
b0.Color=bP
b0.Visible=true
end
local b0=bO.Corners[bX]
b0.From,b0.To=bZ,b_
b0.Thickness=bS
b0.Color=bK
b0.Visible=true
end
end

if bR and bu"BoxFill.Enabled"then
bO.Fill.Position=Vector2.new(bC,bD)
bO.Fill.Size=Vector2.new(bE,bF)
bO.Fill.Color=bu"BoxFill.Color"
bO.Fill.Transparency=1-(tonumber(bu"BoxFill.Transparency")or 0.9)
bO.Fill.Visible=true
end

if bu"Names"then
bO.Name.Text=bx
bO.Name.Size=bI
bO.Name.Color=bJ
bO.Name.Position=Vector2.new(bG,bD-bI-(bu"TextGap"or 0)-Z)
bO.Name.Visible=true
end

local bU=bD+bF+(bu"Distance.Gap"or 0)+_

if bu"Distance.Enabled"then
local bV=bu"Distance.TextSize"or bI
bO.Dist.Text=drawDistanceValue(bu,by)..tostring(bu"Distance.Ending"or"")
bO.Dist.Size=bV
bO.Dist.Color=bu"Distance.Color"
bO.Dist.Position=Vector2.new(bG,bU)
bO.Dist.Visible=true
bU=bU+bV+(bu"Weapon.Gap"or 0)
end

if bu"Weapon.Enabled"then
local bV
local bW=(bv and bv.Holding)or bw:FindFirstChild"Holding"
if bW then
if bW:IsA"ValueBase"then
if bW.Value then bV=tostring(bW.Value)end
else
bV=bW.Name
end
end
if(not bV or bV==""or bV=="nil")and bu"Weapon.UseToolFallback"then
local bX=(bv and bv.Tool)or bw:FindFirstChildWhichIsA"Tool"
if bX then bV=bX.Name end
end
if bV and bV~=""and bV~="nil"then
bO.Weapon.Text=bV
bO.Weapon.Size=bu"Weapon.TextSize"or bI
bO.Weapon.Color=bu"Weapon.Color"
bO.Weapon.Position=Vector2.new(bG,bU)
bO.Weapon.Visible=true
end
end

local function drawBar(bV,bW,bX,bY,bZ,b_,b0,b1)
local b2=bu(bY..".Position")
local b3=bu(bY..".Width")or 2
local b4=bu(bY..".SideGap")or 2
local b5=b2=="Top"or b2=="Bottom"
local b6=bu(bY..".Outline.Style")~="None"

local b7,b8,b9,ca
if b5 then
b9,ca=bE,b3
b7=bC
b8=b2=="Top"and(bD-b4-b3)or(bD+bF+b4)
else
b9,ca=b3,bF
b8=bD
b7=b2=="Left"and(bC-b4-b3)or(bC+bE+b4)
end

if b6 then
bV.Position=Vector2.new(b7-1,b8-1)
bV.Size=Vector2.new(b9+2,ca+2)
bV.Color=bu(bY..".Outline.Color")or bP
bV.Visible=true
end

if b5 then
local cb=math.floor(b9*b0)
bW.Position=Vector2.new(b7,b8)
bW.Size=Vector2.new(cb,ca)
else
local cb=math.floor(ca*b0)
bW.Position=Vector2.new(b7,b8+ca-cb)
bW.Size=Vector2.new(b9,cb)
end
bW.Color=b1
bW.Visible=true

local cb=bu(bY..".ShowText")
if cb and bu(bY..".HideWhenFullHP")and bZ>=b_ then
cb=false
end
if cb and bu(bY..".HideWhenFullArmor")and bZ>=b_ then
cb=false
end
if cb then
local cc=bu(bY..".TextSize")or 9
bX.Text=tostring(math.floor(bZ))
bX.Size=cc
bX.Color=bJ
if b5 then
bX.Position=Vector2.new(b7+b9/2,b8-cc-1)
else
bX.Position=Vector2.new(b7+b9/2,b8-cc-1)
end
bX.Visible=true
end
end

if bu"HealthBar.Enabled"and bw:IsA"Model"and bB then
drawBar(bO.HpBg,bO.HpBar,bO.HpText,"HealthBar",bL,U,V,
Color3.fromHSV(V*0.3,1,1))
end

if bu"ArmorBar.Enabled"and bw:IsA"Model"and bB and W>0 then
drawBar(bO.ArBg,bO.ArBar,bO.ArText,"ArmorBar",W,X,Y,
bu"ArmorBar.Gradient.Color1"or Color3.fromRGB(90,190,255))
end

if bu"Flags.Enabled"and bw:IsA"Model"and bB and not bA then
local bV=bB:GetState()
local bW=bB.MoveDirection.Magnitude>0
local bX=bV==Enum.HumanoidStateType.Jumping
or bV==Enum.HumanoidStateType.FallingDown
or bV==Enum.HumanoidStateType.Freefall
local bY=bV==Enum.HumanoidStateType.Swimming

local bZ=bu"Flags.TextSize"or 9
local b_=bu"Flags.Gap"or 2
local b0=bu"Flags.SideGap"or 4
local b1=bu"Flags.TextGap"or 2
local b2=bu"Flags.Position"=="Right"
local b3=b2 and(bC+bE+b0+bN)or(bC-b0-bM)
local b4=bD-b_
local b5=0

local function addFlag(b6,b7)
b5=b5+1
local b8=bO.Flags[b5]
if not b8 then return end
b8.Text=b6
b8.Size=bZ
b8.Color=b7
b8.Position=Vector2.new(b3,b4+(b5-1)*(bZ+b1))
b8.Visible=true
end

if bW and bX and bu"Flags.Options.Moving"and bu"Flags.Options.Jumping"then
addFlag("Moving & Jumping",bu"Flags.Colors.Moving")
elseif bX and bu"Flags.Options.Jumping"then
addFlag("Jumping",bu"Flags.Colors.Jumping")
elseif bW and bu"Flags.Options.Moving"then
addFlag("Moving",bu"Flags.Colors.Moving")
elseif bY and bu"Flags.Options.Swimming"then
addFlag("Swimming",bu"Flags.Colors.Swimming")
elseif bu"Flags.Options.Idle"then
addFlag("Idle",bu"Flags.Colors.Idle")
end

if bu"Flags.Options.ForceField"and bw:FindFirstChildOfClass"ForceField"then
addFlag("FF",bu"Flags.Colors.ForceField")
end

if bu"Flags.Options.Downed"then
local b6=(bv and bv.Player)or aO:GetPlayerFromCharacter(bw)
if isEspPlayerDowned(b6,bv)then
addFlag("Downed",bu"Flags.Colors.Downed")
end
end

if bu"Flags.Options.Exploiting"then
local b6=(bv and bv.Player)or aO:GetPlayerFromCharacter(bw)
if isEspPlayerExploiting(b6)then
addFlag("exp",bu"Flags.Colors.Exploiting")
end
end
end
end

local bt=LPH_NO_VIRTUALIZE(function(bt,bu,bv,bw,bx,by,bz,bA,
bB,
bC,bD,bE)
local bF=bt.FrameConfigCache
if bt.ConfigOverrideRef~=bC or bt.ConfigRevisionRef~=I then
bt.ConfigOverrideRef=bC
bt.ConfigRevisionRef=I
table.clear(bF)
end
local bG=bt.GetCfgFn
if not bG or bt.GetCfgOverrideRef~=bC then
bt.GetCfgOverrideRef=bC
bG=function(bH)
local bI=bF[bH]
if bI~=nil then
if bI==H then
return nil
end
return bI
end
local bJ=K(bC,bH)
bF[bH]=bJ==nil and H or bJ
return bJ
end
bt.GetCfgFn=bG
end

local bH=not bA and((bE and bE.Humanoid)or by:FindFirstChild"Humanoid")or nil

local bI=bG"Chams.Enabled"
if bI and not bD then
elseif bI then
local bJ=bG"Chams.Type"
if bJ=="Adornment"then
bJ="BoxHandleAdornment"
end
if aa.IsMobile and(bJ=="CharacterClone"or bJ=="MeshChams")then
bJ="Highlight"
end
local bK=bt.ActiveChamType~=bJ
bt.ActiveChamType=bJ

if bJ=="Highlight"and(by:IsA"Model"or by:IsA"BasePart")then
destroyCharacterClone(bt)
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end

setAdornmentRecordsVisible(bt,false)
destroyAdornmentProxyLayers(bt)

if not bt.Highlight or not bt.Highlight.Parent then
if bt.Highlight then
bt.Highlight:Destroy()
end
bt.Highlight=Instance.new"Highlight"
end

local bL=bt.Highlight
D(bL,"Parent",aY)
D(bL,"Adornee",by)
D(bL,"FillColor",bG"Chams.Highlight.FillColor")
D(bL,"FillTransparency",bG"Chams.Highlight.FillTransparency")
D(bL,"OutlineColor",bG"Chams.Highlight.OutlineColor")
D(bL,"OutlineTransparency",bG"Chams.Highlight.OutlineTransparency")
D(bL,"DepthMode",bG"Chams.Highlight.VisibleCheck"
and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop)
D(bL,"Enabled",true)
elseif bJ=="BoxHandleAdornment"then
destroyCharacterClone(bt)
if bt.Highlight then
D(bt.Highlight,"Enabled",false)
end

if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end

local bL=tick()
local bM=math.clamp(tonumber(bG"Chams.RefreshRate")or 0.1,0.05,1)
local bN=shouldRunStaggeredRefresh(
bt,
"NextAdornmentRefresh",
bL,
bM,
bK
)
if bN then

local bO=bq(bt,by)
local bP=bt.ActiveAdornmentParts
table.clear(bP)
local bQ=bG"Chams.Adornment.RoundHead"
local bR=bH and bH.RigType==Enum.HumanoidRigType.R6
local bS=math.clamp(tonumber(bG"Chams.Adornment.R6HeadScale")or 0.86,0.5,1)
local bT=math.max(tonumber(bG"Chams.Adornment.VisibleSize")or 0,0)
local bU=bG"Chams.Adornment.Visible.Enabled"
local bV=not aa.IsMobile and bG"Chams.Adornment.Glow.Enabled"==true
local bW=bG"Chams.Adornment.Glow.Color"
local bX=bG"Chams.Adornment.Glow.Intensity"
local bY=bG"Chams.Adornment.Glow.Size"
local bZ=bG"Chams.Adornment.Glow.FallbackTransparency"
local b_=bG"Chams.Adornment.Invisible.Color"
local b0=bG"Chams.Adornment.Invisible.Transparency"
local b1=bG"Chams.Adornment.Visible.Color"
local b2=bG"Chams.Adornment.Visible.Transparency"

for b3,b4 in ipairs(bO)do
if b4.Parent and b4:IsA"BasePart"and b4.Name~="HumanoidRootPart"then
local b5=b4.Name=="Head"or b4.Name=="FakeHead"
local b6=bQ and b5
local b7=b6 and bR and bS or 1
local b8=bt.AdornmentPartInfo[b4]
if not b8 then
b8={}
bt.AdornmentPartInfo[b4]=b8
end
b8.IsCylinder=b6
b8.PartSize=b4.Size
b8.HeadScale=b7
bP[b4]=b8
local b9=bt.Adornments[b4]

if b9
and(typeof(b9)=="Instance"
or b9.IsCylinder~=b6
or not b9.Invisible
or not b9.Invisible.Parent
or(b9.Visible and not b9.Visible.Parent)
or(b9.Glow and not b9.Glow.Parent))then
destroyAdornmentRecord(b9)
b9=nil
end

if not b9 then
b9={
IsCylinder=b6,
Invisible=createBodyAdornment(b4,b6,"ChamInvisible",true,8),
}
bt.Adornments[b4]=b9
end

if bU and not b9.Visible then
b9.Visible=createBodyAdornment(b4,b6,"ChamVisible",false,9)
elseif not bU and b9.Visible then
destroyAdornmentRecordLayer(b9,"Visible")
end

if bV and not b9.Glow then
local ca,cb=createAdornmentGlow(b4,b6)
b9.Glow=ca
b9.GlowXRay=cb
elseif not bV and b9.Glow then
destroyAdornmentRecordLayer(b9,"Glow")
end

if bV then
applyAdornmentGlowLayer(
b9,
b4.Size,
bY,
bW,
bX,
bZ,
b7
)
end
bf(b9,"Invisible",b4.Size,0,b_,b0,b7)
if bU then
bf(b9,"Visible",b4.Size,bT,b1,b2,b7)
end
end
end

for b3,b4 in pairs(bt.Adornments)do
if not bP[b3]or not b3.Parent then
destroyAdornmentRecord(b4)
bt.Adornments[b3]=nil
bt.AdornmentPartInfo[b3]=nil
end
end

for b3,b4 in ipairs(bg)do
local b5=bG(b4.EnabledPath)
if b4.Key=="Visible"then
b5=b5 and bU
end

if b5 then
local b6=ensureAdornmentProxyLayer(bt,b4.Key)
local b7=b6.Highlight
local b8=b4.Key=="Visible"and bT or 0

for b9,ca in pairs(bP)do
bd(b6,b9,ca,b8)
end

for b9,ca in pairs(b6.Parts)do
if not bP[b9]or not b9.Parent then
destroyAdornmentProxyPart(ca)
b6.Parts[b9]=nil
end
end

D(b7,"FillColor",bG(b4.FillColorPath))
D(b7,"FillTransparency",bG(b4.FillTransparencyPath))
D(b7,"OutlineColor",bG(b4.OutlineColorPath))
D(b7,"OutlineTransparency",bG(b4.OutlineTransparencyPath))
D(b7,"DepthMode",b4.DepthMode)
D(b7,"Enabled",true)
else
destroyAdornmentProxyLayer(bt,b4.Key)
end
end
end
elseif bJ=="CharacterClone"then
if bt.Highlight then
D(bt.Highlight,"Enabled",false)
end
setAdornmentRecordsVisible(bt,false)
destroyAdornmentProxyLayers(bt)
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end

if by:IsA"Model"then
local bL=tick()
local bM=math.clamp(tonumber(bG"Chams.RefreshRate")or 0.1,0.05,1)local bN=
bt.CharacterClone
local bO=shouldRunStaggeredRefresh(
bt,
"NextCharacterCloneRefresh",
bL,
bM,
bK
)

if bO then
local bP=bG"Chams.CharacterClone.Material"
local bQ=bt.CharacterCloneStyle
bQ.Color=bG"Chams.CharacterClone.Color"
bQ.Transparency=math.clamp(tonumber(bG"Chams.CharacterClone.Transparency")or 0.55,0,1)
bQ.Material=bh[bP]or Enum.Material.SmoothPlastic
bQ.KeepTextures=bG"Chams.CharacterClone.KeepTextures"==true
bQ.IncludeAccessories=bG"Chams.CharacterClone.IncludeAccessories"~=false
bQ.SizeScale=math.clamp(tonumber(bG"Chams.CharacterClone.SizeScale")or 1.015,1,1.1)
bQ.HighlightEnabled=bG"Chams.CharacterClone.Highlight.Enabled"==true
bQ.HighlightFillColor=bG"Chams.CharacterClone.Highlight.FillColor"
bQ.HighlightFillTransparency=math.clamp(tonumber(bG"Chams.CharacterClone.Highlight.FillTransparency")or 0.75,0,1)
bQ.HighlightOutlineColor=bG"Chams.CharacterClone.Highlight.OutlineColor"
bQ.HighlightOutlineTransparency=math.clamp(tonumber(bG"Chams.CharacterClone.Highlight.OutlineTransparency")or 0.25,0,1)
bQ.HighlightVisibleCheck=bG"Chams.CharacterClone.Highlight.VisibleCheck"==true
updateCharacterClone(bt,by,bQ,bK)
end
else
destroyCharacterClone(bt)
end
elseif bJ=="MeshChams"then
destroyCharacterClone(bt)
if bt.Highlight then
D(bt.Highlight,"Enabled",false)
end
setAdornmentRecordsVisible(bt,false)
destroyAdornmentProxyLayers(bt)

local bL=aO:GetPlayerFromCharacter(by)
if not bL then
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end
else
if not bt.MeshShell or not bt.MeshShell.Parent then
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end

cleanupCharacterMeshChams(by)

local bM={"Head","Torso","Left Arm","Right Arm","Left Leg","Right Leg"}
local bN={
"Head","UpperTorso","LowerTorso",
"LeftUpperArm","LeftLowerArm","LeftHand",
"RightUpperArm","RightLowerArm","RightHand",
"LeftUpperLeg","LeftLowerLeg","LeftFoot",
"RightUpperLeg","RightLowerLeg","RightFoot",
}
local bO=by:FindFirstChild"Humanoid"
local bP=bO and(bO.RigType==Enum.HumanoidRigType.R15)
local bQ=bP and bN or bM

local bR=Instance.new"Model"
bR.Name="ChamShells"
bR:SetAttribute("SensoryESP_MeshCham",true)
bR:SetAttribute("SensoryESP_RunId",a7)
bR.Parent=by

for bS,bT in ipairs(bQ)do
local bU=by:FindFirstChild(bT)
if bU and bU:IsA"BasePart"then
local bV=Instance.new"Part"
bV.Name="ChamShell_"..bT
bV:SetAttribute("SensoryESP_MeshCham",true)
bV:SetAttribute("SensoryESP_RunId",a7)
bV.Size=bU.Size*1.015
bV.Transparency=0.9999999
bV.CastShadow=false
bV.CanCollide=false
bV.CanQuery=false
bV.CanTouch=false
bV.Anchored=false
bV.Massless=true
bV.CFrame=bU.CFrame
bV.Parent=bR

local bW=Instance.new"Weld"
bW.Part0=bV
bW.Part1=bU
bW.C0=CFrame.new()
bW.C1=CFrame.new()
bW.Parent=bV
end
end

local bS=Instance.new"Highlight"
bS.Name="ChamShellHighlight"
bS:SetAttribute("SensoryESP_MeshCham",true)
bS:SetAttribute("SensoryESP_RunId",a7)
bS.Adornee=bR
bS.Parent=bR
bt.MeshShell=bR
bt.MeshHighlight=bS
end

if bt.MeshHighlight then
local bM=bt.MeshHighlight
D(bM,"FillColor",bG"Chams.MeshChams.FillColor")
D(bM,"FillTransparency",bG"Chams.MeshChams.FillTransparency")
D(bM,"OutlineColor",bG"Chams.MeshChams.OutlineColor")
D(bM,"OutlineTransparency",bG"Chams.MeshChams.OutlineTransparency")
D(bM,"DepthMode",bG"Chams.MeshChams.VisibleCheck"
and Enum.HighlightDepthMode.Occluded
or Enum.HighlightDepthMode.AlwaysOnTop)
D(bM,"Enabled",true)
end
end
else
if bt.Highlight then
D(bt.Highlight,"Enabled",false)
end
setAdornmentRecordsVisible(bt,false)
destroyAdornmentProxyLayers(bt)
destroyCharacterClone(bt)
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end
end
else
bt.ActiveChamType=nil
if bt.Highlight then
D(bt.Highlight,"Enabled",false)
end
setAdornmentRecordsVisible(bt,false)
destroyAdornmentProxyLayers(bt)
destroyCharacterClone(bt)
if bt.MeshShell then
bt.MeshShell:Destroy()
bt.MeshShell=nil
bt.MeshHighlight=nil
end
end

if bt.ArrowInner and bG"OffScreenArrows.Enabled"and by:IsA"Model"then
local bJ=(bE and bE.RootPart)or by.PrimaryPart or by:FindFirstChild"HumanoidRootPart"or by:FindFirstChildWhichIsA"BasePart"
if bJ then local
bK, bL, bM=C(bJ.Position)
local bN,bO=u,v
if not bM then
local bP=bG"OffScreenArrows.OrbitRadius"
local bQ,bR,bS
if bG"OffScreenArrows.ArrowMode"=="Compass"then

local bT=aT.Character and(
aT.Character:FindFirstChild"HumanoidRootPart"or
aT.Character:FindFirstChild"Torso"or
aT.Character:FindFirstChildWhichIsA"BasePart"
)
local bU=bT and bT.Position or aU.CFrame.Position
local bV=(Vector3.new(bJ.Position.X,0,bJ.Position.Z)-Vector3.new(bU.X,0,bU.Z)).Unit
local bW=bT and bT.CFrame:VectorToObjectSpace(bV)or bV
bQ,bR=bW.X,bW.Z
bS=math.deg(math.atan2(bW.Z,bW.X))+90
else

local bT=(bJ.Position-aU.CFrame.Position).Unit
local bU=aU.CFrame:VectorToObjectSpace(bT)
bQ,bR=bU.X,-bU.Y
bS=math.deg(math.atan2(-bU.Y,bU.X))+90
end
local bT=math.sqrt(bQ*bQ+bR*bR)
if bT>0.001 then
bQ,bR=bQ/bT,bR/bT
else
bQ,bR=0,-1
end
local bU,bV=bN+bQ*bP,bO+bR*bP
local bW=bG"OffScreenArrows.Size"
local bX=bG"OffScreenArrows.Color"

if bG"OffScreenArrows.Outline"then
D(bt.ArrowOutline,"TextSize",bW+2)
D(bt.ArrowOutline,"TextColor3",bG"OffScreenArrows.OutlineColor")
bt.ArrowOutline.Position=UDim2.new(0,bU-bW-2,0,bV-bW-2)
bt.ArrowOutline.Rotation=bS
D(bt.ArrowOutline,"Visible",true)
else
D(bt.ArrowOutline,"Visible",false)
end

local bY=O[bG"OffScreenArrows.Font"]or Enum.Font.SourceSans
D(bt.ArrowInner,"Text","▲")
D(bt.ArrowInner,"Font",bY)
D(bt.ArrowInner,"TextSize",bW)
D(bt.ArrowInner,"TextColor3",bX)
bt.ArrowInner.Position=UDim2.new(0,bU-bW,0,bV-bW)
bt.ArrowInner.Size=UDim2.new(0,bW*2,0,bW*2)
bt.ArrowInner.Rotation=bS
bt.ArrowInner.Visible=true


local bZ=bV+bW+4

if bG"OffScreenArrows.Names.Enabled"and bw and bw~=""then
local b_=bG"OffScreenArrows.Names.Font"
local b0=bG"OffScreenArrows.Names.TextSize"
local b1=O[b_]or Enum.Font.Code
local b2=Q.Loaded[b_]
local b3=bG"OffScreenArrows.Names.Side"
local b4=bG"OffScreenArrows.Names.Gap"or 4
local b5=bG"OffScreenArrows.Names.Color"
local b6=bG"OffScreenArrows.Names.Outline"
local b7=bG"OffScreenArrows.Names.OutlineColor"
D(bt.ArrowName,"Font",b1)
if b2 then D(bt.ArrowName,"FontFace",b2)end
D(bt.ArrowName,"TextSize",b0)
D(bt.ArrowName,"TextColor3",b5)
D(bt.ArrowName,"Text",bw)
if b3=="Top"then
bt.ArrowName.Position=UDim2.new(0,bU-75,0,bV-bW-b4-b0)
elseif b3=="Left"then
bt.ArrowName.Position=UDim2.new(0,bU-bW-b4-150,0,bV-6)
elseif b3=="Right"then
bt.ArrowName.Position=UDim2.new(0,bU+bW+b4,0,bV-6)
else
bt.ArrowName.Position=UDim2.new(0,bU-75,0,bZ)
bZ=bZ+b0+1
end
applyTextOutline(bt.ArrowName,b6 and"Full"or"None",b7 or Color3.fromRGB(0,0,0))
bt.ArrowName.Visible=true
else
bt.ArrowName.Visible=false
end

if bG"OffScreenArrows.Distance.Enabled"then
local b_=bG"OffScreenArrows.Distance.Font"
local b0=bG"OffScreenArrows.Distance.TextSize"
local b1=O[b_]or Enum.Font.Code
local b2=Q.Loaded[b_]
local b3=bG"OffScreenArrows.Distance.Side"
local b4=bG"OffScreenArrows.Distance.Gap"or 2
local b5=bG"OffScreenArrows.Distance.Color"
local b6=bG"OffScreenArrows.Distance.Outline"
local b7=bG"OffScreenArrows.Distance.OutlineColor"
local b8=bG"Distance.Unit"
local b9
if b8=="Meters"then
b9=math.floor(bx/bG"Distance.StudsPerMeter")
else
b9=math.floor(bx)
end
D(bt.ArrowDist,"Font",b1)
if b2 then D(bt.ArrowDist,"FontFace",b2)end
D(bt.ArrowDist,"TextSize",b0)
D(bt.ArrowDist,"TextColor3",b5)
bt.ArrowDist.Text=b9 ..bG"Distance.Ending"
if b3=="Top"then
bt.ArrowDist.Position=UDim2.new(0,bU-75,0,bV-bW-b4-b0)
elseif b3=="Left"then
bt.ArrowDist.Position=UDim2.new(0,bU-bW-b4-150,0,bV-6)
elseif b3=="Right"then
bt.ArrowDist.Position=UDim2.new(0,bU+bW+b4,0,bV-6)
else
bt.ArrowDist.Position=UDim2.new(0,bU-75,0,bZ)
end
applyTextOutline(bt.ArrowDist,b6 and"Full"or"None",b7 or Color3.fromRGB(0,0,0))
bt.ArrowDist.Visible=true
else
bt.ArrowDist.Visible=false
end
else
bt.ArrowInner.Visible=false
bt.ArrowOutline.Visible=false
bt.ArrowName.Visible=false
bt.ArrowDist.Visible=false
end
else
bt.ArrowInner.Visible=false
bt.ArrowOutline.Visible=false
bt.ArrowName.Visible=false
bt.ArrowDist.Visible=false
end
else
if bt.ArrowInner then
bt.ArrowInner.Visible=false
bt.ArrowOutline.Visible=false
bt.ArrowName.Visible=false
bt.ArrowDist.Visible=false
end
end

if bG"Skeleton.Enabled"then
if bD and not bz then
bp(bt,by,bG,bE)
end
else
destroy3DSkeleton(bt)
end

if not bD or not bu or not bv then
D(bt.Container,"Visible",false)
bi(bt)
return
end

D(bt.Container,"Visible",true)
D(bt.Container,"ZIndex",bA and 1 or 10)
if bG"Names"then
D(bt.Text,"Text",bw)
end

local bJ=bG"TextOutlineStyle"

if bG"TextOutline"==false then bJ="None"end
local bL=bG"TextOutlineColor"or bG"Outlines.Color"

local bM=bG"BoxThickness"
local bN=bG"Outlines.Thickness"
local bO=bG"TextSize"
local bP=bG"TextColor"
local bQ=not bA and by:IsA"Model"and((bE and bE.Player)or aO:GetPlayerFromCharacter(by))or nil
if bQ then
local bR=ao(bQ)
if bR=="Enemy"then
bP=bG"PlayerStatusColors.Target"
elseif bR=="Friendly"then
bP=bG"PlayerStatusColors.Friendly"
end
end
local bR=bG"Font"
local bS=O[bR]or Enum.Font.Code
local bT=Q.Loaded[bR]
local bU=bG"BoxColor"
D(bt.Text,"TextSize",bO)
D(bt.Text,"TextColor3",bP)
D(bt.Text,"Font",bS)
if bT then
D(bt.Text,"FontFace",bT)
end
applyTextOutline(bt.Text,bJ,bL)

do
local bV=bG"Distance.Font"
local bW=O[bV]or Enum.Font.Code
D(bt.DistanceText,"TextSize",bG"Distance.TextSize"or bO)
D(bt.DistanceText,"TextColor3",bG"Distance.Color")
D(bt.DistanceText,"Font",bW)
if Q.Loaded[bV]then
D(bt.DistanceText,"FontFace",Q.Loaded[bV])
end
applyTextOutline(bt.DistanceText,bG"Distance.OutlineStyle"or bJ,bL)
end

do
local bV=bG"Weapon.Font"
local bW=O[bV]or Enum.Font.Code
D(bt.WeaponText,"TextSize",bG"Weapon.TextSize"or bO)
D(bt.WeaponText,"TextColor3",bG"Weapon.Color")
D(bt.WeaponText,"Font",bW)
if Q.Loaded[bV]then
D(bt.WeaponText,"FontFace",Q.Loaded[bV])
end
applyTextOutline(bt.WeaponText,bG"Weapon.OutlineStyle"or bJ,bL)
end

local bV,bW=math.floor(bu.X),math.floor(bu.Y)
local bX,bY=math.floor(bv.X),math.floor(bv.Y)
local bZ,b_=math.floor(bV-bX/2),math.floor(bW-bY/2)


local b0,b1,b2=100,100,1
if bH then
b0=bH.Health
b1=bH.MaxHealth
b2=math.clamp(b0/b1,0,1)
end

local b3,b4,b5=0,100,0
if bG"ArmorBar.Enabled"and bH and by:IsA"Model"then
b3,b4,b5=readArmor(by,bE)
end


local b6=0
local b7=0
local b8=0
local b9=0
if bG"HealthBar.Enabled"and by:IsA"Model"and bH then
local ca=bG"HealthBar.Position"
local cb=bG"HealthBar.Width"+2+bG"HealthBar.SideGap"local cc=
bG"Flags.Position"=="Right"
local U=(bG"HealthBar.ShowText"and b0<b1)and 20 or 0

if ca=="Top"then
b6=cb
elseif ca=="Bottom"then
b7=cb
elseif ca=="Left"then
b8=cb+U
elseif ca=="Right"then
b9=cb+U
end
end


if bG"ArmorBar.Enabled"and by:IsA"Model"and bH and b3>0 then
local ca=bG"ArmorBar.Position"
local cb=bG"ArmorBar.Width"+2+bG"ArmorBar.SideGap"
local cc=(bG"ArmorBar.ShowText"and b3<b4)and 20 or 0
local U=bG"HealthBar.Enabled"and bG"HealthBar.Position"==ca

if U then
cb=cb+bG"HealthBar.Width"+3+bG"HealthBar.SideGap"
end

if ca=="Top"then
b6=math.max(b6,cb)
elseif ca=="Bottom"then
b7=math.max(b7,cb)
elseif ca=="Left"then
b8=math.max(b8,cb+cc)
elseif ca=="Right"then
b9=math.max(b9,cb+cc)
end
end

if bG"DrawingMode"and br then
D(bt.Container,"Visible",false)
renderDrawingEsp(bt,bG,bE,by,bw,bx,bz,bB,
bH,bZ,b_,bX,bY,bV,bW,bO,bP,bU,
b0,b1,b2,b3,b4,b5,
b6,b7,b8,b9)
return
end
bi(bt)

if bz then
for ca=1,4 do
bt.Lines[ca].Visible=false
bt.Outlines[ca].Visible=false
end
bt.HealthBarOutline.Visible=false
bt.HealthText.Visible=false
bt.ArmorBarOutline.Visible=false
bt.ArmorText.Visible=false
bt.WeaponText.Visible=false
for ca,cb in ipairs(bt.FlagLabels)do cb.Visible=false end

local ca=bG"Distance.Unit"
local cb=bx
if ca=="Meters"then
cb=math.floor(bx/bG"Distance.StudsPerMeter")
else
cb=math.floor(bx)
end

D(bt.Text,"Text",bw.." "..cb..bG"Distance.Ending")
bt.Text.Position=UDim2.new(0,bV-50,0,bW-(bO/2))
bt.Text.Visible=bG"Names"
bt.DistanceText.Visible=false
return
end


if bt.BoxGeoX~=bZ or bt.BoxGeoY~=b_
or bt.BoxGeoSX~=bX or bt.BoxGeoSY~=bY or bt.BoxGeoT~=bM then
bt.BoxGeoX,bt.BoxGeoY,bt.BoxGeoSX,bt.BoxGeoSY,bt.BoxGeoT=bZ,b_,bX,bY,bM

bt.Lines[1].Position=UDim2.new(0,bZ,0,b_)
bt.Lines[1].Size=UDim2.new(0,bX,0,bM)

bt.Lines[2].Position=UDim2.new(0,bZ,0,b_+bY)
bt.Lines[2].Size=UDim2.new(0,bX+bM,0,bM)

bt.Lines[3].Position=UDim2.new(0,bZ,0,b_)
bt.Lines[3].Size=UDim2.new(0,bM,0,bY)

bt.Lines[4].Position=UDim2.new(0,bZ+bX,0,b_)
bt.Lines[4].Size=UDim2.new(0,bM,0,bY+bM)
end

local ca=bG"Boxes"
local cb=bG"BoxType"or"Normal"
local cc=cb=="Corner"

local U=bG"Outlines.Style"
local V=bG"Outlines.Color"
local W=bG"Outlines.Thickness"

if bG"Outlines.Enabled"==false then U="None"end
local X=0
local Y=U~="None"

if cc then
local Z=math.max(math.floor(bX*0.25),bM*3)
local _=math.max(math.floor(bY*0.25),bM*3)

setCornerGeometry(bt.CornerLines[1],bZ,b_,Z,bM)
setCornerGeometry(bt.CornerLines[2],bZ,b_,bM,_)
setCornerGeometry(bt.CornerLines[3],bZ+bX-Z+bM,b_,Z,bM)
setCornerGeometry(bt.CornerLines[4],bZ+bX,b_,bM,_)
setCornerGeometry(bt.CornerLines[5],bZ,b_+bY,Z,bM)
setCornerGeometry(bt.CornerLines[6],bZ,b_+bY-_+bM,bM,_)
setCornerGeometry(bt.CornerLines[7],bZ+bX-Z+bM,b_+bY,Z,bM)
setCornerGeometry(bt.CornerLines[8],bZ+bX,b_+bY-_+bM,bM,_)
end

local Z=bt.OutlineOffsetCache
if bt.OutlineThicknessCache~=W or not Z then
bt.OutlineThicknessCache=W
Z={
Position=UDim2.new(0,-W,0,-W),
Size=UDim2.new(1,W*2,1,W*2),
}
bt.OutlineOffsetCache=Z
end

local _=ca and not cc
local cd=_ and Y
for ce=1,4 do
D(bt.Lines[ce],"Visible",_)
D(bt.Outlines[ce],"Visible",cd)

D(bt.Outlines[ce],"Position",Z.Position)
D(bt.Outlines[ce],"Size",Z.Size)
D(bt.Outlines[ce],"BackgroundTransparency",X)
D(bt.Lines[ce],"BackgroundColor3",bU)
D(bt.Outlines[ce],"BackgroundColor3",V)
end

local ce=ca and cc
local cf=ce and Y
if ce or bt.CornerWasVisible then
bt.CornerWasVisible=ce
for cg=1,8 do
D(bt.CornerLines[cg],"Visible",ce)
D(bt.CornerOutlines[cg],"Visible",cf)

D(bt.CornerOutlines[cg],"Position",Z.Position)
D(bt.CornerOutlines[cg],"Size",Z.Size)
D(bt.CornerOutlines[cg],"BackgroundTransparency",X)
D(bt.CornerLines[cg],"BackgroundColor3",bU)
D(bt.CornerOutlines[cg],"BackgroundColor3",V)
end
end

local cg=bt.BoxFill
local ch=bt.BoxFillGradient
if bG"BoxFill.Enabled"and ca then
cg.Visible=true
cg.Position=UDim2.new(0,bZ,0,b_)
cg.Size=UDim2.new(0,bX,0,bY)
D(cg,"BackgroundTransparency",bG"BoxFill.Transparency")

if bG"BoxFill.Gradient.Enabled"then
D(ch,"Enabled",true)
local ci=bG"BoxFill.Gradient.Color1"
local cj=bG"BoxFill.Gradient.Color2"
local ck=bG"BoxFill.Gradient.Color3"
setThreeColorGradient(bt,"BoxFillGradient",ch,ci,cj,ck)

local cl=bG"BoxFill.Gradient.Rotation"
if bG"BoxFill.Gradient.Animated"then
local cm=bG"BoxFill.Gradient.Speed"
local cn=bG"BoxFill.Gradient.Direction"=="Left"and-1 or 1
cl=(cl+(_now*cm*cn))%360
end
ch.Rotation=cl
D(cg,"BackgroundColor3",Color3.fromRGB(255,255,255))
else
D(ch,"Enabled",false)
D(cg,"BackgroundColor3",bG"BoxFill.Color")
end
else
cg.Visible=false
end

local ci=b_-bO-(bG"TextGap"or 0)-b6
local cj=""
local ck=""

if bG"TeamIndicator.Enabled"and bQ and bQ.Team then
local cl=bG"TeamIndicator.UseTeamColor"and bQ.TeamColor.Color or
bG"TeamIndicator.Color"
local cm=bQ.Team.Name
local cn=bG"TeamIndicator.Compact"and compactTeamName(cm)or cm
local co=string.format('<font color="%s">[%s]</font>',colorToHex(cl),cn)
if bG"TeamIndicator.Position"=="Left"then
cj=co
else
ck=co
end
end

local cl=false
if bQ and bG"FriendlyIndicator.Enabled"then
if bG"FriendlyIndicator.CheckTeam"and aT.Team~=nil and bQ.Team==aT.Team then
cl=true
end
if not cl and bG"FriendlyIndicator.CheckFriends"then
cl=isCachedFriend(bQ)
end
end

if cl then
local cm=string.format('<font color="%s">%s</font>',colorToHex(bG"FriendlyIndicator.Color"),
tostring(bG"FriendlyIndicator.Text"or"[F]"))
if bG"FriendlyIndicator.Position"=="Left"then
cj=cj==""and cm or(cj.." "..cm)
else
ck=ck==""and cm or(ck.." "..cm)
end
end

local cm=bw
if cj~=""then
cm=cj.." "..cm
end
if ck~=""then
cm=cm.." "..ck
end

if bG"Names"then

D(bt.Text,"RichText",cj~=""or ck~="")
D(bt.Text,"Text",cm)
bt.Text.Position=UDim2.new(0,bV-50,0,ci)
bt.Text.Visible=true
else
bt.Text.Visible=false
end

local cn=bG"Distance.Gap"or 0
local co=b_+bY+cn+b7
if bG"Distance.Enabled"then
bt.DistanceText.Visible=true
bt.DistanceText.Position=UDim2.new(0,bV-50,0,co)

local cp=bG"Distance.Unit"
local cq=bx
if cp=="Meters"then
cq=math.floor(bx/bG"Distance.StudsPerMeter")
else
cq=math.floor(bx)
end
bt.DistanceText.Text=cq..bG"Distance.Ending"
co=co+(bG"Distance.TextSize"or bO)+(bG"Weapon.Gap"or 0)
else
bt.DistanceText.Visible=false
end

if bG"Weapon.Enabled"then
local cp


local cq=(bE and bE.Holding)or by:FindFirstChild"Holding"
if cq then
if cq:IsA"ValueBase"then
if cq.Value then
cp=tostring(cq.Value)
end
else
cp=cq.Name
end
end


if(not cp or cp==""or cp=="nil")and bG"Weapon.UseToolFallback"then
local cr=(bE and bE.Tool)or by:FindFirstChildWhichIsA"Tool"
if cr then cp=cr.Name end
end

if cp and cp~=""and cp~="nil"then
bt.WeaponText.Visible=true
bt.WeaponText.Text=cp
bt.WeaponText.Position=UDim2.new(0,bV-50,0,co)
else
bt.WeaponText.Visible=false
end
else
bt.WeaponText.Visible=false
end

if bG"HealthBar.Enabled"and by:IsA"Model"and bH then

local cp=bG"HealthBar.Position"
local cq=(cp=="Top"or cp=="Bottom")
local cr=bG"HealthBar.Width"
local cs=bG"HealthBar.SideGap"
local ct=bG"HealthBar.TextFollowBar"

local cu=bG"HealthBar.Outline.Style"

if bG"HealthBar.Outline.Enabled"==false then cu="None"end
bt.HealthBarOutline.Visible=cu~="None"
D(bt.HealthBarOutline,"BackgroundTransparency",0)
D(bt.HealthBarOutline,"BackgroundColor3",bG"HealthBar.Outline.Color")
local cv

if cq then
cv=math.floor((bX+1)*b2)
bt.HealthBarOutline.Size=UDim2.new(0,bX+3,0,cr+2)

if cp=="Top"then
bt.HealthBarOutline.Position=UDim2.new(0,bZ-1,0,
b_-bN-cs-cr-1)
else
bt.HealthBarOutline.Position=UDim2.new(0,bZ-1,0,b_+bY+bN+cs)
end

bt.HealthBarContainer.Size=UDim2.new(0,cv,0,cr)
bt.HealthBarContainer.Position=UDim2.new(0,1,0,1)

bt.HealthBar.Size=UDim2.new(0,bX+1,0,cr)
bt.HealthBar.Position=UDim2.new(0,0,0,0)
else
local cw=math.floor((bY+1)*b2)
bt.HealthBarOutline.Size=UDim2.new(0,cr+2,0,bY+3)

if cp=="Left"then
bt.HealthBarOutline.Position=UDim2.new(0,
bZ-bN-cs-cr-1,0,b_-1)
else
bt.HealthBarOutline.Position=UDim2.new(0,bZ+bX+bN+cs,0,b_-1)
end

bt.HealthBarContainer.Size=UDim2.new(0,cr,0,cw)
bt.HealthBarContainer.Position=UDim2.new(0,1,0,(bY+1)-cw+1)

bt.HealthBar.Size=UDim2.new(0,cr,0,bY+1)
bt.HealthBar.Position=UDim2.new(0,0,0,-(bY+1-cw))
end


local cw=bG"HealthBar.Gradient.Enabled"
D(bt.HealthGradient,"Enabled",cw and not cq)
setThreeColorGradient(bt,"HealthGradient",bt.HealthGradient,
bG"HealthBar.Gradient.Color1",bG"HealthBar.Gradient.Color2",
bG"HealthBar.Gradient.Color3")
local cx=bG"HealthBar.ShowText"
if bG"HealthBar.HideWhenFullHP"and b0>=b1 then
cx=false
end
local cy=cx and bG"HealthBar.FollowGradientColorText"
local cz=Color3.fromHSV(b2*0.3,1,1)

if cw and not cq then
D(bt.HealthGradient,"Rotation",90)
D(bt.HealthBar,"BackgroundColor3",Color3.fromRGB(255,255,255))

if cy then
if b2>0.5 then
local cA=(1-b2)*2
cz=bG"HealthBar.Gradient.Color1":Lerp(bG"HealthBar.Gradient.Color2",cA)
else
local cA=(0.5-b2)*2
cz=bG"HealthBar.Gradient.Color2":Lerp(bG"HealthBar.Gradient.Color3",cA)
end
end
else
D(bt.HealthBar,"BackgroundColor3",cz)
end

if cx then
bt.HealthText.Visible=true
bt.HealthText.Text=math.floor(b0)
D(bt.HealthText,"TextSize",bG"HealthBar.TextSize")
local cA=bG"HealthBar.Font"
local cB=O[cA]or Enum.Font.Code
D(bt.HealthText,"Font",cB)
if Q.Loaded[cA]then
D(bt.HealthText,"FontFace",Q.Loaded[cA])
end
D(bt.HealthText,"TextColor3",cy and cz or bG"TextColor")
applyTextOutline(bt.HealthText,cu,bL)

if cq then
cv=math.floor((bX+1)*b2)
local cC=bZ+cv-1
local cD=bt.HealthBarOutline.Position.Y.Offset

bt.HealthText.TextXAlignment=Enum.TextXAlignment.Center
bt.HealthText.Size=UDim2.new(0,0,0,0)

if ct then
bt.HealthText.Position=UDim2.new(0,cC,0,cD+(cr/2)+1)
else
bt.HealthText.Position=UDim2.new(0,bZ+bX,0,cD+(cr/2)+1)
end
else
local cC=math.floor((bY+1)*b2)
local cD=bt.HealthBarOutline.Position.X.Offset
local cE=b_+(bY+1)-cC

bt.HealthText.TextXAlignment=cp=="Left"and Enum.TextXAlignment.Right or
Enum.TextXAlignment.Left
bt.HealthText.Size=UDim2.new(0,0,0,0)

local cF=cp=="Left"and(cD-2)or(cD+cr+4)
local cG=ct and cE or b_
bt.HealthText.Position=UDim2.new(0,cF,0,cG)
end
else
bt.HealthText.Visible=false
end
else
bt.HealthBarOutline.Visible=false
bt.HealthText.Visible=false
end

if bG"ArmorBar.Enabled"and by:IsA"Model"and bH and b3>0 then
local cp=bG"ArmorBar.Position"
local cq=cp=="Top"or cp=="Bottom"
local cr=bG"ArmorBar.Width"
local cs=bG"ArmorBar.SideGap"
local ct=bG"ArmorBar.TextFollowBar"
local cu=bG"ArmorBar.Outline.Style"
local cv=bG"HealthBar.Enabled"and bG"HealthBar.Position"==cp

if bG"ArmorBar.Outline.Enabled"==false then cu="None"end
bt.ArmorBarOutline.Visible=cu~="None"
D(bt.ArmorBarOutline,"BackgroundTransparency",0)
D(bt.ArmorBarOutline,"BackgroundColor3",bG"ArmorBar.Outline.Color")

local cw
if cq then
cw=math.floor((bX+1)*b5)
bt.ArmorBarOutline.Size=UDim2.new(0,bX+3,0,cr+2)

if cv then
local cx=bt.HealthBarOutline.Position.Y.Offset
local cy=bG"HealthBar.Width"
if cp=="Top"then
bt.ArmorBarOutline.Position=UDim2.new(0,bZ-1,0,
cx-cr-cs-3)
else
bt.ArmorBarOutline.Position=UDim2.new(0,bZ-1,0,
cx+cy+cs+3)
end
elseif cp=="Top"then
bt.ArmorBarOutline.Position=UDim2.new(0,bZ-1,0,
b_-bN-cs-cr-1)
else
bt.ArmorBarOutline.Position=UDim2.new(0,bZ-1,0,b_+bY+bN+cs)
end

bt.ArmorBarContainer.Size=UDim2.new(0,cw,0,cr)
bt.ArmorBarContainer.Position=UDim2.new(0,1,0,1)
bt.ArmorBar.Size=UDim2.new(0,bX+1,0,cr)
bt.ArmorBar.Position=UDim2.new(0,0,0,0)
else
cw=math.floor((bY+1)*b5)
bt.ArmorBarOutline.Size=UDim2.new(0,cr+2,0,bY+3)

if cv then
local cx=bt.HealthBarOutline.Position.X.Offset
local cy=bG"HealthBar.Width"
local cz=(bG"HealthBar.ShowText"and b0<b1)and 20 or 0
if cp=="Left"then
bt.ArmorBarOutline.Position=UDim2.new(0,
cx-cr-cs-cz-3,0,b_-1)
else
bt.ArmorBarOutline.Position=UDim2.new(0,
cx+cy+cs+cz+3,0,b_-1)
end
elseif cp=="Left"then
bt.ArmorBarOutline.Position=UDim2.new(0,
bZ-bN-cs-cr-1,0,b_-1)
else
bt.ArmorBarOutline.Position=UDim2.new(0,bZ+bX+bN+cs,0,b_-1)
end

bt.ArmorBarContainer.Size=UDim2.new(0,cr,0,cw)
bt.ArmorBarContainer.Position=UDim2.new(0,1,0,(bY+1)-cw+1)
bt.ArmorBar.Size=UDim2.new(0,cr,0,bY+1)
bt.ArmorBar.Position=UDim2.new(0,0,0,-(bY+1-cw))
end

local cx=bG"ArmorBar.Gradient.Enabled"
D(bt.ArmorGradient,"Enabled",cx and not cq)
setThreeColorGradient(bt,"ArmorGradient",bt.ArmorGradient,
bG"ArmorBar.Gradient.Color1",bG"ArmorBar.Gradient.Color2",
bG"ArmorBar.Gradient.Color3")

local cy=bG"ArmorBar.ShowText"
if bG"ArmorBar.HideWhenFullArmor"and b3>=b4 then
cy=false
end
local cz=cy and bG"ArmorBar.FollowGradientColorText"
local cA=bG"ArmorBar.Gradient.Color1"

if cx and not cq then
D(bt.ArmorGradient,"Rotation",90)
D(bt.ArmorBar,"BackgroundColor3",Color3.fromRGB(255,255,255))

if cz then
if b5>0.5 then
local cB=(1-b5)*2
cA=bG"ArmorBar.Gradient.Color1":Lerp(bG"ArmorBar.Gradient.Color2",cB)
else
local cB=(0.5-b5)*2
cA=bG"ArmorBar.Gradient.Color2":Lerp(bG"ArmorBar.Gradient.Color3",cB)
end
end
else
if b5>0.5 then
local cB=(1-b5)*2
cA=bG"ArmorBar.Gradient.Color1":Lerp(bG"ArmorBar.Gradient.Color2",cB)
else
local cB=(0.5-b5)*2
cA=bG"ArmorBar.Gradient.Color2":Lerp(bG"ArmorBar.Gradient.Color3",cB)
end
D(bt.ArmorBar,"BackgroundColor3",cA)
end

if cy then
bt.ArmorText.Visible=true
bt.ArmorText.Text=math.floor(b3)
D(bt.ArmorText,"TextSize",bG"ArmorBar.TextSize")
local cB=bG"ArmorBar.Font"
D(bt.ArmorText,"Font",O[cB]or Enum.Font.Code)
if Q.Loaded[cB]then
D(bt.ArmorText,"FontFace",Q.Loaded[cB])
end
D(bt.ArmorText,"TextColor3",cz and cA or bG"TextColor")
applyTextOutline(bt.ArmorText,cu,bL)
bt.ArmorText.Size=UDim2.new(0,0,0,0)

if cq then
local cC=bZ+cw-1
local cD=bt.ArmorBarOutline.Position.Y.Offset
bt.ArmorText.TextXAlignment=Enum.TextXAlignment.Center
bt.ArmorText.Position=UDim2.new(0,
ct and cC or(bZ+bX),0,cD+(cr/2)+1)
else
local cC=bt.ArmorBarOutline.Position.X.Offset
local cD=b_+(bY+1)-cw
bt.ArmorText.TextXAlignment=cp=="Left"
and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
local cE=cp=="Left"and(cC-2)or(cC+cr+4)
bt.ArmorText.Position=UDim2.new(0,cE,0,
ct and cD or b_)
end
else
bt.ArmorText.Visible=false
end
else
bt.ArmorBarOutline.Visible=false
bt.ArmorText.Visible=false
end

for cp,cq in ipairs(bt.FlagLabels)do cq.Visible=false end
if bG"Flags.Enabled"and by:IsA"Model"and not bB and bH then
local cp=bH:GetState()
local cq=bH.MoveDirection.Magnitude>0
local cr=(cp==Enum.HumanoidStateType.Jumping or cp==Enum.HumanoidStateType.FallingDown or cp==Enum.HumanoidStateType.Freefall)
local cs=cp==Enum.HumanoidStateType.Swimming
local ct=bG"Flags.Options.Moving"
local cu=bG"Flags.Options.Jumping"
local cv=bG"Flags.Options.Swimming"
local cw=bG"Flags.Options.Idle"
local cx=bG"Flags.Options.ForceField"
local cy=bG"Flags.Options.Downed"
local cz=bG"Flags.Options.Exploiting"
local cA=bG"Flags.Colors.Moving"
local cB=bG"Flags.Colors.Jumping"
local cC=bG"Flags.Colors.Swimming"
local cD=bG"Flags.Colors.Idle"
local cE=bG"Flags.Colors.ForceField"
local cF=bG"Flags.Colors.Downed"
local cG=bG"Flags.Font"
local cH=bG"Flags.TextSize"
local cI=bG"Flags.TextGap"
local cJ=bG"Flags.Gap"or 2
local cK=bG"Flags.SideGap"
local cL=bG"Flags.Position"
local cM=cL=="Right"
local cN=cM and(bZ+bX+cK+b9)or
(bZ-100-cK-b8)
local cO=b_-cJ

if cG=="Smallest Pixel-7"then
cO=cO-3
end

local cP=O[cG]or Enum.Font.Code
local cQ=Q.Loaded[cG]
local cR=bG"Flags.OutlineStyle"or bJ
local cS=0
local cT
local cU

if cq and cr and ct and cu then
cT,cU="Moving & Jumping",cA
elseif cr and cu then
cT,cU="Jumping",cB
elseif cq and ct then
cT,cU="Moving",cA
elseif cs and cv then
cT,cU="Swimming",cC
elseif cw then
cT,cU="Idle",cD
end

if cT then
cS=cS+1
showEspFlag(bt,cS,cT,cU,cP,cQ,
cH,cM,cN,cO,cI,cR,bL)
end

if cx and by:FindFirstChildOfClass"ForceField"then
cS=cS+1
showEspFlag(bt,cS,"FF",cE,cP,cQ,
cH,cM,cN,cO,cI,cR,bL)
end

if cy and isEspPlayerDowned(bQ or(bE and bE.Player)or aO:GetPlayerFromCharacter(by),bE)then
cS=cS+1
showEspFlag(bt,cS,"Downed",cF,cP,cQ,
cH,cM,cN,cO,cI,cR,bL)
end

if cz and isEspPlayerExploiting(bQ or(bE and bE.Player)or aO:GetPlayerFromCharacter(by))then
cS=cS+1
showEspFlag(bt,cS,"exp",bG"Flags.Colors.Exploiting",cP,cQ,
cH,cM,cN,cO,cI,cR,bL)
end
end

end)
local bu={
Vector3.new(1,1,1),
Vector3.new(-1,1,1),
Vector3.new(1,-1,1),
Vector3.new(-1,-1,1),
Vector3.new(1,1,-1),
Vector3.new(-1,1,-1),
Vector3.new(1,-1,-1),
Vector3.new(-1,-1,-1),
}

local bv=LPH_NO_VIRTUALIZE(function(bv,bw,bx,by,bz,bA)
local bB,bC,bD=bw.X*0.5,bw.Y*0.5,bw.Z*0.5
for bE,bF in ipairs(bu)do
local bG,bH=B(bv*Vector3.new(
bB*bF.X,
bC*bF.Y,
bD*bF.Z
))
if bG<bx then bx=bG end
if bG>bz then bz=bG end
if bH<by then by=bH end
if bH>bA then bA=bH end
end
return bx,by,bz,bA
end)

local bw=LPH_NO_VIRTUALIZE(function(bw,bx,by,bz,bA)
local bB,bC=bw.CFrame,bw.Size*0.5
local bD,bE=B(bB*Vector3.new(bC.X,bC.Y,bC.Z))
local bF,bG=B(bB*Vector3.new(-bC.X,-bC.Y,-bC.Z))
if bD<bx then bx=bD end
if bD>bz then bz=bD end
if bE<by then by=bE end
if bE>bA then bA=bE end
if bF<bx then bx=bF end
if bF>bz then bz=bF end
if bG<by then by=bG end
if bG>bA then bA=bG end
return bx,by,bz,bA
end)

bq=function(bx,by)
if bx.BoundingSource~=by then
if bx.BoundingAddedConnection then bx.BoundingAddedConnection:Disconnect()end
if bx.BoundingRemovedConnection then bx.BoundingRemovedConnection:Disconnect()end
bx.BoundingAddedConnection=nil
bx.BoundingRemovedConnection=nil
bx.BoundingSource=by
bx.BoundingPartsDirty=true

if by:IsA"Model"then
bx.BoundingAddedConnection=by.ChildAdded:Connect(function()
bx.BoundingPartsDirty=true
end)
bx.BoundingRemovedConnection=by.ChildRemoved:Connect(function()
bx.BoundingPartsDirty=true
end)
end
end

if bx.BoundingPartsDirty then
table.clear(bx.BoundingParts)
if by:IsA"Model"then
for bz,bA in ipairs(by:GetChildren())do
if bA:IsA"BasePart"then
bx.BoundingParts[#bx.BoundingParts+1]=bA
end
end
elseif by:IsA"BasePart"then
bx.BoundingParts[1]=by
end
bx.BoundingPartsDirty=false
end
return bx.BoundingParts
end

local bx={
Vector3.new(-1,-1,-1),Vector3.new(-1,-1,1),
Vector3.new(-1,1,-1),Vector3.new(-1,1,1),
Vector3.new(1,-1,-1),Vector3.new(1,-1,1),
Vector3.new(1,1,-1),Vector3.new(1,1,1),
}

local by=0.1

local bz=LPH_NO_VIRTUALIZE(function(bz,bA,bB)
local bC=bA.LocalBounds
local bD=bC
and not bA.BoundingPartsDirty
and(z-(bA.LocalBoundsAt or 0))<by
and bA.LocalBoundsAll==E.DynamicBoxesIncludeAll

if bD then return bC end

local bE,bF,bG=math.abs,math.min,math.max
local bH,bI,bJ=math.huge,math.huge,math.huge
local bL,bM,bN=-math.huge,-math.huge,-math.huge
local bO=E.DynamicBoxesIncludeAll
local bP=0

for bQ,bR in ipairs(bq(bA,bz))do
if bR.Parent and(bO or(bR.Name~="HumanoidRootPart"and bR.Transparency~=1))then
bP+=1
local bS=bB:ToObjectSpace(bR.CFrame)
local bT=bR.Size*0.5
local bU,bV,bW=bT.X,bT.Y,bT.Z
local bX,bY,bZ=bS.RightVector,bS.UpVector,bS.LookVector
local b_=bE(bX.X)*bU+bE(bY.X)*bV+bE(bZ.X)*bW
local b0=bE(bX.Y)*bU+bE(bY.Y)*bV+bE(bZ.Y)*bW
local b1=bE(bX.Z)*bU+bE(bY.Z)*bV+bE(bZ.Z)*bW
local b2=bS.Position
local b3,b4,b5=b2.X,b2.Y,b2.Z

bH=bF(bH,b3-b_);bL=bG(bL,b3+b_)
bI=bF(bI,b4-b0);bM=bG(bM,b4+b0)
bJ=bF(bJ,b5-b1);bN=bG(bN,b5+b1)
end
end

if not bC then
bC={}
bA.LocalBounds=bC
end

bC.Count=bP
if bP>0 then
bC.CenterX,bC.CenterY,bC.CenterZ=
(bH+bL)*0.5,(bI+bM)*0.5,(bJ+bN)*0.5
bC.HalfX,bC.HalfY,bC.HalfZ=
(bL-bH)*0.5,(bM-bI)*0.5,(bN-bJ)*0.5
end

bA.LocalBoundsAt=z
bA.LocalBoundsAll=bO
return bC
end)

local bA=LPH_NO_VIRTUALIZE(function(bA,bB,bC)
if not bC or not bC.Parent then return false,nil,nil end
local bD=bC.CFrame

local bE=bz(bA,bB,bD)
if bE.Count==0 then return false,nil,nil end

local bF,bG,bH=bE.CenterX,bE.CenterY,bE.CenterZ
local bI,bJ,bL=bE.HalfX,bE.HalfY,bE.HalfZ
local bM,bN,bO,bP=math.huge,math.huge,-math.huge,-math.huge
local bQ=0

for bR,bS in ipairs(bx)do
local bT=bD:PointToWorldSpace(Vector3.new(bF+bI*bS.X,bG+bJ*bS.Y,bH+bL*bS.Z))
local bU,bV,bW=B(bT)
if bW>0 then
bQ+=1
if bU<bM then bM=bU end
if bU>bO then bO=bU end
if bV<bN then bN=bV end
if bV>bP then bP=bV end
end
end

if bQ==0 then return false,nil,nil end
return true,Vector2.new((bM+bO)*0.5,(bN+bP)*0.5),Vector2.new(bO-bM,bP-bN)
end)

local bB=LPH_NO_VIRTUALIZE(function(bB,bC,bD)
local bE
if bB:IsA"Model"then
bE=(bD and bD.RootPart)or bB:FindFirstChild"HumanoidRootPart"or bB:FindFirstChild"Torso"or
bB.PrimaryPart or bB:FindFirstChildWhichIsA"BasePart"
elseif bB:IsA"BasePart"then
bE=bB
end

if not bE or not aU then return false,nil,nil end

local bF=bE.Position local
bG, bH, bI=C(bF)
if not bI then return false,nil,nil end

if not E.DynamicBoxes then
local bJ=bB:IsA"Model"and((bD and bD.Humanoid)or bB:FindFirstChild"Humanoid")
if bJ then
local bL=bJ.RigType==Enum.HumanoidRigType.R6
local bM=bL and 2.8 or 3.0
local bN=bL and 3.0 or 3.5 local
bO, bP=B(bF+Vector3.new(0,bM,0))local
bQ, bR=B(bF-Vector3.new(0,bN,0))
local bS=math.abs(bP-bR)
return true,Vector2.new(bG,(bP+bR)/2),Vector2.new(bS*0.65,bS)
end

local bL,bM
if bB:IsA"Model"then
bL,bM=bB:GetBoundingBox()
else
bL,bM=bB.CFrame,bB.Size
end

local bN,bP,bQ,bR=bv(
bL,bM,math.huge,math.huge,-math.huge,-math.huge
)
return true,Vector2.new((bN+bQ)/2,(bP+bR)/2),Vector2.new(bQ-bN,bR-bP)
end

if E.DynamicBoxesCheap and bB:IsA"Model"then
return bA(bB,bC,bE)
end

local bJ,bL,bM,bN=math.huge,math.huge,-math.huge,-math.huge
local bP=E.DynamicBoxesIncludeAll
local bQ=0

if bB:IsA"BasePart"then
bQ=1
if E.DynamicBoxesCheap then
bJ,bL,bM,bN=bw(bB,bJ,bL,bM,bN)
else
bJ,bL,bM,bN=bv(bB.CFrame,bB.Size,bJ,bL,bM,bN)
end
else
for bR,bS in ipairs(bq(bC,bB))do
if bS.Parent and(bP or(bS.Name~="HumanoidRootPart"and bS.Transparency~=1))then
bQ=bQ+1
if E.DynamicBoxesCheap then
bJ,bL,bM,bN=bw(bS,bJ,bL,bM,bN)
else
bJ,bL,bM,bN=bv(bS.CFrame,bS.Size,bJ,bL,bM,bN)
end
end
end
end

if bQ==0 then return false,nil,nil end
return true,Vector2.new((bJ+bM)/2,(bL+bN)/2),Vector2.new(bM-bJ,bN-bL)
end)

local function disableEspObj(bC)
if not bC then return end

D(bC.Container,"Visible",false)
D(bC.ArrowInner,"Visible",false)
D(bC.ArrowOutline,"Visible",false)
D(bC.ArrowName,"Visible",false)
D(bC.ArrowDist,"Visible",false)
bi(bC)

bC.ActiveChamType=nil
if bC.Highlight then
D(bC.Highlight,"Enabled",false)
end
setAdornmentRecordsVisible(bC,false)
destroyAdornmentProxyLayers(bC)
destroyCharacterClone(bC)
if bC.MeshShell then
bC.MeshShell:Destroy()
bC.MeshShell=nil
bC.MeshHighlight=nil
end
destroy3DSkeleton(bC)
end

local function checkContains(bC,bD)
if type(bD)~="table"or#bD==0 then return true end
if#bD==1 and bD[1]==""then return true end
for bE,bF in ipairs(bD)do
local bG=false
for bH,bI in ipairs(bC:GetChildren())do
if bI.Name==bF then
bG=true
break
end
end
if not bG then return false end
end
return true
end

local function checkNames(bC,bD)
if type(bD)~="table"or#bD==0 then return true end
if#bD==1 and bD[1]==""then return true end
for bE,bF in ipairs(bD)do
if bC.Name==bF then
return true
end
end
return false
end

local function checkBlockNames(bC,bD)
if not bD or#bD==0 then return false end
local bE=bC
while bE and bE~=game do
for bF,bG in ipairs(bD)do
if bG~=""and bE.Name:find(bG)then
return true
end
end
bE=bE.Parent
end
return false
end

local function isEspEnemy(bC)
if not bC or bC==aT then
return false
end
return ao(bC)=="Enemy"
end

local bC=LPH_NO_VIRTUALIZE(function()
local bC={}

if E.Players then
for bD,bE in ipairs(aO:GetPlayers())do
if not E.LocalPlayer and bE==aT then continue end
if E.OnlyEnemies and not isEspEnemy(bE)then continue end
if bE.Character then
bC[bE.Character]={
name=bE.Name,
Cheap=false,
Player=bE,
}
end
end
end

for bD,bE in pairs(E.Directories)do
local bF
if type(bE)=="table"and bE.DisplayName and bE.DisplayName~=""then
bF=bE.DisplayName
elseif type(bD)=="string"then
bF=bD
end

if type(bE)=="string"then
local bG=getInstanceFromPath(bE)
if bG then
bC[bG]={name=bF or bG.Name,Cheap=false}
end
elseif type(bE)=="table"then
local bG=bE.Path
if not bG then continue end
local bH=getInstanceFromPath(bG)
if not bH then continue end

local bI=bE.Cheap or false
local bJ=bE.NonHuman or false
local bL=bE.NoStatus or false
local bM=bE.Config or{}
local bN=bE.Recursive or false

if bE.Multiple then
local bP=bN and bH:GetDescendants()or bH:GetChildren()
for bQ,bR in ipairs(bP)do
if(bR:IsA"Model"or bR:IsA"BasePart")then

local bS=false
local bT=bR.Parent
while bT and bT~=bH and bT~=game do
if bC[bT]then
bS=true
break
end
bT=bT.Parent
end

if not bS and checkNames(bR,bE.Names)and checkContains(bR,bE.Contains)and not checkBlockNames(bR,bE.BlockNames)then
local bU=(bF and bF~="")and bF or bR.Name
bC[bR]={
name=bU,
Cheap=bI,
NonHuman=bJ,
NoStatus=bL,
Config=bM
}
end
end
end
else
if checkNames(bH,bE.Names)and checkContains(bH,bE.Contains)and not checkBlockNames(bH,bE.BlockNames)then
local bP=(bF and bF~="")and bF or bH.Name
bC[bH]={
name=bP,
Cheap=bI,
NonHuman=bJ,
NoStatus=bL,
Config=bM
}
end
end
end
end

for bD,bE in pairs(bC)do
if not bc[bD]then
bc[bD]={
espObj=bl(bE.name),
name=bE.name,
Cheap=bE.Cheap,
NonHuman=bE.NonHuman,
NoStatus=bE.NoStatus,
Config=bE.Config,
Player=bE.Player,
}
bc[bD].Runtime=newTrackedRuntime(bD,bc[bD])
if not E.Enabled then
disableEspObj(bc[bD].espObj)
end
else
bc[bD].name=bE.name
bc[bD].Cheap=bE.Cheap
bc[bD].NonHuman=bE.NonHuman
bc[bD].NoStatus=bE.NoStatus
bc[bD].Config=bE.Config
bc[bD].Player=bE.Player
if bc[bD].Runtime then
bc[bD].Runtime.Player=bE.Player or bc[bD].Runtime.Player
else
bc[bD].Runtime=newTrackedRuntime(bD,bc[bD])
end
end
end

for bD,bE in pairs(bc)do
local bF=bE.Player
and E.Players
and(E.LocalPlayer or bE.Player~=aT)
and(not E.OnlyEnemies or isEspEnemy(bE.Player))
and bE.Player.Parent
and bE.Player.Character==nil
and bD.Parent

if(not bC[bD]and not bF)or not bD.Parent then
destroyTrackedRuntime(bE)
bE.espObj:Destroy()
bc[bD]=nil
end
end
end)

local function disconnectCharacterConnections(bD)
local bE=a4[bD]
if not bE then
return
end

for bF,bG in pairs(bE)do
bG:Disconnect()
end
a4[bD]=nil
end

local bD

local function watchPlayerCharacters(bE)
if a4[bE]then
return
end

a4[bE]={
Added=bE.CharacterAdded:Connect(function()bD()end),
Removing=bE.CharacterRemoving:Connect(function()bD()end),
}
end

local bE=0
local bF=0
local bG=0
local bH=false

bD=function()
bH=true
end

local bI=LPH_NO_VIRTUALIZE(function()
if not a5 then return end
if not E.Enabled then
if a6 then
for bI,bJ in pairs(bc)do
disableEspObj(bJ.espObj)
end
a6=false
end
return
end

local bI=tick()

if not a6 then
a6=true
bF=0
bE=0
end

if not aU then return end

local bJ=E.LimitFPS
if bJ and bJ>0 then
if bI-bF<(1/bJ)then return end
bF=bI
end

if bH and bI-bE>0.25 then
bH=false
bE=bI
bC()
elseif next(E.Directories)~=nil and bI-bE>1 then
bE=bI
bC()
end

if aa.MenuOpen and bI-bG>1 then
bG=bI
bumpConfigRevision()
end

z=bI
A(aU)

local bL=aU.CFrame.Position
local bM=E.MaxDistance or 0
local bN=bM>0 and bM*bM or 0
local bP

for bQ,bR in pairs(bc)do
if not bQ or not bQ.Parent then
bP=bP or{}
bP[#bP+1]=bQ
continue
end

local bS=bR.Runtime
if not bS then
bS=newTrackedRuntime(bQ,bR)
bR.Runtime=bS
end
local bT=bS.RootPart or(bQ:IsA"BasePart"and bQ)

if bT then
local bU=bL-bT.Position
local bV=bU.X*bU.X+bU.Y*bU.Y+bU.Z*bU.Z

if bN>0 and bV>bN then
disableEspObj(bR.espObj)
continue
end

if bR.NeedsRev~=I or bR.NeedsHum~=bS.Humanoid then
bR.NeedsRev=I
bR.NeedsHum=bS.Humanoid
bR.NeedsGeo=L(bR.Config,bR.Cheap,bQ,bR.NoStatus,bS)
bR.NeedsDist=M(bR.Config,bR.Cheap)
bR.NeedsSkeleton=not bR.Cheap and K(bR.Config,"Skeleton.Enabled")
end

local bW,bX,bY=false
if bR.NeedsGeo then
bW,bX,bY=bB(bQ,bR.espObj,bS)
elseif bR.NeedsSkeleton then local
bZ, b_, b0=C(bT.Position)
bW=b0
end
local b_=0
if bR.NeedsDist then
b_=math.sqrt(bV)
end
bt(bR.espObj,bX,bY,bR.name,b_,bQ,bR.Cheap,bR.NonHuman,
bR.NoStatus,bR.Config,bW,bS)
else
bt(bR.espObj,nil,nil,bR.name,0,bQ,bR.Cheap,bR.NonHuman,bR.NoStatus,bR
.Config,false,bS)
end
end

if bP then
for bQ,bR in ipairs(bP)do
local bS=bc[bR]
if bS then
destroyTrackedRuntime(bS)
bS.espObj:Destroy()
bc[bR]=nil
end
end
end
end)

function aX.Unload(bJ)
a5=false
a6=false

for bL,bM in pairs(bc)do
destroyTrackedRuntime(bM)
if bM.espObj then
bM.espObj:Destroy()
end
bc[bL]=nil
end

if a0 then
a0:Disconnect()
a0=nil
end
if a1 then
a1:Disconnect()
a1=nil
end
local bL={}
for bM in pairs(a4)do
bL[#bL+1]=bM
end
for bM,bN in ipairs(bL)do
disconnectCharacterConnections(bN)
end
if a2 then
a2:Disconnect()
a2=nil
end
if a3 then
a3:Disconnect()
a3=nil
end
if getgenv().SensoryESP_Loop then
getgenv().SensoryESP_Loop:Disconnect()
getgenv().SensoryESP_Loop=nil
end
if a_ then
a_:Destroy()
a_=nil
end
if aY then
aY:Destroy()
aY=nil
end
if aZ then
aZ:Destroy()
aZ=nil
end

cleanupMeshChams(aQ)
for bM,bN in ipairs(aW:GetPlayers())do
cleanupCharacterMeshChams(bN.Character)
end

getgenv().SensoryESP_UI=nil
end

function aX.Load(bJ,bL)
bJ:Unload()

E=deepMerge(deepCopy(F),bL or{})
ensureRootInstances()
a5=true
a6=false
a7=aS:GenerateGUID(false)
bE=0
bF=0
aU=aQ.CurrentCamera
table.clear(bo)

a3=aQ:GetPropertyChangedSignal"CurrentCamera":Connect(function()
aU=aQ.CurrentCamera
end)

a0=aO.PlayerRemoving:Connect(function(bM)
bo[bM.UserId]=nil
disconnectCharacterConnections(bM)
for bN,bP in pairs(bc)do
local bQ=bP.Runtime and bP.Runtime.Player or nil
if bP.Player==bM or bQ==bM or aO:GetPlayerFromCharacter(bN)==bM then
destroyTrackedRuntime(bP)
bP.espObj:Destroy()
bc[bN]=nil
end
end
end)

a1=aO.PlayerAdded:Connect(function(bM)
bo[bM.UserId]=nil
watchPlayerCharacters(bM)
bD()
end)

for bM,bN in ipairs(aO:GetPlayers())do
watchPlayerCharacters(bN)
end

a2=aM.InputBegan:Connect(function(bM,bN)
if not bN and E.Keybind.Enabled and bM.KeyCode==E.Keybind.Key then
E.Enabled=not E.Enabled
end
end)

getgenv().SensoryESP_Loop=aN.RenderStepped:Connect(bI)
bC()
return bJ
end

function aX.Refresh(bJ)
if a5 then
bC()
end
end

function aX.ClearSkeletons(bJ)
for bL,bM in pairs(bc)do
if bM and bM.espObj then
destroy3DSkeleton(bM.espObj)
end
end


for bL,bM in ipairs(aQ:GetChildren())do
if bM:IsA"Folder"and bM.Name=="SensorySkeleton3D"then
pcall(function()
bM:Destroy()
end)
elseif bM:IsA"BasePart"
and(bM.Name=="SensorySkeletonAnchor"
or bM.Name=="SensorySkeletonSegment"
or bM.Name=="SensorySkeletonJoint")then
pcall(function()
bM:Destroy()
end)
end
end
end

function aX.GetConfig(bJ)
return E
end


getgenv().SensoryESP_Unload=function()
aX:Unload()
end

return aX

end)()
rat_hookBootLog"esp module built"
aM:Load()
rat_hookBootLog"esp loaded"
local aN=aM:GetConfig()
aa.PlayerStatusColors=aN.PlayerStatusColors

;(function()
local aO=aE:AddLeftGroupbox"Ragebot"
local aP=aE:AddCenterGroupbox"Wallbang"
local aQ=aE:AddLeftGroupbox"Filter"
local aR=aE:AddColumnGroupbox(3,"Path Finding")
local aS=aE:AddColumnGroupbox(3,"Path Finding Scans")
local aT=aI:AddLeftGroupbox"Hitsounds"
local aU=aH:AddCenterGroupbox"Hit Chams"
local aV=aI:AddColumnGroupbox(3,"Bullet Tracers")

local aW=aF:AddRightGroupbox"Aimbot"
local aX=aF:AddColumnGroupbox(3,"Triggerbot")


local aY={
enabled=false,
fov=10,
speed=50,
smoothing="Linear",
switch_delay=100,
accuracy=60,
hitscan_priority="Head",
hitscan_points={
Head=true,
Torso=true,
RightArm=false,
LeftArm=false,
RightLeg=false,
LeftLeg=false,
},
wall_check=true,
adjust_drop=false,
adjust_movement=false,
check_downed=false,
dead_check=false,
force_shield_check=false,
check_friendly=false,
show_fov=false,
fov_color=Color3.fromRGB(181,179,253),
}

local aZ={
CurrentTarget=nil,
PreviousTarget={data=nil,tick=0},
FovCircle=nil,
Unloaded=false,
}
aa.LegitAimbotController=aZ

aZ.ShouldIgnore=function(a_)
if not a_ or a_==al then return true end

local a0=a_.Character
local a1=a0 and a0:FindFirstChildOfClass"Humanoid"
if not a0 or not a1 then return true end

if aY.dead_check and a1.Health<=0 then return true end
if aY.force_shield_check and a0:FindFirstChildOfClass"ForceField"then return true end

if aY.check_downed then
local a2=ag:FindFirstChild"CharStats"
local a3=a2 and a2:FindFirstChild(a_.Name)
local a4=a3 and a3:FindFirstChild"Downed"
if a4 and a4.Value==true then return true end
end

if aY.check_friendly and ao(a_)=="Friendly"then
return true
end

return false
end

local a_={
Head={"Head"},
Torso={"Torso","UpperTorso"},
RightArm={"Right Arm","RightUpperArm","RightLowerArm"},
LeftArm={"Left Arm","LeftUpperArm","LeftLowerArm"},
RightLeg={"Right Leg","RightUpperLeg","RightLowerLeg"},
LeftLeg={"Left Leg","LeftUpperLeg","LeftLowerLeg"},
}

local a0={
Head={Head=true},
Body={Torso=true,UpperTorso=true},
}

local a1=RaycastParams.new()
a1.FilterType=Enum.RaycastFilterType.Include

local function getLegitAimHitscanParts()
local a2={}
for a3,a4 in pairs(aY.hitscan_points)do
if a4 and a_[a3]then
for a5,a6 in ipairs(a_[a3])do
a2[#a2+1]=a6
end
end
end
return a2
end

local function legitAimPathBlocked(a2,a3)
local a4=a3-a2
if a4.Magnitude<=0 then return false end

local a5=workspace:FindFirstChild"Map"
a1.FilterDescendantsInstances=a5 and{a5}or{}

local a6=a4.Unit
local a7=a4.Magnitude
local a8=a2

while a7>0 do
local a9=workspace:Raycast(a8,a6*a7,a1)
if not a9 then return false end

local ba=a9.Instance
if ba and ba.CanCollide and ba.Transparency<1 then
return true
end

a7=a7-(a9.Position-a8).Magnitude
a8=a9.Position+a6/20
end

return false
end

local function solveLegitAimPrediction(a2,a3,a4,a5)
local a6=0
pcall(function()
a6=ak.Network.ServerStatsItem["Data Ping"]:GetValue()/1000
end)

local a7=(a2-a3).Magnitude/a5+a6/2
return a3+Vector3.new(a4.X,0,a4.Z)*a7
end

local function solveLegitAimDrop(a2,a3,a4,a5)
local a6=a4-a2
local a7=a6.Magnitude/a5
local a8=a3/2

for a9=1,100 do
local ba=a7
a7=(a6-a8*a7*a7).Magnitude/a5
if math.abs(a7-ba)<0.00001 then break end
end

return a2+a6-a8*a7*a7
end

local function getLegitAimWeaponData()
local a2=al.Character
local a3=a2 and a2:FindFirstChildOfClass"Tool"
local a4=a3 and a3:FindFirstChild"Config"
if not a4 then return nil,nil end

local a5,a6=pcall(require,a4)
local a7=a5 and a6 and a6.BulletSettings
local a8=a7 and tonumber(a7.Velocity)
local a9=a7 and a7.Acceleration
if not a8 then return nil,nil end
if typeof(a9)~="Vector3"then a9=Vector3.zero end

return a8*1.5,a9
end

local function getLegitAimEnemies()
local a2=am.CFrame
local a3=a2.Position
local a4=a2.LookVector
local a5=math.rad(aY.fov)/2
local a6={}

for a7,a8 in ipairs(af:GetPlayers())do
if aZ.ShouldIgnore(a8)then continue end

local a9=a8.Character
local ba=a9 and a9:FindFirstChild"HumanoidRootPart"
local bb=a9 and a9:FindFirstChildOfClass"Humanoid"
if not ba or not bb then continue end

local bc=ba.Position-a3
if bc.Magnitude<=0 then continue end

local bd=math.acos(math.clamp(a4:Dot(bc.Unit),-1,1))
if bd>a5 then continue end

a6[#a6+1]={
player=a8,
character=a9,
root=ba,
angle=bd,
}
end

return a6
end

local function findLegitAimTarget()
local a2=am.CFrame.Position
local a3=am.CFrame.LookVector
local a4=getLegitAimHitscanParts()
if#a4==0 then return nil end

local a5={}
for a6,a7 in ipairs(getLegitAimEnemies())do
for a8,a9 in ipairs(a4)do
local ba=a7.character:FindFirstChild(a9)
if not ba then continue end
if aY.wall_check and legitAimPathBlocked(a2,ba.Position)then continue end

local bb=ba.Position-a2
if bb.Magnitude<=0 then continue end

a5[#a5+1]={
part=ba,
data=a7,
angle=math.acos(math.clamp(a3:Dot(bb.Unit),-1,1)),
}
end
end

if#a5==0 then return nil end

local a6=a0[aY.hitscan_priority]
if a6 and math.random(1,100)<=aY.accuracy then
local a7,a8=math.huge
for a9,ba in ipairs(a5)do
if a6[ba.part.Name]and ba.angle<a7 then
a8=ba
a7=ba.angle
end
end
if a8 then return a8 end
end

local a7,a8=math.huge
for a9,ba in ipairs(a5)do
if ba.angle<a7 then
a8=ba
a7=ba.angle
end
end
return a8
end

local function removeLegitAimFov()
if not aZ.FovCircle then return end
removeFovCircle(aZ.FovCircle)
aZ.FovCircle=nil
end

local a2={
Enabled=false,
TriggerOnLand=true,
HoldTime=420,
CooldownMin=80,
CooldownMax=220,
FlickMin=40,
FlickMax=100,

State="idle",
Target=nil,
WasAirborne=nil,
LastStep=0,
Since=0,
Until=0,
FlickAlpha=0,
FlickTime=0.05,
}

a2.Airborne=function(a3)
local a4=a3 and a3:FindFirstChildOfClass"Humanoid"
if not a4 then return false end

local a5=a4:GetState()
return a5==Enum.HumanoidStateType.Jumping
or a5==Enum.HumanoidStateType.Freefall
end

a2.Reset=function(a3)
a2.State="idle"
a2.Target=a3
a2.WasAirborne=nil
end

a2.Roll=function(a3,a4)
local a5,a6=math.min(a3,a4),math.max(a3,a4)
return a5+math.random()*(a6-a5)
end

a2.Step=function(a3,a4,a5,a6,a7)
if not a2.Enabled or not a3 then return nil end

local a8=os.clock()
if a3~=a2.Target or a8-a2.LastStep>0.25 then
a2.Reset(a3)
end
a2.LastStep=a8

local a9=a2.Airborne(a3)
local ba=a9 and a2.WasAirborne==false
a2.WasAirborne=a9

if ba then
a2.State="frozen"
a2.Since=a8
elseif a2.State=="frozen"then
local bb=if a2.TriggerOnLand
then not a9
else(a8-a2.Since)*1000>=a2.HoldTime
if bb then
a2.State="cooldown"
a2.Until=a8+a2.Roll(a2.CooldownMin,a2.CooldownMax)/1000
end
end

if a2.State=="cooldown"and a8>=a2.Until then
a2.State="flick"
a2.FlickAlpha=0
a2.FlickTime=math.max(a2.Roll(a2.FlickMin,a2.FlickMax),1)/1000
end

if a2.State=="idle"then return nil end

local bb=a4.Position
local bc,bd,be=a4:ToOrientation()
local bf,bg=CFrame.lookAt(bb,a5):ToOrientation()

bd+=((bg-bd+math.pi)%(2*math.pi)-math.pi)*a6

if a2.State=="flick"then
local bh=1-a2.FlickAlpha
a2.FlickAlpha=math.min(1,a2.FlickAlpha+a7/a2.FlickTime)

bc+=(bf-bc)*(1-((1-a2.FlickAlpha)/bh)^3)
if a2.FlickAlpha>=1 then a2.State="idle"end
end

return CFrame.new(bb)*CFrame.fromOrientation(bc,bd,be)
end

local a3=ah.RenderStepped:Connect(function(a3)
if aZ.Unloaded then return end

if not aY.enabled then
if aZ.FovCircle then removeLegitAimFov()end
aZ.CurrentTarget=nil
return
end

if aY.enabled and aY.show_fov
and(aa.IsMobile or aa.WindowFocused~=false)then
if not aZ.FovCircle then
aZ.FovCircle=createFovCircle("LegitAimFov",false,10)
end

local a4=aZ.FovCircle
local a5=getAimScreenPosition()
local a6=math.tan(math.rad(aY.fov)/2)
/math.tan(math.rad(am.FieldOfView)/2)
*(am.ViewportSize.Y/2)
if aa.IsMobile then
updateMobileFovCircle(a4,a5,a6,aY.fov_color,true)
else
a4.Position=a5
a4.Radius=a6
a4.Color=aY.fov_color
a4.Visible=true
end
else
removeLegitAimFov()
end

if not aY.enabled then
aZ.CurrentTarget=nil
return
end

local a4=aZ.CurrentTarget
if a4 then
local a5=a4.data
local a6=a4.part
local a7=a5 and a5.root
local a8=aZ.PreviousTarget
local a9=tick()-a8.tick

if a7 and a7.Parent and a6 and a6.Parent
and not aZ.ShouldIgnore(a5 and a5.player)
and(a5==a8.data or a9>aY.switch_delay/1000)then

local ba=a6.Position
if aY.wall_check and legitAimPathBlocked(am.CFrame.Position,ba)then
aZ.CurrentTarget=nil
return
end

local bb,bc=getLegitAimWeaponData()
if aY.adjust_movement and bb then
ba=solveLegitAimPrediction(am.CFrame.Position,ba,a6.Velocity,bb)
end
if aY.adjust_drop and bb and bc then
ba=solveLegitAimDrop(am.CFrame.Position,bc,ba,bb)
end

a8.data=a5
a8.tick=tick()

local bd
if aY.smoothing=="Linear"then
bd=aY.speed/10*a3
else
bd=1-math.exp(-aY.speed/2*a3*a4.angle)
end

bd=math.clamp(bd,0,1)
local be=am.CFrame.Position
am.CFrame=a2.Step(a5.character,am.CFrame,ba,bd,a3)
or am.CFrame:Lerp(CFrame.lookAt(be,ba),bd)
return
end

aZ.CurrentTarget=nil
return
end

aZ.CurrentTarget=findLegitAimTarget()
end)
aa:GiveSignal(a3)

local a4
a4=function()
if aZ.Unloaded then return end
aZ.Unloaded=true
aY.enabled=false
aZ.CurrentTarget=nil
a2.Reset()
removeLegitAimFov()

if g.rat_hookLegitAimbotCleanup==a4 then
g.rat_hookLegitAimbotCleanup=nil
end
end

g.rat_hookLegitAimbotCleanup=a4
aa.ScreenGui.Destroying:Connect(a4)

local a5
a5=aW:AddToggle('LegitAimEnabled',{
Text="Enable Aimbot",
Default=false,
Callback=function(a6)
aY.enabled=a6
if not a6 then aZ.CurrentTarget=nil end
end,
})

a5:AddKeyPicker('LegitAimKey',{
Default='None',
Mode="Hold",
Text="Aimbot",
Callback=function(a6)
a5:SetValue(a6)
end,
})

aW:AddSlider('LegitAimFov',{
Text="FOV",
Min=0,
Max=90,
Default=10,
Rounding=0,
Suffix="°",
Callback=function(a6)aY.fov=a6 end,
})

aW:AddToggle('LegitAimShowFov',{
Text="Show FOV",
Default=false,
Callback=function(a6)aY.show_fov=a6 end,
}):AddColorPicker('LegitAimFovColor',{
Title="FOV Color",
Default=Color3.fromRGB(181,179,253),
Callback=function(a6)aY.fov_color=a6 end,
})

aW:AddSlider('LegitAimSpeed',{
Text="Speed",
Min=1,
Max=100,
Default=50,
Rounding=0,
Suffix="%",
Callback=function(a6)aY.speed=a6 end,
})

aW:AddDropdown('LegitAimSmoothing',{
Text="Smoothing",
Values={"Linear","Exponential"},
Default="Linear",
Callback=function(a6)aY.smoothing=a6 end,
})

aW:AddToggle('LegitJumpTrack',{
Text="Jump Track Delay",
Default=false,
Tooltip="While the target is airborne the vertical aim stays put, then flicks back after a pause.",
Callback=function(a6)
a2.Enabled=a6
a2.Reset()
end,
})

aW:AddDropdown('LegitJumpTrackTrigger',{
Text="Jump Release",
Values={"On Land","After Delay"},
Default="On Land",
Multi=false,
Tooltip="What ends the hold: the target landing, or a fixed time in the air.",
Callback=function(a6)a2.TriggerOnLand=a6=="On Land"end,
})

aW:AddSlider('LegitJumpTrackHold',{
Text="Jump Hold",
Min=100,
Max=1500,
Default=420,
Rounding=0,
Suffix=" ms",
Tooltip="Air time before the release, used by After Delay only.",
Callback=function(a6)a2.HoldTime=a6 end,
})

aW:AddSlider('LegitJumpTrackMin',{
Text="Flick Delay Min",
Min=0,
Max=600,
Default=80,
Rounding=0,
Suffix=" ms",
Callback=function(a6)a2.CooldownMin=a6 end,
})

aW:AddSlider('LegitJumpTrackMax',{
Text="Flick Delay Max",
Min=0,
Max=600,
Default=220,
Rounding=0,
Suffix=" ms",
Tooltip="The wait is picked at random between min and max on every jump.",
Callback=function(a6)a2.CooldownMax=a6 end,
})

aW:AddSlider('LegitJumpTrackFlickMin',{
Text="Flick Time Min",
Min=10,
Max=400,
Default=40,
Rounding=0,
Suffix=" ms",
Callback=function(a6)a2.FlickMin=a6 end,
})

aW:AddSlider('LegitJumpTrackFlickMax',{
Text="Flick Time Max",
Min=10,
Max=400,
Default=100,
Rounding=0,
Suffix=" ms",
Tooltip="The flick length is picked at random between min and max, lower is sharper.",
Callback=function(a6)a2.FlickMax=a6 end,
})

aW:AddSlider('LegitAimSwitchDelay',{
Text="Enemy Switch Delay",
Min=0,
Max=2000,
Default=100,
Rounding=0,
Suffix=" ms",
Callback=function(a6)aY.switch_delay=a6 end,
})

aW:AddSlider('LegitAimAccuracy',{
Text="Accuracy",
Min=0,
Max=100,
Default=60,
Rounding=0,
Suffix="%",
Callback=function(a6)aY.accuracy=a6 end,
})

aW:AddDropdown('LegitAimHitscanPriority',{
Text="Hitscan Priority",
Values={"Head","Body","Closest"},
Default="Head",
Callback=function(a6)aY.hitscan_priority=a6 end,
})

aW:AddDropdown('LegitAimHitscanPoints',{
Text="Hitscan Points",
Values={"Head","Torso","Right Arm","Left Arm","Right Leg","Left Leg"},
Default={"Head","Torso"},
Multi=true,
Callback=function(a6)
aY.hitscan_points.Head=a6.Head==true
aY.hitscan_points.Torso=a6.Torso==true
aY.hitscan_points.RightArm=a6["Right Arm"]==true
aY.hitscan_points.LeftArm=a6["Left Arm"]==true
aY.hitscan_points.RightLeg=a6["Right Leg"]==true
aY.hitscan_points.LeftLeg=a6["Left Leg"]==true
end,
})

aW:AddToggle('LegitAimWallCheck',{
Text="Wall Check",
Default=true,
Callback=function(a6)aY.wall_check=a6 end,
})

aW:AddToggle('LegitAimBulletDrop',{
Text="Adjust for Bullet Drop",
Default=false,
Callback=function(a6)aY.adjust_drop=a6 end,
})

aW:AddToggle('LegitAimTargetMovement',{
Text="Adjust for Target Movement",
Default=false,
Callback=function(a6)aY.adjust_movement=a6 end,
})

aW:AddToggle('LegitAimCheckDowned',{
Text="Check Downed",
Default=false,
Callback=function(a6)aY.check_downed=a6 end,
})

aW:AddToggle('LegitAimDeadCheck',{
Text="Dead Check",
Default=false,
Callback=function(a6)aY.dead_check=a6 end,
})

aW:AddToggle('LegitAimForceShieldCheck',{
Text="Force Shield Check",
Default=false,
Callback=function(a6)aY.force_shield_check=a6 end,
})

aW:AddToggle('LegitAimCheckFriendly',{
Text="Check Friendly",
Default=false,
Callback=function(a6)aY.check_friendly=a6 end,
})

local a6={
enabled=false,
reaction_time=120,
hitboxes={Head=true,Body=true,Arms=true,Legs=true},
magnet=false,
magnet_fov=10,
magnet_speed=50,
magnet_accuracy=60,
magnet_priority="Closest",
check_downed=false,
dead_check=false,
force_shield_check=false,
check_friendly=false,
candidate=nil,
candidate_since=0,
last_shot=0,
}

a6.should_ignore=function(a7)
if not a7 or a7==al then return true end

local a8=a7.Character
local a9=a8 and a8:FindFirstChildOfClass"Humanoid"
if not a8 or not a9 then return true end

if a6.dead_check and a9.Health<=0 then return true end
if a6.force_shield_check and a8:FindFirstChildOfClass"ForceField"then return true end

if a6.check_downed then
local ba=ag:FindFirstChild"CharStats"
local bb=ba and ba:FindFirstChild(a7.Name)
local bc=bb and bb:FindFirstChild"Downed"
if bc and bc.Value==true then return true end
end

if a6.check_friendly and ao(a7)=="Friendly"then
return true
end

return false
end

local a7={
Head={"Head"},
Body={"Torso","UpperTorso","LowerTorso"},
Arms={"Left Arm","Right Arm","LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm"},
Legs={"Left Leg","Right Leg","LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg"},
}

local function triggerbotKeyActive()
local a8=ae.TriggerBotKey
if not a8 or a8.Value=="None"then return true end
return a8:GetState()
end

local function triggerbotCollectParts(a8)
local a9={}
if not a8 then return a9 end
for ba,bb in pairs(a7)do
if a6.hitboxes[ba]then
for bc,bd in ipairs(bb)do
local be=a8:FindFirstChild(bd,true)
if be and be:IsA"BasePart"then a9[#a9+1]=be end
end
end
end
return a9
end

local function triggerbotScreenRay()
local a8=workspace.CurrentCamera or am
if not a8 then return nil end
local a9=getAimScreenPosition(false)
local ba=a8:ViewportPointToRay(a9.X,a9.Y,0)
return ba.Origin,ba.Direction.Unit,a8
end

local function triggerbotClick(a8)
if type(mouse1click)=="function"then
pcall(mouse1click)
return
end
if type(mouse1press)=="function"and type(mouse1release)=="function"then
pcall(mouse1press)
task.delay(1.6666666666666665E-2,function()pcall(mouse1release)end)
return
end

pcall(function()
local a9=game:GetService"VirtualInputManager"
local ba,bb=a8.X,a8.Y
a9:SendMouseButtonEvent(ba,bb,0,true,game,0)
task.delay(1.6666666666666665E-2,function()
pcall(function()a9:SendMouseButtonEvent(ba,bb,0,false,game,0)end)
end)
end)
end

local function triggerbotFindMagnetTarget()local
a8, a9, ba=triggerbotScreenRay()
if not a8 or not ba then return nil end

local bb=ba.CFrame.LookVector
local bc=math.rad(a6.magnet_fov)/2
local bd={}

for be,bf in ipairs(af:GetPlayers())do
if a6.should_ignore(bf)then continue end
local bg=bf.Character
local bh=bg and bg:FindFirstChildOfClass"Humanoid"
if not bg or not bh then continue end

for bi,bj in ipairs(triggerbotCollectParts(bg))do
local bk=bj.Position-a8
if bk.Magnitude<=0.001 then continue end
local bl=math.acos(math.clamp(bb:Dot(bk.Unit),-1,1))
if bl<=bc and not legitAimPathBlocked(a8,bj.Position)then
bd[#bd+1]={part=bj,angle=bl}
end
end
end

if#bd==0 then return nil end
table.sort(bd,function(be,bf)return be.angle<bf.angle end)

local be=a6.magnet_priority
if be~="Closest"and math.random(1,100)<=a6.magnet_accuracy then
for bf,bg in ipairs(bd)do
local bh=bg.part.Name
if be=="Head"and bh=="Head"then return bg.part end
if be=="Body"and(bh=="Torso"or bh=="UpperTorso"or bh=="LowerTorso")then
return bg.part
end
end
end

return bd[1].part
end

local function triggerbotProcess(a8)
if not a6.enabled or not triggerbotKeyActive()or aa.MenuOpen then
a6.candidate=nil
a6.candidate_since=0
return
end

local a9,ba,bb=triggerbotScreenRay()
if not a9 or not ba or not bb then return end

if a6.magnet then
local bc=triggerbotFindMagnetTarget()
if bc then
local bd=math.clamp((a6.magnet_speed/10)*a8,0,1)
bb.CFrame=bb.CFrame:Lerp(CFrame.lookAt(bb.CFrame.Position,bc.Position),bd)
a9,ba=triggerbotScreenRay()
if not a9 or not ba then return end
end
end

local bc={}
for bd,be in ipairs(af:GetPlayers())do
if a6.should_ignore(be)then continue end
local bf=be.Character
local bg=bf and bf:FindFirstChildOfClass"Humanoid"
if bf and bg then
for bh,bi in ipairs(triggerbotCollectParts(bf))do bc[#bc+1]=bi end
end
end

if#bc==0 then
a6.candidate=nil
return
end

local bd=RaycastParams.new()
bd.FilterType=Enum.RaycastFilterType.Include
bd.FilterDescendantsInstances=bc
bd.IgnoreWater=true
local be=workspace:Raycast(a9,ba*1000,bd)
local bf=be and be.Instance or nil

if not bf or legitAimPathBlocked(a9,be.Position)then
a6.candidate=nil
a6.candidate_since=0
return
end

local bg=os.clock()
if a6.candidate~=bf then
a6.candidate=bf
a6.candidate_since=bg
return
end

if bg-a6.candidate_since<(a6.reaction_time/1000)then return end
if bg-a6.last_shot<0.06 then return end

a6.last_shot=bg
local bh=getAimScreenPosition(false)
triggerbotClick(bh)
end

local a8=aX:AddToggle('TriggerBotEnabled',{
Text="Enabled",
Default=false,
Callback=function(a8)
a6.enabled=a8
if not a8 then
a6.candidate=nil
a6.candidate_since=0
end
end,
})

a8:AddKeyPicker('TriggerBotKey',{
Default='None',
Mode='Hold',
Text='Triggerbot',
})

aX:AddSlider('TriggerBotReactionTime',{
Text="Reaction Time",
Min=0,
Max=400,
Default=120,
Rounding=0,
Suffix="ms",
Callback=function(a9)a6.reaction_time=a9 end,
})

aX:AddDropdown('TriggerBotHitboxes',{
Text="Triggerbot Hitboxes",
Values={"Head","Body","Arms","Legs"},
Default={"Head","Body","Arms","Legs"},
Multi=true,
Callback=function(a9)
a6.hitboxes.Head=a9.Head==true
a6.hitboxes.Body=a9.Body==true
a6.hitboxes.Arms=a9.Arms==true
a6.hitboxes.Legs=a9.Legs==true
end,
})

aX:AddToggle('TriggerBotMagnet',{
Text="Magnet",
Default=false,
Warn=true,
Callback=function(a9)a6.magnet=a9 end,
})

aX:AddSlider('TriggerBotMagnetFov',{
Text="Magnet FOV",
Min=0,
Max=90,
Default=10,
Rounding=1,
Suffix="°",
Callback=function(a9)a6.magnet_fov=a9 end,
})

aX:AddSlider('TriggerBotMagnetSpeed',{
Text="Magnet Speed",
Min=1,
Max=100,
Default=50,
Rounding=0,
Suffix="%",
Callback=function(a9)a6.magnet_speed=a9 end,
})

aX:AddSlider('TriggerBotMagnetAccuracy',{
Text="Magnet Accuracy",
Min=0,
Max=100,
Default=60,
Rounding=0,
Suffix="%",
Callback=function(a9)a6.magnet_accuracy=a9 end,
})

aX:AddDropdown('TriggerBotMagnetPriority',{
Text="Magnet Priority",
Values={"Closest","Head","Body"},
Default="Closest",
Multi=false,
Callback=function(a9)a6.magnet_priority=a9 end,
})

aX:AddToggle('TriggerBotCheckDowned',{
Text="Check Downed",
Default=false,
Callback=function(a9)a6.check_downed=a9 end,
})

aX:AddToggle('TriggerBotDeadCheck',{
Text="Dead Check",
Default=false,
Callback=function(a9)a6.dead_check=a9 end,
})

aX:AddToggle('TriggerBotForceShieldCheck',{
Text="Force Shield Check",
Default=false,
Callback=function(a9)a6.force_shield_check=a9 end,
})

aX:AddToggle('TriggerBotCheckFriendly',{
Text="Check Friendly",
Default=false,
Callback=function(a9)a6.check_friendly=a9 end,
})

aa:GiveSignal(ah.RenderStepped:Connect(triggerbotProcess))

local a9=aK:AddColumnGroupbox(3,"Misc")
local ba=aK:AddLeftGroupbox"Security"



;(function()
local bb={
Enabled=false,
FakeName=al.Name,
FakeDisplay=al.DisplayName,
Conns={},
Originals=setmetatable({},{__mode="k"}),
PreviousIncomingMessage=nil,
ChatCallback=nil,
}

local function pnsRemember(bc)
if bb.Originals[bc]==nil then
bb.Originals[bc]=bc.Text
end
end

local function pnsGetDisplay()
return bb.FakeDisplay
end

local function pnsGetName()
return bb.FakeName
end

local function pnsSpoofTextObject(bc)
if not bb.Enabled then return end
if not(bc:IsA"TextLabel"or bc:IsA"TextButton"or bc:IsA"TextBox")then return end

local function apply()
local bd=bc.Text
if bd==""then return end

local be=pnsGetDisplay()
local bf=pnsGetName()
local bg=al.DisplayName
local bh=al.Name
if bd:find(be,1,true)then return end

local bi=bd
if bi:find(bg,1,true)then
bi=bi:gsub(bg,be)
end
if bi:find(bh,1,true)then
bi=bi:gsub(bh,bf)
end
if bi~=bc.Text then
pnsRemember(bc)
bc.Text=bi
end
end

apply()
table.insert(bb.Conns,bc:GetPropertyChangedSignal"Text":Connect(apply))
end

local function pnsMonitorBillboard(bc)
for bd,be in ipairs(bc:GetDescendants())do
if be:IsA"TextLabel"then
local function apply()
local bf=pnsGetDisplay()
if be.Text~=bf then
pnsRemember(be)
be.Text=bf
end
end

apply()
table.insert(bb.Conns,be:GetPropertyChangedSignal"Text":Connect(apply))
end
end

table.insert(bb.Conns,bc.DescendantAdded:Connect(function(bd)
if not bb.Enabled or not bd:IsA"TextLabel"then return end
pnsRemember(bd)
bd.Text=pnsGetDisplay()
table.insert(bb.Conns,bd:GetPropertyChangedSignal"Text":Connect(function()
if bd.Text~=pnsGetDisplay()then
pnsRemember(bd)
bd.Text=pnsGetDisplay()
end
end))
end))
end

local function pnsMonitorCharacter(bc)
local bd=bc:FindFirstChildOfClass"Humanoid"or bc:WaitForChild("Humanoid",5)
if bd then
local function applyHumanoid()
local be=pnsGetDisplay()
if bd.DisplayName~=be then bd.DisplayName=be end
end

applyHumanoid()
table.insert(bb.Conns,bd:GetPropertyChangedSignal"DisplayName":Connect(applyHumanoid))
end

task.wait(0.3)
if not bb.Enabled then return end
for be,bf in ipairs(bc:GetDescendants())do
if bf:IsA"BillboardGui"then
pnsMonitorBillboard(bf)
end
end
end

local function pnsEnable()
if bb.Enabled then return end
bb.Enabled=true

for bc,bd in ipairs(al.PlayerGui:GetDescendants())do
pnsSpoofTextObject(bd)
end
table.insert(bb.Conns,al.PlayerGui.DescendantAdded:Connect(pnsSpoofTextObject))

pcall(function()
local bc=game:GetService"CoreGui"
for bd,be in ipairs(bc:GetDescendants())do
pnsSpoofTextObject(be)
end
table.insert(bb.Conns,bc.DescendantAdded:Connect(pnsSpoofTextObject))
end)

if al.Character then task.spawn(pnsMonitorCharacter,al.Character)end
table.insert(bb.Conns,al.CharacterAdded:Connect(function(bc)
if not bb.Enabled then return end
task.wait(0.5)
pnsMonitorCharacter(bc)
end))

pcall(function()
local bc=al.Name
local bd=al.DisplayName
for be,bf in ipairs(workspace:GetDescendants())do
if bf:IsA"BillboardGui"then
for bg,bh in ipairs(bf:GetDescendants())do
if bh:IsA"TextLabel"then
local bi=bh.Text
if bi:find(bc,1,true)or bi:find(bd,1,true)then
pnsMonitorBillboard(bf)
break
end
end
end
end
end

table.insert(bb.Conns,workspace.DescendantAdded:Connect(function(be)
if not bb.Enabled or not be:IsA"BillboardGui"then return end
task.wait(0.3)
if not bb.Enabled then return end
for bf,bg in ipairs(be:GetDescendants())do
if bg:IsA"TextLabel"then
local bh=bg.Text
if bh:find(al.Name,1,true)or bh:find(al.DisplayName,1,true)then
pnsMonitorBillboard(be)
break
end
end
end
end))
end)

pcall(function()
local bc=game:GetService"TextChatService"
if bc.ChatVersion~=Enum.ChatVersion.TextChatService then return end

bb.PreviousIncomingMessage=bc.OnIncomingMessage
bb.ChatCallback=function(bd)
local be
if bb.PreviousIncomingMessage then
local bf,bg=pcall(bb.PreviousIncomingMessage,bd)
if bf then be=bg end
end
if not be then be=Instance.new"TextChatMessageProperties"end
if bd.TextSource and bd.TextSource.UserId==al.UserId then
be.PrefixText=pnsGetDisplay()
end
return be
end
bc.OnIncomingMessage=bb.ChatCallback
end)
end

local function pnsDisable()
bb.Enabled=false
for bc,bd in ipairs(bb.Conns)do
pcall(function()bd:Disconnect()end)
end
bb.Conns={}

for bc,bd in pairs(bb.Originals)do
pcall(function()
if bc.Parent then bc.Text=bd end
end)
bb.Originals[bc]=nil
end

pcall(function()
local bc=al.Character
local bd=bc and bc:FindFirstChildOfClass"Humanoid"
if bd then bd.DisplayName=al.DisplayName end
end)

pcall(function()
local bc=game:GetService"TextChatService"
if bc.ChatVersion==Enum.ChatVersion.TextChatService
and bc.OnIncomingMessage==bb.ChatCallback then
bc.OnIncomingMessage=bb.PreviousIncomingMessage
end
end)
bb.PreviousIncomingMessage=nil
bb.ChatCallback=nil
end

ba:AddToggle('SecPublicNameSpoof',{
Text="Public Name Spoof",
Default=false,
Callback=function(bc)
if bc then pnsEnable()else pnsDisable()end
end,
})

aa:OnUnload(pnsDisable)

ba:AddInput('SecPublicFakeName',{
Text="Fake Name",
Default=al.Name,
Callback=function(bc)
bb.FakeName=bc~=""and bc or al.Name
end,
})

ba:AddInput('SecPublicFakeDisplay',{
Text="Fake Display Name",
Default=al.DisplayName,
Callback=function(bc)
bb.FakeDisplay=bc~=""and bc or al.DisplayName
end,
})

local function spoofLock(bc,bd,be,bf,bg)
if bg[bc]then
bg[bc]:Disconnect()
bg[bc]=nil
end
bg[bc.."_active"]=true
bg[bc.."_get"]=bd
bg[bc.."_property"]=be

local function apply()
pcall(function()
local bh=bd()
if not bh then return end
if bg[bc.."_original"]==nil then
bg[bc.."_original"]=bh[be]
end
local bi=bf()
if bh[be]~=bi then bh[be]=bi end
end)
end

apply()
pcall(function()
local bh=bd()
if bh then
bg[bc]=bh:GetPropertyChangedSignal(be):Connect(apply)
end
end)

task.spawn(function()
while bg[bc.."_active"]do
task.wait(0.5)
if not bg[bc.."_active"]then break end
apply()
if not bg[bc]or not bg[bc].Connected then
pcall(function()
local bh=bd()
if bh then
bg[bc]=bh:GetPropertyChangedSignal(be):Connect(apply)
end
end)
end
end
end)
end

local function spoofStop(bc,bd)
bd[bc.."_active"]=nil
if bd[bc]then
bd[bc]:Disconnect()
bd[bc]=nil
end

local be=bd[bc.."_get"]
local bf=bd[bc.."_property"]
local bg=bd[bc.."_original"]
if be and bf and bg~=nil then
pcall(function()
local bh=be()
if bh then bh[bf]=bg end
end)
end
bd[bc.."_original"]=nil
bd[bc.."_get"]=nil
bd[bc.."_property"]=nil
end

local bc={}
local bd={Enabled=false,Text="99999 / 99999 XP"}

ba:AddToggle('SecSpoofXP',{
Text="Spoof XP Bar",
Default=false,
Callback=function(be)
bd.Enabled=be
if be then
spoofLock("xp",function()
local bf=al.PlayerGui:FindFirstChild"CoreGUI"
local bg=bf and bf:FindFirstChild"LevelFrame"
local bh=bg and bg:FindFirstChild"Bar"
return bh and bh:FindFirstChild"Stat"
end,"Text",function()return bd.Text end,bc)
else
spoofStop("xp",bc)
end
end,
})

ba:AddInput('SecSpoofXPText',{
Text="XP Text",
Default="99999 / 99999 XP",
Callback=function(be)
bd.Text=be
end,
})

local be={Enabled=false,Text="999"}

ba:AddToggle('SecSpoofLevelHUD',{
Text="Spoof Level HUD",
Default=false,
Callback=function(bf)
be.Enabled=bf
if bf then
spoofLock("level_hud",function()
local bg=al.PlayerGui:FindFirstChild"CoreGUI"
local bh=bg and bg:FindFirstChild"LevelFrame"
local bi=bh and bh:FindFirstChild"LevelBox"
return bi and bi:FindFirstChild"LevelNumber"
end,"Text",function()return be.Text end,bc)
else
spoofStop("level_hud",bc)
end
end,
})

ba:AddInput('SecSpoofLevelHUDText',{
Text="Level Text",
Default="999",
Callback=function(bf)
be.Text=bf
end,
})

local bf={Enabled=false,Value=999,Connection=nil,Original=nil}

local function getLeaderboardLevel()
local bg=al:FindFirstChild"leaderstats"
return bg and bg:FindFirstChild"Level"
end

local function applyLeaderboardLevel()
local bg=getLeaderboardLevel()
if bg then pcall(function()bg.Value=bf.Value end)end
end

local function startLeaderboardSpoof()
local bg=getLeaderboardLevel()
if bg and bf.Original==nil then
bf.Original=bg.Value
end

applyLeaderboardLevel()

if bg then
bf.Connection=bg:GetPropertyChangedSignal"Value":Connect(function()
if bf.Enabled then task.defer(applyLeaderboardLevel)end
end)
end
end

local function stopLeaderboardSpoof()
bf.Enabled=false

if bf.Connection then
bf.Connection:Disconnect()
bf.Connection=nil
end

if bf.Original~=nil then
local bg=getLeaderboardLevel()
if bg then pcall(function()bg.Value=bf.Original end)end
bf.Original=nil
end
end

ba:AddToggle('SecLBLevel',{
Text="Leaderboard Level",
Default=false,
Callback=function(bg)
bf.Enabled=bg
if bg then startLeaderboardSpoof()else stopLeaderboardSpoof()end
end,
})

ba:AddInput('SecLBLevelValue',{
Text="Level Value",
Default="999",
Numeric=true,
Callback=function(bg)
local bh=tonumber(bg)
if bh then
bf.Value=math.floor(bh)
if bf.Enabled then applyLeaderboardLevel()end
end
end,
})

aa:OnUnload(function()
spoofStop("xp",bc)
spoofStop("level_hud",bc)
stopLeaderboardSpoof()
end)
end)()

rat_hookBootLog"view page built"

local bb=aI:AddColumnGroupbox(3,"Grenade Trajectory")

;(function()
local bc=workspace
game:GetService"PhysicsService"
local bd=game:GetService"HttpService"
local be=al:GetMouse()

local bf={
Enabled=false,
Active=false,
FOV=10,
AutomaticAim=false,
Speed=25,
AdjustMovement=false,
Direction=nil,
Target=nil,
}

local bg={
ThrowSpeed=150,
GravityScale=0.55,
FuseTime=2.5,
PredictionTime=6,
SimulationStep=1.6666666666666665E-2,
MaxBounces=6,
MaxPoints=600,
MaxVisualPoints=180,
MinSpeed=1.25,
MinRestitution=0.012,
MaxRestitution=0.24,
MinTangentDamping=0.45,
MaxTangentDamping=0.92,
LowSpeedRestitutionCutoff=22,
LowSpeedRestitutionMultiplier=0.35,
ThrowDelaySafety=0.55,
PreviewInterval=3.333333333333333E-2,
PreviewColor=Color3.fromRGB(70,165,255),
CoreColor=Color3.fromRGB(225,240,255),
IndicatorColor=Color3.fromRGB(255,255,255),
ImpactColor=Color3.fromRGB(255,85,70),
LiveColor=Color3.fromRGB(255,190,90),
RailMaterial="Glass",
RailForceFieldAnimation="Off",
Thickness=0.12,
IndicatorSpeed=45,
FirstPersonOffset=0.35,
CameraClipDistance=1.4,
LiveSampleStep=1.6666666666666665E-2,
LiveLifetime=0.65,
MaxLiveTime=6,
FlightStartSpeed=8,
ShowImpact=true,
ShowBounces=true,
ShowLiveTrail=true,
ShowIndicator=true,
}

local bh=false
local bi
local bj
local bk={}
local bl
local bm={}
local bn={}
local bo
local bp=0
local bq=0

local function randomName(br)
local bs,bt=pcall(function()
return bd:GenerateGUID(false)
end)
if bs and type(bt)=="string"then
return br..bt:gsub("%-",""):sub(1,12)
end
return br..tostring(math.random(100000,999999))
end

local br=bc:FindFirstChild"Debris"or bc
for bs,bt in ipairs(br:GetChildren())do
if bt:IsA"Folder"and bt:GetAttribute"rat_hook_grenade_trajectory"then
bt:Destroy()
end
end

local bs=Instance.new"Folder"
bs.Name=randomName"gt_"
bs:SetAttribute("rat_hook_grenade_trajectory",true)
bs.Parent=br

local function createVisualPart(bt,bu,bv)
local bw=Instance.new"Part"
bw.Name=randomName(bt)
bw.Anchored=true
bw.CanCollide=false
bw.CanQuery=false
bw.CanTouch=false
bw.CastShadow=false
bw.Material=bu
bw.Shape=bv
bw.Transparency=1
bw.Size=Vector3.new(0.05,0.05,0.05)
bw.Parent=bs
return bw
end

local function createRailItem()
return{
Shell=createVisualPart("rs_",Enum.Material.Glass,Enum.PartType.Cylinder),
Core=createVisualPart("rc_",Enum.Material.Neon,Enum.PartType.Cylinder),
Adornment=nil,
ForceFieldMesh=nil,
}
end

local function createIndicator()
return{
Body=createVisualPart("ri_",Enum.Material.Neon,Enum.PartType.Ball),
Halo=createVisualPart("rh_",Enum.Material.ForceField,Enum.PartType.Ball),
}
end

local function createMarker()
local bt=Instance.new"Part"
bt.Name=randomName"m_"
bt.Anchored=true
bt.CanCollide=false
bt.CanQuery=false
bt.CanTouch=false
bt.CastShadow=false
bt.Material=Enum.Material.Neon
bt.Shape=Enum.PartType.Ball
bt.Transparency=1
bt.Parent=bs
return bt
end

local function newVisualPool()
return{
Rails={},
Bounces={},
Impact=createMarker(),
Indicator=createIndicator(),
}
end

local function destroyVisualPool(bt)
if not bt then return end
for bu,bv in ipairs(bt.Rails)do
if bv.Adornment then bv.Adornment:Destroy()end
if bv.ForceFieldMesh then bv.ForceFieldMesh:Destroy()end
if bv.Shell then bv.Shell:Destroy()end
if bv.Core then bv.Core:Destroy()end
end
for bu,bv in ipairs(bt.Bounces)do bv:Destroy()end
if bt.Impact then bt.Impact:Destroy()end
if bt.Indicator then
if bt.Indicator.Body then bt.Indicator.Body:Destroy()end
if bt.Indicator.Halo then bt.Indicator.Halo:Destroy()end
end
table.clear(bt.Rails)
table.clear(bt.Bounces)
end

local function hideVisualPool(bt)
if not bt then return end
for bu,bv in ipairs(bt.Rails)do
bv.Shell.Transparency=1
bv.Core.Transparency=1
if bv.Adornment then bv.Adornment.Visible=false end
end
for bu,bv in ipairs(bt.Bounces)do bv.Transparency=1 end
bt.Impact.Transparency=1
bt.Indicator.Body.Transparency=1
bt.Indicator.Halo.Transparency=1
end

local function ensureRail(bt,bu)
if not bt.Rails[bu]then bt.Rails[bu]=createRailItem()end
return bt.Rails[bu]
end

local function ensureMarker(bt,bu)
if not bt[bu]then bt[bu]=createMarker()end
return bt[bu]
end

local function segmentCframe(bt,bu)
local bv=bt:Lerp(bu,0.5)
return CFrame.lookAt(bv,bu)*CFrame.Angles(0,math.pi*0.5,0)
end

local function applyRailShellStyle(bt,bu,bv)
local bw=bt.Shell
if bg.RailMaterial=="BoxHandleAdornment"then
if bt.ForceFieldMesh then
bt.ForceFieldMesh:Destroy()
bt.ForceFieldMesh=nil
end

local bx=bt.Adornment
if not bx or not bx.Parent then
if bx then bx:Destroy()end
bx=Instance.new"BoxHandleAdornment"
bx.Name=randomName"ra_"
bx.Adornee=bw
bx.CFrame=CFrame.identity
bx.AlwaysOnTop=true
bx.ZIndex=10
bx.Parent=bw
bt.Adornment=bx
end

bx.Size=bw.Size
bx.Color3=bu
bx.Transparency=bv
bx.Visible=true
bw.Transparency=1
else
if bt.Adornment then
bt.Adornment:Destroy()
bt.Adornment=nil
end
bw.Material=resolveVisualMaterial(bg.RailMaterial,Enum.Material.Glass)
bw.Color=bu
bw.Transparency=bv

if bg.RailMaterial=="ForceField"and bg.RailForceFieldAnimation~="Off"then
local bx=bt.ForceFieldMesh
if not bx or not bx.Parent then
bx=Instance.new"SpecialMesh"
bx.Name="rat_hookGrenadeTrajectoryForceFieldMesh"
bx.MeshType=Enum.MeshType.Cylinder
bx.Scale=Vector3.new(1,1,1)
bx.Parent=bw
bt.ForceFieldMesh=bx
end
bx.TextureId=forcefieldAnimationTexture(bg.RailForceFieldAnimation)
elseif bt.ForceFieldMesh then
bt.ForceFieldMesh:Destroy()
bt.ForceFieldMesh=nil
end
end
end

local function placeRail(bt,bu,bv,bw,bx,by,bz)
local bA=(bv-bu).Magnitude
if bA<=0.001 then
bt.Shell.Transparency=1
bt.Core.Transparency=1
if bt.Adornment then bt.Adornment.Visible=false end
return
end

local bB=math.max(bw*2.8,0.09)
local bC=math.max(bw*0.82,0.025)
local bD=segmentCframe(bu,bv)

bt.Shell.CFrame=bD
bt.Shell.Size=Vector3.new(bA+bB*0.42,bB,bB)
applyRailShellStyle(
bt,
bx,
math.clamp(0.48+bz*0.48,0,0.94)
)

bt.Core.CFrame=bD
bt.Core.Size=Vector3.new(bA+bC*0.65,bC,bC)
bt.Core.Color=by
bt.Core.Transparency=math.clamp(bz*0.55,0,0.88)
end

local function placeIndicator(bt,bu,bv,bw,bx)
if bv.Magnitude<=0.001 then
bt.Body.Transparency=1
bt.Halo.Transparency=1
return
end

local by=CFrame.lookAt(bu,bu+bv)*CFrame.Angles(0,math.pi*0.5,0)
local bz=math.max(bw*2.1,0.18)
local bA=math.max(bw*5.2,0.42)

bt.Body.CFrame=by
bt.Body.Size=Vector3.new(bA,bz,bz)
bt.Body.Color=bx
bt.Body.Transparency=0.02

bt.Halo.CFrame=by
bt.Halo.Size=Vector3.new(bA*1.55,bz*1.8,bz*1.8)
bt.Halo.Color=bx
bt.Halo.Transparency=0.62
end

local function placeMarker(bt,bu,bv,bw,bx)
bt.CFrame=CFrame.new(bu)
bt.Size=Vector3.new(bv,bv,bv)
bt.Color=bw
bt.Transparency=bx
end

local function samplePath(bt,bu)
if#bt==0 then return{}end
if#bt==1 then return{bt[1]}end

local bv={bt[1]}
local bw=bu

for bx=1,#bt-1 do
local by=bt[bx]
local bz=bt[bx+1]
local bA=bz-by
local bB=bA.Magnitude
if bB>0.0001 then
local bC=bA/bB
local bD=by
local bE=bB
while bE>=bw do
bD+=bC*bw
table.insert(bv,bD)
bE-=bw
bw=bu
end
bw-=bE
end
end

local bx=bt[#bt]
if(bv[#bv]-bx).Magnitude>0.05 then
table.insert(bv,bx)
else
bv[#bv]=bx
end

if#bv>bg.MaxVisualPoints then
local by=table.create(bg.MaxVisualPoints)
for bz=1,bg.MaxVisualPoints do
local bA=math.floor(
1+((bz-1)/(bg.MaxVisualPoints-1))*(#bv-1)
)
by[bz]=bv[bA]
end
by[bg.MaxVisualPoints]=bx
return by
end
return bv
end

local function isHardCorner(bt,bu)
if bu<=1 or bu>=#bt then return false end
local bv=bt[bu]-bt[bu-1]
local bw=bt[bu+1]-bt[bu]
if bv.Magnitude<=0.001 or bw.Magnitude<=0.001 then return false end
return bv.Unit:Dot(bw.Unit)<0.72
end

local function catmullRom(bt,bu,bv,bw,bx)
local by=bx*bx
local bz=by*bx
return(
bu*2
+(bv-bt)*bx
+(bt*2-bu*5+bv*4-bw)*by
+(bw-bt+(bu-bv)*3)*bz
)*0.5
end

local function buildSplinePath(bt)
local bu=samplePath(bt,2.75)
if#bu<3 then return samplePath(bt,0.85)end

local bv=3
local bw=table.create((#bu-1)*bv+1)
for bx=1,#bu-1 do
local by=bu[math.max(bx-1,1)]
local bz=bu[bx]
local bA=bu[bx+1]
local bB=bu[math.min(bx+2,#bu)]
local bC=isHardCorner(bu,bx)or isHardCorner(bu,bx+1)

for bD=0,bv-1 do
local bE=bD/bv
local bF=bC
and bz:Lerp(bA,bE)
or catmullRom(by,bz,bA,bB,bE)
table.insert(bw,bF)
end
end
table.insert(bw,bu[#bu])
return samplePath(bw,0.85)
end

local function measurePath(bt)
local bu=0
for bv=1,#bt-1 do
bu+=(bt[bv+1]-bt[bv]).Magnitude
end
return bu
end

local function pointOnPath(bt,bu)
local bv=0
for bw=1,#bt-1 do
local bx=bt[bw]
local by=bt[bw+1]
local bz=by-bx
local bA=bz.Magnitude
if bA>0.001 and bv+bA>=bu then
local bB=math.clamp((bu-bv)/bA,0,1)
return bx:Lerp(by,bB),bz/bA
end
bv+=bA
end

local bw=bt[#bt]-bt[math.max(#bt-1,1)]
return bt[#bt],bw.Magnitude>0.001 and bw.Unit or Vector3.new(0,0,-1)
end

local function renderPath(bt,bu,bv)
if not bu then return end
if#bt<2 then
hideVisualPool(bu)
return
end

local bw=buildSplinePath(bt)
local bx=bv.ClipNearCamera and bc.CurrentCamera or nil
local by=bx and bx.CFrame.Position or nil
local bz=bv.StartColor
local bA=bv.EndColor or bz
local bB=bv.CoreColor or bz
local bC=bv.Width
local bD=bv.Transparency or 0.1

local bE=0
for bF=1,#bw-1 do
local bG=bw[bF]
local bH=bw[bF+1]
if not by
or(bG-by).Magnitude>bg.CameraClipDistance
or(bH-by).Magnitude>bg.CameraClipDistance then
bE+=1
local bI=(bF-0.5)/math.max(#bw-1,1)
local bJ=bD
if bv.FadeTail then
bJ=math.clamp(bD+((1-bI)*0.72),0,0.95)
end
placeRail(
ensureRail(bu,bE),
bG,
bH,
bC,
bz:Lerp(bA,bI),
bB,
bJ
)
end
end
for bF=bE+1,#bu.Rails do
bu.Rails[bF].Shell.Transparency=1
bu.Rails[bF].Core.Transparency=1
if bu.Rails[bF].Adornment then bu.Rails[bF].Adornment.Visible=false end
end

if bv.ShowIndicator then
local bF=measurePath(bw)
if bF>0.001 then
local bG=(os.clock()*bg.IndicatorSpeed)%bF
local bH,bI=pointOnPath(bw,bG)
if not by or(bH-by).Magnitude>bg.CameraClipDistance then
placeIndicator(bu.Indicator,bH,bI,bC,bv.IndicatorColor or bB)
else
bu.Indicator.Body.Transparency=1
bu.Indicator.Halo.Transparency=1
end
end
else
bu.Indicator.Body.Transparency=1
bu.Indicator.Halo.Transparency=1
end

local bF=bv.Bounces or{}
if bv.ShowBounces then
for bG,bH in ipairs(bF)do
placeMarker(
ensureMarker(bu.Bounces,bG),
bH,
math.max(bC*3.2,0.2),
bA,
0.05
)
end
for bG=#bF+1,#bu.Bounces do bu.Bounces[bG].Transparency=1 end
else
for bG,bH in ipairs(bu.Bounces)do bH.Transparency=1 end
end

if bv.ShowImpact then
local bG=1+(math.sin(os.clock()*5)*0.12)
placeMarker(
bu.Impact,
bt[#bt],
math.max(bC*5.5,0.38)*bG,
bA,
0.08
)
else
bu.Impact.Transparency=1
end
end

bl=newVisualPool()

local function getCharacter()
return al.Character
end

local function getHead(bt)
return bt and bt:FindFirstChild"Head"
end

local function getAimPoint()
local bt=bc.CurrentCamera
if aa.IsMobile and bt then
local bu=bt.ViewportSize
local bv,bw=pcall(function()
return bt:ViewportPointToRay(bu.X*0.5,bu.Y*0.5,0)
end)
if bv and bw and bw.Direction.Magnitude>0.001 then
local bx=bw.Direction.Unit
return bw.Origin+bx*1000,bx
end

local bx=bt.CFrame.LookVector
return bt.CFrame.Position+bx*1000,bx
end

local bu=rawget(_G,"GetMousePoint")
if type(bu)=="function"then
local bv,bw=pcall(bu)
if bv and typeof(bw)=="Vector3"then return bw end
end
if be and be.Hit then return be.Hit.Position end
return bt and(bt.CFrame.Position+bt.CFrame.LookVector*500)or Vector3.zero
end

local function isThrowableTool(bt)
if not bt or not bt:IsA"Tool"then return false end
local bu=bt:FindFirstChild"Handle"
local bv=bt:FindFirstChild"RightGrip"
local bw=(bu and bu:IsA"BasePart"and bu)
or(bv and bv:IsA"BasePart"and bv)
local bx=bt:FindFirstChild"Event"
local by=bt:FindFirstChild"PinPulled"
return bw~=nil
and bx~=nil
and bx:IsA"RemoteEvent"
and by~=nil
and by:IsA"BoolValue"
and bt:FindFirstChild"AnimsFolder"~=nil
end

local function getGripPart(bt)
local bu=bt:FindFirstChild"Handle"
if bu and bu:IsA"BasePart"then return bu end
local bv=bt:FindFirstChild"RightGrip"
if bv and bv:IsA"BasePart"then return bv end
end

local function findServerScript(bt)
for bu,bv in ipairs(bt:GetChildren())do
if bv:IsA"Script"and bv.Name:lower():find("server",1,true)then
return bv
end
end
end

local function getScriptSource(bt)
if not bt then return end
local bu,bv=pcall(function()return bt.Source end)
if bu and type(bv)=="string"and#bv>0 then return bv end
end

local function parseSettings(bt)
local bu={}
local bv=bt:find"local Settings%s*=%s*{"
if not bv then return bu end
local bw=bt:find("{",bv,true)
if not bw then return bu end

local bx=0
local by
for bz=bw,#bt do
local bA=bt:sub(bz,bz)
if bA=="{"then
bx+=1
elseif bA=="}"then
bx-=1
if bx==0 then
by=bz
break
end
end
end
if not by then return bu end

local bz=bt:sub(bw+1,by-1)
for bA,bB in bz:gmatch"([%a_][%w_]*)%s*=%s*([^;\n,]+)"do
local bC=bB:gsub("%-%-.*",""):gsub("%s+","")
local bD=tonumber(bC)
if bD then bu[bA]=bD end
end
return bu
end

local function evaluateExpression(bt,bu)
if not bt then return end
local bv=bt:gsub("Settings%.([%a_][%w_]*)",function(bv)
return bu[bv]and tostring(bu[bv])or"0"
end):gsub("%s+","")
if bv==""then return end
local bw=tonumber(bv)
if bw then return bw end
local bx,by,bz=bv:match"^(%-?[%d%.]+)([%+%-%*/])(%-?[%d%.]+)$"
bx=tonumber(bx)
bz=tonumber(bz)
if not(bx and bz and by)then return end
if by=="+"then return bx+bz end
if by=="-"then return bx-bz end
if by=="*"then return bx*bz end
if by=="/"and bz~=0 then return bx/bz end
end

local function analyzeToolProfile(bt)
local bu={
mode="fallback",
throwSpeed=bg.ThrowSpeed,
maxPredictTime=bg.PredictionTime,
throwFuse=bg.FuseTime,
pullFuse=nil,
minFlight=0,
stopSpeed=nil,
touchFuseDelay=nil,
explodeOnTouch=false,
}

local bv=getGripPart(bt)
local bw
local bx=false
local by=false
local bz=false
local bA=false

if bt:FindFirstChild"Lighter"then bu.explodeOnTouch=true end
if bv then
bx=bv:FindFirstChild"X"~=nil
by=bv:FindFirstChild"ClickDetector"~=nil
bz=bv:FindFirstChild"Bounce1"~=nil
bA=bv:FindFirstChild"Bounce"~=nil
if bv:FindFirstChild"ExtinguishS"
or bv:FindFirstChild"FireIdle"
or bv:FindFirstChild"Spark"
or bv:FindFirstChild"CanForce"then
bu.explodeOnTouch=true
end
local bB=bv:FindFirstChild"Throw"
if bB and bB:IsA"Sound"then
bw=tostring(bB.SoundId)
if bw:find("1657151608",1,true)then bu.explodeOnTouch=true end
end
end

local function applyStructuralFallback()
if bu.explodeOnTouch then
bu.mode="fixed_after_pull"
bu.pullFuse=bt:FindFirstChild"Lighter"and 5 or 7
bu.maxPredictTime=bt:FindFirstChild"Lighter"and 3.5 or 6.25
return
end
if bz then
bu.mode="fixed_after_throw"
if bx or by then
bu.throwFuse=2.5
else
bu.throwFuse=1.8+bg.ThrowDelaySafety
end
bu.maxPredictTime=bu.throwFuse
return
end
if bA then
if bw and bw:find("360521794",1,true)then
bu.mode="until_slow"
bu.minFlight=0.75
bu.stopSpeed=4
bu.maxPredictTime=4.8
else
bu.mode="fixed_after_throw"
bu.throwFuse=1.8+bg.ThrowDelaySafety
bu.maxPredictTime=bu.throwFuse
end
end
end

local bB=getScriptSource(findServerScript(bt))
if not bB then
applyStructuralFallback()
return bu
end

local bC=parseSettings(bB)
if bC.VELOCITY then bu.throwSpeed=bC.VELOCITY end
if bB:find("Explode(Handle.CFrame,true)",1,true)
or bB:find("Explode(Handle.CFrame,\"Water\")",1,true)
or bB:find("Explode(\"Water\")",1,true)then
bu.explodeOnTouch=true
end
if bB:find("delay(Settings.ExplodeTime - Settings.PullTime",1,true)and bC.ExplodeTime then
bu.mode="fixed_after_pull"
bu.pullFuse=bC.ExplodeTime
bu.maxPredictTime=math.max(0.2,bC.ExplodeTime)
return bu
end
if bB:find("function DoTimer()",1,true)and bC.ExplodeTime then
bu.mode="fixed_after_throw"
bu.throwFuse=bC.ExplodeTime
bu.maxPredictTime=math.max(0.2,bC.ExplodeTime)
return bu
end

local bD=bB:match"fastWait%(([^%)]+)%)%s*[\r\n]+%s*repeat%s+fastWait"
local bE=tonumber(bB:match"until%s+Handle%.Velocity%.Magnitude%s*<=%s*([%d%.]+)")
local bF=evaluateExpression(bD,bC)
if bE and bF then
bu.mode="until_slow"
bu.minFlight=math.max(0,bF)
bu.stopSpeed=bE
bu.maxPredictTime=bE<=3 and 5.1 or 4.6
return bu
end

local bG
local bH
for bI in bB:gmatch"delay%(([^,]+),%s*function%s*%("do
local bJ=evaluateExpression(bI,bC)
if bJ and bJ>0 then
bG=not bG and bJ or math.max(bG,bJ)
bH=not bH and bJ or math.min(bH,bJ)
end
end
if bG then
bu.mode="fixed_after_throw"
bu.throwFuse=bG+bg.ThrowDelaySafety
bu.maxPredictTime=math.max(0.2,bu.throwFuse)
if bH and bH<bG then bu.touchFuseDelay=bH end
else
applyStructuralFallback()
end
return bu
end

local function isFirstPerson(bt)
local bu=bc.CurrentCamera
return bu~=nil and bt~=nil and(bu.CFrame.Position-bt.Position).Magnitude<=1.1
end

local function getSimulationWindow(bt,bu)
local bv=bt.profile or{}
local bw=bv.mode=="fallback"
and bg.PredictionTime
or bv.maxPredictTime
or bg.PredictionTime
local bx=0
local by
local bz=bv.touchFuseDelay
local bA=bv.explodeOnTouch==true

if bv.mode=="fixed_after_throw"then
bw=math.max(0.05,bv.throwFuse or bg.FuseTime)
elseif bv.mode=="fixed_after_pull"then
local bB=bt.pinPulledAt and(bu-bt.pinPulledAt)or 0
bw=math.max(0.05,(bv.pullFuse or bg.FuseTime)-bB)
elseif bv.mode=="until_slow"then
bx=bv.minFlight or 0
by=bv.stopSpeed
end

if bt.timerValue and bt.timerValue>0 then
if bt.timerIsCountdown then
bw=math.min(bw,math.max(0.05,bt.timerValue))
elseif bv.mode=="fallback"then
bw=math.min(bw,bt.timerValue)
end
end
bw=math.min(bw,bg.PredictionTime)
return bw,bx,by,bz,bA
end

local function buildCastParams(bt)
local bu=RaycastParams.new()
bu.FilterType=Enum.RaycastFilterType.Exclude
bu.IgnoreWater=false
pcall(function()bu.RespectCanCollide=true end)

local bv=rawget(_G,"CG_NCC")
if type(bv)=="string"and bv~=""then
pcall(function()bu.CollisionGroup=bv end)
end

local bw={bs}
local bx=getCharacter()
if bx then table.insert(bw,bx)end
local by=bc:FindFirstChild"Characters"
if by then table.insert(bw,by)end
if bt then table.insert(bw,bt)end
bu.FilterDescendantsInstances=bw
return bu
end

local function castWithRadius(bt,bu,bv,bw)
local bx,by=pcall(function()
return bc:Spherecast(bt,bu,bv,bw)
end)
if bx then return by end
return bc:Raycast(bt,bv,bw)
end

local function pushPoint(bt,bu)
local bv=bt[#bt]
if not bv then
bt[1]=bu
elseif(bv-bu).Magnitude<=0.01 then
bt[#bt]=bu
else
table.insert(bt,bu)
end
end

local function simulateTrajectory(bt,bu,bv)
local bw=getCharacter()
local bx=getHead(bw)
if not bx then return{},{}end

local by=bx.Position
local bz,bA=getAimPoint()
local bB=bz-by
if not bA and bB.Magnitude<0.001 then return{},{}end
local bC=bA or bB.Unit
if bf.Active and bf.Direction then
bC=bf.Direction
end
local bD=by
if isFirstPerson(bx)then bD=by+bC*bg.FirstPersonOffset end

local bE=bu.handle
if not bE or not bE.Parent then return{},{}end
local bF=bE:FindFirstChild"HB"
local bG=bF and bF:IsA"BasePart"and bF or bE
local bH=math.max(bG.Size.X,bG.Size.Y,bG.Size.Z)*0.5
local bI=buildCastParams(bt)
local bJ=bu.profile or{}
local bL=bu.learnedSpeed or bJ.throwSpeed or bg.ThrowSpeed
local bM=Vector3.new(0,-bc.Gravity*bg.GravityScale,0)
local bN,bP,bQ,bR,bS=
getSimulationWindow(bu,bv)

local bT={bD}
local bU={}
local bV=by
local bW=bC*bL
local bX=0
local bY=0
local b_=bN

while bX<b_ and#bT<bg.MaxPoints do
local b0=math.min(bg.SimulationStep,b_-bX)
local b1=bW*b0+0.5*bM*b0*b0
local b2=castWithRadius(bV,bH,b1,bI)
if b2 and b2.Instance and b2.Instance~=bc.Terrain and not b2.Instance.CanCollide then
b2=nil
end

if b2 then
local b3=b1.Magnitude
local b4=b3>0.00001
and math.clamp((b2.Position-bV).Magnitude/b3,0,1)
or 1
local b5=b0*b4
local b6=b2.Position+b2.Normal*bH
pushPoint(bT,b6)
table.insert(bU,b6)

local b7=bW+bM*b5
local b8=b7:Dot(b2.Normal)
local b9=b2.Normal*b8
local ca=b7-b9

if b8<0 then
local cb=bu.surfaceFriction or 2
local cc=bu.surfaceElasticity or 0
local cd=math.abs(b2.Normal:Dot(Vector3.yAxis))
local ce=math.clamp(
1-cb*0.15,
bg.MinTangentDamping,
bg.MaxTangentDamping
)
local cf=math.clamp(
bg.MinRestitution+cc*0.85,
bg.MinRestitution,
bg.MaxRestitution
)
if cd>0.75 then
ce*=0.9
cf*=0.62
elseif cd<0.35 then
ce*=0.78
cf*=0.5
else
ce*=0.84
cf*=0.75
end
if b7.Magnitude<=bg.LowSpeedRestitutionCutoff then
cf*=bg.LowSpeedRestitutionMultiplier
end
bW=ca*ce-b9*cf
else
local cb=math.clamp(
1-(bu.surfaceFriction or 2)*0.15,
bg.MinTangentDamping,
bg.MaxTangentDamping
)
bW=b7*cb
end

bV=b6+b2.Normal*0.02
if bS then
b_=math.min(b_,bX+b5+0.02)
break
end
if bR then
b_=math.min(b_,bX+b5+bR)
end
bY+=1
if bY>=bg.MaxBounces then break end
else
bV+=b1
bW+=bM*b0
pushPoint(bT,bV)
end

bX+=b0
if bW.Magnitude<=bg.MinSpeed then break end
if bQ and bX>=bP and bW.Magnitude<=bQ then break end
end
return bT,bU
end

local function addTool(bt)
if bk[bt]or not isThrowableTool(bt)then return end
local bu=bt:FindFirstChild"PinPulled"
local bv=bu and bu:FindFirstChild"Timer"
local bw=getGripPart(bt)
local bx=bw and bw:FindFirstChild"HB"
local by=bx and bx:IsA"BasePart"and bx or bw
local bz=2
local bA=0

if by and by:IsA"BasePart"then
local bB=by.CustomPhysicalProperties
if bB then
bz=bB.Friction
bA=bB.Elasticity
end
end

local bB=bv and bv:IsA"NumberValue"and bv.Value or nil
local bC=analyzeToolProfile(bt)
bk[bt]={
tool=bt,
handle=bw,
pin=bu,
timerObject=bv,
timerValue=bB,
lastTimerValue=bB,
timerIsCountdown=false,
lastPin=bu and bu.Value or false,
pinPulledAt=bu and bu.Value and os.clock()or nil,
flightStarted=false,
profile=bC,
surfaceFriction=bz,
surfaceElasticity=bA,
learnedSpeed=bC and bC.throwSpeed or nil,
}
end

local function startFlight(bt)
local bu=bt.handle
if not bu or not bu:IsA"BasePart"or bn[bu]then return end
local bv={
part=bu,
points={},
pool=newVisualPool(),
lastSample=0,
startedAt=os.clock(),
}
bn[bu]=bv
table.insert(bm,bv)

local bw=bu.AssemblyLinearVelocity.Magnitude
if bw>40 then
local bx=bt.profile and bt.profile.throwSpeed or bg.ThrowSpeed
bt.learnedSpeed=math.clamp(bw,bx*0.85,bx*1.2)
end
end

local function cleanupFlight(bt)
local bu=bm[bt]
if not bu then return end
bn[bu.part]=nil
destroyVisualPool(bu.pool)
table.remove(bm,bt)
end

local function getEquippedThrowable()
local bt=getCharacter()
if not bt then return end
for bu,bv in ipairs(bt:GetChildren())do
if bv:IsA"Tool"and bk[bv]then return bv end
end
end

local function grenadeHelperKeyActive()
local bt=ae.MiscGrenadeHelperKey
if not bt or bt.Value=="None"then return true end
return bt:GetState()
end

local function grenadeHelperResolveVelocity(bt,bu,bv,bw)
local bx=bu-bt
local by=Vector3.new(bx.X,0,bx.Z)
local bz=by.Magnitude
if bz<=0.001 or bv<=0 or bw<=0 then return nil end

local bA=bv*bv
local bB=bA*bA
-bw*(bw*bz*bz+2*bx.Y*bA)
if bB<0 then return nil end

local bC=math.atan((bA+math.sqrt(bB))/(bw*bz))
return by.Unit*(bv*math.cos(bC))+Vector3.new(0,bv*math.sin(bC),0)
end

local function grenadeHelperFindTarget(bt,bu)
local bv
local bw=math.huge
local bx=math.rad(bf.FOV)/2

for by,bz in ipairs(af:GetPlayers())do
if bz==al or ao(bz)=="Friendly"then continue end
local bA=bz.Character
local bB=bA and bA:FindFirstChildOfClass"Humanoid"
local bC=bA and bA:FindFirstChild"HumanoidRootPart"
if not bC or not bB or bB.Health<=0 or bA:FindFirstChildOfClass"ForceField"then continue end

local bD=bC.Position-bt
if bD.Magnitude<=0.001 then continue end
local bE=math.acos(math.clamp(bu:Dot(bD.Unit),-1,1))
if bE<=bx and bE<bw then
bw=bE
bv=bz
end
end

return bv
end

local function grenadeHelperUpdate(bt)
bf.Active=bf.Enabled and not aa.MenuOpen and grenadeHelperKeyActive()
bf.Direction=nil
bf.Target=nil
if not bf.Active then return end

local bu=workspace.CurrentCamera or am
local bv=getCharacter()
local bw=getHead(bv)
local bx=getEquippedThrowable()
if not bu or not bw or not bx then return end

local by=bk[bx]
local bz=by and by.profile or nil
local bA=(by and by.learnedSpeed)or(bz and bz.throwSpeed)or bg.ThrowSpeed
local bB=grenadeHelperFindTarget(bw.Position,bu.CFrame.LookVector)
if not bB then return end

local bC=bB.Character and bB.Character:FindFirstChild"HumanoidRootPart"
if not bC then return end

local bD=bC.Position-Vector3.new(0,3.5,0)
if bf.AdjustMovement then
local bE=0
pcall(function()bE=ak.Network.ServerStatsItem["Data Ping"]:GetValue()/1000 end)
local bF=(bw.Position-bD).Magnitude/math.max(bA,1)+bE/2
local bG=bC.AssemblyLinearVelocity
bD+=Vector3.new(bG.X,0,bG.Z)*bF
end

local bE=grenadeHelperResolveVelocity(
bw.Position,
bD,
bA,
bc.Gravity*bg.GravityScale
)
if not bE or bE.Magnitude<=0.001 then return end

bf.Target=bB
bf.Direction=bE.Unit

if bf.AutomaticAim then
local bF=math.clamp((bf.Speed/10)*bt,0,1)
bu.CFrame=bu.CFrame:Lerp(
CFrame.lookAt(bu.CFrame.Position,bu.CFrame.Position+bf.Direction),
bF
)
end
end

local function scanTools()
local bt=al:FindFirstChildOfClass"Backpack"
if bt then
for bu,bv in ipairs(bt:GetChildren())do addTool(bv)end
end
local bu=getCharacter()
if bu then
for bv,bw in ipairs(bu:GetChildren())do addTool(bw)end
end
end

local function extractFlightPositions(bt)
local bu=table.create(#bt)
for bv,bw in ipairs(bt)do bu[bv]=bw.Position end
return bu
end

local function clearRuntimeVisuals()
hideVisualPool(bl)
for bt=#bm,1,-1 do cleanupFlight(bt)end
end

bj=function()
if bi then return end
bi=ah.RenderStepped:Connect(function(bt)
if not bh and not bf.Enabled then return end
local bu=os.clock()
grenadeHelperUpdate(bt)

if bu>=bq then
scanTools()
bq=bu+0.4
end

local bv=getCharacter()
for bw,bx in pairs(bk)do
local by=bx.pin
if by and by.Parent and by.Value~=bx.lastPin then
bx.lastPin=by.Value
if by.Value then
bx.pinPulledAt=bu
else
bx.pinPulledAt=nil
bx.flightStarted=false
bx.timerIsCountdown=false
if bx.timerObject and bx.timerObject:IsA"NumberValue"then
bx.lastTimerValue=bx.timerObject.Value
bx.timerValue=bx.timerObject.Value
end
end
end

if(not bx.timerObject or not bx.timerObject.Parent)and by and by.Parent then
local bz=by:FindFirstChild"Timer"
if bz and bz:IsA"NumberValue"then bx.timerObject=bz end
end

local bz=bx.timerObject
if bz and bz.Parent and bz:IsA"NumberValue"then
local bA=bz.Value
if bx.lastTimerValue and bA<bx.lastTimerValue-0.01 then
bx.timerIsCountdown=true
end
bx.timerValue=bA
bx.lastTimerValue=bA
else
bx.timerValue=nil
end

local bA=bx.handle
if bA and bA.Parent then
if bA:IsDescendantOf(bw)then
bx.flightStarted=false
elseif not bx.flightStarted
and bA:IsDescendantOf(bc)
and(not bv or not bA:IsDescendantOf(bv))
and bA.AssemblyLinearVelocity.Magnitude>bg.FlightStartSpeed then
bx.flightStarted=true
startFlight(bx)
if bo==bw then
bo=nil
hideVisualPool(bl)
end
end
end

if not bw:IsDescendantOf(game)
and(not bA or not bA:IsDescendantOf(bc))then
if bo==bw then bo=nil end
bk[bw]=nil
end
end

local bw=getEquippedThrowable()
if bw~=bo then
bo=bw
bp=0
end

local bx=bh or(bf.Active and bf.Direction~=nil)
if bx and bo and bu-bp>=bg.PreviewInterval then
local by=bk[bo]
if by then
local bz,bA=simulateTrajectory(bo,by,bu)
renderPath(bz,bl,{
StartColor=bg.PreviewColor,
EndColor=bg.ImpactColor,
CoreColor=bg.CoreColor,
IndicatorColor=bg.IndicatorColor,
Width=bg.Thickness,
Transparency=0.08,
ClipNearCamera=true,
ShowIndicator=bg.ShowIndicator,
ShowImpact=bg.ShowImpact,
ShowBounces=bg.ShowBounces,
Bounces=bA,
})
end
bp=bu
elseif not bx or not bo then
hideVisualPool(bl)
end

for by=#bm,1,-1 do
local bz=bm[by]
local bA=bz.part
if not bA
or not bA.Parent
or not bA:IsDescendantOf(bc)
or bu-bz.startedAt>bg.MaxLiveTime then
cleanupFlight(by)
else
if bu-bz.lastSample>=bg.LiveSampleStep then
bz.lastSample=bu
table.insert(bz.points,{Position=bA.Position,Time=bu})
end
while#bz.points>0 and bu-bz.points[1].Time>bg.LiveLifetime do
table.remove(bz.points,1)
end

if#bz.points<=1
and bA.AssemblyLinearVelocity.Magnitude<1.2
and bu-bz.startedAt>0.25 then
cleanupFlight(by)
elseif bg.ShowLiveTrail then
renderPath(extractFlightPositions(bz.points),bz.pool,{
StartColor=bg.LiveColor,
EndColor=bg.LiveColor,
CoreColor=bg.LiveColor,
Width=bg.Thickness,
Transparency=0.05,
FadeTail=true,
ShowIndicator=false,
ShowImpact=false,
ShowBounces=false,
})
else
hideVisualPool(bz.pool)
end
end
end
end)
aa:GiveSignal(bi)
end

local bt=bb:AddToggle('GrenadeTrajectoryEnabled',{
Text="Enabled",
Default=false,
Callback=function(bt)
bh=bt
if bt then
bj()
bq=0
else
if not bf.Enabled then
bo=nil
clearRuntimeVisuals()
end
end
end,
})

bt:AddColorPicker('GrenadeTrajectoryPreviewColor',{
Default=bg.PreviewColor,
Title="Trajectory color",
Callback=function(bu)
bg.PreviewColor=bu
end,
})

bb:AddLabel"Core color":AddColorPicker('GrenadeTrajectoryCoreColor',{
Default=bg.CoreColor,
Title="Inner path color",
Callback=function(bu)
bg.CoreColor=bu
end,
})

bb:AddLabel"Impact color":AddColorPicker('GrenadeTrajectoryImpactColor',{
Default=bg.ImpactColor,
Title="Impact color",
Callback=function(bu)
bg.ImpactColor=bu
end,
})

local bu=bb:AddToggle('GrenadeTrajectoryIndicator',{
Text="Path Indicator",
Default=true,
Callback=function(bu)
bg.ShowIndicator=bu
end,
})

bu:AddColorPicker('GrenadeTrajectoryIndicatorColor',{
Default=bg.IndicatorColor,
Title="Indicator color",
Callback=function(bv)
bg.IndicatorColor=bv
end,
})

local bv=bb:AddToggle('GrenadeTrajectoryLiveTrail',{
Text="Live Trail",
Default=true,
Callback=function(bv)
bg.ShowLiveTrail=bv
end,
})

bv:AddColorPicker('GrenadeTrajectoryLiveColor',{
Default=bg.LiveColor,
Title="Live trail color",
Callback=function(bw)
bg.LiveColor=bw
end,
})

bb:AddToggle('GrenadeTrajectoryImpactMarker',{
Text="Impact Marker",
Default=true,
Callback=function(bw)
bg.ShowImpact=bw
end,
})

bb:AddToggle('GrenadeTrajectoryBouncePoints',{
Text="Bounce Points",
Default=true,
Callback=function(bw)
bg.ShowBounces=bw
end,
})

bb:AddSlider('GrenadeTrajectoryThickness',{
Text="Rail Thickness",
Min=0.04,
Max=0.5,
Default=bg.Thickness,
Rounding=2,
Callback=function(bw)
bg.Thickness=bw
end,
})

bb:AddDropdown('GrenadeTrajectoryMaterial',{
Text="Rail Material",
Values={"Glass","ForceField","Neon","SmoothPlastic","Plastic","Metal","Foil","Custom","Reflective","BoxHandleAdornment"},
Default=bg.RailMaterial,
Multi=false,
Callback=function(bw)
bg.RailMaterial=bw
end,
})

bb:AddDropdown('GrenadeTrajectoryForceFieldAnimation',{
Text="ForceField Animation",
Values=at,
Default="Off",
Multi=false,
Callback=function(bw)
bg.RailForceFieldAnimation=bw
end,
})

bb:AddSlider('GrenadeTrajectoryIndicatorSpeed',{
Text="Indicator Speed",
Min=5,
Max=100,
Default=bg.IndicatorSpeed,
Rounding=0,
Suffix="st/s",
Callback=function(bw)
bg.IndicatorSpeed=bw
end,
})

bb:AddSlider('GrenadeTrajectoryPredictTime',{
Text="Prediction Time",
Min=1,
Max=8,
Default=bg.PredictionTime,
Rounding=0,
Suffix="s",
Callback=function(bw)
bg.PredictionTime=bw
end,
})

local bw=aK:AddCenterGroupbox"Grenade Helper"
local bx=bw:AddToggle('MiscGrenadeHelperEnabled',{
Text="Enabled",
Default=false,
Callback=function(bx)
bf.Enabled=bx
bf.Active=false
bf.Direction=nil
bf.Target=nil
if bx then
bj()
bq=0
elseif not bh then
bo=nil
clearRuntimeVisuals()
end
end,
})

bx:AddKeyPicker('MiscGrenadeHelperKey',{
Default='None',
Mode='Hold',
Text='Grenade Helper',
})

bw:AddSlider('MiscGrenadeHelperFov',{
Text="Maximum FOV",
Min=0,
Max=15,
Default=10,
Rounding=1,
Suffix="°",
Callback=function(by)bf.FOV=by end,
})

bw:AddToggle('MiscGrenadeHelperAutomaticAim',{
Text="Automatic Aim",
Default=false,
Callback=function(by)bf.AutomaticAim=by end,
})

bw:AddSlider('MiscGrenadeHelperSpeed',{
Text="Speed",
Min=1,
Max=100,
Default=25,
Rounding=0,
Suffix="%",
Callback=function(by)bf.Speed=by end,
})

bw:AddToggle('MiscGrenadeHelperMovement',{
Text="Adjust For Target Movement",
Default=false,
Callback=function(by)bf.AdjustMovement=by end,
})


aa.ScreenGui.Destroying:Connect(function()
bh=false
if bs then bs:Destroy()end
end)
end)()

local bc={
Enabled=false,
Connection=nil,
Range=7,
}

local function finishAuraHasMarkedEnemies()
if not(an and an.Players)then return false end
for bd,be in pairs(an.Players)do
if be.Priority and be.Priority.Text=="Enemy"then
return true
end
end
return false
end

local function finishAuraIsValidTarget(bd,be)
local bf=ao(bd)
if be then
return bf=="Enemy"
end
return bf~="Friendly"
end

local function finishAuraEnable()
if bc.Enabled then return end
bc.Enabled=true

bc.Connection=ah.RenderStepped:Connect(function()
if not bc.Enabled then return end

local bd=al.Character
local be=bd and bd:FindFirstChild"HumanoidRootPart"
local bf=bd and bd:FindFirstChildOfClass"Tool"
if not(be and bf)then return end

local bg=ag:FindFirstChild"Events"
local bh=bg and bg:FindFirstChild"XMHH.2"
local bi=bg and bg:FindFirstChild"XMHH2.2"
if not(bh and bi)then return end

local bj=finishAuraHasMarkedEnemies()

for bk,bl in ipairs(af:GetPlayers())do
if bl~=al and finishAuraIsValidTarget(bl,bj)then
local bm=bl.Character
local bn=bm and bm:FindFirstChild"HumanoidRootPart"
local bo=bm and bm:FindFirstChild"Head"
local bp=bm and bm:FindFirstChildOfClass"Humanoid"
local bq=ag:FindFirstChild"CharStats"
local br=bq and bq:FindFirstChild(bl.Name)
local bs=br and br:FindFirstChild"Downed"

if bn and bo and bp and bs
and(be.Position-bn.Position).Magnitude<=bc.Range
and bp.Health>0
and bs.Value==true
then
local bt=bh:InvokeServer(
LPH_ENCSTR"\240\159\141\158",tick(),bf,"EXECQX"
)
task.wait(0.25)
bi:FireServer(
LPH_ENCSTR"\240\159\141\158",tick(),bf,"2389ZFX34",bt,false,
bd:FindFirstChild"Right Leg",bo,bm,
bo.Position,bo.Position
)
end
end
end
end)
end

local function finishAuraDisable()
if not bc.Enabled then return end
bc.Enabled=false

if bc.Connection then
bc.Connection:Disconnect()
bc.Connection=nil
end
end

a9:AddToggle('MiscFinishAura',{
Text="Finish Aura",
Default=false,
Warn=true,
Callback=function(bd)
if bd then finishAuraEnable()else finishAuraDisable()end
end,
})

local bd={
Enabled=false,
Connection=nil,
Toggle=nil,
Range=20,
Cooldown=0.35,
MinHealth=15,
Busy=false,
LastSwing=0,
}

bd.PickTarget=function(be,bf)
local bg,bh

for bi,bj in ipairs(af:GetPlayers())do
if bj~=al and finishAuraIsValidTarget(bj,bf)then
local bk=bj.Character
local bl=bk and bk:FindFirstChild"HumanoidRootPart"
local bm=bk and bk:FindFirstChild"Head"
local bn=bk and bk:FindFirstChildOfClass"Humanoid"

if bl and bm and bn
and bn.Health>bd.MinHealth
and not bk:FindFirstChildOfClass"ForceField"
then
local bo=(be.Position-bl.Position).Magnitude
if bo<=bd.Range and(not bh or bo<bh)then
bg,bh=bk,bo
end
end
end
end

return bg
end

bd.Swing=function(be)
local bf=al.Character
local bg=bf and bf:FindFirstChild"HumanoidRootPart"
local bh=bf and bf:FindFirstChildOfClass"Tool"
local bi=be:FindFirstChild"Head"
if not(bg and bh and bi)then return end

local bj=ag:FindFirstChild"Events"
local bk=bj and bj:FindFirstChild"XMHH.2"
local bl=bj and bj:FindFirstChild"XMHH2.2"
if not(bk and bl)then return end

local bm=bk:InvokeServer("\240\159\141\158",tick(),bh,"43TRFWX","Normal",tick(),true)
task.wait(0.3)

if not bd.Enabled then return end

bf=al.Character
bg=bf and bf:FindFirstChild"HumanoidRootPart"
bh=bf and bf:FindFirstChildOfClass"Tool"
if not(bg and bh)then return end
if not(be.Parent and bi.Parent)then return end

local bn=bh:FindFirstChild"WeaponHandle"
or bh:FindFirstChild"Handle"
or bf:FindFirstChild"Right Arm"
if not bn then return end

bl:FireServer("\240\159\141\158",tick(),bh,"2389ZFX34",bm,false,bn,bi,be,bg.Position,bi.Position)
end

bd.Disable=function()
if not bd.Enabled then return end
bd.Enabled=false
bd.Busy=false

if bd.Connection then
bd.Connection:Disconnect()
bd.Connection=nil
end
end

bd.Enable=function()
if bd.Enabled then return end
bd.Enabled=true

bd.Connection=ah.RenderStepped:Connect(function()
if not bd.Enabled or bd.Busy then return end

local be=os.clock()
if be-bd.LastSwing<bd.Cooldown then return end

local bf=al.Character
local bg=bf and bf:FindFirstChild"HumanoidRootPart"
local bh=bf and bf:FindFirstChildOfClass"Tool"
if not(bg and bh)then return end

local bi=bd.PickTarget(bg,finishAuraHasMarkedEnemies())
if not bi then return end

bd.LastSwing=be
bd.Busy=true

task.spawn(function()
pcall(bd.Swing,bi)
bd.Busy=false
end)
end)
end

aa:OnUnload(function()
bd.Disable()
end)

bd.Toggle=a9:AddToggle('MiscMeleeAura',{
Text="Melee Aura",
Default=false,
Warn=true,
Tooltip="Swings the equipped melee at the nearest valid target in range.",
Callback=function(be)
if be then bd.Enable()else bd.Disable()end
end,
})

bd.Toggle:AddKeyPicker('MiscMeleeAuraKey',{
Default='None',
Mode="Toggle",
Text="Melee Aura",
Callback=function(be)
bd.Toggle:SetValue(be)
end,
})

a9:AddSlider('MiscMeleeAuraRange',{
Text="Aura Range",
Min=5,
Max=40,
Default=20,
Rounding=0,
Suffix=" st",
Callback=function(be)
bd.Range=be
end,
})

a9:AddSlider('MiscMeleeAuraCooldown',{
Text="Aura Delay",
Min=0.30,
Max=2.00,
Default=0.35,
Rounding=2,
FixedDecimals=true,
Suffix=" s",
Tooltip="Minimum gap between swings.",
Callback=function(be)
bd.Cooldown=be
end,
})

a9:AddSlider('MiscMeleeAuraMinHealth',{
Text="Aura Min HP",
Min=0,
Max=100,
Default=15,
Rounding=0,
Tooltip="Ignores targets at or below this health, so the aura does not waste swings on someone already going down.",
Callback=function(be)
bd.MinHealth=be
end,
})


local be={
Enabled=false,
Hitbox="Head",
Hooked=setmetatable({},{__mode="k"}),
Conns={},
}

be.Hook=function(bf)
if be.Hooked[bf]then return end
if type(getconnections)~="function"or type(getupvalues)~="function"
or type(hookfunction)~="function"then
return
end

local bg=pcall(function()
for bg,bh in ipairs(getconnections(bf.Activated))do
local bi=bh.Function
if bi and(type(islclosure)~="function"or islclosure(bi))then
local bj=getupvalues(bi)[1]
local bk=typeof(bj)=="userdata"and bj.HZ45598425 or nil
if bk then
be.Hooked[bf]=true

local bl
bl=hookfunction(bk,function(bm,bn,...)
if be.Enabled and bn then
local bo=bn:FindFirstChild(be.Hitbox)
if bo then bm=bo end
end
return bl(bm,bn,...)
end)
return
end
end
end
end)

return bg
end

be.Scan=function()
local bf=al.Character
if not bf then return end

for bg,bh in ipairs(bf:GetChildren())do
if bh:IsA"Tool"then be.Hook(bh)end
end
if al:FindFirstChild"Backpack"then
for bg,bh in ipairs(al.Backpack:GetChildren())do
if bh:IsA"Tool"then be.Hook(bh)end
end
end
end

be.Stop=function()
for bf,bg in ipairs(be.Conns)do
pcall(function()bg:Disconnect()end)
end
table.clear(be.Conns)
end

a9:AddToggle('MiscMeleeSpoof',{
Text="Melee Silent",
Default=false,
Warn=true,
Tooltip="Registers melee hits on the chosen hitbox instead of the part you actually hit.",
Callback=function(bf)
be.Enabled=bf
be.Stop()
if not bf then return end

be.Scan()

local bg=al.Character
if bg then
be.Conns[#be.Conns+1]=bg.ChildAdded:Connect(function(bh)
if bh:IsA"Tool"then be.Hook(bh)end
end)
end
be.Conns[#be.Conns+1]=al.CharacterAdded:Connect(function()
task.wait(1)
if be.Enabled then be.Scan()end
end)
end,
})

a9:AddDropdown('MiscMeleeSpoofHitbox',{
Text="Melee Hitbox",
Values={"Head","Torso","Right Arm","Left Arm","Right Leg","Left Leg"},
Default="Head",
Multi=false,
Callback=function(bf)be.Hitbox=bf end,
})

aa:OnUnload(function()
be.Enabled=false
be.Stop()
end)


local bf={
Enabled=false,
FOV=15,
OldNamecall=nil,
HitParts={Head=true},
PartGroups={
Head={"Head"},
Body={"Torso","UpperTorso","LowerTorso"},
Arms={"Right Arm","Left Arm","RightUpperArm","LeftUpperArm","RightLowerArm","LeftLowerArm"},
Legs={"Right Leg","Left Leg","RightUpperLeg","LeftUpperLeg","RightLowerLeg","LeftLowerLeg"},
},
}

bf.GetParts=function()
local bg={}
for bh,bi in pairs(bf.HitParts)do
if bi then
for bj,bk in ipairs(bf.PartGroups[bh]or{})do
bg[#bg+1]=bk
end
end
end
return bg
end

bf.Install=function()
if bf.OldNamecall then return end
if not hookmetamethod or not getnamecallmethod then return end

getrawmetatable(game)
local bg
bg=hookmetamethod(game,"__namecall",function(bh,...)
if not bf.Enabled then return bg(bh,...)end

local bi=getnamecallmethod()
if bi~="Raycast"then return bg(bh,...)end


local bj=getcallingscript and getcallingscript()
if not bj or bj.Name~="Client"then return bg(bh,...)end

local bk={...}
local bl=bk[1]
if typeof(bl)~="Vector3"then return bg(bh,...)end

local bm=workspace.CurrentCamera
if not bm then return bg(bh,...)end

local bn=bm.CFrame
local bo=bn.Position
local bp=bn.LookVector
local bq=math.cos(math.rad(bf.FOV))

local br=bf.GetParts()
if#br==0 then return bg(bh,...)end

local bs=-1
local bt

for bu,bv in ipairs(game:GetService"Players":GetPlayers())do
if bv==al then continue end
local bw=bv.Character
if not bw then continue end
local bx=bw:FindFirstChildOfClass"Humanoid"
if not bx or bx.Health<=0 then continue end
if bw:FindFirstChildOfClass"ForceField"then continue end
if ao and ao(bv)=="Friendly"then continue end

for by,bz in ipairs(br)do
local bA=bw:FindFirstChild(bz)
if not bA then continue end

local bB=bA.Position-bo
local bC=bB.Magnitude
if bC>30 then continue end

local bD=bp:Dot(bB/bC)
if bD<bq then continue end

if bD>bs then
bs=bD
bt=bA.Position
end
end
end

if bt then
bk[2]=(bt-bl).Unit*1000
return bg(bh,table.unpack(bk))
end

return bg(bh,...)
end)

bf.OldNamecall=bg
end

bf.Uninstall=function()
if not bf.OldNamecall then return end
if not hookmetamethod then return end
pcall(function()
hookmetamethod(game,"__namecall",bf.OldNamecall)
end)
bf.OldNamecall=nil
end

a9:AddToggle('MiscMeleeSilent',{
Text="Melee Silent Aim",
Default=false,
Warn=true,
Tooltip="Redirects melee hit raycasts toward the nearest target in FOV. Requires hookmetamethod.",
Callback=function(bg)
bf.Enabled=bg
if bg then
bf.Install()
else
bf.Uninstall()
end
end,
})

a9:AddSlider('MiscMeleeSilentFOV',{
Text="Melee Silent FOV",
Min=1,
Max=180,
Default=15,
Rounding=0,
Suffix="°",
Callback=function(bg)bf.FOV=bg end,
})

a9:AddDropdown('MiscMeleeSilentPoints',{
Text="Hitscan Points",
Values={"Head","Body","Arms","Legs"},
Default={"Head"},
Multi=true,
Tooltip="Which body parts to aim at. Head only is most reliable.",
Callback=function(bg)
table.clear(bf.HitParts)
if type(bg)=="table"then
for bh,bi in pairs(bg)do bf.HitParts[bi]=true end
else
bf.HitParts[bg]=true
end
end,
})

aa:OnUnload(function()
bf.Enabled=false
bf.Uninstall()
end)

local bg=false

do
local bh=game:GetService"ReplicatedStorage"
local bi,bj=pcall(function()
return bh
:WaitForChild("Storage",10)
:WaitForChild("FrameworkStuff",10)
end)
if bi and bj then
local bk,bl=pcall(require,bj:WaitForChild("BBOV",10))
if bk and type(bl)=="table"and type(bl.Movement)=="function"then
local bm
bm=hookfunction(bl.Movement,function(...)
if bg then
return CFrame.new()
end
return bm(...)
end)
end
end
end

a9:AddToggle('MiscNoCameraBobbing',{
Text="No Camera Bobbing",
Default=false,
Callback=function(bh)
bg=bh==true
end,
})

aa.ScreenGui.Destroying:Connect(function()
bg=false
end)


local bh={
Enabled=false,
Root=nil,
Connection=nil,
DiscoveryConnection=nil,
Originals=setmetatable({},{__mode="k"}),
}

local bi={
BarbedWire=true,
Spike=true,
}

local bj={
["BarbedWire#"]="BarbedWire",
["Spike#"]="Spike",
}

local function getNoWireDamageRoot()
local bk=workspace:FindFirstChild"Filter"
local bl=bk and bk:FindFirstChild"Parts"
local bm=bl and bl:FindFirstChild"F_Parts"
return bm and bm:FindFirstChild"FBJ943"
end

local function protectNoWireDamageInstance(bk)
local bl=bi[bk.Name]and bk.Name
or bj[bk.Name]
if not bl then return end

bh.Originals[bk]=bl
if bk.Name==bl then
bk.Name=bl.."#"
end
end

local function scanNoWireDamageRoot(bk)
for bl,bm in ipairs(bk:GetDescendants())do
protectNoWireDamageInstance(bm)
end
end

local function disableNoWireDamage()
bh.Enabled=false

if bh.Connection then
bh.Connection:Disconnect()
bh.Connection=nil
end

if bh.DiscoveryConnection then
bh.DiscoveryConnection:Disconnect()
bh.DiscoveryConnection=nil
end

for bk,bl in pairs(bh.Originals)do
if bk.Parent then
bk.Name=bl
end
bh.Originals[bk]=nil
end

bh.Root=nil
end

local function attachNoWireDamageRoot(bk)
bh.Root=bk
scanNoWireDamageRoot(bk)

if bh.DiscoveryConnection then
bh.DiscoveryConnection:Disconnect()
bh.DiscoveryConnection=nil
end

bh.Connection=bk.DescendantAdded:Connect(function(bl)
if bh.Enabled then
protectNoWireDamageInstance(bl)
end
end)
end

local function enableNoWireDamage()
disableNoWireDamage()
bh.Enabled=true

local bk=getNoWireDamageRoot()
if bk then
attachNoWireDamageRoot(bk)
return
end

bh.DiscoveryConnection=workspace.DescendantAdded:Connect(function()
if not bh.Enabled then return end

local bl=getNoWireDamageRoot()
if bl then
attachNoWireDamageRoot(bl)
end
end)
end

a9:AddToggle('MiscNoWireDamage',{
Text="No Wire Damage",
Default=false,
Warn=true,
Callback=function(bk)
if bk then
enableNoWireDamage()
else
disableNoWireDamage()
end
end,
})

aa:OnUnload(disableNoWireDamage)


local function removeNoFallDamageFf()
if aq.NoFallDamageFF then
pcall(function()aq.NoFallDamageFF:Destroy()end)
aq.NoFallDamageFF=nil
end
end

local function applyNoFallDamageFf(bk)
removeNoFallDamageFf()
if not bk then return end

local bl=Instance.new"ForceField"
bl.Visible=false
bl.Parent=bk
aq.NoFallDamageFF=bl
end

local bk

local function stopNoFallDamageForcefield()
if bk then
bk:Disconnect()
bk=nil
end
if aq.NoFallDamageCharConn then
aq.NoFallDamageCharConn:Disconnect()
aq.NoFallDamageCharConn=nil
end
removeNoFallDamageFf()
end

local function startNoFallDamageForcefield()
stopNoFallDamageForcefield()
if not(aq.NoFallDamage and aq.NoFallDamageMethod=="ForceField")then return end

applyNoFallDamageFf(al.Character)
aq.NoFallDamageCharConn=al.CharacterAdded:Connect(function(bl)
if aq.NoFallDamage and aq.NoFallDamageMethod=="ForceField"then
applyNoFallDamageFf(bl)
end
end)

bk=ah.Heartbeat:Connect(function()
if not(aq.NoFallDamage and aq.NoFallDamageMethod=="ForceField")then return end

local bl=al.Character
if not bl then return end

local bm=bl:FindFirstChildOfClass"ForceField"
if not bm or bm~=aq.NoFallDamageFF then
applyNoFallDamageFf(bl)
end
end)
end

local bl
local function installNoFallDamageHook()
if bl then return end

local bm=ag:FindFirstChild"Events"
local bn=bm and bm:FindFirstChild"__RZDONL"
if not bn then return end

bl=hookmetamethod(game,"__namecall",LPH_NO_VIRTUALIZE(function(bo,...)
if getnamecallmethod()=="FireServer"and bo==bn then
local bp={...}
if aq.NoFallDamage and aq.NoFallDamageMethod=="Block Remote"
and(bp[1]=="FlllD"or bp[1]=="FllH")then
return
end
end
return bl(bo,...)
end))
end

a9:AddToggle('MiscNoFallDamage',{
Text="No Fall Damage",
Default=false,
Callback=function(bm)
aq.NoFallDamage=bm
if not bm then
stopNoFallDamageForcefield()
return
end

if aq.NoFallDamageMethod=="ForceField"then
startNoFallDamageForcefield()
else
stopNoFallDamageForcefield()
installNoFallDamageHook()
end
end,
})

a9:AddDropdown('MiscNoFallDamageMethod',{
Text="Method",
Values={"Block Remote","ForceField"},
Default="Block Remote",
Multi=false,
Callback=function(bm)
aq.NoFallDamageMethod=bm
if not aq.NoFallDamage then return end

if bm=="ForceField"then
startNoFallDamageForcefield()
else
stopNoFallDamageForcefield()
installNoFallDamageHook()
end
end,
})

aa:OnUnload(stopNoFallDamageForcefield)

local bm=aK:AddRightGroupbox"Movement"

local bn={
TPWalkOn=false,
TPWalkSpeed=16,
TPWalkConn=nil,

SpeedOn=false,
SpeedMethod="CFrame",
SpeedValue=16,
SpeedConn=nil,
}

local function getSpeedMoveVector()
local bo=am.CFrame
local bp=Vector3.new(bo.LookVector.X,0,bo.LookVector.Z)
if bp.Magnitude==0 then bp=Vector3.new(0,0,-1)end
bp=bp.Unit
local bq=Vector3.new(bo.RightVector.X,0,bo.RightVector.Z).Unit

local br=Vector3.new()
if aj:IsKeyDown(Enum.KeyCode.W)then br+=bp end
if aj:IsKeyDown(Enum.KeyCode.S)then br-=bp end
if aj:IsKeyDown(Enum.KeyCode.D)then br+=bq end
if aj:IsKeyDown(Enum.KeyCode.A)then br-=bq end

return br
end

bm:AddToggle('MiscTPWalk',{
Text="Teleport Walk",
Default=false,
Warn=true,
Callback=function(bo)
bn.TPWalkOn=bo

if bn.TPWalkConn then
bn.TPWalkConn:Disconnect()
bn.TPWalkConn=nil
end

if bo then
bn.TPWalkConn=ah.RenderStepped:Connect(function(bp)
local bq=al.Character
local br=bq and bq:FindFirstChild"HumanoidRootPart"
local bs=bq and bq:FindFirstChildOfClass"Humanoid"
if not(br and bs)then return end

local bt=bs.MoveDirection
if bt.Magnitude>0 then
br.CFrame=br.CFrame+(bt.Unit*bn.TPWalkSpeed*bp)
end
end)
end
end,
})

bm:AddSlider('MiscTPWalkSpeed',{
Text="Teleport Walk Speed",
Min=1,
Max=200,
Default=16,
Rounding=0,
Suffix="st/s",
Callback=function(bo)bn.TPWalkSpeed=bo end,
})

bm:AddToggle('MiscSpeed',{
Text="Speed",
Default=false,
Callback=function(bo)
bn.SpeedOn=bo

if bn.SpeedConn then
bn.SpeedConn:Disconnect()
bn.SpeedConn=nil
end

if bo then
bn.SpeedConn=ah.RenderStepped:Connect(function(bp)
local bq=al.Character
local br=bq and bq:FindFirstChild"HumanoidRootPart"
if not br then return end

local bs=getSpeedMoveVector()
local bt=bs.Magnitude>0
if bt then bs=bs.Unit end

if bn.SpeedMethod=="Velocity"then
local bu=bs*bn.SpeedValue
local bv=br.AssemblyLinearVelocity
br.AssemblyLinearVelocity=Vector3.new(bu.X,bv.Y,bu.Z)
elseif bt then
br.CFrame=br.CFrame+(bs*bn.SpeedValue*bp)
end
end)
end
end,
})

bm:AddDropdown('MiscSpeedMethod',{
Text="Method",
Values={"CFrame","Velocity"},
Default="CFrame",
Multi=false,
Callback=function(bo)bn.SpeedMethod=bo end,
})

bm:AddSlider('MiscSpeedValue',{
Text="Speed Value",
Min=1,
Max=200,
Default=16,
Rounding=0,
Suffix="st/s",
Callback=function(bo)bn.SpeedValue=bo end,
})

local bo={On=false,Conn=nil,Speed=50,Mode="Normal"}

local function fly(bp)
local bq=ag:FindFirstChild"Events"
local br=bq and bq:FindFirstChild"__RZDONL"

if bo.Conn then
bo.Conn:Disconnect()
bo.Conn=nil
end

if bo.On then
local function onStep()
if not bo.On or not bp or not bp.Parent then
if bo.Conn then
bo.Conn:Disconnect()
bo.Conn=nil
end
return
end

local bs=workspace.CurrentCamera or am
local bt=Vector3.new(0,0,0)
if aa.IsMobile then
bt=bs.CFrame.LookVector*bo.Speed
else
if aj:IsKeyDown(Enum.KeyCode.W)then
bt=bt+(bs.CFrame.LookVector*bo.Speed)
end
if aj:IsKeyDown(Enum.KeyCode.S)then
bt=bt-(bs.CFrame.LookVector*bo.Speed)
end
if aj:IsKeyDown(Enum.KeyCode.A)then
bt=bt-(bs.CFrame.RightVector*bo.Speed)
end
if aj:IsKeyDown(Enum.KeyCode.D)then
bt=bt+(bs.CFrame.RightVector*bo.Speed)
end
end

bp.AssemblyLinearVelocity=bt

if bo.Mode=="Ragdoll"and br then
br:FireServer("__---r",Vector3.new(0,0,0),bp.CFrame,false)
end
end

bo.Conn=ah.RenderStepped:Connect(onStep)
task.spawn(onStep)
else
if bp and bp.Parent then bp.AssemblyLinearVelocity=Vector3.new(0,0,0)end
end
end








local function disableFly()
bo.On=false
local bp=al.Character
local bq=bp and bp:FindFirstChild"HumanoidRootPart"
fly(bq)
end

aa:GiveSignal(al.CharacterAdded:Connect(function(bp)
if not bo.On then return end
local bq=bp:WaitForChild("HumanoidRootPart",5)
if bo.On and bq then fly(bq)end
end))
aa:OnUnload(disableFly)










































local bp=aK:AddColumnGroupbox(3,"Other")

local bq

local br={
Enabled=false,
Mode="Rage Target",
Target=nil,
Connection=nil,
OriginalSubject=nil,
OriginalCameraType=nil,
}

rat_hookBootLog"misc built"

local function spectateResetCamera()
local bs=workspace.CurrentCamera or am
local bt=al.Character and al.Character:FindFirstChildOfClass"Humanoid"
if not bs then return end

bs.CameraType=br.OriginalCameraType or Enum.CameraType.Custom
if bt then
bs.CameraSubject=bt
elseif br.OriginalSubject and br.OriginalSubject.Parent then
bs.CameraSubject=br.OriginalSubject
end
end

local function spectateGetTargetHumanoid(bs)
if not bs or bs==al or not bs.Parent then return nil end
local bt=bs.Character
local bu=bt and bt:FindFirstChildOfClass"Humanoid"
if not bu or bu.Health<=0 then return nil end
return bu
end

local function spectateResolveTarget()
if br.Mode=="Rage Target"then
return bq and bq()or nil
elseif br.Mode=="Manual Enemy"then
if an and type(an.GetSelectedPlayer)=="function"then
local bs=an:GetSelectedPlayer()
return bs~=al and bs or nil
end
return nil
end

return spectate_find_enemy_target()
end

local function enableSpectateEnemy()
if br.Enabled then return end
br.Enabled=true
local bs=workspace.CurrentCamera or am
br.OriginalSubject=bs and bs.CameraSubject or nil
br.OriginalCameraType=bs and bs.CameraType or Enum.CameraType.Custom
br.Target=spectateResolveTarget()

br.Connection=ah.RenderStepped:Connect(function()
if not br.Enabled then return end

local bt=spectateResolveTarget()
if bt~=br.Target then
br.Target=bt
end

local bu=spectateGetTargetHumanoid(br.Target)

local bv=workspace.CurrentCamera or am
if bu and bv then
if bv.CameraType~=Enum.CameraType.Custom then
bv.CameraType=Enum.CameraType.Custom
end
if bv.CameraSubject~=bu then
bv.CameraSubject=bu
end
elseif bv then
spectateResetCamera()
end
end)
end

local function disableSpectateEnemy()
if not br.Enabled and not br.Connection then return end
br.Enabled=false

if br.Connection then
br.Connection:Disconnect()
br.Connection=nil
end

spectateResetCamera()
br.Target=nil
br.OriginalSubject=nil
br.OriginalCameraType=nil
end

aa:OnUnload(disableSpectateEnemy)

local bs=false

local bt={
Originals=setmetatable({},{__mode="k"}),
Conn=nil,
}

bt.Apply=function(bu)
if bt.Originals[bu]==nil then
bt.Originals[bu]=bu.HoldDuration
end
if bu.HoldDuration~=0 then bu.HoldDuration=0 end
end

local function bypassProximityPrompts()
for bu,bv in pairs(workspace:GetDescendants())do
if bv:IsA"ProximityPrompt"then
bt.Apply(bv)
end
end
end

local function enableBypass()
bs=true
bypassProximityPrompts()

if not bt.Conn then
bt.Conn=game:GetService"ProximityPromptService"
.PromptButtonHoldBegan:Connect(function(bu)
if bs then bt.Apply(bu)end
end)
end
end

local function disableBypass()
bs=false

if bt.Conn then
bt.Conn:Disconnect()
bt.Conn=nil
end

for bu,bv in pairs(bt.Originals)do
pcall(function()
if bu.Parent then bu.HoldDuration=bv end
end)
bt.Originals[bu]=nil
end
end

aa:OnUnload(disableBypass)

bp:AddToggle('MiscInstantPickup',{
Text="Instant Pickup",
Default=false,
Warn=true,
Callback=function(bu)
if bu then
enableBypass()
else
disableBypass()
end
end,
})

local bu={Enabled=false,Hook=nil,CharConn=nil}

local function applyInfStamina()
pcall(function()
local bv=getrenv()._G.S_Get
local bw=debug.getupvalue(bv,1)
bu.Hook=hookfunction(bw,function()
return 100,100
end)
end)
end

bp:AddToggle('MiscInfStamina',{
Text="Infinity Stamina",
Default=false,
Warn=true,
Callback=function(bv)
bu.Enabled=bv
if bv then
applyInfStamina()
if bu.CharConn then bu.CharConn:Disconnect()end
bu.CharConn=al.CharacterAdded:Connect(function()
if bu.Enabled then
task.wait(1)
applyInfStamina()
end
end)
else
if bu.CharConn then
bu.CharConn:Disconnect()
bu.CharConn=nil
end
if bu.Hook then
pcall(function()
local bw=getrenv()._G.S_Get
local bx=debug.getupvalue(bw,1)
hookfunction(bx,bu.Hook)
end)
bu.Hook=nil
end
end
end,
})

local bv={
Conn=nil,
Touched=setmetatable({},{__mode="k"}),
Cache={},
Char=nil,
ScanAt=0,
ScanInterval=0.5,
}

bv.Rescan=function(bw)
table.clear(bv.Cache)
for bx,by in ipairs(bw:GetDescendants())do
if by:IsA"BasePart"then
bv.Cache[#bv.Cache+1]=by
end
end
bv.Char=bw
end

bv.Restore=function()
for bw in pairs(bv.Touched)do
if bw.Parent then bw.CanCollide=true end
end
table.clear(bv.Touched)
table.clear(bv.Cache)
bv.Char=nil
end

local bw=bp:AddToggle('MiscNoclip',{
Text="Noclip",
Default=false,
Warn=true,
Callback=function(bw)
if bv.Conn then
bv.Conn:Disconnect()
bv.Conn=nil
end

if not bw then
bv.Restore()

local bx=al.Character
local by=bx and bx:FindFirstChildOfClass"Humanoid"
if by and by.Health>0 then
pcall(by.ChangeState,by,Enum.HumanoidStateType.Running)
end
return
end

bv.ScanAt=0
bv.Conn=ah.RenderStepped:Connect(function()
local bx=al.Character
if not bx then return end
local by=bx:FindFirstChildOfClass"Humanoid"
if not(by and by.Health>15)then return end

local bz=os.clock()
if bx~=bv.Char or(bz-bv.ScanAt)>=bv.ScanInterval then
bv.ScanAt=bz
bv.Rescan(bx)
end

for bA,bB in ipairs(bv.Cache)do
if bB.CanCollide then
bB.CanCollide=false
bv.Touched[bB]=true
end
end
local bA=by:GetState()
if bA==Enum.HumanoidStateType.StrafingNoPhysics
or bA==Enum.HumanoidStateType.Physics then
pcall(by.ChangeState,by,Enum.HumanoidStateType.Running)
end
end)
end,
})

aa:OnUnload(function()
if bv.Conn then
bv.Conn:Disconnect()
bv.Conn=nil
end
bv.Restore()
end)

bw:AddKeyPicker('MiscNoclipKey',{
Default='None',
Mode="Toggle",
Text='Noclip',
Callback=function(bx)
bw:SetValue(bx)
end,
})

local bx={
Enabled=false,
Connections={},
OriginalSizes={},
}

local function trackLockpickBar(by)
if not bx.Enabled or bx.OriginalSizes[by]then return end
if not by:IsA"ImageLabel"or by.Name~="Bar"or not by.Parent or by.Parent.Name=="Attempts"then return end

local bz=UDim2.new(0,280,0,280)
bx.OriginalSizes[by]=by.Size
by.Size=bz
table.insert(bx.Connections,by:GetPropertyChangedSignal"Size":Connect(function()
if bx.Enabled and by.Parent and by.Size~=bz then
by.Size=bz
end
end))
end

local function modifyLockpickGui(by)
if not bx.Enabled then return end
for bz,bA in ipairs(by:GetDescendants())do
trackLockpickBar(bA)
end
table.insert(bx.Connections,by.DescendantAdded:Connect(trackLockpickBar))
end

local function disableNoFailLockpick()
bx.Enabled=false
for by,bz in ipairs(bx.Connections)do
bz:Disconnect()
end
bx.Connections={}

for by,bz in pairs(bx.OriginalSizes)do
if by and by.Parent then by.Size=bz end
end
bx.OriginalSizes={}
end

local function enableNoFailLockpick()
disableNoFailLockpick()
bx.Enabled=true

for by,bz in ipairs(al.PlayerGui:GetChildren())do
if bz:IsA"ScreenGui"and bz.Name=="LockpickGUI"then
modifyLockpickGui(bz)
end
end

table.insert(bx.Connections,al.PlayerGui.ChildAdded:Connect(function(by)
if not bx.Enabled then return end
if by:IsA"ScreenGui"and by.Name=="LockpickGUI"then
task.defer(modifyLockpickGui,by)
end
end))
end

bp:AddToggle('MiscNoFailLockpick',{
Text="No Fail Lockpick",
Default=false,
Callback=function(by)
if by then enableNoFailLockpick()else disableNoFailLockpick()end
end,
})

aa:OnUnload(disableNoFailLockpick)

local by={Enabled=false,Conn=nil}

bp:AddToggle('MiscAutoPickupMoney',{
Text="Auto Pickup Money",
Default=false,
Callback=function(bz)
by.Enabled=bz

if by.Conn then
by.Conn:Disconnect()
by.Conn=nil
end

if not bz then return end

local bA=true
local bB=tick()
local bC=0

by.Conn=ah.RenderStepped:Connect(function()
if not by.Enabled then return end

if not bA then
if tick()-bB>=1 then
bA=true
bB=tick()
end
return
end

local bD=os.clock()
if(bD-bC)<0.1 then return end
bC=bD

local bE=al.Character
local bF=bE and bE:FindFirstChild"HumanoidRootPart"
if not bF then return end

local bG=workspace:FindFirstChild"Filter"
local bH=bG and bG:FindFirstChild"SpawnedBread"
local bI=ag.Events:FindFirstChild"CZDPZUS"
if not bH or not bI then return end

local bJ
local bL=5

for bM,bN in ipairs(bH:GetChildren())do
if bN:IsA"BasePart"then
local bP=(bF.Position-bN.Position).Magnitude
if bP<bL then
bL=bP
bJ=bN
end
end
end

if bJ then
bI:FireServer(bJ)
bA=false
bB=tick()
end
end)
end,
})

local bz={Originals=setmetatable({},{__mode="k"})}

bz.Restore=function()
for bA,bB in pairs(bz.Originals)do
pcall(function()
if bA.Parent then bA.CanTouch=bB end
end)
bz.Originals[bA]=nil
end
end

bp:AddToggle('MiscNoBarriers',{
Text="No Barriers",
Default=false,
Warn=true,
Callback=function(bA)
if not bA then
bz.Restore()
return
end

local bB=workspace:FindFirstChild"Filter"
local bC=bB and bB:FindFirstChild"Parts"
local bD=bC and bC:FindFirstChild"F_Parts"
if not bD then return end

for bE,bF in ipairs(bD:GetDescendants())do
if bF:IsA"BasePart"then
if bz.Originals[bF]==nil then
bz.Originals[bF]=bF.CanTouch
end
bF.CanTouch=false
end
end
end,
})

aa:OnUnload(bz.Restore)

local bA={Enabled=false,Conn=nil,LastRefill=0}

bp:AddToggle('MiscAutoRefillAmmo',{
Text="Auto Refill Ammo",
Default=false,
Tooltip="Automatically refills ammo near a compatible store.",
Callback=function(bB)
bA.Enabled=bB

if bA.Conn then
bA.Conn:Disconnect()
bA.Conn=nil
end

if not bB then return end

bA.Conn=ah.Heartbeat:Connect(function()
if not bA.Enabled then return end

if tick()-bA.LastRefill<0.5 then return end

local bC=al.Character
if not bC then return end

local bD=bC:FindFirstChild"HumanoidRootPart"
if not bD then return end

local bE=bC:FindFirstChildOfClass"Tool"
if not bE then return end

local bF=bE.Name

local bG=ag.Events:FindFirstChild"BYZERSPROTEC"
local bH=ag.Events:FindFirstChild"SSHPRMTE1"

if not bG or not bH then return end

local bI=workspace:FindFirstChild"Map"
and workspace.Map:FindFirstChild"Shopz"

if not bI then return end

local bJ
local bL=15

for bM,bN in ipairs(bI:GetChildren())do
local bP=bN:FindFirstChild"MainPart"
if bP then
local bQ=(bD.Position-bP.Position).Magnitude
if bQ<bL then
bL=bQ
local bR="IllegalStore"
if bN.Name:lower():find"armor"or bN.Name:lower():find"legal"then
bR="LegalStore"
end
bJ={
name=bR,
main_part=bP,
dist=bQ,
folder=bN.Name
}
end
end
end

if bJ then
pcall(function()
bG:FireServer()
bH:InvokeServer(bJ.name,"Guns",bF,bJ.main_part,"ResupplyAmmo",true)
bA.LastRefill=tick()

task.wait(0.1)
local bM=al.Backpack:FindFirstChild(bF)
if bM and bC:FindFirstChild"Humanoid"then
bC.Humanoid:EquipTool(bM)
end
end)
end
end)
end,
})

local bB={
Enabled=false,
Conn=nil,
Item="Beretta",
LastBuy=0,
Busy=false,
Known={},
Categories={"Melees","Guns","Throwables","Misc"},
Stores={"IllegalStore","LegalStore"},
}

bp:AddDropdown('MiscAutoBuyItem',{
Text="Auto Buy Item",
Values={"Beretta","TEC-9"},
Default="Beretta",
Multi=false,
Tooltip="Automatically buys the selected item near a store.",
Callback=function(bC)
bB.Item=bC
end
})

bp:AddToggle('MiscAutoBuy',{
Text="Auto Buy",
Default=false,
Callback=function(bC)
bB.Enabled=bC

if bB.Conn then
bB.Conn:Disconnect()
bB.Conn=nil
end

if not bC then return end

bB.Conn=ah.Heartbeat:Connect(function()
if not bB.Enabled or bB.Busy then return end

if tick()-bB.LastBuy<1 then return end

local bD=al.Character
if not bD then return end

local bE=bD:FindFirstChild"HumanoidRootPart"
if not bE then return end

local bF=ag.Events:FindFirstChild"SSHPRMTE1"
if not bF then return end

local bG=workspace:FindFirstChild"Map"
and workspace.Map:FindFirstChild"Shopz"

if not bG then return end

local bH
local bI=15

for bJ,bL in ipairs(bG:GetChildren())do
local bM=bL:FindFirstChild"MainPart"
if bM then
local bN=(bE.Position-bM.Position).Magnitude
if bN<bI then
bI=bN
bH=bM
end
end
end

if not bH then return end

bB.LastBuy=tick()
bB.Busy=true

local bJ=bB.Item
local bL=bB.Known[bJ]

local function attempt(bM,bN)
local bP,bQ=pcall(function()
return bF:InvokeServer(bM,bN,bJ,bH)
end)
return bP and bQ
end

if bL and attempt(bL[1],bL[2])then
bB.Busy=false
bB.LastBuy=tick()
return
end

for bM,bN in ipairs(bB.Stores)do
for bP,bQ in ipairs(bB.Categories)do
if not bB.Enabled then
bB.Busy=false
return
end
if attempt(bN,bQ)then
bB.Known[bJ]={bN,bQ}
bB.Busy=false
bB.LastBuy=tick()
return
end
end
end

bB.Busy=false
bB.LastBuy=tick()
end)
end,
})

local bC={Enabled=false,Conn=nil,LastClaim=0,Busy=false}

local function findNearestAtm(bD)
local bE=al.Character
local bF=bE and bE:FindFirstChild"HumanoidRootPart"
if not bF then return nil end

local bG=workspace:FindFirstChild"Map"
local bH=bG and bG:FindFirstChild"ATMz"
if not bH then return nil end

local bI,bJ=bD
for bL,bM in ipairs(bH:GetChildren())do
local bN=bM:FindFirstChild"MainPart"
if bN then
local bP=(bF.Position-bN.Position).Magnitude
if bP<bI then
bI=bP
bJ=bN
end
end
end

return bJ
end

bp:AddToggle('MiscAutoClaimAllowance',{
Text="Auto Claim Allowance",
Default=false,
Callback=function(bD)
bC.Enabled=bD

if bC.Conn then
bC.Conn:Disconnect()
bC.Conn=nil
end

if not bD then return end

bC.LastClaim=0
bC.Busy=false

bC.Conn=ah.Heartbeat:Connect(function()
if not bC.Enabled or bC.Busy then return end
if tick()-bC.LastClaim<5 then return end

local bE=ag:FindFirstChild"PlayerbaseData2"
local bF=bE and bE:FindFirstChild(al.Name)
local bG=bF and bF:FindFirstChild"NextAllowance"
if not bG or bG.Value~=0 then return end

local bH=ag.Events:FindFirstChild"CLMZALOW"
if not bH then return end

local bI=findNearestAtm(math.huge)
if not bI then return end

bC.LastClaim=tick()
bC.Busy=true
pcall(function()bH:InvokeServer(bI)end)
bC.Busy=false
bC.LastClaim=tick()
end)
end,
})

local bD={
Enabled=false,
Blocking=false,
LastTrigger=0,
BlockCache={},
Conn=nil,
}

local function abGetRemote()
local bE=ag:FindFirstChild"Events"
return bE and bE:FindFirstChild"XMHH.2"
end

local function abGetTick()
local bE=ag:FindFirstChild"Values"
return bE and bE:FindFirstChild"ServerTick"
end

local function abStopBlock(bE)
local bF=abGetRemote()
local bG=abGetTick()

if bF and bG then
pcall(function()
bF:InvokeServer(
LPH_ENCSTR"\240\159\141\158",math.floor(bG.Value-81919),bE,"BZLZSTI2"
)
end)
end

bD.Blocking=false
end

local function abStart()
if bD.Conn then
bD.Conn:Disconnect()
bD.Conn=nil
end

bD.Conn=ah.Heartbeat:Connect(function()
if not bD.Enabled then return end

local bE=al.Character
local bF=bE and bE:FindFirstChild"HumanoidRootPart"
local bG=bE and bE:FindFirstChildOfClass"Tool"

if not bG or not bF then
if bD.Blocking then
abStopBlock(nil)
end
return
end

if bD.BlockCache[bG]==nil then
local bH=false

pcall(function()
local bI=bG:FindFirstChild"Config"
local bJ=bI and require(bI)
if bJ and bJ.BlockSettings and bJ.BlockSettings.Enabled then
bH=true
end
end)

if not bH
and bG:FindFirstChild"AnimsFolder"
and bG.AnimsFolder:FindFirstChild"BlockStart"then
bH=true
end

if bG:GetAttribute"CanBlock"==false then
bH=false
end

bD.BlockCache[bG]=bH
end

if not bD.BlockCache[bG]then
if bD.Blocking then
abStopBlock(bG)
end
return
end

local bH=false

for bI,bJ in ipairs(af:GetPlayers())do
if bJ~=al
and bJ.Character
and bJ.Character:FindFirstChild"HumanoidRootPart"then

local bL=bJ.Character.HumanoidRootPart

if(bL.Position-bF.Position).Magnitude<=15 then
local bM=bJ.Character:FindFirstChildOfClass"Tool"

if bM
and not(bM:GetAttribute"Unblockable"
or bM:GetAttribute"IgnoreBlock")then

local bN=false
local bP=bM:FindFirstChild"Values"

if bP then
if(bP:FindFirstChild"Slashing1"and bP.Slashing1.Value)
or(bP:FindFirstChild"Attacking"and bP.Attacking.Value)then
bN=true
else
for bQ,bR in ipairs(bP:GetChildren())do
if bR.Name:find"Slashing"and bR.Value==true then
bN=true
break
end
end
end
end

if not bN then
local bQ=bJ.Character:FindFirstChildOfClass"Humanoid"
if bQ then
for bR,bS in ipairs(bQ:GetPlayingAnimationTracks())do
local bT=bS.Name:lower()
if bT:find"slash"
or bT:find"swing"
or bT:find"attack"
or bT:find"lunge"
or bT:find"heavy"then
bN=true
break
end
end
end
end

if bN then
bH=true
break
end
end
end
end
end

if bH then
bD.LastTrigger=tick()

if not bD.Blocking then
bD.Blocking=true

task.spawn(function()
local bI=abGetRemote()
local bJ=abGetTick()
local bL=bG

while bD.Blocking
and bD.Enabled
and bE
and bL.Parent==bE do

if bI and bJ then
pcall(function()
bI:InvokeServer(
LPH_ENCSTR"\240\159\141\158",
math.floor(bJ.Value-81919),
bL,
"BLSTAX1"
)
end)
end

task.wait(0.1)

if tick()-bD.LastTrigger>0.2 then
break
end
end

if bD.Blocking then
abStopBlock(bL)
end
end)
end
elseif bD.Blocking and tick()-bD.LastTrigger>0.2 then
abStopBlock(bG)
end
end)
end

local function abStop()
bD.Enabled=false

if bD.Conn then
bD.Conn:Disconnect()
bD.Conn=nil
end

local bE=al.Character
local bF=bE and bE:FindFirstChildOfClass"Tool"

if bD.Blocking then
abStopBlock(bF)
end

bD.BlockCache={}
end

local bE
bE=bp:AddToggle('MiscAutoBlock',{
Text="Auto Block",
Default=false,
Warn=true,
Callback=function(bF)
if bF then
bD.Enabled=true
abStart()
else
abStop()
end
end,
})

bE:AddKeyPicker('MiscAutoBlockKey',{
Default='None',
Mode="Toggle",
Text="Auto Block",
Callback=function(bF)
bE:SetValue(bF)
end,
})

aa:OnUnload(abStop)

local bF={
Wanted=false,
Active=false,
Gen=0,
Char=nil,
Hum=nil,
Root=nil,
Conn=nil,
DescConn=nil,
Originals=setmetatable({},{__mode="k"}),
Tracked=setmetatable({},{__mode="k"}),
ScanAt=0,
ScanInterval=0.2,
Alpha=0.5,
Offset=Vector3.new(0,1.44,0),
Toggle=nil,
}

bF.Refresh=function()
local bG=al.Character
bF.Char=bG
bF.Hum=bG and bG:FindFirstChildOfClass"Humanoid"or nil
bF.Root=bG and bG:FindFirstChild"HumanoidRootPart"or nil

return bG~=nil
and bF.Hum~=nil
and bF.Root~=nil
and bF.Hum.RigType==Enum.HumanoidRigType.R6
and bG:FindFirstChild"Torso"~=nil
end

bF.Track=function(bG)
if not bG:IsA"BasePart"or bF.Tracked[bG]then return end
bF.Tracked[bG]=true
if bF.Originals[bG]==nil then
local bH=bG.Transparency
if math.abs(bH-bF.Alpha)<0.001 then bH=0 end
bF.Originals[bG]=bH
end
end

bF.ApplyAlpha=function()
local bG=bF.Char
if not bG then return end

local bH=os.clock()
if bH-bF.ScanAt>=bF.ScanInterval then
bF.ScanAt=bH
for bI,bJ in ipairs(bG:GetDescendants())do
bF.Track(bJ)
end
end

for bI in pairs(bF.Tracked)do
if not bI.Parent then
bF.Tracked[bI]=nil
else
local bJ=bF.Originals[bI]or 0
local bL=if bJ>=1 then bJ else bF.Alpha
if bI.Transparency~=bL then
bI.Transparency=bL
end
end
end
end

bF.Restore=function()
if bF.Hum and bF.Hum.Parent then
bF.Hum.CameraOffset=Vector3.zero
end

for bG,bH in pairs(bF.Originals)do
pcall(function()bG.Transparency=bH end)
end

table.clear(bF.Originals)
table.clear(bF.Tracked)

local bG=bF.Char
if not bG or not bG.Parent then return end
for bH,bI in ipairs(bG:GetDescendants())do
if bI:IsA"BasePart"and math.abs(bI.Transparency-bF.Alpha)<0.001 then
pcall(function()bI.Transparency=0 end)
end
end
end

bF.Stop=function()
bF.Active=false
bF.Gen+=1

if bF.Conn then
bF.Conn:Disconnect()
bF.Conn=nil
end
if bF.DescConn then
bF.DescConn:Disconnect()
bF.DescConn=nil
end

bF.Restore()

local bG=workspace.CurrentCamera or am
local bH=bF.Hum
if bG and bH and bH.Parent then
bG.CameraSubject=bH
end
end

bF.Step=function()
if not bF.Active then return end

local bG,bH=bF.Hum,bF.Root
if not bF.Char or not bG or not bH
or bG.Health<=0
or not bH:IsDescendantOf(workspace)then
bF.Stop()
return
end

local bI=bF.Gen
local bJ=workspace.CurrentCamera or am
local bL=bH.CFrame
local bM=bG.CameraOffset local
bN, bP=(bJ and bJ.CFrame or bL):ToOrientation()

bH.CFrame=CFrame.new(bH.Position)
*CFrame.fromOrientation(0,bP,0)
*CFrame.Angles(math.rad(90),0,0)
bG.CameraOffset=bF.Offset

ah.RenderStepped:Wait()

if bG:IsDescendantOf(workspace)then bG.CameraOffset=bM end
if bH:IsDescendantOf(workspace)then bH.CFrame=bL end
if not bF.Active or bI~=bF.Gen or not bH:IsDescendantOf(workspace)then
return
end

if bJ then
local bQ=bJ.CFrame.LookVector
local bR=Vector3.new(bQ.X,0,bQ.Z)
if bR.Magnitude>0.001 then
bH.CFrame=CFrame.new(bH.Position,bH.Position+bR.Unit)
end
end

bF.ApplyAlpha()
end

bF.Start=function()
if bF.Active then return true end
if not bF.Refresh()then
notify("Invisible","R6 character required",5)
return false
end

bF.Gen+=1
bF.ScanAt=0
table.clear(bF.Originals)
table.clear(bF.Tracked)
bF.Active=true

if bF.DescConn then bF.DescConn:Disconnect()end
bF.DescConn=bF.Char.DescendantAdded:Connect(function(bG)
if bF.Active then bF.Track(bG)end
end)

local bG=workspace.CurrentCamera or am
if bG then bG.CameraSubject=bF.Root end

if bF.Conn then bF.Conn:Disconnect()end
bF.Conn=ah.Heartbeat:Connect(bF.Step)
return true
end

bF.Toggle=bp:AddToggle('MiscInvisible',{
Text="Invisible",
Default=false,
Warn=true,
Tooltip="R6 only. Drops the character flat for one frame each tick so the pose replicates, no animation is played.",
Callback=function(bG)
bF.Wanted=bG
if not bG then
bF.Stop()
return
end
if not bF.Start()then
task.defer(function()
if bF.Toggle.Value then bF.Toggle:SetValue(false)end
end)
end
end,
})

bF.Toggle:AddKeyPicker('MiscInvisibleKey',{
Default='None',
Mode="Toggle",
Text="Invisible",
Callback=function(bG)
bF.Toggle:SetValue(bG)
end,
})

aa:GiveSignal(al.CharacterAdded:Connect(function(bG)
bF.Refresh()
if not bF.Wanted then return end

task.wait(0.5)
if bF.Wanted and al.Character==bG then bF.Start()end
end))

aa:GiveSignal(al.CharacterRemoving:Connect(function()
bF.Stop()
end))

aa:OnUnload(function()
bF.Wanted=false
bF.Stop()
end)

an=aL:AddPlayerList{
PriorityChanged=function()
if aN and aN.OnlyEnemies then
aM:Refresh()
end
end,
}

do
local bG={
Flagged={},
Enabled=true,
Ids={
["282574440"]=true,
["215384594"]=true,
},
Seen=setmetatable({},{__mode="k"}),
Conns=setmetatable({},{__mode="k"}),
NextPoll=0,
}

aa.ExploitFlags=bG.Flagged

bG.IsCheatId=function(bH)
if type(bH)~="string"or bH==""then return false end
local bI=string.match(bH,"(%d+)%s*$")
return bI~=nil and bG.Ids[bI]==true
end

bG.Unbind=function(bH)
local bI=bG.Conns[bH]
if not bI then return end
pcall(function()bI:Disconnect()end)
bG.Conns[bH]=nil
end

bG.Mark=function(bH)
if not bH or bH==al then return end
local bI=bH.UserId
if bG.Flagged[bI]then return end
bG.Flagged[bI]=true

bG.Unbind(bH)

if an and an.Refresh then
pcall(an.Refresh,an)
end
aa:Notify(aa:TranslateFormat("%s is exploiting",bH.Name),5)
end

bG.ScanTracks=function(bH,bI)
local bJ,bL=pcall(bH.GetPlayingAnimationTracks,bH)
if not bJ or type(bL)~="table"then return end
for bM,bN in ipairs(bL)do
local bP=bN.Animation
if bP and bG.IsCheatId(bP.AnimationId)then
bG.Mark(bI)
return
end
end
end

bG.Bind=function(bH,bI)
bG.Seen[bI]=true
bG.Unbind(bH)

bG.Conns[bH]=bI.AnimationPlayed:Connect(function(bJ)
local bL=bJ and bJ.Animation
if bL and bG.IsCheatId(bL.AnimationId)then
bG.Mark(bH)
end
end)

bG.ScanTracks(bI,bH)
end

bG.Poll=function()
for bH,bI in ipairs(af:GetPlayers())do
if bI~=al and not bG.Flagged[bI.UserId]then
local bJ=bI.Character
local bL=bJ and bJ:FindFirstChildOfClass"Humanoid"
local bM=bL and bL:FindFirstChildOfClass"Animator"
if bM then
if bG.Seen[bM]then
bG.ScanTracks(bM,bI)
else
bG.Bind(bI,bM)
end
end
end
end
end

aa:GiveSignal(ah.Heartbeat:Connect(function()
if not bG.Enabled then return end

local bH=os.clock()
if bH<bG.NextPoll then return end
bG.NextPoll=bH+0.4
bG.Poll()
end))

g.rat_hookCheatDetectSet=function(bH)
bG.Enabled=bH==true
if bH then return end

for bI in pairs(bG.Conns)do
bG.Unbind(bI)
end
table.clear(bG.Flagged)
end

aa:GiveSignal(af.PlayerRemoving:Connect(function(bH)
bG.Unbind(bH)
end))

aa:OnUnload(function()
for bH in pairs(bG.Conns)do
bG.Unbind(bH)
end
table.clear(bG.Flagged)
aa.ExploitFlags=nil
end)
end

if type(g.rat_hookHitsoundCleanup)=='function'then
pcall(g.rat_hookHitsoundCleanup)
g.rat_hookHitsoundCleanup=nil
end

do
local bG={
enabled=false,
fire_Rate=50,
fire_Rate_Per_Weapon=false,
surface_mode="None",
fov_Radius=150,
fov_Limit=false,
show_Fov=true,
fov_Color=Color3.fromRGB(255,255,255),
show_Target_Line=false,
target_Line_Color=Color3.fromRGB(255,80,80),
check_Downed=false,
check_Team=false,
check_Dead=false,
check_ForceField=false,
priority_Only=false,
target_Selection="Cursor",
max_Distance=5000,
locked_Target=nil,

hitbox_Parts={
Head=true,
Torso=true,
HumanoidRootPart=false,
["Left Arm"]=false,
["Right Arm"]=false,
["Left Leg"]=false,
["Right Leg"]=false,
},
hitbox_Bias=100,

target_Sticky=true,
target_Switch_Margin=25,

path_Scan_Types={
Fixed=true,
Hemi=true,
Bounce=true,
Femboy=true,
Random=false,
Cardinals=false,
Vector=false,
Hammersley=false,
Halo=true,
Cylinder=false,
Shell=false,
},
path_Origin_Shift_Range=19.00,
path_Target_Shift_Range=3.00,
path_Origin_Scans=16,
path_Hit_Scans=16,
path_Candidates=80,
path_Ray_Budget=1500,
path_Scanning_Rate=40,
path_Frame_Time=4,
path_Max_Miss=0,
hit_Slack=false,
hit_Slack_Range=25.00,
hit_Slack_Velocity=true,
server_Ray_Rules=false,
shot_Cache=false,
shot_Cache_Size=5,
shot_Cache_Tolerance=0.60,
lead_Enabled=false,
lead_Scale=100,
wall_Bang=false,
wall_Thickness=4.00,
wall_Count=1,
show_Hitmarker=true,
hit_Sound=false,
hit_Sound_Method="Hit Check",
hit_Sound_Id="rbxassetid://5043539486",
hit_Sound_Volume=1,
reload_Mode="On Empty",
}

local bH={
Unloaded=false,
FovCircle=nil,
FovConnection=nil,
TargetLine=nil,
HitmarkerConnection=nil,
HitmarkerCoreGui=nil,
HitmarkerHookPending=false,
HitmarkerOriginals=setmetatable({},{__mode="k"}),
HitSoundApplying=setmetatable({},{__mode="k"}),
HitSound=nil,

LastShotTarget=nil,
LastShotTargetCharacter=nil,
LastShotTargetTime=0,

ShotInProgress=false,
LastReload=0,
LastFire=0,
ShotCounter=0,

ReloadTool=nil,
ReloadSent=0,
ReloadDone=0,
ReloadTick=nil,
ReloadAck=0,
LastShell=0,

StickyTarget=nil,

CharStats=nil,
CharStatsWarned=false,
}
aa.RagebotController=bH

local bI={}

local bJ=LPH_ENCSTR"FDS9I83"
local bL=LPH_ENCSTR"STZNRD"
bI.ShellToken=LPH_ENCSTR"KLWE89U0"
local bM=LPH_ENCSTR"\240\159\167\136"

local bN=ag:FindFirstChild(LPH_ENCSTR"Events")
local bP=bN and bN:FindFirstChild(LPH_ENCSTR"GNX_S")
local bQ=bN and bN:FindFirstChild(LPH_ENCSTR"ZFKLF__H")
local bR=bN and bN:FindFirstChild(LPH_ENCSTR"GNX_R")
local bS=bN and bN:FindFirstChild(LPH_ENCSTR"SilentAimCheck")
bH.CharStats=ag:FindFirstChild"CharStats"

function bH.GetCharStats(bT)
if bT.CharStats and bT.CharStats.Parent then
return bT.CharStats
end

bT.CharStats=ag:FindFirstChild"CharStats"
return bT.CharStats
end

local bT={
Rust="rbxassetid://5043539486",
CODE200="rbxassetid://98545664405431",
Minecraft="rbxassetid://7151570575",
Neverlose="rbxassetid://6607204501",
Gamesense="rbxassetid://5633695679",
Bonk="rbxassetid://3765689841",
Bat="rbxassetid://3333907347",
["Laser Beam"]="rbxassetid://130791043",
Fatality="rbxassetid://6607142036",
Bow="rbxassetid://93158957747276",
koch="rbxassetid://126832876895392",
golda="rbxassetid://72129857868180",
agpa1="rbxassetid://136193374775854",
agpa2="rbxassetid://104673402060812",
["135289543751528"]="rbxassetid://135289543751528",
["AR2 Head"]="rbxassetid://2062016772",
["AR2 Body"]="rbxassetid://2062015952",
["AR2 Limb"]="rbxassetid://6659353525",
["BB HitM"]="rbxassetid://4645745735",
["BB Kill"]="rbxassetid://2636743632",
["PD Head"]="rbxassetid://4585351098",
["PD Body"]="rbxassetid://4585364605",Baimware=
"rbxassetid://3124331820",Steve=
"rbxassetid://4965083997",Skeet=
"rbxassetid://4753603610",Body=
"rbxassetid://3213738472",Ding=
"rbxassetid://7149516994",Mario=
"rbxassetid://2815207981",
["Mario 2"]="rbxassetid://5709456554",
["Among Us"]="rbxassetid://5700183626",Button=
"rbxassetid://12221967",Oof=
"rbxassetid://4792539171",Osu=
"rbxassetid://7149919358",
["Osu Combobreak"]="rbxassetid://3547118594",Bambi=
"rbxassetid://8437203821",Click=
"rbxassetid://8053704437",Snow=
"rbxassetid://6455527632",Stone=
"rbxassetid://3581383408",Splat=
"rbxassetid://12222152",Bell=
"rbxassetid://6534947240",Slime=
"rbxassetid://6916371803",Saber=
"rbxassetid://8415678813",Bubble=
"rbxassetid://6534947588",Pick=
"rbxassetid://1347140027",Pop=
"rbxassetid://198598793",EmptyGun=
"rbxassetid://203691822",Bamboo=
"rbxassetid://3769434519",Stomp=
"rbxassetid://200632875",Bag=
"rbxassetid://364942410",HitMarker=
"rbxassetid://8543972310",LaserSlash=
"rbxassetid://199145497",RailGunF=
"rbxassetid://199145534",Bruh=
"rbxassetid://4275842574",Crit=
"rbxassetid://296102734",Clink=
"rbxassetid://711751971",CoD=
"rbxassetid://160432334",
["Windows XP Error"]="rbxassetid://160715357",
["Windows XP Ding"]="rbxassetid://489390072",
["HL Med Kit"]="rbxassetid://4720445506",
["HL Door"]="rbxassetid://4996094887",
["HL Crowbar"]="rbxassetid://546410481",
["HL Revolver"]="rbxassetid://1678424590",
["HL Elevator"]="rbxassetid://237877850",
["TF2 HitSound"]="rbxassetid://3455144981",
["TF2 Squasher"]="rbxassetid://3466981613",
["TF2 Retro"]="rbxassetid://3466984142",
["TF2 Space"]="rbxassetid://3466982899",
["TF2 Vortex"]="rbxassetid://3466980212",
["TF2 Beepo"]="rbxassetid://3466987025",
["TF2 Bat"]="rbxassetid://3333907347",
["TF2 Pow"]="rbxassetid://679798995",
["TF2 You Suck"]="rbxassetid://1058417264",
["Quake Hitsound"]="rbxassetid://4868633804",Fart=
"rbxassetid://131314452",Fart2=
"rbxassetid://6367774932",FortniteGuns=
"rbxassetid://3008769599",Crickets=
"rbxassetid://2101148",ScreamingKid=
"rbxassetid://5980352978",BitchBot=
"rbxassetid://5709456554",
["BitchBot Head"]="rbxassetid://5043539486",
["BitchBot Body"]="rbxassetid://3744371342",
["Minecraft Experience"]="rbxassetid://1053296915",BameWare=
"rbxassetid://7898991882",
["Fatality MKX"]="rbxassetid://6721975770",
["Fatality Original"]="rbxassetid://158012252",
["Doublekill 1"]="rbxassetid://1950547222",
["Doublekill 2"]="rbxassetid://130819307",
["Killing Spree 1"]="rbxassetid://723054723",
["Killing Spree 2"]="rbxassetid://937898383",
["Sit Dog"]="rbxassetid://7349055654",Csgo=
"rbxassetid://7269900245",Bop=
"rbxassetid://8829676038",
["Grenade Hit"]="rbxassetid://5684745272",KillTrocity=
"rbxassetid://6818544945",
["Double Kill"]="rbxassetid://6818527307",
["Triple kill"]="rbxassetid://6818526855",
["Over Kill"]="rbxassetid://6818526995",
["Kill Tacular"]="rbxassetid://6818527070",
["Kill Imanjaro"]="rbxassetid://6818527258",
["Kill Tastrophe"]="rbxassetid://6818526916",
["Kill Pocalypse"]="rbxassetid://6818527144",
["Kill Ionaire"]="rbxassetid://6818527200",
["Killing Spree"]="rbxassetid://6822465178",
["Killing Frenzy"]="rbxassetid://6822465319",
["Carrier Kill"]="rbxassetid://7139067012",
["Clutch Kill"]="rbxassetid://7379106527",
["Taco Bell"]="rbxassetid://5689199277",Kombat=
"rbxassetid://8527433497",Headshot=
"rbxassetid://8418469749",Elevator=
"rbxassetid://8322227967",HeadshotCSS=
"rbxassetid://138228717953052",
}

local bU={
"Rust","CODE200","Minecraft","Neverlose","Gamesense",
"Bonk","Bat","Laser Beam","Fatality","Bow",
}

local bV=(function()
local bV={}
local bW={}

for bX,bY in ipairs(bU)do
if bT[bY]and not bV[bY]then
bV[bY]=true
bW[#bW+1]=bY
end
end

local bX={}
for bY in pairs(bT)do
if not bV[bY]then
bX[#bX+1]=bY
end
end
table.sort(bX)

for bY,b_ in ipairs(bX)do
bW[#bW+1]=b_
end

return bW
end)()

rat_hookBootLog"playerlist and ragebot flags built"

local bW=Instance.new"Sound"
bW.Name="rat_hookRageHitSound"
bW.SoundId=bG.hit_Sound_Id
bW.Volume=bG.hit_Sound_Volume
bW.Parent=workspace
bH.HitSound=bW

local function playRageHitsound()
if not bG.hit_Sound or not bW.Parent then return end

bW.SoundId=bG.hit_Sound_Id
bW.Volume=bG.hit_Sound_Volume
pcall(function()bW:Play()end)
end

local function rememberRageHitmarkerSound(bX)
if bH.HitmarkerOriginals[bX]then return end

bH.HitmarkerOriginals[bX]={
SoundId=bX.SoundId,
Volume=bX.Volume,
SoundGroup=bX.SoundGroup,
}
end

local function restoreRageHitmarkerSound(bX)
local bY=bH.HitmarkerOriginals[bX]
if not bY then return end

if bX.Parent then
pcall(function()
bX.SoundId=bY.SoundId
bX.Volume=bY.Volume
bX.SoundGroup=bY.SoundGroup
end)
end

bH.HitmarkerOriginals[bX]=nil
end

local function restoreRageHitmarkerSounds()
local bX={}
for bY in next,bH.HitmarkerOriginals do
bX[#bX+1]=bY
end

for bY,b_ in ipairs(bX)do
bH.HitSoundApplying[b_]=true
restoreRageHitmarkerSound(b_)
bH.HitSoundApplying[b_]=nil
end
end

local function applyRageHitmarkerSoundSettings(bX)
if not bX
or not bX:IsA"Sound"
or bX.Name~="HitmarkerSound"
or not bG.hit_Sound
or bH.HitSoundApplying[bX]then
return
end

rememberRageHitmarkerSound(bX)
local bY=bH.HitmarkerOriginals[bX]

bH.HitSoundApplying[bX]=true
pcall(function()
if bG.hit_Sound_Method=="ID Swap"then
if bX.SoundId~=bG.hit_Sound_Id then
bX.SoundId=bG.hit_Sound_Id
end
if bX.Volume~=bG.hit_Sound_Volume then
bX.Volume=bG.hit_Sound_Volume
end
if bX.SoundGroup~=nil then
bX.SoundGroup=nil
end
elseif bG.hit_Sound_Method=="Hit Check"then
if bY then
if bX.SoundId~=bY.SoundId then
bX.SoundId=bY.SoundId
end
if bX.SoundGroup~=bY.SoundGroup then
bX.SoundGroup=bY.SoundGroup
end
end
if bX.Volume~=0 then
bX.Volume=0
end
end
end)
bH.HitSoundApplying[bX]=nil
end


local bX={
Enabled=false,
Color=Color3.fromRGB(181,179,253),
Transparency=0.35,

Duration=1.25,
Fade=true,
FadeDelay=0.10,
FadeStyle="Smooth",
MaxCount=5,

ConfirmWindow=1.00,
TargetGrace=1.50,

Watched={},
RecentDamage={},
PendingSounds={},
Effects={},


LastHitmarkerPulse=0,
NextEffectId=0,


SoundConnections=setmetatable({},{__mode="k"}),
SoundLastPulse=setmetatable({},{__mode="k"}),

Folder=nil,
MonitorConnection=nil,
RenderConnection=nil,
}

local function hitChamsGetFolder()
if bX.Folder and bX.Folder.Parent then
return bX.Folder
end

local bY=workspace:FindFirstChild"rat_hookHitChams"
if bY then
pcall(function()bY:Destroy()end)
end

local b_=Instance.new"Folder"
b_.Name="rat_hookHitChams"
b_.Parent=workspace
bX.Folder=b_
return b_
end

local function hitChamsPlayerFromPart(bY)
if not bY or not bY.Parent then return nil end

local b_=bY:FindFirstAncestorOfClass"Model"
if not b_ then return nil end

return af:GetPlayerFromCharacter(b_)
end

local function hitChamsCurrentTargets()
local bY={}
local b_=os.clock()

local function add(b0,b1)
if not b0 or b0==al or not b0.Parent then return end
bY[b0]=b1
end


if silentAim.Enabled and silentAim.target then
add(hitChamsPlayerFromPart(silentAim.target),"Silent Aim")
end


if aY.enabled then
local b0=aZ.CurrentTarget
local b1=b0 and b0.data
add(b1 and b1.player,"Aimbot")
end


if bG.enabled then
add(bG.locked_Target,"Ragebot")

if bH.LastShotTarget
and(b_-bH.LastShotTargetTime)<=bX.TargetGrace then
add(bH.LastShotTarget,"Ragebot")
end
end

return bY
end

local function hitChamsIsCurrentOrRecentTarget(bY)
if not bY then return false end

local b_=hitChamsCurrentTargets()
if b_[bY]then
return true
end

local b0=bX.Watched[bY]
return b0
and(os.clock()-b0.LastSeen)<=bX.TargetGrace
end

local function hitChamsSnapshot(bY)
if not bY or not bY.Parent then return nil end

local b_={}


for b0,b1 in ipairs(bY:GetChildren())do
if b1:IsA"BasePart"
and b1.Name~="HumanoidRootPart"
and b1.Transparency<1 then

b_[#b_+1]={
Name=b1.Name,
CFrame=b1.CFrame,
Size=b1.Size,
}
end
end


if#b_==0 then
local b0=bY:FindFirstChild"HumanoidRootPart"
if b0 and b0:IsA"BasePart"then
b_[1]={
Name=b0.Name,
CFrame=b0.CFrame,
Size=b0.Size,
}
end
end

return#b_>0 and b_ or nil
end

local function hitChamsDestroyEffect(bY)
if bY and bY.Root then
pcall(function()bY.Root:Destroy()end)
bY.Root=nil
end
end

local function hitChamsClearEffects()
for bY=#bX.Effects,1,-1 do
hitChamsDestroyEffect(bX.Effects[bY])
table.remove(bX.Effects,bY)
end
end

local function hitChamsCurve(bY)
bY=math.clamp(bY,0,1)

if bX.FadeStyle=="Linear"then
return bY
elseif bX.FadeStyle=="Exponential"then
return bY*bY
end


return bY*bY*(3-2*bY)
end

local function hitChamsSpawn(bY)
if not bX.Enabled or not bY or not bY.Snapshot then return end

bX.NextEffectId+=1

local b_=Instance.new"Folder"
b_.Name=string.format(
"HitChams_%s_%d",
tostring(bY.Player and bY.Player.UserId or"Target"),
bX.NextEffectId
)
b_.Parent=hitChamsGetFolder()

local b0={
Root=b_,
CreatedAt=os.clock(),
Adornments={},
}

for b1,b2 in ipairs(bY.Snapshot)do


local b3=Instance.new"Part"
b3.Name=b2.Name
b3.Anchored=true
b3.CanCollide=false
b3.CanTouch=false
b3.CanQuery=false
b3.CastShadow=false
b3.Transparency=1
b3.Size=b2.Size
b3.CFrame=b2.CFrame
b3.Parent=b_

local b4=Instance.new"BoxHandleAdornment"
b4.Name="HitChamsBox"
b4.Adornee=b3
b4.Size=b2.Size
b4.CFrame=CFrame.identity
b4.Color3=bX.Color
b4.Transparency=bX.Transparency
b4.AlwaysOnTop=true
b4.ZIndex=8
b4.Parent=b3

b0.Adornments[#b0.Adornments+1]=b4
end

bX.Effects[#bX.Effects+1]=b0


local b1=math.max(math.floor(bX.MaxCount or 1),1)
while#bX.Effects>b1 do
local b2=table.remove(bX.Effects,1)
hitChamsDestroyEffect(b2)
end
end

local function hitChamsConfirmDamage(bY)
if not bY or bY.Confirmed or not bX.Enabled then return false end

bY.Confirmed=true
hitChamsSpawn(bY)
return true
end

local function hitChamsConfirmRecentDamage(bY)
local b_=0

for b0,b1 in ipairs(bX.RecentDamage)do
if not b1.Confirmed then
local b2=math.abs(bY-b1.Time)

if b2<=bX.ConfirmWindow then
if hitChamsConfirmDamage(b1)then
b_+=1
end
end
end
end

return b_
end

local function hitChamsHasRecentSound(bY)
local b_=bX.LastHitmarkerPulse or 0
return b_>0
and math.abs(bY-b_)<=bX.ConfirmWindow
end

local function hitChamsOnHitmarkerSound()
if not bX.Enabled then return end

local bY=os.clock()


bX.LastHitmarkerPulse=bY

hitChamsConfirmRecentDamage(bY)
end

local function hitChamsUnwatch(bY)
local b_=bX.Watched[bY]
if not b_ then return end

if b_.HealthConnection then
pcall(function()b_.HealthConnection:Disconnect()end)
end

bX.Watched[bY]=nil
end

local function hitChamsRecordHealth(bY,b_,b0)
if not b_ then return end

b0=tonumber(b0)
if not b0 then return end

local b1=tonumber(b_.LastHealth)
if b1==nil then
b_.LastHealth=b0
return
end


b_.LastHealth=b0

if not bX.Enabled then return end
if b0>=b1 then return end
if b_.Character~=bY.Character then return end
if not hitChamsIsCurrentOrRecentTarget(bY)then return end

local b2=os.clock()


if b_.LastDamageTime
and(b2-b_.LastDamageTime)<0.025
and b_.LastDamageHealth==b0 then
return
end

b_.LastDamageTime=b2
b_.LastDamageHealth=b0

local b3=hitChamsSnapshot(b_.Character)
if not b3 then return end

local b4={
Player=bY,
Character=b_.Character,
Time=b2,
OldHealth=b1,
NewHealth=b0,
Damage=math.max(b1-b0,0),
Snapshot=b3,
Confirmed=false,
Source=b_.Source,
}

bX.RecentDamage[#bX.RecentDamage+1]=b4


if hitChamsHasRecentSound(b2)then
hitChamsConfirmDamage(b4)
end
end

local function hitChamsTrackPlayer(bY,b_)
if not bX.Enabled or not bY or bY==al then return end

local b0=bY.Character
local b1=b0 and b0:FindFirstChildOfClass"Humanoid"
if not b0 or not b1 then return end

local b2=os.clock()
local b3=bX.Watched[bY]

if b3 and b3.Humanoid==b1 then
b3.LastSeen=b2
b3.Source=b_ or b3.Source


hitChamsRecordHealth(bY,b3,b1.Health)
return
end

if b3 then
hitChamsUnwatch(bY)
end

local b4={
Player=bY,
Character=b0,
Humanoid=b1,
LastHealth=b1.Health,
LastSeen=b2,
Source=b_,
LastDamageTime=nil,
LastDamageHealth=nil,
HealthConnection=nil,
}

b4.HealthConnection=b1.HealthChanged:Connect(function(b5)
hitChamsRecordHealth(bY,b4,b5)
end)

bX.Watched[bY]=b4
end

local bY=LPH_NO_VIRTUALIZE(function()
if not bX.Enabled then return end

local bY=os.clock()
local b_=hitChamsCurrentTargets()

for b0,b1 in pairs(b_)do
hitChamsTrackPlayer(b0,b1)
end

for b0,b1 in pairs(bX.Watched)do
if b_[b0]then
b1.LastSeen=bY

local b2=b1.Humanoid
if b2 and b2.Parent then
hitChamsRecordHealth(b0,b1,b2.Health)
end
elseif(bY-b1.LastSeen)>bX.TargetGrace then
hitChamsUnwatch(b0)
else


local b2=b1.Humanoid
if b2 and b2.Parent then
hitChamsRecordHealth(b0,b1,b2.Health)
end
end
end

for b0=#bX.RecentDamage,1,-1 do
if(bY-bX.RecentDamage[b0].Time)>(bX.ConfirmWindow+0.35)then
table.remove(bX.RecentDamage,b0)
end
end

if bX.LastHitmarkerPulse>0
and(bY-bX.LastHitmarkerPulse)>bX.ConfirmWindow then
bX.LastHitmarkerPulse=0
end
end)

local b_=LPH_NO_VIRTUALIZE(function()
if not bX.Enabled then
hitChamsClearEffects()
return
end

local b_=os.clock()
local b0=math.max(bX.Duration,0.05)

for b1=#bX.Effects,1,-1 do
local b2=bX.Effects[b1]
local b3=b_-b2.CreatedAt

if b3>=b0 then
hitChamsDestroyEffect(b2)
table.remove(bX.Effects,b1)
elseif bX.Fade and b3>=bX.FadeDelay then
local b4=math.max(b0-bX.FadeDelay,0.01)
local b5=(b3-bX.FadeDelay)/b4
local b6=hitChamsCurve(b5)
local b7=bX.Transparency
+(1-bX.Transparency)*b6

for b8,b9 in ipairs(b2.Adornments)do
if b9.Parent then
b9.Color3=bX.Color
b9.Transparency=math.clamp(b7,0,1)
end
end
else
for b4,b5 in ipairs(b2.Adornments)do
if b5.Parent then
b5.Color3=bX.Color
b5.Transparency=bX.Transparency
end
end
end
end
end)

local function hitChamsSetEnabled(b0)
bX.Enabled=b0

if not b0 then
local b1={}
for b2 in pairs(bX.Watched)do
b1[#b1+1]=b2
end
for b2,b3 in ipairs(b1)do
hitChamsUnwatch(b3)
end

table.clear(bX.RecentDamage)
table.clear(bX.PendingSounds)
bX.LastHitmarkerPulse=0
hitChamsClearEffects()
return
end

hitChamsGetFolder()
bY()
end

local b0

local function hitChamsCleanup()
bX.Enabled=false

local b1={}
for b2 in pairs(bX.Watched)do
b1[#b1+1]=b2
end
for b2,b3 in ipairs(b1)do
hitChamsUnwatch(b3)
end

table.clear(bX.RecentDamage)
table.clear(bX.PendingSounds)
bX.LastHitmarkerPulse=0
hitChamsClearEffects()

local b2={}
for b3 in pairs(bX.SoundConnections)do
b2[#b2+1]=b3
end
for b3,b4 in ipairs(b2)do
b0(b4)
end

if bX.MonitorConnection then
pcall(function()bX.MonitorConnection:Disconnect()end)
bX.MonitorConnection=nil
end

if bX.RenderConnection then
pcall(function()bX.RenderConnection:Disconnect()end)
bX.RenderConnection=nil
end

if bX.Folder then
pcall(function()bX.Folder:Destroy()end)
bX.Folder=nil
end
end

bX.MonitorConnection=ah.Heartbeat:Connect(bY)
bX.RenderConnection=ah.RenderStepped:Connect(b_)
aa:GiveSignal(bX.MonitorConnection)
aa:GiveSignal(bX.RenderConnection)

b0=function(b1)
local b2=bX.SoundConnections[b1]
if not b2 then return end

for b3,b4 in pairs(b2)do
if typeof(b4)=="RBXScriptConnection"then
pcall(function()b4:Disconnect()end)
end
end

bX.SoundConnections[b1]=nil
bX.SoundLastPulse[b1]=nil
end

local function hitChamsSignalSound(b1)
local b2=os.clock()
local b3=bX.SoundLastPulse[b1]or 0
if(b2-b3)<0.012 then
return
end

bX.SoundLastPulse[b1]=b2

if bG.hit_Sound and bG.hit_Sound_Method=="Hit Check"then
playRageHitsound()
end

if bX.Enabled then
hitChamsOnHitmarkerSound()
end
end

local function hitChamsWatchSound(b1)
if not b1
or not b1:IsA"Sound"
or b1.Name~="HitmarkerSound"
or bX.SoundConnections[b1]then
return
end

local b2={}


local b3,b4=pcall(function()
return b1.Played:Connect(function()
hitChamsSignalSound(b1)
end)
end)
if b3 and b4 then
b2.Played=b4
end


b2.Playing=b1:GetPropertyChangedSignal"Playing":Connect(function()
if b1.Playing then
applyRageHitmarkerSoundSettings(b1)
hitChamsSignalSound(b1)
end
end)

b2.SoundId=b1:GetPropertyChangedSignal"SoundId":Connect(function()
applyRageHitmarkerSoundSettings(b1)
end)
b2.Volume=b1:GetPropertyChangedSignal"Volume":Connect(function()
applyRageHitmarkerSoundSettings(b1)
end)
b2.SoundGroup=b1:GetPropertyChangedSignal"SoundGroup":Connect(function()
applyRageHitmarkerSoundSettings(b1)
end)

b2.Destroying=b1.Destroying:Connect(function()
b0(b1)
end)

bX.SoundConnections[b1]=b2


if b1.Playing then
hitChamsSignalSound(b1)
end
end

local function handleRageHitmarkerSound(b1,b2)
if b1.Name~="HitmarkerSound"or not b1:IsA"Sound"then return end

applyRageHitmarkerSoundSettings(b1)
hitChamsWatchSound(b1)
end

local function applyRageHitmarkerHook()
if bH.HitmarkerHookPending or bH.Unloaded then return end
bH.HitmarkerHookPending=true

task.spawn(function()
local b1,b2=pcall(function()
return al:FindFirstChild"PlayerGui"or al:WaitForChild("PlayerGui",5)
end)
local b3,b4=pcall(function()
return b1 and b2
and(b2:FindFirstChild"CoreGUI"or b2:WaitForChild("CoreGUI",5))
end)
bH.HitmarkerHookPending=false
if not b1 or not b3 or not b4 or bH.Unloaded then return end

if bH.HitmarkerConnection and bH.HitmarkerCoreGui~=b4 then
bH.HitmarkerConnection:Disconnect()
bH.HitmarkerConnection=nil
end

bH.HitmarkerCoreGui=b4

for b5,b6 in ipairs(b4:GetDescendants())do
handleRageHitmarkerSound(b6,false)
end

if not bH.HitmarkerConnection then
bH.HitmarkerConnection=b4.DescendantAdded:Connect(function(b5)
handleRageHitmarkerSound(b5,true)
end)
end
end)
end

local function updateRageHitsound()
if bW.Parent then
bW.SoundId=bG.hit_Sound_Id
bW.Volume=bG.hit_Sound_Volume
end

if bG.hit_Sound then
for b1 in pairs(bX.SoundConnections)do
applyRageHitmarkerSoundSettings(b1)
end
else
restoreRageHitmarkerSounds()
end

if bG.hit_Sound or bX.Enabled then
applyRageHitmarkerHook()
end
end

aU:AddToggle('HitChamsEnabled',{
Text="Enabled",
Default=false,
Tooltip="Requires both target HP loss and the game's HitmarkerSound before drawing hit chams.",
Callback=function(b1)
hitChamsSetEnabled(b1)
if b1 then
applyRageHitmarkerHook()
end
end,
}):AddColorPicker('HitChamsColor',{
Default=bX.Color,
Transparency=bX.Transparency,
Title="Hit Chams Color",
Callback=function(b1,b2)
bX.Color=b1
if b2~=nil then
bX.Transparency=b2
end
end,
})

aU:AddSlider('HitChamsDuration',{
Text="Duration",
Min=10,
Max=500,
Default=125,
Rounding=0,
Suffix="ms x10",
Tooltip="Total hit-chams lifetime. 125 = 1.25 seconds.",
Callback=function(b1)
bX.Duration=b1/100
end,
})

aU:AddSlider('HitChamsMaxCount',{
Text="Max Chams",
Min=1,
Max=20,
Default=5,
Rounding=0,
Tooltip="Maximum number of hit-chams snapshots visible at the same time. Oldest snapshots are removed first.",
Callback=function(b1)
bX.MaxCount=b1

while#bX.Effects>bX.MaxCount do
local b2=table.remove(bX.Effects,1)
hitChamsDestroyEffect(b2)
end
end,
})

aU:AddToggle('HitChamsFade',{
Text="Fade",
Default=true,
Tooltip="Smoothly fade the frozen pose.",
Callback=function(b1)
bX.Fade=b1
end,
})

aU:AddSlider('HitChamsFadeDelay',{
Text="Fade Delay",
Min=0,
Max=200,
Default=10,
Rounding=0,
Suffix="ms x10",
Tooltip="Time kept at the selected alpha before fading. 10 = 0.10 seconds.",
Callback=function(b1)
bX.FadeDelay=b1/100
end,
})

aU:AddDropdown('HitChamsFadeStyle',{
Text="Fade Style",
Values={"Smooth","Linear","Exponential"},
Default="Smooth",
Multi=false,
Callback=function(b1)
bX.FadeStyle=b1
end,
})

local b1
b1=function()
bG.hit_Sound=false
restoreRageHitmarkerSounds()

if bH.HitmarkerConnection then
bH.HitmarkerConnection:Disconnect()
bH.HitmarkerConnection=nil
end
bH.HitmarkerCoreGui=nil

if bW.Parent then
bW:Destroy()
end

if g.rat_hookHitsoundCleanup==b1 then
g.rat_hookHitsoundCleanup=nil
end
end

g.rat_hookHitsoundCleanup=b1

local function isRageDowned(b2)
local b3=bH:GetCharStats()

if not b3 then
if not bH.CharStatsWarned then
bH.CharStatsWarned=true
notify("Rage Bot","CharStats not found, Downed check unavailable",4)
end
return false
end

local b4=b3:FindFirstChild(b2.Name)
local b5=b4 and b4:FindFirstChild"Downed"
return b5~=nil and b5.Value==true
end

local function hasMarkedRageEnemies()
if not(an and an.Players)then return false end
for b2,b3 in pairs(an.Players)do
if b3.Priority and b3.Priority.Text=="Enemy"then
return true
end
end
return false
end

local b2=LPH_NO_VIRTUALIZE(function(b2)
if not b2 or b2==al then return false end

local b3=ao(b2)
if b3=="Friendly"then return false end
if bG.priority_Only and b3~="Enemy"then return false end

local b4=b2.Character
if not b4 then return false end

local b5=b4:FindFirstChildOfClass"Humanoid"
local b6=b4:FindFirstChild"HumanoidRootPart"
if not b5 or not b6 then return false end
if bG.check_Dead and b5.Health<=0 then return false end
if bG.check_ForceField and b4:FindFirstChildOfClass"ForceField"then return false end
if bG.check_Downed and isRageDowned(b2)then return false end
if bG.check_Team and al.Team~=nil and b2.Team==al.Team then return false end

return true
end)

local function getValidRageTarget(b3)
if not b2(b3)then return nil end
local b4=b3.Character
return b4,b4:FindFirstChild"HumanoidRootPart"
end

function bH.ApplyStickiness(b3,b4)
local b5=b3.StickyTarget
if not b5 then return end

local b6
for b7,b8 in ipairs(b4)do
if b8.Player==b5 then
b6=b7
break
end
end

if not b6 then
b3.StickyTarget=nil
return
end

if not bG.target_Sticky or b6==1 then return end

local b7=b4[b6]
local b8=b4[1]

if b8.Priority~=b7.Priority then return end

local b9=math.clamp(tonumber(bG.target_Switch_Margin)or 25,0,100)/100
local ca=b7.SelectionValue*(1-b9)

if b8.SelectionValue<ca then return end

table.remove(b4,b6)
table.insert(b4,1,b7)
end

local b3=LPH_NO_VIRTUALIZE(function()
local b3={}
local b4=hasMarkedRageEnemies()
local b5=bG.priority_Only
local b6=bG.fov_Limit
local b7=bG.target_Selection
local b8=getAimScreenPosition()
local b9=al.Character
local ca=b9 and b9:FindFirstChild"HumanoidRootPart"
if not ca then return b3 end

local cb=bG.locked_Target
if not b4 then
bG.locked_Target=nil
cb=nil
elseif cb and(
not cb.Parent
or ao(cb)~="Enemy"
or not b2(cb)
)then
bG.locked_Target=nil
cb=nil
end

for cc,cd in ipairs(af:GetPlayers())do
local ce=ao(cd)
if b5 and ce~="Enemy"then continue end

local cf,cg=getValidRageTarget(cd)
if cf and cg then
local ch=cf:FindFirstChild"Head"or cg
local ci,cj=am:WorldToViewportPoint(ch.Position)
local ck=cj
and(Vector2.new(ci.X,ci.Y)-b8).Magnitude
or math.huge
local cl=(cg.Position-ca.Position).Magnitude
local cm=cf:FindFirstChildOfClass"Humanoid"
local cn=cm and cm.Health or math.huge
local co

if cl>bG.max_Distance then continue end

if b7=="Distance"then
co=cl
elseif b7=="Lowest HP"then
co=cn
else
co=ck
end

if b6 then
if not cj then continue end
if ck>bG.fov_Radius then continue end
end

b3[#b3+1]={
Player=cd,
Character=cf,
Root=cg,
Distance=co,
SelectionValue=co,
ScreenDistance=ck,
WorldDistance=cl,
Health=cn,
OnScreen=cj,
Priority=ce=="Enemy"and 0 or 1,
Locked=cd==cb,
}
end
end

table.sort(b3,function(cc,cd)
if cc.Priority~=cd.Priority then
return cc.Priority<cd.Priority
end
if cc.SelectionValue~=cd.SelectionValue then
return cc.SelectionValue<cd.SelectionValue
end
if cc.Locked~=cd.Locked then
return cc.Locked
end
if cc.WorldDistance~=cd.WorldDistance then
return cc.WorldDistance<cd.WorldDistance
end
if cc.ScreenDistance~=cd.ScreenDistance then
return cc.ScreenDistance<cd.ScreenDistance
end
return cc.Player.UserId<cd.Player.UserId
end)

bH:ApplyStickiness(b3)

if b4 then
bG.locked_Target=nil
for cc,cd in ipairs(b3)do
if cd.Priority==0 then
bG.locked_Target=cd.Player
break
end
end
end

return b3
end)

local b4=4.166666666666667E-3
local b5=-math.huge
local b6={}

local b7=LPH_NO_VIRTUALIZE(function()
local b7=os.clock()
if(b7-b5)<b4 then
return b6
end

b6=b3()
b5=b7
return b6
end)

local function resetRageTargetCache()
b6={}
b5=-math.huge
end

local function findRageTarget()
local b8=b7()[1]
if not b8 then return nil end
return b8.Player,b8.Character,b8.Root
end

bq=function()
if not bG.enabled then return nil end
local b8=b7()[1]
return b8 and b8.Player or nil
end

local function generateRageShotId(b8)
local b9=""
for ca=1,b8 do
b9=b9 ..string.char(math.random(65,122))
end
return b9
end

bI.ShotId=function()
local b8=bH.ShotCounter or 0
bH.ShotCounter=b8+1
task.delay(5,function()
bH.ShotCounter=math.max((bH.ShotCounter or 1)-1,0)
end)
return generateRageShotId(30)..tostring(b8)
end

bI.SecurityCode=function()
local b8=ag:FindFirstChild"Values"
local b9=b8 and b8:FindFirstChild"ServerTick"
if not b9 then return tick()end
return b9.Value-28951
end

bI.ClientTick=function()
local b8=ag:FindFirstChild"Values"
local b9=b8 and b8:FindFirstChild"ClientServerTick"
if not b9 then return nil end
return b9.Value
end

bI.ReloadSpan=function(b8)
local b9=(b8 and tonumber(b8.ReloadTime))or 2
local ca=ag:FindFirstChild"CharStats"
ca=ca and ca:FindFirstChild(al.Name)
if not ca then return b9 end

local cb=ca:FindFirstChild"HealthValues"
if cb then
for cc,cd in ipairs{"Left Arm","Right Arm"}do
local ce=cb:FindFirstChild(cd)
local cf=ce and ce:FindFirstChild"Broken"
if cf and cf.Value then b9*=1.15 end
end
end

local cc=ca:FindFirstChild"Currents"
local cd=cc and cc:FindFirstChild"RL_SPM"
if cd and type(cd.Value)=="number"and cd.Value>0 then
b9/=cd.Value
end

return b9
end

local b8

local b9=LPH_NO_VIRTUALIZE(function()
local b9=setmetatable({},{__mode="k"})
local ca=setmetatable({},{__mode="k"})
local cb=setmetatable({},{__mode="k"})
local cc=setmetatable({},{__mode="k"})

local cd={
Left=0,
Time=-math.huge,
Deadline=math.huge,
Scans=setmetatable({},{__mode="k"}),
Scan=nil,
Last=nil,
Base={},
ServerScratch={},
}

local ce=4

local cf=0
local cg=Vector3.zero

local ch=setmetatable({},{__mode="k"})

local ci=0
local cj=-math.huge

local ck=24
local cl=4
local cm=3
local cn=RaycastParams.new()
cn.FilterType=Enum.RaycastFilterType.Exclude
cn.IgnoreWater=true

local co=RaycastParams.new()
co.FilterType=Enum.RaycastFilterType.Exclude
co.IgnoreWater=true

local cp=RaycastParams.new()
cp.FilterType=Enum.RaycastFilterType.Include
cp.IgnoreWater=true

local cq=RaycastParams.new()
cq.FilterType=Enum.RaycastFilterType.Exclude
cq.IgnoreWater=true

local cr={}
local cs={nil}
local ct=setmetatable({},{__mode="k"})
local cu=workspace:FindFirstChild"Characters"

local cv={
Head=true,Torso=true,
["Left Arm"]=true,["Right Arm"]=true,
["Left Leg"]=true,["Right Leg"]=true,
}

local cw=LPH_NO_VIRTUALIZE(function(cw)
local cx=ct[cw]
if cx~=nil then
if cx==2 then return false end
if cx==1 then return true end
else
if cw:FindFirstChild"CanHitT"then
ct[cw]=2
return false
end
if cw:FindFirstChild"FilterV"or cw:GetAttribute"RayHandlerIG"then
ct[cw]=1
return true
end
if cu and cw:IsDescendantOf(cu)
and not cv[cw.Name]then
ct[cw]=1
return true
end
ct[cw]=0
end

return cw.Transparency>=1 and cw.Name~="MainPart"
end)

local cx=LPH_NO_VIRTUALIZE(function(cx,cy)
for cz=1,16 do
local cA=workspace:Raycast(cx,cy,cq)
if not cA then return nil end
if not cw(cA.Instance)then return cA.Position end

cd.Left-=1
local cB=cd.ServerScratch
cB[#cB+1]=cA.Instance
cq.FilterDescendantsInstances=cB
end

return nil
end)

local cy={
Thickness=0,
Walls=0,
Material="Unknown",
Name="Unknown",
Learned=false,
}

local cz={
Vector3.new(1,0,0),Vector3.new(0,0,1),Vector3.new(0,1,0),
-Vector3.new(1,0,0),-Vector3.new(0,0,1),-Vector3.new(0,1,0),
Vector3.new(1,1,0)/math.sqrt(2),Vector3.new(1,0,1)/math.sqrt(2),Vector3.new(0,1,1)/math.sqrt(2),
Vector3.new(-1,1,0)/math.sqrt(2),Vector3.new(-1,0,1)/math.sqrt(2),
-Vector3.new(1,0,1)/math.sqrt(2),-Vector3.new(-1,0,1)/math.sqrt(2),-Vector3.new(0,-1,1)/math.sqrt(2),
Vector3.new(1,1,1)/math.sqrt(3),Vector3.new(-1,1,1)/math.sqrt(3),Vector3.new(1,1,-1)/math.sqrt(3),
-Vector3.new(1,1,1)/math.sqrt(3),-Vector3.new(1,-1,1)/math.sqrt(3),
Vector3.new(1,2,0)/math.sqrt(5),Vector3.new(-1,2,0)/math.sqrt(5),Vector3.new(1,0,2)/math.sqrt(5),Vector3.new(-1,0,2)/math.sqrt(5),
-Vector3.new(-1,0,2)/math.sqrt(5),-Vector3.new(1,0,2)/math.sqrt(5),
}

local cA={
Vector3.new(0,1,0),
Vector3.new(0,-1,0),
Vector3.new(0,0,1),
Vector3.new(0,0,-1),
Vector3.new(1,0,0),
Vector3.new(-1,0,0),
}

local cB={
Vector3.new(1,0,0),Vector3.new(-1,0,0),
Vector3.new(0,1,0),Vector3.new(0,-1,0),
Vector3.new(0,0,1),Vector3.new(0,0,-1),
Vector3.new(1,1,0).Unit,Vector3.new(-1,1,0).Unit,
}

local cC={
"Fixed",
"Hemi",
"Bounce",
"Femboy",
"Random",
"Cardinals",
"Vector",
"Hammersley",
"Halo",
"Cylinder",
"Shell",
}

local cD={
"Head",
"Torso",
"HumanoidRootPart",
"Left Arm",
"Right Arm",
"Left Leg",
"Right Leg",
}

local cE=(function()
local cE={}
for cF,cG in ipairs(cC)do
cE[cG]=cF
end
return cE
end)()

local cF={
Head=4,
Torso=3,
HumanoidRootPart=2,
["Left Arm"]=1,
["Right Arm"]=1,
["Left Leg"]=1,
["Right Leg"]=1,
}

local function clearCache()
table.clear(b9)
table.clear(ca)
table.clear(cb)
table.clear(cc)
table.clear(ch)
table.clear(ct)
table.clear(cd.Scans)
cd.Scan=nil
cd.Last=nil
end

local function pace()
local cG=cd.Scan
if cG and os.clock()>cd.Deadline and coroutine.running()==cG.Thread then
coroutine.yield()
end
end

local function getHitRadius()
return math.clamp(tonumber(bG.path_Target_Shift_Range)or 3,0.1,ce)
end


local function getLead(cG)
local cH=bG.lead_Enabled and cG
and cG:FindFirstChild"HumanoidRootPart"
if not cH then return Vector3.zero end

local cI=os.clock()
if(cI-cj)>=0.25 then
cj=cI
local cJ,cK=pcall(function()
return ak.Network.ServerStatsItem["Data Ping"]:GetValue()/1000
end)
ci=(cJ and type(cK)=="number")and math.clamp(cK,0,1)or 0
end

local cJ=cH.AssemblyLinearVelocity
if ci<=0 or cJ.Magnitude<=0.1 then return Vector3.zero end
return cJ*(ci*(bG.lead_Scale/100))
end

local function scoreMethod(cG,cH,cI)
if not cE[cH]then return end

local cJ=cc[cG]
if not cJ then
cJ={}
cc[cG]=cJ
end

local cK=cJ[cH]or 0
if cI then
cJ[cH]=math.min(12,cK+3)
else
cJ[cH]=math.max(-6,cK-1)
end
end

local function noteShot(cG)
local cH=math.floor(tonumber(bG.path_Max_Miss)or 0)
if cH<=0 then return end

local cI=ca[cG]
local cJ=cI and cI[1]
if not cJ then return end

cJ.Shots=(cJ.Shots or 0)+1
if cJ.Shots<=cH then return end

table.remove(cI,1)
if#cI==0 then ca[cG]=nil end
b9[cG]=nil
end

local function rememberLine(cG,cH)
local cI=ca[cG]
if not cI then
cI={}
ca[cG]=cI
end

for cJ=#cI,1,-1 do
if cI[cJ].Method==cH.Method then
table.remove(cI,cJ)
end
end

table.insert(cI,1,cH)

for cJ=#cI,cl+1,-1 do
cI[cJ]=nil
end
end

local function getCursor(cG,cH,cI)
local cJ=cb[cG]
if not cJ then return 0 end
local cK=cJ[cH]
if not cK or cK<0 or cK>=cI then return 0 end
return cK
end

local function setCursor(cG,cH,cI)
local cJ=cb[cG]
if not cJ then
cJ={}
cb[cG]=cJ
end
cJ[cH]=cI
end

local function getPriorityParts(cG)
local cH={}
local cI={}
local cJ=bG.hitbox_Parts

for cK,cL in ipairs(cD)do
if cJ[cL]then
local cM=cG:FindFirstChild(cL)
if cM then
cH[#cH+1]=cM
cI[#cI+1]=cF[cL]or 1
end
end
end

return cH,cI
end

local cG=LPH_NO_VIRTUALIZE(function(cG,cH,cI)
local cJ=cH-cG
if cJ.Magnitude<=0.0001 then return true end

local cK
if bG.server_Ray_Rules then
cK=cx(cG,cJ)
if not cK then return true end
else
local cL=workspace:Raycast(cG,cJ,cn)
if not cL then return true end
cK=cL.Position
end

local cL=(cH-cK).Magnitude
if cI and cL<cf then return true,cL end

return false,cL
end)

local cH=LPH_NO_VIRTUALIZE(function(cH,cI,cJ)
local cK=cI-cH
local cL=cK.Magnitude
if cL<=0.0001 then return 0,0,nil,nil end

local cM=cK/cL

table.clear(cr)
for cN,cO in ipairs(cd.Base)do
cr[#cr+1]=cO
end
co.FilterDescendantsInstances=cr

local cN=0
local cO=0
local cP=0
local cQ
local cR

while true do
local cS=cL-cN
if cS<=0.0001 then break end

local cT=workspace:Raycast(
cH+cM*cN,cM*cS,co
)
if not cT then break end

cP+=1
if not cQ then
cQ=cT.Material
cR=cT.Instance and cT.Instance.Name or nil
end
if cP>cJ then return math.huge,cP,cQ,cR end

cs[1]=cT.Instance
cp.FilterDescendantsInstances=cs

local cU=workspace:Raycast(cI,-cM*cL,cp)
local h=(cT.Position-cH).Magnitude
local i=cU and(cU.Position-cH).Magnitude or cL
if i<h then i=h end

cO+=i-h

cr[#cr+1]=cT.Instance
co.FilterDescendantsInstances=cr

cN=i+0.05
end

return cO,cP,cQ,cR
end)

local function getScanInterval()
local cI=math.clamp(tonumber(bG.path_Scanning_Rate)or 50,5,100)
local cJ=math.max(1,60*(cI/100))
return 1/cJ
end

local function getEnabledMethods(cI,cJ)
local cK={}
local cL=bG.path_Scan_Types or{}
for cM,cN in ipairs(cC)do
if cL[cN]then cK[#cK+1]=cN end
end

local cM=cc[cJ]
if cM and#cK>1 then
table.sort(cK,function(cN,cO)
local cP=cM[cN]or 0
local cQ=cM[cO]or 0
if cP~=cQ then return cP>cQ end
return cE[cN]<cE[cO]
end)
end

if cI and#cK>1 then
local cN=table.find(cK,cI)
if cN and cN>1 then
table.remove(cK,cN)
table.insert(cK,1,cI)
end
end

return cK
end

local function getFixedPositions(cI,cJ,cK)
if not cK or cK<=0 then return{cI}end
local cL={cI}
local cM=CFrame.new(cI,cJ)*CFrame.Angles(0,0,math.rad(math.random(1,90)))
for cN,cO in ipairs(cz)do
cL[#cL+1]=cM*(cO*cK)
end
return cL
end

local function getHemiPositions(cI,cJ,cK,cL)
if not cK or cK<=0 or cL<=0 then return{cI}end
local cM={cI}
local cN=0.6180339887
local cO=cJ
if cO.Magnitude<=0.001 then cO=Vector3.new(0,0,-1)else cO=cO.Unit end

local cP=math.abs(cO.X)<0.9 and Vector3.new(1,0,0)or Vector3.new(0,1,0)
local cQ=cO:Cross(cP).Unit
local cR=cO:Cross(cQ).Unit

for cS=0,cL-1 do
local cT=cS*cN*2*math.pi
local cU=1-(cS+0.5)/cL
local h=math.sqrt(math.max(0,1-cU*cU))
local i=cK*(math.random()^(0.3333333333333333))
local j=cQ*(h*math.cos(cT))
+cR*(h*math.sin(cT))
+cO*cU
cM[#cM+1]=cI+j*i
end

return cM
end

local function getRandomOffsets(cI,cJ)
local cK={}
local cL=math.pi*2
for cM=1,cI do
local cN=cJ*(math.random()^(0.3333333333333333))
local cO=math.random()*2-1
local cP=cN*math.sqrt(math.max(0,1-cO*cO))
local cQ=math.random()*cL
cK[cM]=Vector3.new(
cP*math.cos(cQ),
cP*math.sin(cQ),
cN*cO
)
end
return cK
end

local function getCardinalOffsets(cI,cJ)
local cK={}
local cL=#cA
local cM=math.max(1,math.ceil(cI/cL))
for cN=1,cI do
local cO=math.floor((cN-1)/cL)
local cP=cA[(cN-1)%cL+1]
cK[cN]=cP*(cJ*(1-cO/cM))
end
return cK
end

local function getHammersleyOffsets(cI,cJ)
local cK={Vector3.new(0,0,0)}
local cL=math.pi*2
for cM=1,cI do
local cN=0.5
local cO=0
local cP=cM
while cP>0 do
if cP%2==1 then cO+=cN end
cP=math.floor(cP/2)
cN*=0.5
end

local cQ=cM/cI
local cR=cL*cO
local cS=math.acos(1-2*cQ)
local cT=math.sin(cS)
cK[#cK+1]=Vector3.new(
cJ*cT*math.cos(cR),
cJ*math.cos(cS),
cJ*cT*math.sin(cR)
)
end
return cK
end

local function getVectorOffsets(cI,cJ)
local cK={}
for cL=1,cI do
cK[cL]=Vector3.new(
(math.random()*2-1)*cJ,
(math.random()*2-1)*cJ,
(math.random()*2-1)*cJ
)
end
return cK
end

local function getFemboyOffsets(cI,cJ)
local cK={}
local cL=(1+math.sqrt(5))/2
local cM=math.pi*2*cL
for cN=0,cI-1 do
local cO=cN/math.max(cI,1)
local cP=math.acos(1-2*cO)
local cQ=cM*cN
local cR=math.sin(cP)*math.cos(cQ)
local cS=math.sin(cP)*math.sin(cQ)
local cT=math.cos(cP)
cK[#cK+1]=Vector3.new(cR*cJ,cS*cJ,cT*cJ)
end
return cK
end

local function getShellOffsets(cI,cJ)
local cK={}
for cL=1,#cA do
cK[cL]=cA[cL]*cJ
end

local cL=math.pi*2
for cM=1,cI do
local cN=math.random()*2-1
local cO=cJ*math.sqrt(math.max(0,1-cN*cN))
local cP=math.random()*cL
cK[#cK+1]=Vector3.new(
cO*math.cos(cP),
cO*math.sin(cP),
cJ*cN
)
end

return cK
end

local function offsetsToPositions(cI,cJ,cK,cL,cM)
local cN={}
if cK then cN[#cN+1]=cI end
if cL then cN[#cN+1]=cI+Vector3.new(0,cM,0)end
for cO,cP in ipairs(cJ)do
local cQ=cP.Magnitude
if cQ>cM then cP=cP*(cM/cQ)end
cN[#cN+1]=cI+cP
end
return cN
end

local function getHaloOffsets(cI,cJ,cK)
local cL=cK:Cross(Vector3.new(0,1,0))
if cL.Magnitude<=0.001 then cL=cK:Cross(Vector3.new(1,0,0))end
if cL.Magnitude<=0.001 then return{Vector3.zero}end
cL=cL.Unit

local cM=cK:Cross(cL)
if cM.Magnitude<=0.001 then return{Vector3.zero}end
cM=cM.Unit

local cN={}
local cO=math.pi*2
for cP=1,cI do
local cQ=cO*(cP-1)/cI
local cR=cP%2==0 and 0.55 or 1
cN[cP]=cL*(math.cos(cQ)*cJ*cR)
+cM*(math.sin(cQ)*cJ*cR)
end
return cN
end

local function getCylinderOffsets(cI,cJ)
local cK={}
local cL=math.pi*2
local cM=cJ*0.5
for cN=1,cI do
local cO=cL*(cN-1)/cI
local cP=0.5+(cN%3)*0.25
local cQ=((cN%5)-2)/2
cK[cN]=Vector3.new(
math.cos(cO)*cJ*cP,
cQ*cM,
math.sin(cO)*cJ*cP
)
end
return cK
end

local cI=0.8

local function getMethodPositions(cJ,cK,cL,cM,cN)
if cM<=0 or cN<=0 then return{cK}end

if cJ=="Fixed"then
return getFixedPositions(cK,cL,cM)

elseif cJ=="Hemi"then
local cO=cL-cK
if cO.Magnitude<=0.001 then return{cK}end
return getHemiPositions(cK,cO.Unit,cM,cN)

elseif cJ=="Femboy"then
local cO=getFemboyOffsets(cN,cM)
table.insert(cO,1,Vector3.zero)
return offsetsToPositions(cK,cO,false,false,cM)

elseif cJ=="Bounce"then
return offsetsToPositions(cK,getRandomOffsets(cN,cM),true,false,cM)

elseif cJ=="Random"then
return offsetsToPositions(cK,getRandomOffsets(cN,cM),true,true,cM)

elseif cJ=="Cardinals"then
return offsetsToPositions(cK,getCardinalOffsets(cN,cM),true,false,cM)

elseif cJ=="Vector"then
return offsetsToPositions(cK,getVectorOffsets(cN,cM),true,false,cM)

elseif cJ=="Hammersley"then
return offsetsToPositions(cK,getHammersleyOffsets(cN,cM),true,false,cM)

elseif cJ=="Halo"then
local cO=cL-cK
if cO.Magnitude<=0.001 then return{cK}end
return offsetsToPositions(cK,getHaloOffsets(cN,cM,cO.Unit),true,false,cM)

elseif cJ=="Cylinder"then
return offsetsToPositions(cK,getCylinderOffsets(cN,cM),true,false,cM)

elseif cJ=="Shell"then
return offsetsToPositions(cK,getShellOffsets(cN,cM),true,false,cM)
end

return{cK}
end

local function searchPath(cJ,cK,cL,cM,cN)
local cO=math.max(1,math.floor(tonumber(bG.path_Candidates)or 120))

local cP={Gap=math.huge}
local cQ=cg

for cR,cS in ipairs(cL)do
pace()
cd.Left-=1
local cT=cS.Position+cQ
local cU,h=cG(cJ.Position,cT,true)
if cU then
return cJ.Position,cT,cS,"Direct"
end
if h and h<cP.Gap then
cP.Gap=h
cP.From=cJ.Position
cP.To=cT
cP.BestPart=cS
cP.BestMethod="Direct"
end
end

local cR=getEnabledMethods(cN,cK)
if#cR==0 then return nil end

local cS=math.clamp(tonumber(bG.path_Origin_Shift_Range)or 19.00,0.1,19.50)
local cT=getHitRadius()
local cU=math.max(1,math.floor(tonumber(bG.path_Origin_Scans)or 20))
local h=math.max(1,math.floor(tonumber(bG.path_Hit_Scans)or 20))

local i=#cL
local j=math.clamp(tonumber(bG.hitbox_Bias)or 100,0,100)/100
local k=0
for l=1,i do
k+=cM[l]
end

local l=0
local m=cO
local function tryMethod(n,o,p)
if l>=m or cd.Left<=0 then return false,true end
pace()
l+=1
cd.Left-=1

local q,r=cG(n,o,p)
if not q and cP.Part and r and r<cP.Gap then
cP.Gap=r
cP.From=n
cP.To=o
cP.BestPart=cP.Part
cP.BestMethod=cP.Method
end

return q,l>=m or cd.Left<=0
end

local n=cL[1].Position+cQ

for o,p in ipairs(cR)do
l=0
m=cO

if cd.Left<=0 then break end

if p=="Bounce"then
local q=#cB
local r=getCursor(cK,"Bounce",q)
local s=0

while s<q do
local t=(r+s)%q
local u=cB[t+1]
s+=1

local v=cJ.Position+u*(cS*cI)
local w,x=tryMethod(cJ.Position,v)

if w then
for y,z in ipairs(cL)do
local A=getMethodPositions(
p,z.Position+cQ,v,cT,h
)

cP.Part=z
cP.Method=p

for B,C in ipairs(A)do
local D,E=tryMethod(v,C,true)
if D then
setCursor(cK,"Bounce",t)
scoreMethod(cK,p,true)
return v,C,z,p
end
if E then break end
end

cP.Part=nil

if l>=m then break end
end
end

if x or l>=m then break end
end

setCursor(cK,"Bounce",(r+s)%q)

else
local q=getMethodPositions(
p,cJ.Position,n,cS,cU
)

local r=0

for s,t in ipairs(cL)do
r+=cM[s]

if s==i then
m=cO
else
local u=s/i
local v=r/k
local w=u+(v-u)*j
m=math.clamp(
math.floor(cO*w+0.5),
s,
cO
)
end

local u=getMethodPositions(
p,t.Position+cQ,cJ.Position,cT,h
)

local v=#q
local w=#u*v

if w>0 then
local x=p..t.Name
local y=getCursor(cK,x,w)
local z=0

cP.Part=t
cP.Method=p

while z<w do
local A=(y+z)%w
local B=u[math.floor(A/v)+1]
local C=q[A%v+1]
z+=1

local D,E=tryMethod(C,B,true)
if D then
setCursor(cK,x,A)
scoreMethod(cK,p,true)
return C,B,t,p
end
if E then break end
end

setCursor(cK,x,(y+z)%w)
cP.Part=nil
end

if l>=cO then break end
end
end

if l>0 then
scoreMethod(cK,p,false)
end
end

return nil,nil,nil,nil,cP
end

local function computePath(cJ,cK)
local cL,cM=getPriorityParts(cK)
if#cL==0 then return nil end

local cN={am,al.Character,cK}
local cO={}
for cP,cQ in ipairs(cN)do
cO[cP]=cQ
end
cd.Base=cN
cd.ServerScratch=cO
cn.FilterDescendantsInstances=cN
cq.FilterDescendantsInstances=cO

local cP=cK:FindFirstChild"HumanoidRootPart"

cf=0
if bG.hit_Slack then
local cQ=math.max(0,tonumber(bG.hit_Slack_Range)or 25)
if bG.hit_Slack_Velocity and cP then
cQ+=cP.AssemblyLinearVelocity.Magnitude
end
cf=cQ
end

cg=getLead(cK)

local cQ=cd.Scan
if cQ then
cQ.Base=cN
cQ.Scratch=cO
cQ.Slack=cf
cQ.Lead=cg
end

local cR=bG.wall_Bang==true
local cS=math.max(0.1,tonumber(bG.wall_Thickness)or 4)
local cT=math.max(1,math.floor(tonumber(bG.wall_Count)or 1))

local cU=ca[cK]
if cU then
local h=1
while h<=#cU do
local i=cU[h]
local j=i.Part

if not j
or not j.Parent
or not table.find(cL,j)
or(i.Wall and not cR)then
table.remove(cU,h)
else
pace()
local k=cJ.Position+i.OriginOffset
local l=j.Position+cg+i.HitOffset
local m

if i.Wall then
local n,o,p,q=
cH(k,l,cT)
cd.Left-=o*2+1

local r,s=cS,false
if b8 then
r,s=b8(
p and p.Name or nil,q,cS
)
end

m=o>0 and n<=r
if m then
cy.Thickness=n
cy.Walls=o
cy.Material=p and p.Name or"Unknown"
cy.Name=q or"Unknown"
cy.Learned=s
end
else
cd.Left-=1
m=cG(k,l,true)
end

if m then
i.Fails=0
if h>1 then
table.remove(cU,h)
table.insert(cU,1,i)
end
return k,l,j,i.Method,true,false,i.Wall==true
end

i.Fails=(i.Fails or 0)+1
if i.Fails>=cm then
table.remove(cU,h)
else
h+=1
end
end
end

if#cU==0 then ca[cK]=nil end
end

local h=bG.shot_Cache and ch[cK]or nil
if h then
local i=math.max(0,tonumber(bG.shot_Cache_Tolerance)or 0.6)
local j=math.clamp(tonumber(bG.path_Origin_Shift_Range)or 19,0.1,19.5)+i
local k=getHitRadius()+i
local l=1

while l<=#h do
local m=h[l]
local n=m.Part

if not n or not n.Parent or not table.find(cL,n)then
table.remove(h,l)
else
pace()
local o=n.Position+cg

if cd.Left>0
and(cJ.Position-m.Origin).Magnitude<=j
and(o-m.Goal).Magnitude<=k then
cd.Left-=1
if cG(m.Origin,m.Goal,true)then
return m.Origin,m.Goal,n,m.Method,true,false,false
end
end

l+=1
end
end

if#h==0 then ch[cK]=nil end
end

if cd.Left<=0 then return nil,nil,nil,nil,false,true end

local i,j,k,l,m=searchPath(
cJ,cK,cL,cM,
cU and cU[1]and cU[1].Method
)

local n=false

if not i
and cR
and m
and m.BestPart
and m.BestPart.Parent then
pace()
local o,p,q,r=
cH(m.From,m.To,cT)
cd.Left-=p*2+1

local s,t=cS,false
if b8 then
s,t=b8(
q and q.Name or nil,r,cS
)
end

if p>0 and o<=s then
i=m.From
j=m.To
k=m.BestPart
l=m.BestMethod
n=true

cy.Thickness=o
cy.Walls=p
cy.Material=q and q.Name or"Unknown"
cy.Name=r or"Unknown"
cy.Learned=t
end
end

if i then
rememberLine(cK,{
OriginOffset=i-cJ.Position,
HitOffset=j-(k.Position+cg),
Part=k,
Method=l,
Wall=n,
Fails=0,
Shots=0,
})

if bG.shot_Cache and not n then
local o=ch[cK]
if not o then
o={}
ch[cK]=o
end

table.insert(o,1,{
Origin=i,
Goal=j,
Part=k,
Method=l,
})

local p=math.max(1,math.floor(tonumber(bG.shot_Cache_Size)or 5))
for q=#o,p+1,-1 do
o[q]=nil
end
end
end

return i,j,k,l,false,false,n
end

local function findPath(cJ,cK)
local cL=os.clock()
local cM=cK and cK:FindFirstChild"HumanoidRootPart"
if not cM then return nil end

local cN=b9[cK]
local cO=getScanInterval()

if(cL-cd.Time)>=cO then
cd.Time=cL
cd.Left=math.max(1,math.floor(tonumber(bG.path_Ray_Budget)or 1500))
end

if cN and(cL-cN.Time)<cO then
if not cN.Found then return nil end
if not cN.HitPart or not cN.HitPart.Parent then return nil end

local cP=cJ.Position-cN.LocalPosition
local cQ=cM.Position-cN.TargetPosition

if cP.Magnitude>ck
or cQ.Magnitude>ck then
return nil
end

if cN.Wall then
cy.Thickness=cN.WallThickness or 0
cy.Walls=cN.WallCount or 0
cy.Material=cN.WallMaterial or"Unknown"
cy.Name=cN.WallName or"Unknown"
cy.Learned=cN.WallLearned==true
end

return cN.ShootPosition+cP,
cN.HitPosition+cQ,
cN.HitPart,
cN.Method,
true,
cN.Wall
end

local cP=cd.Scans
local cQ=cP[cK]
if cQ and(cQ.Root~=cJ or cL-cQ.Time>0.25)then
cP[cK]=nil
cQ=nil
end
if cL>cd.Deadline then return nil end

if not cQ then
cQ={Root=cJ,Thread=coroutine.create(computePath)}
cP[cK]=cQ
end
cQ.Time=cL

cd.Scan=cQ
if cQ.Base and cd.Last~=cQ then
cd.Base=cQ.Base
cd.ServerScratch=cQ.Scratch
cn.FilterDescendantsInstances=cQ.Base
cq.FilterDescendantsInstances=cQ.Scratch
cf=cQ.Slack
cg=cQ.Lead
end
cd.Last=cQ

local cR,cS,cT,cU,h,i,j,k=
coroutine.resume(cQ.Thread,cJ,cK)
cd.Scan=nil
if coroutine.status(cQ.Thread)~="dead"then return nil end
if cP[cK]==cQ then cP[cK]=nil end
if not cR or j then return nil end

b9[cK]={
Time=cL,
LocalPosition=cJ.Position,
TargetPosition=cM.Position,
Found=cS~=nil,
ShootPosition=cS,
HitPosition=cT,
HitPart=cU,
Method=h,
Wall=k,
WallThickness=k and cy.Thickness or nil,
WallCount=k and cy.Walls or nil,
WallMaterial=k and cy.Material or nil,
WallName=k and cy.Name or nil,
WallLearned=k and cy.Learned or nil,
}

return cS,cT,cU,h,i,k
end

return{
ClearCache=clearCache,
Find=findPath,
NoteShot=noteShot,
Frame=function()
local cJ=os.clock()
local cK=math.clamp(tonumber(bG.path_Frame_Time)or 4,1,16)
cd.Deadline=cJ+cK/1000

for cL,cM in pairs(cd.Scans)do
if cJ-cM.Time>0.25 then cd.Scans[cL]=nil end
end
end,
Lead=getLead,
HitRadius=getHitRadius,
Parts=getPriorityParts,
Bones=cD,
WallInfo=cy,
}
end)()
rat_hookBootLog"ragebot built"

local ca={
Enabled=false,
ShowMethod=true,
ShowCache=true,
Lifetime=4,
Window=0.9,
WallColor=Color3.fromRGB(255,200,0),
Pending={},
Health=setmetatable({},{__mode="k"}),
}

local cb={
Enabled=false,
Adaptive=false,
Http=game:GetService"HttpService",
Path="rat.hook/Wallbang/wallbang.json",
Version=2,
Buckets={},
Samples={},
SampleLimit=400,
BucketLimit=600,
MinSamples=12,
NameSamples=6,
Explore=10,
RiseRate=0.35,
FallRate=0.15,
RateFloor=0.25,
RateDecay=0.97,
SaveInterval=30,
SavedAt=0,
Dirty=false,
Loaded=false,
Capable=(writefile and readfile and isfile)and true or false,
}

cb.Load=function()
if cb.Loaded or not cb.Capable then return end
cb.Loaded=true

local cc,cd=pcall(readfile,cb.Path)
if not cc or type(cd)~="string"or cd==""then return end

local ce
cc,ce=pcall(cb.Http.JSONDecode,cb.Http,cd)
if not cc or type(ce)~="table"then return end

if type(ce.Buckets)=="table"then cb.Buckets=ce.Buckets end
if ce.Version==cb.Version and type(ce.Samples)=="table"then
cb.Samples=ce.Samples
end
end

cb.Save=function()
if not cb.Capable then return end

if isfolder and makefolder and not isfolder"rat.hook"then
pcall(makefolder,"rat.hook")
end

local cc,cd=pcall(cb.Http.JSONEncode,cb.Http,{
Version=cb.Version,
Columns="weapon,wall,material,name,thickness,walls,distance,method,learned,registered",
Buckets=cb.Buckets,
Samples=cb.Samples,
})
if not cc then return end

pcall(writefile,cb.Path,cd)
cb.Dirty=false
end

cb.KeyFor=function(cc)
local cd=al.Character
local ce=cd and cd:FindFirstChildOfClass"Tool"
return(ce and ce.Name or"None").."|"..(cc or"Unknown")
end

cb.Update=function(cc,cd,ce,cf)
local cg=cb.Buckets[cc]

if not cg then
if not cf then return end

local ch=0
for ci in pairs(cb.Buckets)do ch+=1 end
if ch>=cb.BucketLimit then return end

cg={
Shots=0,
Hits=0,
Limit=ce and cd or cd*0.6,
HitMax=0,
MissMin=-1,
}
cb.Buckets[cc]=cg
end

cg.Shots+=1

if ce then
cg.Hits+=1
if cd>cg.HitMax then cg.HitMax=cd end
if cd>cg.Limit then
cg.Limit+=(cd-cg.Limit)*cb.RiseRate
end
else
if cg.MissMin<0 or cd<cg.MissMin then
cg.MissMin=cd
end
if cd<cg.Limit then
cg.Limit-=(cg.Limit-cd)*cb.FallRate
end
if cg.Shots>=cb.MinSamples
and(cg.Hits/cg.Shots)<cb.RateFloor then
cg.Limit*=cb.RateDecay
end
end
end

cb.Observe=function(cc,cd)
if not cb.Enabled or not cc then return end

if cc.Wall then
local ce=(cc.Weapon or"None").."|"..(cc.Material or"Unknown")
cb.Update(ce,cc.Thickness,cd,true)
cb.Update(
ce.."|"..(cc.Name or"Unknown"),cc.Thickness,cd,true
)
end

cb.Samples[#cb.Samples+1]={
cc.Weapon or"None",
cc.Wall and 1 or 0,
cc.Material or"-",
cc.Name or"-",
math.floor((cc.Thickness or 0)*100+0.5)/100,
cc.Walls or 0,
math.floor((cc.Distance or 0)*10+0.5)/10,
cc.Method or"-",
cc.Learned and 1 or 0,
cd and 1 or 0,
}

local ce=#cb.Samples-cb.SampleLimit
if ce>0 then
for cf=1,ce do
table.remove(cb.Samples,1)
end
end

cb.Dirty=true
end

b8=function(cc,cd,ce)
if not cb.Adaptive then return ce,false end

local cf=cb.KeyFor(cc)
local cg=cb.Buckets[cf.."|"..(cd or"Unknown")]

if not cg or cg.Shots<cb.NameSamples then
cg=cb.Buckets[cf]
if not cg or cg.Shots<cb.MinSamples then return ce,false end
end

local ch=cg.Limit
if math.random(1,100)<=cb.Explore then
ch*=1.4
end

return ch,true
end

ca.Report=function(cc,cd,ce)
if not ca.Enabled then return end

local cf={
{"Hit ","FontColor"},
{cc.Name,"AccentColor"},
{" for ","FontColor"},
{tostring(math.floor(cd+0.5)),"RiskColor"},
{" damage","FontColor"},
}

if ca.ShowMethod and ce and ce.Method then
cf[#cf+1]={" using ","FontColor"}
cf[#cf+1]={ce.Method,"AccentColor"}
end

if ce and ce.Wall then
local cg=" [wall"

if ce.Material and ce.Material~="Unknown"then
cg..=" "..ce.Material
end

if ce.Thickness then
cg..=string.format(" %.1fst",ce.Thickness)
end

cf[#cf+1]={cg.."]",ca.WallColor}
end

if ca.ShowCache and ce then
cf[#cf+1]={ce.Cached and" [cache]"or" [fresh]","OutlineColor"}
end

aa:NotifyRich(cf,ca.Lifetime)
end

ca.Track=function(cc,cd,ce,cf,cg,ch)
if not cc then return end
if not ca.Enabled and not cb.Enabled then return end

local ci=b9.WallInfo

ca.Pending[cc]={
Time=os.clock(),
Method=cd,
Cached=ce==true,
Wall=cf==true,
Weapon=cg,
Distance=ch,
Material=cf and ci.Material or nil,
Name=cf and ci.Name or nil,
Thickness=cf and ci.Thickness or nil,
Walls=cf and ci.Walls or nil,
Learned=cf and ci.Learned or nil,
}
end

aa:GiveSignal(ah.Heartbeat:Connect(function()
if not ca.Enabled and not cb.Enabled then return end

local cc=os.clock()

for cd,ce in ipairs(af:GetPlayers())do
if ce~=al then
local cf=ce.Character
local cg=cf and cf:FindFirstChildOfClass"Humanoid"

if cg then
local ch=ca.Health[ce]

if not ch or ch.Character~=cf then
ca.Health[ce]={Character=cf,Last=cg.Health}
else
local ci=ch.Last
local cj=cg.Health
ch.Last=cj

if cj<ci then
local ck=ca.Pending[ce]
if ck and(cc-ck.Time)<=ca.Window then
ca.Pending[ce]=nil
cb.Observe(ck,true)
ca.Report(ce,ci-cj,ck)
end
end
end
end
end
end

for cd,ce in pairs(ca.Pending)do
if(cc-ce.Time)>ca.Window then
ca.Pending[cd]=nil
cb.Observe(ce,false)
end
end

if cb.Dirty and(cc-cb.SavedAt)>=cb.SaveInterval then
cb.SavedAt=cc
cb.Save()
end
end))


local cc={AKM=
9,["AKS-74U"]=9,["AKS-74U-X"]=9,
["G-17"]=7,SKS=7,BFG=
1,Hawkeye=1,Savage=1,Scout=1,Deagle=
4.3,
["FN-FAL"]=8,["FN-FAL-S"]=8,
["FNP-45"]=6.9,
["G-18"]=50,["G-18-X"]=50,["MAC-10"]=50,["MAC-10-S"]=50,
["Ithaca-37"]=0.8,["Sawn-Off"]=0.8,["Super-Shorty"]=0.8,M1911=
6.5,
["M4A1-1"]=50,["M4A1-S"]=50,MP5=50,Tommy=50,["Tommy-S"]=50,
["UMP-45"]=30,["UMP-45-S"]=30,MP7=
50,["MP7-S"]=50,M60=
45,Magnum=
2,Mare=
1,
["SCAR-H-1"]=30,["SCAR-H-X"]=30,Uzi=30,["Uzi-S"]=30,
}

bI.UnknownGap=0.125
bI.Configs=setmetatable({},{__mode="k"})

bI.Info=function(cd)
local ce=bI.Configs[cd]
if ce~=nil then return ce end

local cf=false
local cg=cd:FindFirstChild"Config"

if cg and cg:IsA"ModuleScript"then
local ch,ci=pcall(require,cg)
if ch and type(ci)=="table"then
local cj=tonumber(ci.FireRate)or 0
local ck=ci.FireModeSettings

if type(ck)=="table"and ck.CanSwitch then
if ck.SwitchTo=="Burst"then
cj=tonumber(ck.BurstRate)or cj
end
local cl=tonumber(ck.SemiRate)
if cl and cl>cj then cj=cl end
end

local cl=ci.ShotgunSettings
local cm=type(cl)=="table"

cf={
Rate=cj,
MagSize=tonumber(ci.MagSize)or 0,
ReloadTime=tonumber(ci.ReloadTime)or 2,
ShellReload=cm and cl.ShotgunReload==true,
ShellTime=math.max(cm and tonumber(cl.ShellInTime)or 0,0.25),
}
end
end

bI.Configs[cd]=cf
return cf
end

bI.Rate=function(cd)
local ce=bI.Info(cd)
if ce and ce.Rate>0 then return ce.Rate end
return cc[cd.Name]or 0
end

bI.FireGap=function(cd)
local ce=bI.Rate(cd)
if ce<=0 then return bI.UnknownGap end

if bG.fire_Rate_Per_Weapon then
return 1/ce
end

return math.max(1/ce-0.04,0)
end

local cd={"Front","Back","Left","Right","Top","Bottom"}

local function buildRageSurface(ce,cf,cg)
if bG.surface_mode=="None"then return nil end

if bG.surface_mode~="Direct"then
return{
cd[math.random(1,6)],
UDim2.new(math.random()*0.9+0.05,-3,math.random()*0.9+0.05,-3),
Vector2.new(10,20),
}
end

local ch=cf-cg
if ch.Magnitude<=1e-6 then ch=Vector3.new(0,0,-1)end

local ci=ce.CFrame
local cj=ci:VectorToObjectSpace(ch.Unit)
local ck=ce.Size
local cl=ck*0.5
local cm=ci:PointToObjectSpace(cf)

local cn,co,cp=math.abs(cj.X),math.abs(cj.Y),math.abs(cj.Z)
local cq,cr,cs

if cp>=cn and cp>=co then
cq=cj.Z>0 and"Front"or"Back"
cr=(cm.X+cl.X)/ck.X
cs=(cl.Y-cm.Y)/ck.Y
elseif cn>=co then
cq=cj.X>0 and"Left"or"Right"
cr=(cm.Z+cl.Z)/ck.Z
cs=(cl.Y-cm.Y)/ck.Y
else
cq=cj.Y>0 and"Bottom"or"Top"
cr=(cm.X+cl.X)/ck.X
cs=(cm.Z+cl.Z)/ck.Z
end

return{
cq,
UDim2.new(math.clamp(cr,0,1),-3,math.clamp(cs,0,1),-3),
Vector2.new(10,20),
}
end

local function pingRageShotCheck(ce)
if not bS then return end

local cf=ag:FindFirstChild"Values"
local cg=cf and cf:FindFirstChild"ServerTick"
if not cg then return end

local ch={}
for ci=1,math.random(2,5)do
ch[string.format("%x",math.random(256,4095))]=math.random()*2-1
end

pcall(
bS.FireServer,bS,
ce,cg.Value*2-91873,ch
)
end

bI.ReloadOpen=function(ce,cf,cg)
if(cg-bH.ReloadDone)<0.6 then
return
end

bH.ReloadTool=ce
bH.ReloadSent=cg
bH.ReloadAck=0
bH.ReloadTick=bI.ClientTick()
bR:FireServer(bI.SecurityCode(),bL,ce,math.random(),nil)
end

bI.Reload=function(ce)
local cf=os.clock()
if(cf-bH.LastReload)<0.1 then return end
bH.LastReload=cf

local cg=bI.Info(ce)
local ch=ce:FindFirstChild"Values"

if bH.ReloadTool~=ce then
bH.ReloadTool=nil
bH.ReloadSent=0
bH.ReloadTick=nil
bH.ReloadAck=0
end

if not bH.ReloadTool then
bI.ReloadOpen(ce,ch,cf)
return
end

if bH.ReloadAck==0 then
local ci=bH.ReloadTick
if ci~=nil and bI.ClientTick()==ci then
if(cf-bH.ReloadSent)<1 then return end

end
bH.ReloadAck=cf
end

local ci=ch and ch:FindFirstChild"SERVER_Ammo"
local cj=ch and ch:FindFirstChild"SERVER_StoredAmmo"
local ck=ch and ch:FindFirstChild"Ammo"
local cl=ch and ch:FindFirstChild"StoredAmmo"
local cm=(cg and tonumber(cg.MagSize))or 0

if cg and cg.ShellReload then
local cn=ci and ci.Value or 0
if ck and ck.Value<cn then cn=ck.Value end

local co=cj and cj.Value or 0
if cl and cl.Value>co then co=cl.Value end

if(cm>0 and cn>=cm)or co<=0 then
bH.ReloadTool=nil
bH.ReloadSent=0
bH.ReloadTick=nil
bH.ReloadAck=0
bH.ReloadDone=cf
return
end

if(cf-bH.LastShell)<((cg and tonumber(cg.ShellTime))or 0.4)then return end
bH.LastShell=cf
bR:FireServer(bI.SecurityCode(),bI.ShellToken,ce,nil,nil)
return
end

if bG.reload_Mode=="Spam"then
if(cf-(bH.SpamAt or 0))<0.1 then return end
bH.SpamAt=cf
bR:FireServer(bI.SecurityCode(),bI.ShellToken,ce,nil,nil)
return
end

if(cf-bH.ReloadAck)<bI.ReloadSpan(cg)then return end

bH.ReloadTool=nil
bH.ReloadSent=0
bH.ReloadTick=nil
bH.ReloadAck=0
bH.ReloadDone=cf
bR:FireServer(bI.SecurityCode(),bI.ShellToken,ce,nil,nil)
end

local function fireRageShot()
local ce=al.Character
local cf=ce and ce:FindFirstChild"HumanoidRootPart"
local cg=ce and ce:FindFirstChildOfClass"Tool"
if not cf or not cg then return end

local ch=cg:FindFirstChild"Values"
local ci=cg:FindFirstChild"Hitmarker"
local cj=ch and ch:FindFirstChild"SERVER_Ammo"
local ck=ch and ch:FindFirstChild"SERVER_StoredAmmo"
local cl=ch and ch:FindFirstChild"Ammo"
local cm=ch and ch:FindFirstChild"StoredAmmo"
if not cj or not ck then return end

local cn=cl and cl.Value or cj.Value
local co=cm and cm.Value or ck.Value

if cn<=0 then
if co>0 and cg.Parent and not bH.Unloaded then
bI.Reload(cg)
end
return
end

local cp=bI.FireGap(cg)
if cp>0 and(os.clock()-bH.LastFire)<cp then return end

local cq=bI.Info(cg)
if cq and cq.ShellReload
and cq.MagSize>0
and cn<cq.MagSize
and co>0 then
bI.Reload(cg)
end

local cr=b7()
if#cr==0 then return end

b9.Frame()

local cs
local ct,cu,cv
local cw,cx,cy

for cz,cA in ipairs(cr)do
local cB=cA.Character
if cB and(
not bG.check_ForceField
or not cB:FindFirstChildOfClass"ForceField"
)then
ct,cu,cv,cw,cx,cy=
b9.Find(cf,cB)
if ct then
cs=cB
if ao(cA.Player)=="Enemy"then
bG.locked_Target=cA.Player
end
break
end
end
end
if not ct then return end

if not cs
or(bG.check_ForceField and cs:FindFirstChildOfClass"ForceField")then
return
end


local cz=af:GetPlayerFromCharacter(cs)
if cz then
bH.LastShotTarget=cz
bH.LastShotTargetCharacter=cs
bH.LastShotTargetTime=os.clock()
bH.StickyTarget=cz
hitChamsTrackPlayer(cz,"Ragebot")
ca.Track(
cz,cw,cx,cy,
cg.Name,(cu-ct).Magnitude
)
end

local cA=cu-ct
if cA.Magnitude<=0.0001 then return end

local cB=cA.Unit
local cC=cu-(cv.Position+b9.Lead(cs))
local cD=bI.ShotId()

bH.ShotInProgress=true
g.rat_hook_rage_shooting=true
bH.LastFire=os.clock()

bP:FireServer(
bI.SecurityCode(),cD,cg,bJ,ct,{cB},false,nil
)
if ar.On then
crTracer(ct,cu,ar.Col)
end

local cE=math.clamp(tonumber(bG.fire_Rate)or 50,0,100)

task.wait((1-cE/100)*0.2)

local cF=cs:FindFirstChildOfClass"Humanoid"

local cG=bH.Unloaded
or not bG.enabled
or al.Character~=ce
or cg.Parent==nil
or cv==nil
or cv.Parent==nil
or cs.Parent==nil
or(cF~=nil and cF.Health<=0)

if not cG then
local cH=b9.HitRadius()
if cC.Magnitude>cH then
cC=cC.Unit*cH
end

local cI=cv.Position+b9.Lead(cs)+cC
local cJ=cI-ct

if cJ.Magnitude>0.0001 then
cu=cI
cB=cJ.Unit
end

bQ:FireServer(bM,cg,cD,1,cv,cu,cB,
nil,buildRageSurface(cv,cu,ct),nil,nil)

pingRageShotCheck(cg)
b9.NoteShot(cs)
if cl and cl.Parent then
cl.Value=math.max(cl.Value-1,0)
end
if cm and cm.Parent and ck.Parent then
cm.Value=ck.Value
end
if bG.show_Hitmarker
and ci
and ci.Parent
and ci:IsA"BindableEvent"then
ci:Fire(cv)
end
end

bH.ShotInProgress=false
g.rat_hook_rage_shooting=false
end

task.spawn(function()
while not bH.Unloaded do
if bG.enabled and bP and bQ and bR then
pcall(fireRageShot)

bH.ShotInProgress=false
g.rat_hook_rage_shooting=false
end
ah.RenderStepped:Wait()
end
end)

bH.FovConnection=ah.RenderStepped:Connect(function()
if bG.enabled and bG.show_Fov and bG.fov_Limit
and(aa.IsMobile or aa.WindowFocused~=false)then
if not bH.FovCircle then
bH.FovCircle=createFovCircle("RagebotFov",false,10)
end

local ce=bH.FovCircle
local cf=getAimScreenPosition()
if aa.IsMobile then
updateMobileFovCircle(ce,cf,bG.fov_Radius,bG.fov_Color,true)
else
ce.Position=cf
ce.Radius=bG.fov_Radius
ce.Color=bG.fov_Color
ce.Visible=true
end
elseif bH.FovCircle then
removeFovCircle(bH.FovCircle)
bH.FovCircle=nil
end

if bG.enabled and bG.show_Target_Line then local
ce, cf, cg=findRageTarget()
local ch=cf and(cf:FindFirstChild"Head"or cg)
local ci,cj

if ch then
ci,cj=am:WorldToViewportPoint(ch.Position)
end

if ch and cj and ci.Z>0 then
if not bH.TargetLine then
local ck=Drawing.new"Line"
ck.Thickness=1
ck.Transparency=1
bH.TargetLine=ck
end

local ck=bH.TargetLine
ck.From=getAimScreenPosition()
ck.To=Vector2.new(ci.X,ci.Y)
ck.Color=bG.target_Line_Color
ck.Visible=true
elseif bH.TargetLine then
bH.TargetLine.Visible=false
end
elseif bH.TargetLine then
bH.TargetLine:Remove()
bH.TargetLine=nil
end
end)
aa:GiveSignal(bH.FovConnection)

function bH.Unload(ce)
if ce.Unloaded then return end

ce.Unloaded=true
ce.ShotInProgress=false
g.rat_hook_rage_shooting=false
ce.StickyTarget=nil
bG.enabled=false
resetRageTargetCache()
hitChamsCleanup()

b1()

if ce.FovConnection then
ce.FovConnection:Disconnect()
ce.FovConnection=nil
end
if ce.FovCircle then
removeFovCircle(ce.FovCircle)
ce.FovCircle=nil
end
if ce.TargetLine then
ce.TargetLine:Remove()
ce.TargetLine=nil
end


g.rat_hookRagebotCleanup=nil
end

g.rat_hookRagebotCleanup=function()
bH:Unload()
end

aa:OnUnload(function()
bH:Unload()
end)

local ce
ce=aO:AddToggle('RageBotToggle',{
Text="Enabled",
Default=false,
Risky=true,
Tooltip="Automatically selects a valid target and fires when a configured path is available.",
Callback=function(cf)
if cf and not(bP and bQ and bR)then
bG.enabled=false
task.defer(function()
if ce.Value then ce:SetValue(false)end
end)
notify("Rage Bot","Required remotes not found",3)
return
end

bG.enabled=cf
if not cf then
bH.StickyTarget=nil
end
end,
})

ce:AddKeyPicker('RageBotKey',{
Default='None',
Mode="Toggle",
Text='Ragebot',
Callback=function(cf)
ce:SetValue(cf)
end,
})

aO:AddDropdown('RageReloadMode',{
Text="Auto Reload",
Values={"On Empty","Spam"},
Default="On Empty",
Tooltip="On Empty reloads like a normal player. Spam asks the server for ammo every 100 ms.",
Callback=function(cf)bG.reload_Mode=cf end,
})

aQ:AddToggle('RagePriorityOnly',{
Text="Priority Only",
Default=false,
Tooltip="Only targets players marked as Enemy in the player list.",
Callback=function(cf)bG.priority_Only=cf end,
})

aQ:AddDropdown('RageHitboxParts',{
Text="Hitboxes",
Values=b9.Bones,
Default={"Head","Torso"},
Multi=true,
AllowNull=false,
Tooltip="R6 bones the scan may aim at.",
Callback=function(cf)
local cg=bG.hitbox_Parts
for ch,ci in ipairs(b9.Bones)do
cg[ci]=cf[ci]==true
end
b9.ClearCache()
end,
})

aQ:AddSlider('RageHitboxBias',{
Text="Hitbox Bias",
Min=0,
Max=100,
Default=100,
Rounding=0,
Suffix="%",
Tooltip="How the scan budget is split across the selected hitboxes.",
Callback=function(cf)
bG.hitbox_Bias=cf
b9.ClearCache()
end,
})

aQ:AddToggle('RageStickyTarget',{
Text="Sticky Target",
Default=true,
Tooltip="Sticks to the current target instead of re-picking one every frame.",
Callback=function(cf)
bG.target_Sticky=cf
if not cf then
bH.StickyTarget=nil
end
end,
})

aQ:AddSlider('RageTargetSwitchMargin',{
Text="Switch Margin",
Min=0,
Max=100,
Default=25,
Rounding=0,
Suffix="%",
Tooltip="How much better a rival must rank before it steals focus from the current target.",
Callback=function(cf)
bG.target_Switch_Margin=cf
end,
})

aQ:AddDropdown('RageTargetSelection',{
Text="Target Selection",
Values={"Cursor","Distance","Lowest HP"},
Default="Cursor",
Multi=false,
Tooltip="Chooses targets by screen distance, world distance, or lowest current health after all filters are applied.",
Callback=function(cf)
bG.target_Selection=cf
bG.locked_Target=nil
end,
})

aQ:AddSlider('RageMaxDistance',{
Text="Maximum Distance",
Min=100,
Max=5000,
Default=5000,
Rounding=0,
Suffix="st",
Tooltip="Completely excludes targets farther than this distance before target sorting and path finding.",
Callback=function(cf)
bG.max_Distance=cf
bG.locked_Target=nil
end,
})

local cf=aO:AddToggle('RageSpectateTarget',{
Text="Spectate Target",
Default=false,
Tooltip="Spectates the player selected by the configured Spectate Mode.",
Callback=function(cf)
if cf then
enableSpectateEnemy()
else
disableSpectateEnemy()
end
end,
})

aO:AddDropdown('RageSpectateMode',{
Text="Spectate Mode",
Values={"Rage Target","Nearest Enemy","Manual Enemy"},
Default="Rage Target",
Multi=false,
Tooltip="Follows the Ragebot target, the nearest Enemy, or your player list pick.",
Callback=function(cg)
br.Mode=cg
br.Target=nil
end,
})

cf:AddKeyPicker('RageSpectateTargetKey',{
Default='None',
Mode="Toggle",
Text='Spectate Target',
Callback=function(cg)
cf:SetValue(cg)
end,
})

aO:AddToggle('RageTargetLine',{
Text="Target Line",
Default=false,
Tooltip="Draws a line from the cursor to the current Ragebot target.",
Callback=function(cg)
bG.show_Target_Line=cg
end,
}):AddColorPicker('RageTargetLineColor',{
Title="Target Line Color",
Default=Color3.fromRGB(255,80,80),
Callback=function(cg)
bG.target_Line_Color=cg
end,
})

aO:AddSlider('RageFireRate',{
Text="Fire Rate",
Min=0,
Max=100,
Default=50,
Rounding=0,
Suffix="%",
Tooltip="Controls the delay between shot start and hit confirmation.",
Callback=function(cg)bG.fire_Rate=cg end,
})

aO:AddToggle('RageFireRatePerWeapon',{
Text="Per-Weapon Fire Rate",
Default=false,
Tooltip="Paces shots at the exact rate the weapon fires at, which looks like normal shooting.",
Callback=function(cg)
bG.fire_Rate_Per_Weapon=cg
end,
})

aO:AddDropdown('RageSurfaceMode',{
Text="Surface Data",
Values={"None","Direct","Random"},
Default="None",
Multi=false,
Tooltip="Face and UV coordinate reported with every hit.",
Callback=function(cg)
bG.surface_mode=cg
end,
})

aO:AddToggle('RageHitLog',{
Text="Hit Log",
Default=false,
Tooltip="Notifies on every confirmed hit with the damage dealt and which Path Finding method landed it.",
Callback=function(cg)
ca.Enabled=cg
if not cg then
table.clear(ca.Pending)
end
end,
})

aO:AddToggle('RageHitLogMethod',{
Text="Hit Log Method",
Default=true,
Tooltip="Appends the scan type that found the path.",
Callback=function(cg)
ca.ShowMethod=cg
end,
})

aO:AddToggle('RageHitLogCache',{
Text="Hit Log Cache Tag",
Default=true,
Tooltip="Marks whether the path came from the cache or was scanned fresh.",
Callback=function(cg)
ca.ShowCache=cg
end,
})

aO:AddToggle('RageHitmarkerToggle',{
Text="Hitmarker",
Default=true,
Tooltip="Fires the equipped tool hitmarker after a confirmed Ragebot shot.",
Callback=function(cg)
bG.show_Hitmarker=cg
end,
})

aQ:AddToggle('RageFovLimit',{
Text="FOV Limit",
Default=false,
Tooltip="Restricts automatic target selection to the configured screen radius.",
Callback=function(cg)bG.fov_Limit=cg end,
})

aO:AddToggle('RageShowFov',{
Text="Show FOV",
Default=true,
Tooltip="Displays the target-selection radius around the cursor.",
Callback=function(cg)bG.show_Fov=cg end,
}):AddColorPicker('RageFovColor',{
Title="FOV Color",
Default=Color3.fromRGB(255,255,255),
Callback=function(cg)bG.fov_Color=cg end,
})

aQ:AddSlider('RageFovRadius',{
Text="FOV Radius",
Min=10,
Max=600,
Default=150,
Rounding=0,
Suffix="px",
Tooltip="Sets the maximum screen-space distance for target selection.",
Callback=function(cg)bG.fov_Radius=cg end,
})

aQ:AddToggle('RageCheckDead',{
Text="Check Dead",
Default=false,
Tooltip="Ignores targets whose humanoid has no health.",
Callback=function(cg)bG.check_Dead=cg end,
})

aQ:AddToggle('RageCheckDowned',{
Text="Check Downed",
Default=false,
Tooltip="Ignores targets marked as downed by the game.",
Callback=function(cg)bG.check_Downed=cg end,
})

aQ:AddToggle('RageCheckTeam',{
Text="Check Team",
Default=false,
Tooltip="Ignores players on the same Roblox team.",
Callback=function(cg)bG.check_Team=cg end,
})

aQ:AddToggle('RageCheckForceField',{
Text="Check ForceField",
Default=false,
Tooltip="Ignores targets protected by a ForceField.",
Callback=function(cg)bG.check_ForceField=cg end,
})

local cg={
"Fixed","Hemi","Bounce","Femboy","Random",
"Cardinals","Vector","Hammersley","Halo","Cylinder",
"Shell",
}

local function setRageScanTypes(ch)
local ci=bG.path_Scan_Types
for cj,ck in ipairs(cg)do
ci[ck]=ch[ck]==true
end
b9.ClearCache()
end

aR:AddDropdown('RagePathScanTypes',{
Text="Scan Types",
Values=cg,
Default={"Fixed","Hemi","Bounce","Femboy","Halo"},
Multi=true,
AllowNull=false,
Tooltip="Point patterns used to search for a clear line. Each enabled type gets its own candidate budget.",
Callback=setRageScanTypes,
})

aR:AddSlider('RagePathOriginShiftRange',{
Text="Origin Shift Range",
Min=0.10,
Max=19.50,
Default=19.00,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="Maximum origin shift used by Path Finding methods.",
Callback=function(ch)
bG.path_Origin_Shift_Range=ch
b9.ClearCache()
end,
})

aR:AddSlider('RagePathTargetShiftRange',{
Text="Target Shift Range",
Min=0.10,
Max=4.00,
Default=3.00,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="Target-side shift; after the update the server rejects hits more than 3-4 st from the part.",
Callback=function(ch)
bG.path_Target_Shift_Range=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathOriginScans',{
Text="Origin Scans",
Min=1,
Max=64,
Default=16,
Rounding=0,
Tooltip="Origin-side point count. Fixed and Bounce use their source fixed patterns and ignore this.",
Callback=function(ch)
bG.path_Origin_Scans=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathHitScans',{
Text="Hit Scans",
Min=1,
Max=64,
Default=16,
Rounding=0,
Tooltip="Target-side point count. Applies to every Scan Type except Fixed, which uses its source fixed pattern.",
Callback=function(ch)
bG.path_Hit_Scans=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathCandidates',{
Text="Candidates",
Min=20,
Max=1000,
Default=80,
Rounding=0,
Tooltip="Path-check budget per enabled Scan Type. 2 types can scan up to 2x this amount, 3 types up to 3x, etc.",
Callback=function(ch)
bG.path_Candidates=ch
b9.ClearCache()
end,
})

aP:AddToggle('RageHitSlack',{
Text="Server Slack",
Default=false,
Warn=true,
Tooltip="Accepts a blocked line if the gap to the target is under this value.",
Callback=function(ch)
bG.hit_Slack=ch
b9.ClearCache()
end,
})

aP:AddSlider('RageHitSlackRange',{
Text="Slack Distance",
Min=1.00,
Max=25.00,
Default=25.00,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="Leftover distance the server tolerates.",
Callback=function(ch)
bG.hit_Slack_Range=ch
b9.ClearCache()
end,
})

aP:AddToggle('RageHitSlackVelocity',{
Text="Scale With Target Speed",
Default=true,
Tooltip="Adds the target's own speed to the slack, exactly like the server does.",
Callback=function(ch)
bG.hit_Slack_Velocity=ch
b9.ClearCache()
end,
})

aP:AddToggle('RageServerRayRules',{
Text="Server Ray Rules",
Default=false,
Warn=true,
Tooltip="Ignores the same parts the server ignores when it checks a hit.",
Callback=function(ch)
bG.server_Ray_Rules=ch
b9.ClearCache()
end,
})

aP:AddDivider()

aP:AddToggle('RagePathWallBang',{
Text="Enabled",
Default=false,
Warn=true,
Tooltip="When no clear line exists, shoots the least blocked one if the cover measures thin enough.",
Callback=function(ch)
bG.wall_Bang=ch
b9.ClearCache()
end,
})

aP:AddSlider('RagePathWallThickness',{
Text="Wall Thickness",
Min=0.50,
Max=20.00,
Default=4.00,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="Maximum total cover thickness a wallbang shot may pass through.",
Callback=function(ch)
bG.wall_Thickness=ch
b9.ClearCache()
end,
})

aP:AddSlider('RagePathWallCount',{
Text="Wall Count",
Min=1,
Max=4,
Default=1,
Rounding=0,
Tooltip="Maximum number of separate parts a wallbang shot may pass through.",
Callback=function(ch)
bG.wall_Count=ch
b9.ClearCache()
end,
})

aP:AddToggle('RagePathWallLearn',{
Text="Wall Learning",
Default=false,
Tooltip="Records every wallbang shot and whether it dealt damage, per weapon and cover material.",
Callback=function(ch)
cb.Enabled=ch
if ch then
cb.Load()
elseif cb.Dirty then
cb.Save()
end
end,
})

aP:AddToggle('RagePathWallAdaptive',{
Text="Adaptive Wallbang",
Default=false,
Warn=true,
Tooltip="Uses the learned thickness limit for the held weapon and cover material instead of the slider.",
Callback=function(ch)
cb.Adaptive=ch
if ch then cb.Load()end
b9.ClearCache()
end,
})

aP:AddButton{
Text="Reset Wall Learning",
Func=function()
table.clear(cb.Buckets)
table.clear(cb.Samples)
cb.Dirty=true
cb.Save()
aa:Notify(aa:Translate"wall learning reset",3)
end,
DoubleClick=true,
Tooltip="Clears every learned bucket and the recorded samples.",
}

aS:AddSlider('RagePathRayBudget',{
Text="Ray Budget",
Min=200,
Max=20000,
Default=1500,
Rounding=0,
Tooltip="Hard ceiling on path checks shared by every target per scan. Targets left over resume on the next scan.",
Callback=function(ch)
bG.path_Ray_Budget=ch
b9.ClearCache()
end,
})

aS:AddToggle('RageShotCache',{
Text="Shot History",
Default=false,
Warn=true,
Tooltip="Keeps the origin and hit point of past shots on a target and retries them before running a fresh scan.",
Callback=function(ch)
bG.shot_Cache=ch
b9.ClearCache()
end,
})

aS:AddSlider('RageShotCacheSize',{
Text="History Size",
Min=1,
Max=15,
Default=5,
Rounding=0,
Tooltip="How many past shots to keep per target. Newest first, older pairs drop off the end.",
Callback=function(ch)
bG.shot_Cache_Size=ch
b9.ClearCache()
end,
})

aS:AddSlider('RageShotCacheTolerance',{
Text="History Tolerance",
Min=0.10,
Max=5.00,
Default=0.60,
Rounding=2,
FixedDecimals=true,
Suffix=" st",
Tooltip="How far you and the target may drift before a remembered pair is considered stale.",
Callback=function(ch)
bG.shot_Cache_Tolerance=ch
b9.ClearCache()
end,
})

aS:AddToggle('RageLead',{
Text="Ping Lead",
Default=false,
Warn=true,
Tooltip="Aims where the target will be when the packet lands, not where it is now.",
Callback=function(ch)
bG.lead_Enabled=ch
b9.ClearCache()
end,
})

aS:AddSlider('RageLeadScale',{
Text="Lead Scale",
Min=0,
Max=200,
Default=100,
Rounding=0,
Suffix="%",
Tooltip="100% leads by exactly your ping. Lower it if shots land in front of the target, raise it if they trail behind.",
Callback=function(ch)
bG.lead_Scale=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathMaxMiss',{
Text="Max Shots Per Path",
Min=0,
Max=20,
Default=0,
Rounding=0,
Tooltip="Drops a remembered path after this many shots went through it and forces a fresh scan.",
Callback=function(ch)
bG.path_Max_Miss=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathScanningRate',{
Text="Scanning Rate",
Min=5,
Max=100,
Default=40,
Rounding=0,
Suffix="%",
Tooltip="Path Finding refresh rate: 5% = 3 Hz, 40% = 24 Hz, 100% = 60 Hz.",
Callback=function(ch)
bG.path_Scanning_Rate=ch
b9.ClearCache()
end,
})

aS:AddSlider('RagePathFrameTime',{
Text="Scan Time Per Frame",
Min=1,
Max=16,
Default=4,
Rounding=0,
Suffix=" ms",
Tooltip="A scan that does not fit continues next frame, so a big Ray Budget no longer drops fps.",
Callback=function(ch)
bG.path_Frame_Time=ch
end,
})

aT:AddToggle('RageSoundsToggle',{
Text="Enabled",
Default=false,
Callback=function(ch)
bG.hit_Sound=ch
updateRageHitsound()
end,
})

aT:AddDropdown('RageSoundMethod',{
Text="Hitsound Method",
Values={"Hit Check","ID Swap"},
Default="Hit Check",
Callback=function(ch)
bG.hit_Sound_Method=ch
updateRageHitsound()
end,
})

aT:AddDropdown('RageSoundType',{
Text="Sound Type",
Values=bV,
Default="Rust",
Callback=function(ch)
bG.hit_Sound_Id=bT[ch]or bT.Rust
updateRageHitsound()
end,
})

aT:AddSlider('RageSoundVolume',{
Text="Volume",
Min=0,
Max=10,
Default=1,
Rounding=1,
Callback=function(ch)
bG.hit_Sound_Volume=ch
updateRageHitsound()
end,
})

aT:AddButton{
Text="Preview Hitsound",
Func=function()
local ch=bG.hit_Sound
bG.hit_Sound=true
playRageHitsound()
bG.hit_Sound=ch
end,
}

end

;(function()
local bG=aK:AddLeftGroupbox"Gun Adjustment"

local bH={
Enabled=false,
Mode="Remove Recoil & Spread",
ReducePct=100,

weapons=setmetatable({},{__mode="k"}),
originals=setmetatable({},{__mode="k"}),
knownToolNames={},
connections={},
CFHook=nil,
Scanning=false,
ScanPending=false,
LastScan=-math.huge,
ScanCooldown=3,
ScanGeneration=0,
CacheInitialized=false,
CacheDirty=false,
CacheRevision=0,
}

local function nrMarkCacheDirty()
bH.CacheDirty=true
bH.CacheRevision+=1
end

local function nrRegisterWeapon(bI)
if bH.weapons[bI]then return false end
bH.weapons[bI]=true
bH.originals[bI]={
Recoil=bI.Recoil,
CameraRecoilingEnabled=bI.CameraRecoilingEnabled,
AngleX_Min=bI.AngleX_Min,
AngleX_Max=bI.AngleX_Max,
AngleY_Min=bI.AngleY_Min,
AngleY_Max=bI.AngleY_Max,
AngleZ_Min=bI.AngleZ_Min,
AngleZ_Max=bI.AngleZ_Max,
Spread=bI.Spread,
}
return true
end

local function nrScan(bI)
if type(getgc)~="function"then return false end
local bJ,bL=pcall(getgc,true)
if not bJ or type(bL)~="table"then return false end

local bM=0
for bN,bP in pairs(bL)do
if bI~=bH.ScanGeneration or not bH.Enabled then return false end
if type(bP)=="table"and rawget(bP,"EquipTime")then
nrRegisterWeapon(bP)
end
bM+=1
if bM%1000==0 then task.wait()end
end
return true
end

local function nrApply()
for bI in pairs(bH.weapons)do
pcall(function()
if bH.Mode=="Remove Recoil & Spread"then
bI.Recoil=0
bI.CameraRecoilingEnabled=false
bI.AngleX_Min=0
bI.AngleX_Max=0
bI.AngleY_Min=0
bI.AngleY_Max=0
bI.AngleZ_Min=0
bI.AngleZ_Max=0
bI.Spread=0

elseif bH.Mode=="Reduce Recoil"then
local bJ=bH.originals[bI]
if bJ then
local bL=(100-bH.ReducePct)/100
bI.Recoil=(bJ.Recoil or 0)*bL
bI.AngleX_Min=(bJ.AngleX_Min or 0)*bL
bI.AngleX_Max=(bJ.AngleX_Max or 0)*bL
bI.AngleY_Min=(bJ.AngleY_Min or 0)*bL
bI.AngleY_Max=(bJ.AngleY_Max or 0)*bL
bI.AngleZ_Min=(bJ.AngleZ_Min or 0)*bL
bI.AngleZ_Max=(bJ.AngleZ_Max or 0)*bL
bI.Spread=(bJ.Spread or 0)*bL
bI.CameraRecoilingEnabled=bL>0.01
end
end
end)
end
end

local function nrRequestScan(bI,bJ)
if not bH.Enabled or bH.Scanning or bH.ScanPending then return end

local bL=math.max(bI or 0,0)
if not bJ then
bL=math.max(bL,bH.ScanCooldown-(os.clock()-bH.LastScan))
end

bH.ScanPending=true
local bM=bH.ScanGeneration
task.delay(bL,function()
if bM~=bH.ScanGeneration then return end
bH.ScanPending=false
if not bH.Enabled or bH.Scanning then return end

bH.Scanning=true
local bN=bH.CacheRevision
local bP=nrScan(bM)
bH.Scanning=false
if bM==bH.ScanGeneration then
bH.LastScan=os.clock()
if bP then
bH.CacheInitialized=true
bH.CacheDirty=bH.CacheRevision~=bN
if bH.Enabled then nrApply()end
if bH.CacheDirty and bH.Enabled then
task.defer(function()
nrRequestScan(0,false)
end)
end
end
elseif bH.Enabled and bH.CacheDirty then
task.defer(function()
nrRequestScan(0,true)
end)
end
end)
end

local function nrRestore()
for bI,bJ in pairs(bH.originals)do
pcall(function()
bI.Recoil=bJ.Recoil
bI.CameraRecoilingEnabled=bJ.CameraRecoilingEnabled
bI.AngleX_Min=bJ.AngleX_Min
bI.AngleX_Max=bJ.AngleX_Max
bI.AngleY_Min=bJ.AngleY_Min
bI.AngleY_Max=bJ.AngleY_Max
bI.AngleZ_Min=bJ.AngleZ_Min
bI.AngleZ_Max=bJ.AngleZ_Max
bI.Spread=bJ.Spread
end)
end
end

local function nrRecordToolName(bI)
if not bI:IsA"Tool"then return false end
local bJ=bI.Name
if bH.knownToolNames[bJ]then return false end
bH.knownToolNames[bJ]=true
return true
end

local function nrRecordCurrentToolNames()
local bI=false
local bJ=al:FindFirstChildOfClass"Backpack"
if bJ then
for bL,bM in ipairs(bJ:GetChildren())do
if bM:IsA"Tool"and nrRecordToolName(bM)then bI=true end
end
end

local bL=al.Character
if bL then
for bM,bN in ipairs(bL:GetChildren())do
if bN:IsA"Tool"and nrRecordToolName(bN)then bI=true end
end
end
return bI
end

local function nrHandleTool(bI)
if not bI:IsA"Tool"then return end
local bJ=nrRecordToolName(bI)
if not bH.Enabled then
if bJ then nrMarkCacheDirty()end
return
end
if bJ then nrMarkCacheDirty()end

task.delay(0.15,function()
if not bH.Enabled or not bI.Parent then return end
nrApply()
if bJ then nrRequestScan(0.1,false)end
end)
end

local function nrHookChar(bI)
local bJ=false
local bL=false
for bM,bN in ipairs(bI:GetChildren())do
if bN:IsA"Tool"then
bJ=true
if nrRecordToolName(bN)then bL=true end
end
end
if bL then nrMarkCacheDirty()end
if bJ and bH.Enabled then
task.delay(0.15,function()
if not bH.Enabled then return end
nrApply()
if bL then nrRequestScan(0.1,false)end
end)
end
table.insert(bH.connections,bI.ChildAdded:Connect(function(bM)
nrHandleTool(bM)
end))
local bM=bI:WaitForChild("Humanoid",3)
if bM then
table.insert(bH.connections,bM.Died:Connect(function()
if bH.Enabled then
task.wait(2)
nrApply()
end
end))
end
end

nrRecordCurrentToolNames()
table.insert(bH.connections,al.CharacterAdded:Connect(function(bI)
task.wait(0.5)
nrHookChar(bI)
end))
if al.Character then nrHookChar(al.Character)end


local function nrApplyCf()
if bH.CFHook then return end
bH.CFHook=hookmetamethod(game,"__newindex",LPH_NO_VIRTUALIZE(function(bI,bJ,bL,...)
if type(checkcaller)=="function"and checkcaller()then
return bH.CFHook(bI,bJ,bL)
end
if bH.Enabled and bH.Mode=="Remove Recoil & Spread"
and bI==am and(bJ=="CoordinateFrame"or bJ=="coordinateFrame")then
return bH.CFHook(bI,bJ,am.CFrame)
end
return bH.CFHook(bI,bJ,bL)
end))
end

local bI=aK:AddLeftGroupbox"Reduce Settings"
bI.Holder.Visible=false

bG:AddToggle('GunNoRecoil',{
Text="No Recoil",
Default=false,
Warn=true,
Callback=function(bJ)
bH.Enabled=bJ
if bJ then
if nrRecordCurrentToolNames()then nrMarkCacheDirty()end
nrApply()
if not bH.CacheInitialized or bH.CacheDirty then
nrRequestScan(0,not bH.CacheInitialized)
end
if bH.Mode=="Remove Recoil & Spread"then nrApplyCf()end
else
bH.ScanGeneration+=1
bH.ScanPending=false
nrRestore()
end
end,
})

bG:AddDropdown('GunNoRecoilMode',{
Text="Mode",
Values={"Remove Recoil & Spread","Reduce Recoil"},
Default="Remove Recoil & Spread",
Multi=false,
Callback=function(bJ)
bH.Mode=bJ
bI.Holder.Visible=(bJ=="Reduce Recoil")
if bH.Enabled then nrApply()end
if bH.Enabled and bJ=="Remove Recoil & Spread"then nrApplyCf()end
end,
})

bI:AddSlider('GunReducePct',{
Text="Reduce %",
Min=0,
Max=100,
Default=100,
Rounding=0,
Suffix="%",
Callback=function(bJ)
bH.ReducePct=bJ
if bH.Enabled and bH.Mode=="Reduce Recoil"then nrApply()end
end,
})
end)()

rat_hookBootLog"hitlog and bullet section built"

aV:AddToggle('BulletBeamToggle',{
Text="Enabled",
Default=false,
Callback=function(bG)toggleBb(bG)end,
}):AddColorPicker('BBColor',{
Title="Tracer Color",
Default=Color3.fromRGB(230,160,70),
Transparency=0.7,
Callback=function(bG,bH)
ar.Col=bG
if bH~=nil then ar.Trans=bH end
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

aV:AddDropdown('BBTexture',{
Text="Texture",
Values={"Obelus","Lightning","DNA","Straight","Taser","Edge","Energy"},
Default="DNA",
Multi=false,
Callback=function(bG)
ar.CurTex=bG
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

aV:AddDropdown('BBType',{
Text="Type",
Tooltip="Trail uses Camera.Bullets and preserves the real curved projectile path.",
Values={"Trail","Beam","Part"},
Default="Trail",
Multi=false,
Callback=function(bG)
ar.Type=bG
if ar.On then
refreshGameTrails()
end
end,
})

aV:AddSlider('BBThickness',{
Text="Thickness",
Min=0.01,
Max=5,
Default=0.1,
Rounding=2,
Suffix="",
Callback=function(bG)
ar.Thick=bG
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

aV:AddSlider('BBLife',{
Text="Lifetime",
Min=0.1,
Max=10,
Default=2,
Rounding=1,
Suffix="s",
Callback=function(bG)
ar.Life=bG
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

aV:AddDropdown('BBPartMaterial',{
Text="Material (Part)",
Values={"ForceField","Neon","SmoothPlastic","Glass","Foil","Custom","Reflective","BoxHandleAdornment"},
Default="ForceField",
Multi=false,
Callback=function(bG)ar.Mat=bG end,
})

aV:AddDropdown('BBForceFieldAnimation',{
Text="ForceField Animation",
Values=at,
Default="Off",
Multi=false,
Callback=function(bG)
ar.ForceFieldAnimation=bG
for bH,bI in pairs(ar.Active)do
if bI and bI.Type=="Part"then
updatePartTracerStyle(bI,bI.Part and bI.Part.Transparency or ar.Trans)
end
end
end,
})

aV:AddToggle('BBSmoothFade',{
Text="Smooth Fade",
Default=false,
Callback=function(bG)
ar.SmoothFade=bG
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

aV:AddSlider('BBFadeSpeed',{
Text="Fade Speed",
Min=0.1,
Max=5,
Default=1,
Rounding=1,
Suffix="s",
Callback=function(bG)
ar.FadeSpeed=tonumber(bG)or 1
if ar.On and ar.Type=="Trail"then refreshGameTrails()end
end,
})

local bG=aG:AddLeftGroupbox'General'
local bH=aG:AddRightGroupbox'Boxes & Fill'
local bI=aG:AddLeftGroupbox'Text & Indicators'
local bJ=aG:AddRightGroupbox'Healthbar'
local bL=aG:AddRightGroupbox'Armorbar'
local bM=aG:AddLeftGroupbox'Flags & Skeleton'
local bN=aG:AddRightGroupbox'Offscreen'
local bP=aG:AddRightGroupbox'Player Chams'
local bQ=aI:AddLeftGroupbox'Molotov ESP'

local bR={
Enabled=false,
Color=Color3.fromRGB(255,85,25),
Transparency=0.78,
ZIndex=5,
Visuals=setmetatable({},{__mode="k"}),
Connections={},
DebrisFolder=nil,
}

local function molotovEspIsTarget(bS)
return bS
and bS:IsA"BasePart"
and bS.Name=="MolotovExplosion"
end

local function molotovEspRemove(bS)
local bT=bR.Visuals[bS]
if not bT then return end

if bT.SizeConnection then
pcall(function()bT.SizeConnection:Disconnect()end)
end
if bT.DestroyConnection then
pcall(function()bT.DestroyConnection:Disconnect()end)
end
if bT.Adornment then
pcall(function()bT.Adornment:Destroy()end)
end

bR.Visuals[bS]=nil
end

local function molotovEspApplyStyle(bS)
local bT=bS and bS.Adornment
if not bT then return end

bT.Color3=bR.Color
bT.Transparency=bR.Transparency
bT.AlwaysOnTop=true
bT.ZIndex=bR.ZIndex
end

local function molotovEspAdd(bS)
if not bR.Enabled or not molotovEspIsTarget(bS)then
return
end

if bR.Visuals[bS]then
local bT=bR.Visuals[bS]
if bT.Adornment then
bT.Adornment.Size=bS.Size
molotovEspApplyStyle(bT)
end
return
end

local bT=Instance.new"BoxHandleAdornment"
bT.Name="rat_hookMolotovRadius"
bT.Adornee=bS
bT.Size=bS.Size
bT.CFrame=CFrame.identity
bT.AlwaysOnTop=true
bT.ZIndex=bR.ZIndex
bT.Color3=bR.Color
bT.Transparency=bR.Transparency
bT.Parent=bS

local bU={
Adornment=bT,
}

bU.SizeConnection=bS:GetPropertyChangedSignal"Size":Connect(function()
if bT.Parent and bS.Parent then
bT.Size=bS.Size
end
end)

bU.DestroyConnection=bS.Destroying:Connect(function()
molotovEspRemove(bS)
end)

bR.Visuals[bS]=bU
end

local function molotovEspClear()
local bS={}
for bT in next,bR.Visuals do
bS[#bS+1]=bT
end
for bT,bU in ipairs(bS)do
molotovEspRemove(bU)
end
end

local function molotovEspScan(bS)
if not bR.Enabled or not bS then return end

for bT,bU in ipairs(bS:GetDescendants())do
if molotovEspIsTarget(bU)then
molotovEspAdd(bU)
end
end

for bT,bU in ipairs(bS:GetChildren())do
if molotovEspIsTarget(bU)then
molotovEspAdd(bU)
end
end
end

local function molotovEspDisconnectFolder()
if bR.DescendantAddedConnection then
bR.DescendantAddedConnection:Disconnect()
bR.DescendantAddedConnection=nil
end

if bR.FolderDestroyConnection then
bR.FolderDestroyConnection:Disconnect()
bR.FolderDestroyConnection=nil
end

bR.DebrisFolder=nil
end

local function molotovEspBindFolder(bS)
if bR.DebrisFolder==bS then
molotovEspScan(bS)
return
end

molotovEspDisconnectFolder()
bR.DebrisFolder=bS

if not bS then return end

bR.DescendantAddedConnection=bS.DescendantAdded:Connect(function(bT)
if molotovEspIsTarget(bT)then
molotovEspAdd(bT)
end
end)

bR.FolderDestroyConnection=bS.Destroying:Connect(function()
molotovEspDisconnectFolder()
molotovEspClear()
end)

molotovEspScan(bS)
end

local function molotovEspRefresh()
if not bR.Enabled then
molotovEspClear()
return
end

local bS=workspace:FindFirstChild"Debris"
if bS then
molotovEspBindFolder(bS)
end
end

bR.WorkspaceChildConnection=workspace.ChildAdded:Connect(function(bS)
if bS.Name=="Debris"then
molotovEspBindFolder(bS)
end
end)

local bS=bQ:AddToggle('MolotovESPEnabled',{
Text='Enabled',
Default=false,
Tooltip='Shows the MolotovExplosion hitbox/radius through walls.',
Callback=function(bS)
bR.Enabled=bS
molotovEspRefresh()
end,
})

bS:AddColorPicker('MolotovESPColor',{
Default=Color3.fromRGB(255,85,25),
Transparency=0.78,
Title='Radius color',
Callback=function(bT,bU)
bR.Color=bT

if bU~=nil then
bR.Transparency=bU
end

for bV,bW in next,bR.Visuals do
molotovEspApplyStyle(bW)
end
end,
})


aa:OnUnload(function()
bR.Enabled=false
molotovEspClear()
molotovEspDisconnectFolder()

if bR.WorkspaceChildConnection then
bR.WorkspaceChildConnection:Disconnect()
bR.WorkspaceChildConnection=nil
end
end)

local bT={
'Proggy Clean',
'Smallest Pixel-7',
'Tahoma',
'Minecraftia',
'Tahoma Modern Bold',
}

local bU=false
local bV=bG:AddToggle('SensoryEnabled',{
Text='Enable ESP',
Default=false,
Callback=function(bV)
aN.Enabled=bV

if not bV then
aM:ClearSkeletons()
end
end,
})

bV:AddKeyPicker('SensoryToggleKey',{
Default='None',
Mode='Toggle',
Text='ESP toggle',
NoUI=true,
Callback=function(bW)
if bU and ad.SensoryEnabled then
ad.SensoryEnabled:SetValue(bW)
end
end,
})

bG:AddToggle('SensoryKeybindEnabled',{
Text='Enable ESP keybind',
Default=false,
Callback=function(bW)bU=bW end,
})

bG:AddToggle('SensoryPlayers',{
Text='Players',
Default=false,
Callback=function(bW)aN.Players=bW;aM:Refresh()end,
})

bG:AddToggle('SensoryOnlyEnemyESP',{
Text='Only enemy ESP',
Default=false,
Tooltip='Shows only players manually marked Enemy in the Player List.',
Callback=function(bW)
aN.OnlyEnemies=bW
aM:Refresh()
end,
})

bG:AddToggle('SensoryLocalPlayer',{
Text='Include local player',
Default=false,
Callback=function(bW)aN.LocalPlayer=bW;aM:Refresh()end,
})

bG:AddSlider('SensoryLimitFPS',{
Text='ESP FPS limit',
Default=0,
Min=0,
Max=240,
Rounding=0,
Suffix=' FPS',
Tooltip='0 = every frame. Set it below your actual frame rate or it does nothing.',
Callback=function(bW)aN.LimitFPS=bW end,
})

bG:AddSlider('SensoryMaxDistance',{
Text='ESP max distance',
Default=0,
Min=0,
Max=5000,
Rounding=0,
Suffix=' st',
Tooltip='Skips all drawing work for targets past this range. 0 = no limit.',
Callback=function(bW)aN.MaxDistance=bW end,
})

bG:AddToggle('SensoryDynamicBoxes',{
Text='Dynamic boxes',
Default=true,
Callback=function(bW)aN.DynamicBoxes=bW end,
})

bG:AddToggle('SensoryDrawingMode',{
Text='Drawing mode',
Default=false,
Tooltip='Renders box, names, distance, weapon, bars and flags with Drawing instead of GUI frames. Gradients and team/friendly tags are dropped',
Callback=function(bW)aN.DrawingMode=bW end,
})

bG:AddToggle('SensoryDynamicCheap',{
Text='Cheap dynamic boxes',
Default=true,
Tooltip='Big FPS win. Turn off only if box edges look slightly loose',
Callback=function(bW)aN.DynamicBoxesCheap=bW end,
})

bG:AddToggle('SensoryDynamicAll',{
Text='Include all body parts',
Default=false,
Callback=function(bW)aN.DynamicBoxesIncludeAll=bW end,
})

local bW=bH:AddToggle('SensoryBoxes',{
Text='Boxes',
Default=false,
Callback=function(bW)aN.Boxes=bW end,
})
bW:AddColorPicker('SensoryBoxColor',{
Default=Color3.fromRGB(255,255,255),
Title='Box color',
Callback=function(bX)aN.BoxColor=bX end,
})

bH:AddDropdown('SensoryBoxType',{
Text='Box type',
Values={'Normal','Corner'},
Default='Normal',
Callback=function(bX)aN.BoxType=bX end,
})

bH:AddSlider('SensoryBoxThickness',{
Text='Box thickness',
Default=1,
Min=1,
Max=5,
Rounding=1,
Callback=function(bX)aN.BoxThickness=bX end,
})

bH:AddDropdown('SensoryOutlineStyle',{
Text='Outline style',
Values={'Full','None'},
Default='Full',
Callback=function(bX)aN.Outlines.Style=bX end,
})

bH:AddLabel'Outline color':AddColorPicker('SensoryOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Outline color',
Callback=function(bX)aN.Outlines.Color=bX end,
})

bH:AddSlider('SensoryOutlineThickness',{
Text='Outline thickness',
Default=1,
Min=1,
Max=5,
Rounding=1,
Callback=function(bX)aN.Outlines.Thickness=bX end,
})

local bX=bH:AddToggle('SensoryBoxFill',{
Text='Box fill',
Default=false,
Callback=function(bX)aN.BoxFill.Enabled=bX end,
})
bX:AddColorPicker('SensoryFillColor',{
Default=Color3.fromRGB(255,255,255),
Transparency=0.9,
Title='Fill color',
Callback=function(bY,b_)
aN.BoxFill.Color=bY
aN.BoxFill.Transparency=b_
end,
})

bH:AddToggle('SensoryFillGradient',{
Text='Fill gradient',
Default=false,
Callback=function(bY)aN.BoxFill.Gradient.Enabled=bY end,
})

bH:AddLabel'Gradient top':AddColorPicker('SensoryFillGradient1',{
Default=Color3.fromRGB(180,255,255),
Title='Gradient top',
Callback=function(bY)aN.BoxFill.Gradient.Color1=bY end,
})
bH:AddLabel'Gradient middle':AddColorPicker('SensoryFillGradient2',{
Default=Color3.fromRGB(0,255,255),
Title='Gradient middle',
Callback=function(bY)aN.BoxFill.Gradient.Color2=bY end,
})
bH:AddLabel'Gradient bottom':AddColorPicker('SensoryFillGradient3',{
Default=Color3.fromRGB(0,120,255),
Title='Gradient bottom',
Callback=function(bY)aN.BoxFill.Gradient.Color3=bY end,
})

bH:AddSlider('SensoryFillRotation',{
Text='Gradient rotation',
Default=0,
Min=0,
Max=360,
Rounding=0,
Suffix='°',
Callback=function(bY)aN.BoxFill.Gradient.Rotation=bY end,
})
bH:AddToggle('SensoryFillAnimated',{
Text='Animate gradient',
Default=false,
Callback=function(bY)aN.BoxFill.Gradient.Animated=bY end,
})
bH:AddSlider('SensoryFillSpeed',{
Text='Gradient speed',
Default=64,
Min=1,
Max=360,
Rounding=0,
Callback=function(bY)aN.BoxFill.Gradient.Speed=bY end,
})
bH:AddDropdown('SensoryFillDirection',{
Text='Gradient direction',
Values={'Left','Right'},
Default='Right',
Callback=function(bY)aN.BoxFill.Gradient.Direction=bY end,
})

local bY=bI:AddToggle('SensoryNames',{
Text='Names',
Default=false,
Callback=function(bY)aN.Names=bY end,
})
bY:AddColorPicker('SensoryTextColor',{
Default=Color3.fromRGB(255,255,255),
Title='Text color',
Callback=function(b_)aN.TextColor=b_ end,
})

bI:AddSlider('SensoryTextSize',{
Text='Text size',
Default=12,
Min=6,
Max=24,
Rounding=0,
Callback=function(b_)aN.TextSize=b_ end,
})
bI:AddDropdown('SensoryFont',{
Text='Font',
Values=bT,
Default='Proggy Clean',
Callback=function(b_)aN.Font=b_ end,
})
bI:AddToggle('SensoryTextOutline',{
Text='Text outline',
Default=false,
Callback=function(b_)aN.TextOutline=b_ end,
})
bI:AddDropdown('SensoryTextOutlineStyle',{
Text='Text outline style',
Values={'Full','None'},
Default='Full',
Callback=function(b_)aN.TextOutlineStyle=b_ end,
})
bI:AddSlider('SensoryTextGap',{
Text='Text gap',
Default=3,
Min=0,
Max=20,
Rounding=0,
Callback=function(b_)aN.TextGap=b_ end,
})

local b_=bI:AddToggle('SensoryTeamIndicator',{
Text='Team indicator',
Default=false,
Callback=function(b_)aN.TeamIndicator.Enabled=b_ end,
})
b_:AddColorPicker('SensoryTeamColor',{
Default=Color3.fromRGB(255,255,255),
Title='Team color',
Callback=function(b0)aN.TeamIndicator.Color=b0 end,
})
bI:AddDropdown('SensoryTeamPosition',{
Text='Team position',
Values={'Left','Right'},
Default='Right',
Callback=function(b0)aN.TeamIndicator.Position=b0 end,
})
bI:AddToggle('SensoryUseTeamColor',{
Text='Use Roblox team color',
Default=false,
Callback=function(b0)aN.TeamIndicator.UseTeamColor=b0 end,
})
bI:AddToggle('SensoryCompactTeam',{
Text='Compact team name',
Default=false,
Callback=function(b0)aN.TeamIndicator.Compact=b0 end,
})
bI:AddSlider('SensoryTeamTextSize',{
Text='Team text size',
Default=10,
Min=6,
Max=24,
Rounding=0,
Callback=function(b0)aN.TeamIndicator.TextSize=b0 end,
})

local b0=bI:AddToggle('SensoryFriendlyIndicator',{
Text='Friendly indicator',
Default=false,
Callback=function(b0)aN.FriendlyIndicator.Enabled=b0 end,
})
b0:AddColorPicker('SensoryFriendlyColor',{
Default=Color3.fromRGB(0,255,0),
Title='Friendly color',
Callback=function(b1)aN.FriendlyIndicator.Color=b1 end,
})
bI:AddToggle('SensoryFriendlyTeam',{
Text='Friendly by team',
Default=false,
Callback=function(b1)aN.FriendlyIndicator.CheckTeam=b1 end,
})
bI:AddToggle('SensoryFriendlyFriends',{
Text='Friendly by friends',
Default=false,
Callback=function(b1)aN.FriendlyIndicator.CheckFriends=b1 end,
})
bI:AddDropdown('SensoryFriendlyPosition',{
Text='Friendly position',
Values={'Left','Right'},
Default='Right',
Callback=function(b1)aN.FriendlyIndicator.Position=b1 end,
})
bI:AddInput('SensoryFriendlyText',{
Text='Friendly tag',
Default='[F]',
Callback=function(b1)aN.FriendlyIndicator.Text=b1 end,
})

local b1=bI:AddToggle('SensoryWeapon',{
Text='Weapon text',
Default=false,
Callback=function(b1)aN.Weapon.Enabled=b1 end,
})
b1:AddColorPicker('SensoryWeaponColor',{
Default=Color3.fromRGB(255,255,255),
Title='Weapon text color',
Callback=function(b2)aN.Weapon.Color=b2 end,
})
bI:AddSlider('SensoryWeaponGap',{
Text='Weapon gap',
Default=1,
Min=0,
Max=20,
Rounding=0,
Callback=function(b2)aN.Weapon.Gap=b2 end,
})
bI:AddDropdown('SensoryWeaponFont',{
Text='Weapon font',
Values=bT,
Default='Proggy Clean',
Callback=function(b2)aN.Weapon.Font=b2 end,
})
bI:AddDropdown('SensoryWeaponOutline',{
Text='Weapon outline',
Values={'Full','None'},
Default='Full',
Callback=function(b2)aN.Weapon.OutlineStyle=b2 end,
})
bI:AddSlider('SensoryWeaponTextSize',{
Text='Weapon text size',
Default=12,
Min=6,
Max=24,
Rounding=0,
Callback=function(b2)aN.Weapon.TextSize=b2 end,
})
bI:AddToggle('SensoryWeaponFallback',{
Text='Use equipped tool fallback',
Default=false,
Callback=function(b2)aN.Weapon.UseToolFallback=b2 end,
})

local b2=bI:AddToggle('SensoryDistance',{
Text='Distance',
Default=false,
Callback=function(b2)aN.Distance.Enabled=b2 end,
})
b2:AddColorPicker('SensoryDistanceColor',{
Default=Color3.fromRGB(255,255,255),
Title='Distance color',
Callback=function(b3)aN.Distance.Color=b3 end,
})
bI:AddDropdown('SensoryDistanceUnit',{
Text='Distance unit',
Values={'Meters','Studs'},
Default='Meters',
Callback=function(b3)
aN.Distance.Unit=b3
aN.Distance.Ending=b3=='Meters'and'm'or'st'
end,
})
bI:AddSlider('SensoryStudsPerMeter',{
Text='Studs per meter',
Default=3,
Min=1,
Max=10,
Rounding=1,
Callback=function(b3)aN.Distance.StudsPerMeter=b3 end,
})
bI:AddSlider('SensoryDistanceGap',{
Text='Distance gap',
Default=3,
Min=0,
Max=20,
Rounding=0,
Callback=function(b3)aN.Distance.Gap=b3 end,
})
bI:AddDropdown('SensoryDistanceOutline',{
Text='Distance outline',
Values={'Full','None'},
Default='Full',
Callback=function(b3)aN.Distance.OutlineStyle=b3 end,
})
bI:AddDropdown('SensoryDistanceFont',{
Text='Distance font',
Values=bT,
Default='Proggy Clean',
Callback=function(b3)aN.Distance.Font=b3 end,
})
bI:AddSlider('SensoryDistanceTextSize',{
Text='Distance text size',
Default=12,
Min=6,
Max=24,
Rounding=0,
Callback=function(b3)aN.Distance.TextSize=b3 end,
})

local b3=bJ:AddToggle('SensoryHealthbar',{
Text='Healthbar',
Default=false,
Callback=function(b3)aN.HealthBar.Enabled=b3 end,
})
b3:AddColorPicker('SensoryHealthHigh',{
Default=Color3.fromRGB(0,255,0),
Title='High health',
Callback=function(b4)aN.HealthBar.Gradient.Color1=b4 end,
})
bJ:AddLabel'Middle health':AddColorPicker('SensoryHealthMiddle',{
Default=Color3.fromRGB(255,255,0),
Title='Middle health',
Callback=function(b4)aN.HealthBar.Gradient.Color2=b4 end,
})
bJ:AddLabel'Low health':AddColorPicker('SensoryHealthLow',{
Default=Color3.fromRGB(255,0,0),
Title='Low health',
Callback=function(b4)aN.HealthBar.Gradient.Color3=b4 end,
})
bJ:AddDropdown('SensoryHealthPosition',{
Text='Position',
Values={'Left','Right','Top','Bottom'},
Default='Left',
Callback=function(b4)aN.HealthBar.Position=b4 end,
})
bJ:AddSlider('SensoryHealthSideGap',{
Text='Side gap',
Default=2,
Min=0,
Max=20,
Rounding=0,
Callback=function(b4)aN.HealthBar.SideGap=b4 end,
})
bJ:AddSlider('SensoryHealthWidth',{
Text='Width',
Default=2,
Min=1,
Max=10,
Rounding=0,
Callback=function(b4)aN.HealthBar.Width=b4 end,
})
bJ:AddToggle('SensoryHealthText',{
Text='Show health text',
Default=false,
Callback=function(b4)aN.HealthBar.ShowText=b4 end,
})
bJ:AddToggle('SensoryHealthFollow',{
Text='Text follows bar',
Default=false,
Callback=function(b4)aN.HealthBar.TextFollowBar=b4 end,
})
bJ:AddToggle('SensoryHealthHideFull',{
Text='Hide at full health',
Default=false,
Callback=function(b4)aN.HealthBar.HideWhenFullHP=b4 end,
})
bJ:AddToggle('SensoryHealthTextGradient',{
Text='Gradient health text',
Default=false,
Callback=function(b4)aN.HealthBar.FollowGradientColorText=b4 end,
})
bJ:AddToggle('SensoryHealthGradient',{
Text='Health gradient',
Default=false,
Callback=function(b4)aN.HealthBar.Gradient.Enabled=b4 end,
})
bJ:AddDropdown('SensoryHealthOutline',{
Text='Health outline',
Values={'Full','None'},
Default='Full',
Callback=function(b4)aN.HealthBar.Outline.Style=b4 end,
})
bJ:AddLabel'Health outline color':AddColorPicker('SensoryHealthOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Health outline color',
Callback=function(b4)aN.HealthBar.Outline.Color=b4 end,
})
bJ:AddDropdown('SensoryHealthFont',{
Text='Health font',
Values=bT,
Default='Smallest Pixel-7',
Callback=function(b4)aN.HealthBar.Font=b4 end,
})
bJ:AddSlider('SensoryHealthTextSize',{
Text='Health text size',
Default=9,
Min=6,
Max=24,
Rounding=0,
Callback=function(b4)aN.HealthBar.TextSize=b4 end,
})

local b4=bL:AddToggle('SensoryArmorbar',{
Text='Armorbar',
Default=false,
Callback=function(b4)aN.ArmorBar.Enabled=b4 end,
})
b4:AddColorPicker('SensoryArmorHigh',{
Default=Color3.fromRGB(90,190,255),
Title='High armor',
Callback=function(b5)aN.ArmorBar.Gradient.Color1=b5 end,
})
bL:AddLabel'Middle armor':AddColorPicker('SensoryArmorMiddle',{
Default=Color3.fromRGB(45,125,235),
Title='Middle armor',
Callback=function(b5)aN.ArmorBar.Gradient.Color2=b5 end,
})
bL:AddLabel'Low armor':AddColorPicker('SensoryArmorLow',{
Default=Color3.fromRGB(20,65,160),
Title='Low armor',
Callback=function(b5)aN.ArmorBar.Gradient.Color3=b5 end,
})
bL:AddDropdown('SensoryArmorPosition',{
Text='Position',
Values={'Left','Right','Top','Bottom'},
Default='Right',
Callback=function(b5)aN.ArmorBar.Position=b5 end,
})
bL:AddSlider('SensoryArmorSideGap',{
Text='Side gap',
Default=2,
Min=0,
Max=20,
Rounding=0,
Callback=function(b5)aN.ArmorBar.SideGap=b5 end,
})
bL:AddSlider('SensoryArmorWidth',{
Text='Width',
Default=2,
Min=1,
Max=10,
Rounding=0,
Callback=function(b5)aN.ArmorBar.Width=b5 end,
})
bL:AddToggle('SensoryArmorText',{
Text='Show armor text',
Default=false,
Callback=function(b5)aN.ArmorBar.ShowText=b5 end,
})
bL:AddToggle('SensoryArmorFollow',{
Text='Text follows bar',
Default=false,
Callback=function(b5)aN.ArmorBar.TextFollowBar=b5 end,
})
bL:AddToggle('SensoryArmorHideFull',{
Text='Hide text at full armor',
Default=false,
Callback=function(b5)aN.ArmorBar.HideWhenFullArmor=b5 end,
})
bL:AddToggle('SensoryArmorTextGradient',{
Text='Gradient armor text',
Default=false,
Callback=function(b5)aN.ArmorBar.FollowGradientColorText=b5 end,
})
bL:AddToggle('SensoryArmorGradient',{
Text='Armor gradient',
Default=false,
Callback=function(b5)aN.ArmorBar.Gradient.Enabled=b5 end,
})
bL:AddDropdown('SensoryArmorOutline',{
Text='Armor outline',
Values={'Full','None'},
Default='Full',
Callback=function(b5)aN.ArmorBar.Outline.Style=b5 end,
})
bL:AddLabel'Armor outline color':AddColorPicker('SensoryArmorOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Armor outline color',
Callback=function(b5)aN.ArmorBar.Outline.Color=b5 end,
})
bL:AddDropdown('SensoryArmorFont',{
Text='Armor font',
Values=bT,
Default='Smallest Pixel-7',
Callback=function(b5)aN.ArmorBar.Font=b5 end,
})
bL:AddSlider('SensoryArmorTextSize',{
Text='Armor text size',
Default=9,
Min=6,
Max=24,
Rounding=0,
Callback=function(b5)aN.ArmorBar.TextSize=b5 end,
})

local b5=bM:AddToggle('SensoryFlags',{
Text='ESP flags',
Default=false,
Callback=function(b5)aN.Flags.Enabled=b5 end,
})
b5:AddColorPicker('SensoryFlagIdleColor',{
Default=Color3.fromRGB(255,255,255),
Title='Idle flag',
Callback=function(b6)aN.Flags.Colors.Idle=b6 end,
})
bM:AddToggle('SensoryFlagIdle',{
Text='Idle flag',
Default=false,
Callback=function(b6)aN.Flags.Options.Idle=b6 end,
})
bM:AddToggle('SensoryFlagMoving',{
Text='Moving flag',
Default=false,
Callback=function(b6)aN.Flags.Options.Moving=b6 end,
}):AddColorPicker('SensoryFlagMovingColor',{
Default=Color3.fromRGB(255,255,255),
Title='Moving flag',
Callback=function(b6)aN.Flags.Colors.Moving=b6 end,
})
bM:AddToggle('SensoryFlagJumping',{
Text='Jumping flag',
Default=false,
Callback=function(b6)aN.Flags.Options.Jumping=b6 end,
}):AddColorPicker('SensoryFlagJumpingColor',{
Default=Color3.fromRGB(255,255,255),
Title='Jumping flag',
Callback=function(b6)aN.Flags.Colors.Jumping=b6 end,
})
bM:AddToggle('SensoryFlagSwimming',{
Text='Swimming flag',
Default=false,
Callback=function(b6)aN.Flags.Options.Swimming=b6 end,
}):AddColorPicker('SensoryFlagSwimmingColor',{
Default=Color3.fromRGB(65,65,255),
Title='Swimming flag',
Callback=function(b6)aN.Flags.Colors.Swimming=b6 end,
})
bM:AddToggle('SensoryFlagForceField',{
Text='ForceField flag',
Default=false,
Callback=function(b6)aN.Flags.Options.ForceField=b6 end,
}):AddColorPicker('SensoryFlagForceFieldColor',{
Default=Color3.fromRGB(0,140,255),
Title='ForceField flag',
Callback=function(b6)aN.Flags.Colors.ForceField=b6 end,
})
bM:AddToggle('SensoryFlagExploiting',{
Text='Exploiting flag',
Default=false,
Tooltip='Flags players once a known exploit animation is seen. Stays for the session.',
Callback=function(b6)aN.Flags.Options.Exploiting=b6 end,
}):AddColorPicker('SensoryFlagExploitingColor',{
Default=Color3.fromRGB(255,45,45),
Title='Exploiting flag',
Callback=function(b6)aN.Flags.Colors.Exploiting=b6 end,
})
bM:AddToggle('SensoryFlagDowned',{
Text='Downed flag',
Default=false,
Callback=function(b6)aN.Flags.Options.Downed=b6 end,
}):AddColorPicker('SensoryFlagDownedColor',{
Default=Color3.fromRGB(255,80,80),
Title='Downed flag',
Callback=function(b6)aN.Flags.Colors.Downed=b6 end,
})
bM:AddDropdown('SensoryFlagsPosition',{
Text='Flags position',
Values={'Left','Right'},
Default='Right',
Callback=function(b6)aN.Flags.Position=b6 end,
})
bM:AddDropdown('SensoryFlagsFont',{
Text='Flags font',
Values=bT,
Default='Smallest Pixel-7',
Callback=function(b6)aN.Flags.Font=b6 end,
})
bM:AddSlider('SensoryFlagsSize',{
Text='Flags text size',
Default=9,
Min=6,
Max=24,
Rounding=0,
Callback=function(b6)aN.Flags.TextSize=b6 end,
})
bM:AddSlider('SensoryFlagsGap',{
Text='Flag row gap',
Default=2,
Min=0,
Max=20,
Rounding=0,
Callback=function(b6)aN.Flags.Gap=b6 end,
})
bM:AddSlider('SensoryFlagsSideGap',{
Text='Flag side gap',
Default=4,
Min=0,
Max=20,
Rounding=0,
Callback=function(b6)aN.Flags.SideGap=b6 end,
})
bM:AddSlider('SensoryFlagsTextGap',{
Text='Flag text gap',
Default=2,
Min=0,
Max=20,
Rounding=0,
Callback=function(b6)aN.Flags.TextGap=b6 end,
})
bM:AddDropdown('SensoryFlagsOutline',{
Text='Flags outline',
Values={'Full','None'},
Default='Full',
Callback=function(b6)aN.Flags.OutlineStyle=b6 end,
})

local b6=bM:AddToggle('SensorySkeleton',{
Text='Skeleton',
Default=false,
Callback=function(b6)
aN.Skeleton.Enabled=b6

if not b6 then
aM:ClearSkeletons()
end
end,
})
b6:AddColorPicker('SensorySkeletonColor',{
Default=Color3.fromRGB(255,255,255),
Title='Skeleton color',
Callback=function(b7)aN.Skeleton.Color=b7 end,
})
bM:AddSlider('SensorySkeletonThickness',{
Text='Skeleton thickness',
Default=1.5,
Min=0.5,
Max=4,
Rounding=1,
Suffix='px',
Callback=function(b7)aN.Skeleton.Thickness=b7 end,
})
bM:AddToggle('SensorySkeletonJoints',{
Text='Skeleton joints',
Default=true,
Callback=function(b7)aN.Skeleton.Joints=b7 end,
})
bM:AddSlider('SensorySkeletonJointScale',{
Text='Skeleton joint size',
Default=1,
Min=0.5,
Max=2,
Rounding=1,
Suffix='x',
Callback=function(b7)aN.Skeleton.JointScale=b7 end,
})
bM:AddToggle('SensorySkeletonOutline',{
Text='Skeleton outline',
Default=false,
Callback=function(b7)aN.Skeleton.Outline=b7 end,
}):AddColorPicker('SensorySkeletonOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Skeleton outline',
Callback=function(b7)aN.Skeleton.OutlineColor=b7 end,
})
bM:AddToggle('SensorySkeletonGradient',{
Text='Skeleton gradient',
Default=false,
Callback=function(b7)aN.Skeleton.Gradient.Enabled=b7 end,
})
bM:AddLabel'Skeleton gradient start':AddColorPicker('SensorySkeletonGradient1',{
Default=Color3.fromRGB(255,255,255),
Title='Skeleton gradient start',
Callback=function(b7)aN.Skeleton.Gradient.Color1=b7 end,
})
bM:AddLabel'Skeleton gradient end':AddColorPicker('SensorySkeletonGradient2',{
Default=Color3.fromRGB(100,200,255),
Title='Skeleton gradient end',
Callback=function(b7)aN.Skeleton.Gradient.Color2=b7 end,
})

local b7=bN:AddToggle('SensoryArrows',{
Text='Offscreen arrows',
Default=false,
Callback=function(b7)aN.OffScreenArrows.Enabled=b7 end,
})
b7:AddColorPicker('SensoryArrowColor',{
Default=Color3.fromRGB(255,255,255),
Title='Arrow color',
Callback=function(b8)aN.OffScreenArrows.Color=b8 end,
})
bN:AddSlider('SensoryArrowSize',{
Text='Arrow size',
Default=14,
Min=5,
Max=40,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.Size=b8 end,
})
bN:AddSlider('SensoryArrowRadius',{
Text='Orbit radius',
Default=100,
Min=30,
Max=500,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.OrbitRadius=b8 end,
})
bN:AddDropdown('SensoryArrowMode',{
Text='Arrow mode',
Values={'Camera','Center'},
Default='Camera',
Callback=function(b8)aN.OffScreenArrows.ArrowMode=b8 end,
})
bN:AddToggle('SensoryArrowOutline',{
Text='Arrow outline',
Default=false,
Callback=function(b8)aN.OffScreenArrows.Outline=b8 end,
}):AddColorPicker('SensoryArrowOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Arrow outline',
Callback=function(b8)aN.OffScreenArrows.OutlineColor=b8 end,
})
bN:AddToggle('SensoryArrowNames',{
Text='Arrow names',
Default=false,
Callback=function(b8)aN.OffScreenArrows.Names.Enabled=b8 end,
})
bN:AddLabel'Arrow name color':AddColorPicker('SensoryArrowNameColor',{
Default=Color3.fromRGB(255,255,255),
Title='Arrow name color',
Callback=function(b8)aN.OffScreenArrows.Names.Color=b8 end,
})
bN:AddDropdown('SensoryArrowNameFont',{
Text='Arrow name font',
Values=bT,
Default='Smallest Pixel-7',
Callback=function(b8)aN.OffScreenArrows.Names.Font=b8 end,
})
bN:AddSlider('SensoryArrowNameSize',{
Text='Arrow name size',
Default=9,
Min=6,
Max=24,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.Names.TextSize=b8 end,
})
bN:AddToggle('SensoryArrowNameOutline',{
Text='Arrow name outline',
Default=true,
Callback=function(b8)aN.OffScreenArrows.Names.Outline=b8 end,
}):AddColorPicker('SensoryArrowNameOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Arrow name outline',
Callback=function(b8)aN.OffScreenArrows.Names.OutlineColor=b8 end,
})
bN:AddDropdown('SensoryArrowNameSide',{
Text='Arrow name side',
Values={'Top','Bottom','Left','Right'},
Default='Bottom',
Callback=function(b8)aN.OffScreenArrows.Names.Side=b8 end,
})
bN:AddSlider('SensoryArrowNameGap',{
Text='Arrow name gap',
Default=4,
Min=0,
Max=20,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.Names.Gap=b8 end,
})
bN:AddToggle('SensoryArrowDistance',{
Text='Arrow distance',
Default=false,
Callback=function(b8)aN.OffScreenArrows.Distance.Enabled=b8 end,
})
bN:AddLabel'Arrow distance color':AddColorPicker('SensoryArrowDistanceColor',{
Default=Color3.fromRGB(255,255,255),
Title='Arrow distance color',
Callback=function(b8)aN.OffScreenArrows.Distance.Color=b8 end,
})
bN:AddDropdown('SensoryArrowDistanceFont',{
Text='Arrow distance font',
Values=bT,
Default='Smallest Pixel-7',
Callback=function(b8)aN.OffScreenArrows.Distance.Font=b8 end,
})
bN:AddSlider('SensoryArrowDistanceSize',{
Text='Arrow distance size',
Default=9,
Min=6,
Max=24,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.Distance.TextSize=b8 end,
})
bN:AddToggle('SensoryArrowDistanceOutline',{
Text='Arrow distance outline',
Default=false,
Callback=function(b8)aN.OffScreenArrows.Distance.Outline=b8 end,
}):AddColorPicker('SensoryArrowDistanceOutlineColor',{
Default=Color3.fromRGB(0,0,0),
Title='Arrow distance outline',
Callback=function(b8)aN.OffScreenArrows.Distance.OutlineColor=b8 end,
})
bN:AddDropdown('SensoryArrowDistanceSide',{
Text='Arrow distance side',
Values={'Top','Bottom','Left','Right'},
Default='Bottom',
Callback=function(b8)aN.OffScreenArrows.Distance.Side=b8 end,
})
bN:AddSlider('SensoryArrowDistanceGap',{
Text='Arrow distance gap',
Default=2,
Min=0,
Max=20,
Rounding=0,
Callback=function(b8)aN.OffScreenArrows.Distance.Gap=b8 end,
})

bP:AddToggle('SensoryChams',{
Text='Chams',
Default=false,
Callback=function(b8)aN.Chams.Enabled=b8 end,
})
bP:AddDropdown('SensoryChamsType',{
Text='Chams type',
Values=aa.IsMobile
and{'Highlight','BoxHandleAdornment'}
or{'Highlight','BoxHandleAdornment','CharacterClone','MeshChams'},
Default='Highlight',
Tooltip='Highlight is the cheapest. MeshChams looks best but rebuilds shells on respawn',
Callback=function(b8)aN.Chams.Type=b8 end,
})
bP:AddSlider('SensoryChamsRefreshRate',{
Text='3D chams refresh rate',
Default=0.1,
Min=0.05,
Max=1,
Rounding=2,
Suffix='s',
Callback=function(b8)aN.Chams.RefreshRate=b8 end,
})

bP:AddLabel'Highlight fill':AddColorPicker('SensoryHighlightFill',{
Default=Color3.fromRGB(255,255,255),
Transparency=1,
Title='Highlight fill',
Callback=function(b8,b9)
aN.Chams.Highlight.FillColor=b8
aN.Chams.Highlight.FillTransparency=b9
end,
})
bP:AddLabel'Highlight outline':AddColorPicker('SensoryHighlightOutline',{
Default=Color3.fromRGB(255,255,255),
Transparency=0,
Title='Highlight outline',
Callback=function(b8,b9)
aN.Chams.Highlight.OutlineColor=b8
aN.Chams.Highlight.OutlineTransparency=b9
end,
})
bP:AddToggle('SensoryHighlightVisible',{
Text='Highlight visible check',
Default=false,
Callback=function(b8)aN.Chams.Highlight.VisibleCheck=b8 end,
})

bP:AddLabel'Invisible chams':AddColorPicker('SensoryInvisibleChamColor',{
Default=Color3.fromRGB(59,144,204),
Transparency=0.7,
Title='Invisible chams',
Callback=function(b8,b9)
aN.Chams.Adornment.Invisible.Color=b8
if b9~=nil then aN.Chams.Adornment.Invisible.Transparency=b9 end
end,
})
bP:AddToggle('SensoryVisibleChams',{
Text='Visible chams',
Default=true,
Callback=function(b8)aN.Chams.Adornment.Visible.Enabled=b8 end,
}):AddColorPicker('SensoryVisibleChamColor',{
Default=Color3.fromRGB(59,204,90),
Transparency=0.35,
Title='Visible chams',
Callback=function(b8,b9)
aN.Chams.Adornment.Visible.Color=b8
if b9~=nil then aN.Chams.Adornment.Visible.Transparency=b9 end
end,
})
bP:AddSlider('SensoryVisibleChamSize',{
Text='Visible size increase',
Default=10,
Min=0,
Max=100,
Rounding=0,
Suffix=' /100 st',
Tooltip='How many studs / 100 the visible layer is larger than the invisible layer.',
Callback=function(b8)aN.Chams.Adornment.VisibleSize=b8/100 end,
})
bP:AddToggle('SensoryRoundChamHead',{
Text='Round head',
Default=false,
Tooltip='Uses a correctly oriented CylinderHandleAdornment for the head.',
Callback=function(b8)aN.Chams.Adornment.RoundHead=b8 end,
})
bP:AddSlider('SensoryR6RoundChamHeadScale',{
Text='R6 round head width',
Default=86,
Min=60,
Max=100,
Rounding=0,
Suffix='%',
Tooltip='Width of the round R6 head relative to the original cylinder size.',
Callback=function(b8)aN.Chams.Adornment.R6HeadScale=b8/100 end,
})

local b8
b8=bP:AddToggle('SensoryAdornmentXRayGlow',{
Text='XRay adornment glow',
Default=false,
Tooltip=aa.IsMobile
and'Disabled on touch devices because this renderer can crash the Roblox client.'
or'Adds an HDR XRayShaded glow visible through walls; falls back to an AlwaysOnTop outer layer.',
Callback=function(b9)
if aa.IsMobile and b9 then
aN.Chams.Adornment.Glow.Enabled=false
task.defer(function()
if b8 and b8.Value then
b8:SetValue(false)
end
end)
aa:Notify(aa:Translate'Adornment glow is disabled on mobile for stability.',4)
return
end
aN.Chams.Adornment.Glow.Enabled=b9
end,
})
b8:AddColorPicker('SensoryAdornmentXRayGlowColor',{
Default=Color3.fromRGB(59,144,204),
Title='XRay adornment glow',
Callback=function(b9)aN.Chams.Adornment.Glow.Color=b9 end,
})
bP:AddSlider('SensoryAdornmentXRayGlowIntensity',{
Text='Glow intensity',
Default=5,
Min=1,
Max=10,
Rounding=1,
Suffix='x',
Callback=function(b9)aN.Chams.Adornment.Glow.Intensity=b9 end,
})
bP:AddSlider('SensoryAdornmentXRayGlowSize',{
Text='Glow size increase',
Default=3,
Min=0,
Max=50,
Rounding=0,
Suffix=' /100 st',
Callback=function(b9)aN.Chams.Adornment.Glow.Size=b9/100 end,
})

bP:AddToggle('SensoryInvisibleChamHighlight',{
Text='Invisible highlight',
Default=false,
Callback=function(b9)aN.Chams.Adornment.Invisible.Highlight.Enabled=b9 end,
})
bP:AddLabel'Invisible highlight fill':AddColorPicker('SensoryInvisibleHighlightFill',{
Default=Color3.fromRGB(59,144,204),
Transparency=1,
Title='Invisible highlight fill',
Callback=function(b9,ca)
local cb=aN.Chams.Adornment.Invisible.Highlight
cb.FillColor=b9
cb.FillTransparency=ca
end,
})
bP:AddLabel'Invisible highlight outline':AddColorPicker('SensoryInvisibleHighlightOutline',{
Default=Color3.fromRGB(59,144,204),
Transparency=0,
Title='Invisible highlight outline',
Callback=function(b9,ca)
local cb=aN.Chams.Adornment.Invisible.Highlight
cb.OutlineColor=b9
cb.OutlineTransparency=ca
end,
})

bP:AddToggle('SensoryVisibleChamHighlight',{
Text='Visible highlight',
Default=false,
Callback=function(b9)aN.Chams.Adornment.Visible.Highlight.Enabled=b9 end,
})
bP:AddLabel'Visible highlight fill':AddColorPicker('SensoryVisibleHighlightFill',{
Default=Color3.fromRGB(59,204,90),
Transparency=1,
Title='Visible highlight fill',
Callback=function(b9,ca)
local cb=aN.Chams.Adornment.Visible.Highlight
cb.FillColor=b9
cb.FillTransparency=ca
end,
})
bP:AddLabel'Visible highlight outline':AddColorPicker('SensoryVisibleHighlightOutline',{
Default=Color3.fromRGB(59,204,90),
Transparency=0,
Title='Visible highlight outline',
Callback=function(b9,ca)
local cb=aN.Chams.Adornment.Visible.Highlight
cb.OutlineColor=b9
cb.OutlineTransparency=ca
end,
})

bP:AddLabel'Character clone':AddColorPicker('SensoryCharacterCloneColor',{
Default=Color3.fromRGB(190,195,205),
Transparency=0.55,
Title='Character clone',
Callback=function(b9,ca)
aN.Chams.CharacterClone.Color=b9
if ca~=nil then aN.Chams.CharacterClone.Transparency=ca end
end,
})
bP:AddDropdown('SensoryCharacterCloneMaterial',{
Text='Clone material',
Values={'SmoothPlastic','ForceField','Neon','Glass'},
Default='SmoothPlastic',
Callback=function(b9)aN.Chams.CharacterClone.Material=b9 end,
})
bP:AddSlider('SensoryCharacterCloneSize',{
Text='Clone size',
Default=101.5,
Min=100,
Max=110,
Rounding=1,
Suffix='%',
Tooltip='Slightly enlarges the copied geometry to prevent z-fighting.',
Callback=function(b9)aN.Chams.CharacterClone.SizeScale=b9/100 end,
})
bP:AddToggle('SensoryCharacterCloneAccessories',{
Text='Clone accessories',
Default=true,
Tooltip='Includes accessory Handles, MeshParts and SpecialMeshes.',
Callback=function(b9)aN.Chams.CharacterClone.IncludeAccessories=b9 end,
})
bP:AddToggle('SensoryCharacterCloneTextures',{
Text='Keep clone textures',
Default=false,
Tooltip='Keeps MeshPart, SpecialMesh, decal and SurfaceAppearance textures.',
Callback=function(b9)aN.Chams.CharacterClone.KeepTextures=b9 end,
})
bP:AddToggle('SensoryCharacterCloneHighlight',{
Text='Clone highlight',
Default=true,
Callback=function(b9)aN.Chams.CharacterClone.Highlight.Enabled=b9 end,
})
bP:AddLabel'Clone highlight fill':AddColorPicker('SensoryCharacterCloneHighlightFill',{
Default=Color3.fromRGB(190,195,205),
Transparency=0.75,
Title='Clone highlight fill',
Callback=function(b9,ca)
local cb=aN.Chams.CharacterClone.Highlight
cb.FillColor=b9
cb.FillTransparency=ca
end,
})
bP:AddLabel'Clone highlight outline':AddColorPicker('SensoryCharacterCloneHighlightOutline',{
Default=Color3.fromRGB(255,255,255),
Transparency=0.25,
Title='Clone highlight outline',
Callback=function(b9,ca)
local cb=aN.Chams.CharacterClone.Highlight
cb.OutlineColor=b9
cb.OutlineTransparency=ca
end,
})
bP:AddToggle('SensoryCharacterCloneVisible',{
Text='Clone highlight visible check',
Default=false,
Callback=function(b9)aN.Chams.CharacterClone.Highlight.VisibleCheck=b9 end,
})

bP:AddLabel'Mesh fill':AddColorPicker('SensoryMeshFill',{
Default=Color3.fromRGB(59,144,204),
Transparency=0.6,
Title='Mesh fill',
Callback=function(b9,ca)
aN.Chams.MeshChams.FillColor=b9
aN.Chams.MeshChams.FillTransparency=ca
end,
})
bP:AddLabel'Mesh outline':AddColorPicker('SensoryMeshOutline',{
Default=Color3.fromRGB(255,255,255),
Transparency=0,
Title='Mesh outline',
Callback=function(b9,ca)
aN.Chams.MeshChams.OutlineColor=b9
aN.Chams.MeshChams.OutlineTransparency=ca
end,
})
bP:AddToggle('SensoryMeshVisible',{
Text='Mesh visible check',
Default=false,
Callback=function(b9)aN.Chams.MeshChams.VisibleCheck=b9 end,
})

local b9=aI:AddCenterGroupbox"FOV"

local ca={
CustomFovEnabled=false,
CustomFovValue=90,
CustomAimingFov=false,
AimingFovValue=40,
DisableOnAim=false,
SmoothTransition=true,
TransitionTime=500,
ZoomEnabled=false,
ZoomMultiplier=1,
_zoomActive=false,
_aimDownConn=nil,
_currentInternalFov=70,
_isForcing=false,
_savedGameFov=70,
_transitionFrom=70,
_transitionTarget=nil,
_transitionElapsed=0,
}

local function localFovIsAiming()
local cb=al.Character
local cc=cb and cb:FindFirstChildOfClass"Tool"
local cd=cc and cc:FindFirstChild"Values"
local ce=cd and cd:FindFirstChild"AimDown"
return ce~=nil and ce.Value==true
end

local function localFovStop()
if ca._aimDownConn then
ca._aimDownConn:Disconnect()
ca._aimDownConn=nil
end
if ca._isForcing then
am.FieldOfView=ca._savedGameFov
end
ca._isForcing=false
ca._currentInternalFov=am.FieldOfView
ca._transitionTarget=nil
ca._transitionElapsed=0
end

local function localFovUpdate()
if not ca.CustomFovEnabled and not ca._zoomActive then
localFovStop()
return
end

if not ca._aimDownConn then
ca._currentInternalFov=am.FieldOfView
ca._aimDownConn=ah.RenderStepped:Connect(function(cb)
local cc
local cd=false
local ce=localFovIsAiming()

if ca._zoomActive then
cc=20/ca.ZoomMultiplier
cd=true
elseif ca.CustomFovEnabled then
if ce and ca.CustomAimingFov then
cc=ca.AimingFovValue
cd=true
elseif not ce or not ca.DisableOnAim then
cc=ca.CustomFovValue
cd=true
end
end

if not cd then
if ce then
ca._isForcing=false
ca._currentInternalFov=am.FieldOfView
ca._transitionTarget=nil
ca._transitionElapsed=0
return
end

if ca._isForcing then
if math.abs(ca._currentInternalFov-ca._savedGameFov)>0.5 then
cc=ca._savedGameFov
else
ca._isForcing=false
ca._currentInternalFov=am.FieldOfView
return
end
else
ca._currentInternalFov=am.FieldOfView
return
end
else
if not ca._isForcing then
ca._savedGameFov=am.FieldOfView
ca._isForcing=true
end
end

if cc then
if ca.SmoothTransition and ca.TransitionTime>0 then
if ca._transitionTarget==nil
or math.abs(ca._transitionTarget-cc)>0.001 then
ca._transitionFrom=ca._currentInternalFov
ca._transitionTarget=cc
ca._transitionElapsed=0
end

ca._transitionElapsed=ca._transitionElapsed+cb
local cf=ca.TransitionTime/1000
local cg=math.clamp(ca._transitionElapsed/cf,0,1)
local ch=cg*cg*(3-2*cg)
ca._currentInternalFov=ca._transitionFrom
+(cc-ca._transitionFrom)*ch
else
ca._currentInternalFov=cc
ca._transitionFrom=cc
ca._transitionTarget=cc
ca._transitionElapsed=0
end

am.FieldOfView=ca._currentInternalFov
end
end)
end
end

local function localFovToggle(cb)
ca.CustomFovEnabled=cb
localFovUpdate()
end

local function localZoomApply(cb)
ca._zoomActive=cb
localFovUpdate()
end

b9:AddToggle('LocalCustomFov',{
Text="Custom Camera FOV",
Default=false,
Callback=function(cb)
localFovToggle(cb)
end,
})

b9:AddToggle('LocalFovDisableOnAim',{
Text="Disable On Aim",
Default=ca.DisableOnAim,
Callback=function(cb)
ca.DisableOnAim=cb
end,
})

b9:AddToggle('LocalCustomAimingFov',{
Text="Custom Aiming FOV",
Default=false,
Tooltip="Overrides Disable On Aim while aiming.",
Callback=function(cb)
ca.CustomAimingFov=cb
end,
})

b9:AddSlider('LocalAimingFovValue',{
Text="Aiming FOV",
Min=10,
Max=120,
Default=40,
Rounding=0,
Suffix="°",
Callback=function(cb)
ca.AimingFovValue=cb
end,
})

b9:AddToggle('LocalFovSmooth',{
Text="Smooth FOV Transition",
Default=false,
Callback=function(cb)
ca.SmoothTransition=cb
end,
})

b9:AddSlider('LocalFovTransitionTime',{
Text="Transition Time",
Min=0,
Max=3000,
Default=500,
Rounding=0,
Suffix="ms",
Callback=function(cb)
ca.TransitionTime=cb
end,
})

b9:AddSlider('LocalFovValue',{
Text="FOV",
Min=50,
Max=120,
Default=90,
Rounding=0,
Suffix="°",
Callback=function(cb)
ca.CustomFovValue=cb
end,
})

local cb=b9:AddToggle('LocalZoom',{
Text="Zoom",
Default=false,
Callback=function(cb)
localZoomApply(cb)
end,
})

cb:AddKeyPicker('LocalZoomKey',{
Default='None',
Mode="Hold",
Text='Zoom',
Callback=function(cc)
cb:SetValue(cc)
end,
})

b9:AddSlider('LocalZoomMultiplier',{
Text="Zoom Multiplier",
Min=1,
Max=20,
Default=1,
Rounding=1,
Suffix="x",
Callback=function(cc)
ca.ZoomMultiplier=cc
end,
})

al.CharacterAdded:Connect(function()
task.wait(1)
if ca.CustomFovEnabled or ca._zoomActive then
localFovUpdate()
end
end)

aa:OnUnload(localFovStop)

;(function()
local cc=aI:AddColumnGroupbox(3,'Custom Scope')
local cd=game:GetService'TweenService'

local ce={
Enabled=false,
RemoveBlur=false,
FadeTime=2000,
Dot={
Enabled=true,
Size=4,
Color=Color3.fromRGB(255,255,255),
Transparency=1,
Outline=true,
OutlineColor=Color3.fromRGB(0,0,0),
OutlineTransparency=1,
OutlineThickness=1,
},
Lines={
Enabled=true,
Length=12,
Thickness=2,
Gap=6,
Angle=0,
Color=Color3.fromRGB(0,255,150),
Transparency=1,
Outline=true,
OutlineColor=Color3.fromRGB(0,0,0),
OutlineTransparency=1,
OutlineThickness=1,
},
Animation={
Spin=false,
SpinSpeed=1,
SpinStyle=Enum.EasingStyle.Linear,
SpinDirection=Enum.EasingDirection.InOut,
Pulse=false,
PulseSpeed=2,
PulseMin=3,
PulseMax=15,
PulseStyle=Enum.EasingStyle.Linear,
PulseDirection=Enum.EasingDirection.InOut,
},
}

local cf={
DotOutline=Drawing.new'Square',
Dot=Drawing.new'Square',
Lines={},
Outlines={},
}

cf.DotOutline.Visible=false
cf.Dot.Visible=false

for cg=1,4 do
local ch=Drawing.new'Line'
ch.Visible=false
cf.Outlines[cg]=ch

local ci=Drawing.new'Line'
ci.Visible=false
cf.Lines[cg]=ci
end

local cg={
AimValue=nil,
Aiming=false,
AimAlpha=0,
SpinProgress=0,
PulseTime=0,
RenderFailed=false,
Unloaded=false,
}

local ch=setmetatable({},{__mode='k'})
local ci=setmetatable({},{__mode='k'})

local function hideScopeDrawing()
cf.Dot.Visible=false
cf.DotOutline.Visible=false
for cj=1,4 do
cf.Lines[cj].Visible=false
cf.Outlines[cj].Visible=false
end
end

local function restoreNativeScope()
for cj,ck in pairs(ch)do
if cj.Parent then cj.Visible=ck end
ch[cj]=nil
end
end

local function restoreScopeBlur()
for cj,ck in pairs(ci)do
if cj.Parent then cj.Size=ck end
ci[cj]=nil
end
end

local function applyScopeOverrides()
if ce.Enabled then
local cj=al:FindFirstChildOfClass'PlayerGui'
local ck=cj and cj:FindFirstChild'GunGUI'
local cl=ck and ck:FindFirstChild('Scope',true)
if cl and cl:IsA'GuiObject'then
if ch[cl]==nil then
ch[cl]=cl.Visible
end
cl.Visible=false
end
else
restoreNativeScope()
end

if ce.RemoveBlur then
local cj=workspace.CurrentCamera
local ck=cj and cj:FindFirstChild'sniper_Blur'
if ck and ck:IsA'BlurEffect'then
if ci[ck]==nil then
ci[ck]=ck.Size
end
ck.Size=0
end
else
restoreScopeBlur()
end
end

local function findScopeAimValue()
local cj=workspace:FindFirstChild'Characters'
local ck=cj and cj:FindFirstChild(al.Name)or al.Character
if not ck then return nil end

local cl=ck:FindFirstChildOfClass'Tool'
if cl then
local cm=cl:FindFirstChild'Values'
local cn=cm and cm:FindFirstChild'AimDown'
local co,cp=pcall(function()return cn and cn.Value end)
if co and type(cp)=='boolean'then return cn end
end

for cm,cn in ipairs(ck:GetChildren())do
local co=cn:FindFirstChild'Values'
local cp=co and co:FindFirstChild'AimDown'
local cq,cr=pcall(function()return cp and cp.Value end)
if cq and type(cr)=='boolean'then return cp end
end

return nil
end

local function updateScopeAimAlpha(cj)
local ck=findScopeAimValue()
local cl,cm=pcall(function()return ck and ck.Value end)
local cn=cl and cm==true
cg.AimValue=ck
cg.Aiming=cn

local co=cn and 1 or 0
if ce.FadeTime<=0 then
cg.AimAlpha=co
else
local cp=cj/(ce.FadeTime/1000)
if cg.AimAlpha<co then
cg.AimAlpha=math.min(cg.AimAlpha+cp,co)
elseif cg.AimAlpha>co then
cg.AimAlpha=math.max(cg.AimAlpha-cp,co)
end
end

return cg.AimAlpha
end

local function rotateScopeVector(cj,ck)
local cl=math.cos(ck)
local cm=math.sin(ck)
return Vector2.new(
cj.X*cl-cj.Y*cm,
cj.X*cm+cj.Y*cl
)
end

local function renderCustomScope(cj)
applyScopeOverrides()

if not ce.Enabled then
cg.AimAlpha=0
hideScopeDrawing()
return
end

local ck=updateScopeAimAlpha(cj)
if ck<=0.001 then
hideScopeDrawing()
return
end

local cl=workspace.CurrentCamera
if not cl then
hideScopeDrawing()
return
end

local cm=cl.ViewportSize/2
local cn=ce.Lines.Angle
if ce.Animation.Spin then
cg.SpinProgress=cg.SpinProgress+cj*ce.Animation.SpinSpeed
local co=cg.SpinProgress%1
if co<0 then co=co+1 end
local cp=math.floor(cg.SpinProgress)
local cq=cd:GetValue(co,ce.Animation.SpinStyle,ce.Animation.SpinDirection)
cn=(ce.Lines.Angle+(cp+cq)*360)%360
end

local co=ce.Lines.Gap
if ce.Animation.Pulse then
cg.PulseTime=cg.PulseTime+cj*ce.Animation.PulseSpeed
local cp=(math.sin(cg.PulseTime)+1)*0.5
local cq=cd:GetValue(cp,ce.Animation.PulseStyle,ce.Animation.PulseDirection)
co=ce.Animation.PulseMin
+(ce.Animation.PulseMax-ce.Animation.PulseMin)*cq
end

if ce.Dot.Enabled then
local cp=ce.Dot.Size
local cq=ce.Dot.OutlineThickness
if ce.Dot.Outline then
local cr=cp+cq*2
cf.DotOutline.Size=Vector2.new(cr,cr)
cf.DotOutline.Position=cm-Vector2.new(cr/2,cr/2)
cf.DotOutline.Color=ce.Dot.OutlineColor
cf.DotOutline.Transparency=ce.Dot.OutlineTransparency*ck
cf.DotOutline.Filled=true
cf.DotOutline.Visible=true
else
cf.DotOutline.Visible=false
end

cf.Dot.Size=Vector2.new(cp,cp)
cf.Dot.Position=cm-Vector2.new(cp/2,cp/2)
cf.Dot.Color=ce.Dot.Color
cf.Dot.Transparency=ce.Dot.Transparency*ck
cf.Dot.Filled=true
cf.Dot.Visible=true
else
cf.Dot.Visible=false
cf.DotOutline.Visible=false
end

if ce.Lines.Enabled then
local cp={0,90,180,270}
for cq=1,4 do
local cr=rotateScopeVector(Vector2.new(0,-1),math.rad(cp[cq]+cn))
local cs=cm+cr*co
local ct=cm+cr*(co+ce.Lines.Length)
local cu=cf.Lines[cq]
local cv=cf.Outlines[cq]

if ce.Lines.Outline then
local cw=ce.Lines.OutlineThickness
cv.From=cm+cr*(co-cw)
cv.To=cm+cr*(co+ce.Lines.Length+cw)
cv.Thickness=ce.Lines.Thickness+cw*2
cv.Color=ce.Lines.OutlineColor
cv.Transparency=ce.Lines.OutlineTransparency*ck
cv.Visible=true
else
cv.Visible=false
end

cu.From=cs
cu.To=ct
cu.Thickness=ce.Lines.Thickness
cu.Color=ce.Lines.Color
cu.Transparency=ce.Lines.Transparency*ck
cu.Visible=true
end
else
for cp=1,4 do
cf.Lines[cp].Visible=false
cf.Outlines[cp].Visible=false
end
end
end

cc:AddToggle('CustomScopeEnabled',{
Text='Enabled',
Default=false,
Callback=function(cj)
ce.Enabled=cj
cg.RenderFailed=false
if not cj then
cg.AimValue=nil
cg.Aiming=false
cg.AimAlpha=0
hideScopeDrawing()
end
applyScopeOverrides()
end,
})

cc:AddSlider('CustomScopeFadeTime',{
Text='Fade time',Min=0,Max=5000,Default=2000,Rounding=0,Suffix='ms',
Callback=function(cj)ce.FadeTime=cj end,
})

cc:AddToggle('CustomScopeRemoveBlur',{
Text='Remove scope blur',
Default=false,
Callback=function(cj)
ce.RemoveBlur=cj
cg.RenderFailed=false
applyScopeOverrides()
end,
})

cc:AddToggle('CustomScopeDot',{
Text='Dot',
Default=true,
Callback=function(cj)ce.Dot.Enabled=cj end,
})
cc:AddSlider('CustomScopeDotSize',{
Text='Dot size',Min=1,Max=20,Default=4,Rounding=0,Suffix='px',
Callback=function(cj)ce.Dot.Size=cj end,
})
cc:AddLabel'Dot color':AddColorPicker('CustomScopeDotColor',{
Default=ce.Dot.Color,
Transparency=0,
Callback=function(cj,ck)
ce.Dot.Color=cj
ce.Dot.Transparency=1-(ck or 0)
end,
})
cc:AddToggle('CustomScopeDotOutline',{
Text='Dot outline',Default=true,
Callback=function(cj)ce.Dot.Outline=cj end,
})
cc:AddSlider('CustomScopeDotOutlineThickness',{
Text='Dot outline thickness',Min=1,Max=5,Default=1,Rounding=0,Suffix='px',
Callback=function(cj)ce.Dot.OutlineThickness=cj end,
})
cc:AddLabel'Dot outline color':AddColorPicker('CustomScopeDotOutlineColor',{
Default=ce.Dot.OutlineColor,
Transparency=0,
Callback=function(cj,ck)
ce.Dot.OutlineColor=cj
ce.Dot.OutlineTransparency=1-(ck or 0)
end,
})

cc:AddToggle('CustomScopeLines',{
Text='Lines',Default=true,
Callback=function(cj)ce.Lines.Enabled=cj end,
})
cc:AddSlider('CustomScopeLineLength',{
Text='Line length',Min=2,Max=500,Default=12,Rounding=0,Suffix='px',
Callback=function(cj)ce.Lines.Length=cj end,
})
cc:AddSlider('CustomScopeLineThickness',{
Text='Line thickness',Min=1,Max=10,Default=2,Rounding=0,Suffix='px',
Callback=function(cj)ce.Lines.Thickness=cj end,
})
cc:AddSlider('CustomScopeLineGap',{
Text='Line gap',Min=0,Max=40,Default=6,Rounding=0,Suffix='px',
Callback=function(cj)ce.Lines.Gap=cj end,
})
cc:AddSlider('CustomScopeLineAngle',{
Text='Line angle',Min=0,Max=360,Default=0,Rounding=0,Suffix='°',
Callback=function(cj)ce.Lines.Angle=cj end,
})
cc:AddLabel'Line color':AddColorPicker('CustomScopeLineColor',{
Default=ce.Lines.Color,
Transparency=0,
Callback=function(cj,ck)
ce.Lines.Color=cj
ce.Lines.Transparency=1-(ck or 0)
end,
})
cc:AddToggle('CustomScopeLineOutline',{
Text='Line outline',Default=true,
Callback=function(cj)ce.Lines.Outline=cj end,
})
cc:AddSlider('CustomScopeLineOutlineThickness',{
Text='Line outline thickness',Min=1,Max=5,Default=1,Rounding=0,Suffix='px',
Callback=function(cj)ce.Lines.OutlineThickness=cj end,
})
cc:AddLabel'Line outline color':AddColorPicker('CustomScopeLineOutlineColor',{
Default=ce.Lines.OutlineColor,
Transparency=0,
Callback=function(cj,ck)
ce.Lines.OutlineColor=cj
ce.Lines.OutlineTransparency=1-(ck or 0)
end,
})

cc:AddToggle('CustomScopeSpin',{
Text='Spin',Default=false,
Callback=function(cj)
ce.Animation.Spin=cj
if not cj then cg.SpinProgress=0 end
end,
})
cc:AddSlider('CustomScopeSpinSpeed',{
Text='Spin speed',Min=-10,Max=10,Default=1,Rounding=1,Suffix='turn/s',
Callback=function(cj)ce.Animation.SpinSpeed=cj end,
})
cc:AddDropdown('CustomScopeSpinStyle',{
Text='Spin easing',
Values={'Linear','Sine','Back','Elastic','Bounce','Cubic','Quad','Quart','Quint','Exponential','Circular'},
Default='Linear',Multi=false,
Callback=function(cj)ce.Animation.SpinStyle=Enum.EasingStyle[cj]end,
})
cc:AddDropdown('CustomScopeSpinDirection',{
Text='Spin direction',Values={'In','Out','InOut'},Default='InOut',Multi=false,
Callback=function(cj)ce.Animation.SpinDirection=Enum.EasingDirection[cj]end,
})
cc:AddToggle('CustomScopePulse',{
Text='Pulse',Default=false,
Callback=function(cj)
ce.Animation.Pulse=cj
if not cj then cg.PulseTime=0 end
end,
})
cc:AddSlider('CustomScopePulseSpeed',{
Text='Pulse speed',Min=0.5,Max=10,Default=2,Rounding=1,Suffix='rad/s',
Callback=function(cj)ce.Animation.PulseSpeed=cj end,
})
cc:AddSlider('CustomScopePulseMin',{
Text='Pulse minimum',Min=0,Max=40,Default=3,Rounding=0,Suffix='px',
Callback=function(cj)ce.Animation.PulseMin=cj end,
})
cc:AddSlider('CustomScopePulseMax',{
Text='Pulse maximum',Min=0,Max=40,Default=15,Rounding=0,Suffix='px',
Callback=function(cj)ce.Animation.PulseMax=cj end,
})
cc:AddDropdown('CustomScopePulseStyle',{
Text='Pulse easing',
Values={'Linear','Sine','Back','Elastic','Bounce','Cubic','Quad','Quart','Quint','Exponential','Circular'},
Default='Linear',Multi=false,
Callback=function(cj)ce.Animation.PulseStyle=Enum.EasingStyle[cj]end,
})
cc:AddDropdown('CustomScopePulseDirection',{
Text='Pulse direction',Values={'In','Out','InOut'},Default='InOut',Multi=false,
Callback=function(cj)ce.Animation.PulseDirection=Enum.EasingDirection[cj]end,
})

aa:GiveSignal(ah.RenderStepped:Connect(function(cj)
if cg.Unloaded or cg.RenderFailed then return end
if not ce.Enabled and not ce.RemoveBlur then return end
local ck,cl=pcall(renderCustomScope,cj)
if not ck then
cg.RenderFailed=true
hideScopeDrawing()
restoreNativeScope()
restoreScopeBlur()
aa:Notify(aa:TranslateFormat('Custom scope: %s',tostring(cl)),5)
end
end))

aa:OnUnload(function()
cg.Unloaded=true
ce.Enabled=false
ce.RemoveBlur=false
restoreNativeScope()
restoreScopeBlur()
hideScopeDrawing()
pcall(function()cf.Dot:Remove()end)
pcall(function()cf.DotOutline:Remove()end)
for cj=1,4 do
pcall(function()cf.Lines[cj]:Remove()end)
pcall(function()cf.Outlines[cj]:Remove()end)
end
end)
end)()
rat_hookBootLog"world section built"

;(function()
local cc=aH:AddCenterGroupbox"Custom ViewModel"

local cd={
Enabled=false,
SelectedState="Default",
Speed=0.3,
States={
Default={X=0,Y=0,Z=0,Pitch=0,Yaw=0,Roll=0},
Aiming={X=0,Y=0,Z=0,Pitch=0,Yaw=0,Roll=0}
},
Current={X=0,Y=0,Z=0,Pitch=0,Yaw=0,Roll=0}
}

cc:AddToggle('VM_Enabled',{
Text="Enabled",
Default=false,
Callback=function(ce)cd.Enabled=ce end
})

local ce={}

cc:AddDropdown('VM_State',{
Text="State",
Values={"Default","Aiming"},
Default="Default",
Multi=false,
Callback=function(cf)
cd.SelectedState=cf
local cg=cd.States[cf]
if ce.X then
ce.X:SetValue(cg.X)
ce.Y:SetValue(cg.Y)
ce.Z:SetValue(cg.Z)
ce.Pitch:SetValue(cg.Pitch)
ce.Yaw:SetValue(cg.Yaw)
ce.Roll:SetValue(cg.Roll)
end
end
})

ce.X=cc:AddSlider('VM_X',{Text="Offset X",Min=-5,Max=5,Default=0,Rounding=1,Callback=function(cf)cd.States[cd.SelectedState].X=cf end})
ce.Y=cc:AddSlider('VM_Y',{Text="Offset Y",Min=-5,Max=5,Default=0,Rounding=1,Callback=function(cf)cd.States[cd.SelectedState].Y=cf end})
ce.Z=cc:AddSlider('VM_Z',{Text="Offset Z",Min=-5,Max=5,Default=0,Rounding=1,Callback=function(cf)cd.States[cd.SelectedState].Z=cf end})
ce.Pitch=cc:AddSlider('VM_Pitch',{Text="Pitch",Min=-180,Max=180,Default=0,Rounding=0,Callback=function(cf)cd.States[cd.SelectedState].Pitch=cf end})
ce.Yaw=cc:AddSlider('VM_Yaw',{Text="Yaw",Min=-180,Max=180,Default=0,Rounding=0,Callback=function(cf)cd.States[cd.SelectedState].Yaw=cf end})
ce.Roll=cc:AddSlider('VM_Roll',{Text="Roll",Min=-180,Max=180,Default=0,Rounding=0,Callback=function(cf)cd.States[cd.SelectedState].Roll=cf end})

local cf
local cg

ah:BindToRenderStep("ViewModel_Restore",100,function()
if not cf then
return
end

local ch=workspace.CurrentCamera
local ci=ch and ch:FindFirstChild"ViewModel"
local cj=false

if cf then
if ci and ci==cg then
ci:PivotTo(cf)
cj=true
end
cf=nil
cg=nil
end

end)

ah:BindToRenderStep("ViewModel_Custom",3000,function(ch)
if cd.Enabled then
local ci=al.Character
local cj=ci and ci:FindFirstChildOfClass"Tool"
local ck=false
if cj then
local cl=cj:FindFirstChild"Values"
local cm=cl and cl:FindFirstChild"AimDown"
if cm and cm.Value==true then
ck=true
end
end

local cl=ck and cd.States.Aiming or cd.States.Default

local cm=1
if cd.Speed>0 then
cm=1-math.pow(0.001,ch/cd.Speed)
end

cd.Current.X=cd.Current.X+(cl.X-cd.Current.X)*cm
cd.Current.Y=cd.Current.Y+(cl.Y-cd.Current.Y)*cm
cd.Current.Z=cd.Current.Z+(cl.Z-cd.Current.Z)*cm
cd.Current.Pitch=cd.Current.Pitch+(cl.Pitch-cd.Current.Pitch)*cm
cd.Current.Yaw=cd.Current.Yaw+(cl.Yaw-cd.Current.Yaw)*cm
cd.Current.Roll=cd.Current.Roll+(cl.Roll-cd.Current.Roll)*cm

local cn=workspace.CurrentCamera
local co=cn and cn:FindFirstChild"ViewModel"
if co then
cf=co:GetPivot()
cg=co
local cp=workspace.CurrentCamera.CFrame
local cq=CFrame.new(cd.Current.X,cd.Current.Y,cd.Current.Z)*CFrame.Angles(math.rad(cd.Current.Pitch),math.rad(cd.Current.Yaw),math.rad(cd.Current.Roll))
local cr=cp*cq*cp:ToObjectSpace(cf)
co:PivotTo(cr)
end
else
cf=nil
cg=nil
end
end)


aa:OnUnload(function()
cd.Enabled=false
cf=nil
cg=nil
pcall(function()ah:UnbindFromRenderStep"ViewModel_Custom"end)
pcall(function()ah:UnbindFromRenderStep"ViewModel_Restore"end)
end)

end)()


local cc=aJ:AddLeftGroupbox"World"
local cd=aJ:AddColumnGroupbox(3,"Visual FX")

;(function()
local ce=game:GetService"Lighting"
local cf=getgenv()

if type(cf.rat_hookLightingCleanup)=="function"then
pcall(cf.rat_hookLightingCleanup)
cf.rat_hookLightingCleanup=nil
end


if type(getconnections)=="function"and debug and type(debug.info)=="function"then
local cg={
fb_ambient_cb=true,
ca_ambient_cb=true,
ca_outdoor_ambient_cb=true,
}
for ch,ci in ipairs{"Ambient","OutdoorAmbient"}do
local cj,ck=pcall(getconnections,ce:GetPropertyChangedSignal(ci))
if cj and type(ck)=="table"then
for cl,cm in ipairs(ck)do
local cn
pcall(function()
if cm.Function then cn=debug.info(cm.Function,"n")end
end)
if cn and cg[cn]then
pcall(function()
if cm.Disconnect then cm:Disconnect()
elseif cm.Disable then cm:Disable()end
end)
end
end
end
end
end

local cg={}
local ch={}

local function worldSaveOrig()
if cg.saved then return end
cg.saved=true
cg.ClockTime=ce.ClockTime
cg.Brightness=ce.Brightness
cg.GlobalShadows=ce.GlobalShadows
cg.Ambient=ce.Ambient
cg.OutdoorAmbient=ce.OutdoorAmbient
cg.ColorShift_Top=ce.ColorShift_Top
cg.ColorShift_Bottom=ce.ColorShift_Bottom
cg.ExposureCompensation=ce.ExposureCompensation
pcall(function()cg.Technology=ce.Technology end)
end

worldSaveOrig()

local function worldConn(ci,cj)
if ch[ci]then ch[ci]:Disconnect();ch[ci]=nil end
local ck=ci:match"^([^_]+)"
local cl,cm=pcall(ce.GetPropertyChangedSignal,ce,ck)
if cl and cm then
ch[ci]=cm:Connect(cj)
end
end
local function worldDisconn(ci)
if ch[ci]then ch[ci]:Disconnect();ch[ci]=nil end
end

local ci=false
local cj={Enabled=false,Active=false,PostEffects={}}
local ck={Enabled=false,Top=Color3.fromRGB(128,128,128),Bot=Color3.fromRGB(80,80,80)}
local cl={}

local function worldSet(cm,cn)
if cn==nil or cl[cm]or ce[cm]==cn then return end
cl[cm]=true
pcall(function()ce[cm]=cn end)
cl[cm]=nil
end

local function worldApplyAmbient()
local cm
if ck.Enabled then
cm=ck.Top
elseif cj.Enabled then
cm=Color3.fromRGB(178,178,178)
else
cm=cg.Ambient
end
worldSet("Ambient",cm)
end

local function worldApplyOutdoorAmbient()
worldSet("OutdoorAmbient",ck.Enabled and ck.Bot or cg.OutdoorAmbient)
end

local function fbClocktimeCb()if cj.Enabled then worldSet("ClockTime",14)end end
local function fbBrightnessCb()if cj.Enabled then worldSet("Brightness",5)end end
local function fbGlobalshadowsCb()if cj.Enabled then worldSet("GlobalShadows",false)end end
local function fbAmbientCb()if cj.Enabled then worldApplyAmbient()end end

local function fbEnable()
if cj.Active then return end
worldSaveOrig()
cj.Active=true
cj.PostEffects={}
worldSet("ClockTime",14)
worldSet("Brightness",5)
worldSet("GlobalShadows",false)
worldApplyAmbient()
for cm,cn in ipairs(ce:GetChildren())do
if cn:IsA"PostEffect"then
cj.PostEffects[cn]=cn.Enabled
pcall(function()cn.Enabled=false end)
end
end
worldConn("ClockTime_fb",fbClocktimeCb)
worldConn("Brightness_fb",fbBrightnessCb)
worldConn("GlobalShadows_fb",fbGlobalshadowsCb)
worldConn("Ambient_fb",fbAmbientCb)
end

local function fbDisable()
worldDisconn"ClockTime_fb";worldDisconn"Brightness_fb"
worldDisconn"GlobalShadows_fb";worldDisconn"Ambient_fb"
if not cj.Active then return end
cj.Active=false
worldSet("ClockTime",cg.ClockTime)
worldSet("Brightness",cg.Brightness)
worldSet("GlobalShadows",if ci then false else cg.GlobalShadows)
worldApplyAmbient()
for cm,cn in pairs(cj.PostEffects)do
if cm and cm.Parent then
pcall(function()cm.Enabled=cn end)
end
end
cj.PostEffects={}
end

cc:AddToggle('WorldFullbright',{
Text="Fullbright",Default=false,
Callback=function(cm)
cj.Enabled=cm
if cm then fbEnable()else fbDisable()end
end,
})

local function caAmbientCb()if ck.Enabled then worldApplyAmbient()end end
local function caOutdoorAmbientCb()if ck.Enabled then worldApplyOutdoorAmbient()end end

local cm=cc:AddToggle('WorldCustomAmbience',{
Text="Custom Ambience",Default=false,
Callback=function(cm)
ck.Enabled=cm
if cm then
worldSaveOrig()
worldApplyAmbient()
worldApplyOutdoorAmbient()
worldConn("Ambient_ca",caAmbientCb)
worldConn("OutdoorAmbient_ca",caOutdoorAmbientCb)
else
worldDisconn"Ambient_ca";worldDisconn"OutdoorAmbient_ca"
worldApplyAmbient()
worldApplyOutdoorAmbient()
end
end,
})
cm:AddColorPicker('WorldAmbienceTop',{
Title="Ambient Color",Default=Color3.fromRGB(128,128,128),Transparency=0,
LayoutOrder=1,
Callback=function(cn)ck.Top=cn;if ck.Enabled then worldApplyAmbient()end end,
})
cm:AddColorPicker('WorldAmbienceBot',{
Title="Outdoor Ambient",Default=Color3.fromRGB(80,80,80),Transparency=0,
LayoutOrder=2,
Callback=function(cn)ck.Bot=cn;if ck.Enabled then worldApplyOutdoorAmbient()end end,
})

local cn={Enabled=false,Top=Color3.fromRGB(255,255,255),Bot=Color3.fromRGB(128,128,128)}
local co=cc:AddToggle('WorldColorshift',{
Text="Custom Colorshift",Default=false,
Callback=function(co)
cn.Enabled=co
if co then
worldSaveOrig()
worldSet("ColorShift_Top",cn.Top)
worldSet("ColorShift_Bottom",cn.Bot)
else
worldSet("ColorShift_Top",cg.ColorShift_Top)
worldSet("ColorShift_Bottom",cg.ColorShift_Bottom)
end
end,
})
co:AddColorPicker('WorldShiftTop',{
Title="Shift Top",Default=Color3.fromRGB(255,255,255),Transparency=0,
LayoutOrder=1,
Callback=function(cp)cn.Top=cp;if cn.Enabled then worldSet("ColorShift_Top",cp)end end,
})
co:AddColorPicker('WorldShiftBot',{
Title="Shift Bottom",Default=Color3.fromRGB(128,128,128),Transparency=0,
LayoutOrder=2,
Callback=function(cp)cn.Bot=cp;if cn.Enabled then worldSet("ColorShift_Bottom",cp)end end,
})

local cp={Enabled=false,Amount=-8E-2}
cc:AddToggle('WorldExposure',{
Text="Custom Exposure",Default=false,
Callback=function(cq)
cp.Enabled=cq
if cq then
ce.ExposureCompensation=cp.Amount
else
if cg.ExposureCompensation~=nil then
ce.ExposureCompensation=cg.ExposureCompensation
end
end
end,
})
cc:AddSlider('WorldExposureAmt',{
Text="Exposure Amount",
Min=-5,Max=5,Default=-8E-2,Rounding=2,Suffix="%",
Callback=function(cq)cp.Amount=cq;if cp.Enabled then ce.ExposureCompensation=cq end end,
})

local cq={Enabled=false,Time=13}

aa:GiveSignal(ah.RenderStepped:Connect(function()
if not cq.Enabled then return end
if ce.ClockTime~=cq.Time then
ce.ClockTime=cq.Time
end
end))

cc:AddToggle('WorldCustomTime',{
Text="Custom Time",Default=false,
Callback=function(cr)
cq.Enabled=cr
if cr then
worldSaveOrig()
ce.ClockTime=cq.Time
else
if cg.ClockTime~=nil then ce.ClockTime=cg.ClockTime end
end
end,
})
cc:AddSlider('WorldTime',{
Text="Time",
Min=0,Max=24,Default=13,Rounding=1,Suffix="hr",
Callback=function(cr)
cq.Time=cr
if cq.Enabled then
ce.ClockTime=cr
end
end,
})

local cr
cc:AddToggle('WorldShadows',{
Text="No Shadows",Default=false,
Callback=function(cs)
if cs then
if not ci then cr=cg.GlobalShadows end
ci=true
ce.GlobalShadows=false
else
if ci and cr~=nil then
ce.GlobalShadows=if cj.Enabled then false else cr
end
ci=false
cr=nil
end
end,
})

local cs=false
local ct=56
local cu=4.1
local cv=90.2
local cw

local function getBloom()
if cw and cw.Parent then return cw end
cw=Instance.new"BloomEffect"
cw.Name="CustomBloom"
cw.Enabled=false
cw.Parent=ce
return cw
end

cd:AddToggle('WorldBloom',{
Text="Bloom",Default=false,
Callback=function(cx)
cs=cx
if cx then
local cy=getBloom()
cy.Enabled=true
cy.Intensity=ct
cy.Size=cu
cy.Threshold=cv
elseif cw then
cw:Destroy()
cw=nil
end
end,
})
cd:AddSlider('WorldBloomIntensity',{
Text="Bloom Intensity",
Min=0,Max=100,Default=56,Rounding=0,
Callback=function(cx)ct=cx;if cs then getBloom().Intensity=cx end end,
})
cd:AddSlider('WorldBloomSize',{
Text="Bloom Size",
Min=0,Max=56,Default=4.1,Rounding=1,
Callback=function(cx)cu=cx;if cs then getBloom().Size=cx end end,
})
cd:AddSlider('WorldBloomThreshold',{
Text="Bloom Threshold",
Min=0,Max=100,Default=90.2,Rounding=1,
Callback=function(cx)cv=cx;if cs then getBloom().Threshold=cx end end,
})

local cx=false
cd:AddToggle('WorldLightTechEnabled',{
Text="Custom Light Tech",Default=false,
Callback=function(cy)
cx=cy
if not cy and cg.Technology then
pcall(function()ce.Technology=cg.Technology end)
end
end,
})
cd:AddDropdown('WorldLightTech',{
Text="Lighting Technology",
Values={"Compatibility","ShadowMap","Future","Voxel"},
Default="Future",Multi=false,
Callback=function(cy)
if cx then
pcall(function()ce.Technology=Enum.Technology[cy]end)
end
end,
})

local cy={Default=
{
SkyboxLf="rbxassetid://148943339",SkyboxBk="rbxassetid://148943390",
SkyboxDn="rbxassetid://148943362",SkyboxFt="rbxassetid://148943404",
SkyboxRt="rbxassetid://148943379",SkyboxUp="rbxassetid://148943410",
},Nebula=
{
SkyboxLf="rbxassetid://159454286",SkyboxBk="rbxassetid://159454299",
SkyboxDn="rbxassetid://159454296",SkyboxFt="rbxassetid://159454293",
SkyboxRt="rbxassetid://159454300",SkyboxUp="rbxassetid://159454288",
},
["Blue Nebula"]={
SkyboxBk="rbxassetid://79187608916257",SkyboxDn="rbxassetid://79187608916257",
SkyboxFt="rbxassetid://135345543970829",SkyboxLf="rbxassetid://130684897818024",
SkyboxRt="rbxassetid://134117814265945",SkyboxUp="rbxassetid://128019898265074",
},
["Setting Hills"]={
SkyboxLf="rbxassetid://264909758",SkyboxBk="rbxassetid://264908339",
SkyboxDn="rbxassetid://264907909",SkyboxFt="rbxassetid://264909420",
SkyboxRt="rbxassetid://264908886",SkyboxUp="rbxassetid://264907379",
},
["Blue Aurora"]={
SkyboxBk="rbxassetid://12064107",SkyboxDn="rbxassetid://12064152",
SkyboxFt="rbxassetid://12064121",SkyboxLf="rbxassetid://12063984",
SkyboxRt="rbxassetid://12064115",SkyboxUp="rbxassetid://12064131",
},
["Red Aurora"]={
SkyboxBk="rbxassetid://401664839",SkyboxDn="rbxassetid://401664862",
SkyboxFt="rbxassetid://401664960",SkyboxLf="rbxassetid://401664881",
SkyboxRt="rbxassetid://401664901",SkyboxUp="rbxassetid://401664936",
},
["Pink Vision"]={
SkyboxBk="rbxassetid://6593929026",SkyboxDn="rbxassetid://6593930140",
SkyboxFt="rbxassetid://6593931249",SkyboxLf="rbxassetid://6593932587",
SkyboxRt="rbxassetid://6593933789",SkyboxUp="rbxassetid://6593935319",
},Twilight=
{
SkyboxBk="rbxassetid://570557514",SkyboxDn="rbxassetid://570557775",
SkyboxFt="rbxassetid://570557559",SkyboxLf="rbxassetid://570557620",
SkyboxRt="rbxassetid://570557672",SkyboxUp="rbxassetid://570557727",
},Distopia=
{
SkyboxBk="rbxassetid://2240134413",SkyboxDn="rbxassetid://2240136039",
SkyboxFt="rbxassetid://2240130790",SkyboxLf="rbxassetid://2240133550",
SkyboxRt="rbxassetid://2240132643",SkyboxUp="rbxassetid://2240135222",
},Peaceful=
{
SkyboxBk="rbxassetid://73252679982122",SkyboxDn="rbxassetid://101074061181553",
SkyboxFt="rbxassetid://112572775732134",SkyboxLf="rbxassetid://126931573973019",
SkyboxRt="rbxassetid://135908172504233",SkyboxUp="rbxassetid://124514468649717",
},
}

local cz
local cA=false
local cB="Peaceful"
local cC=false
local cD=15
local cE=0

local cF=ce:FindFirstChild"rat_hookCustomSkybox"
if cF and cF:IsA"Sky"then cF:Destroy()end

local function applySkybox(cG)
local cH=cy[cG]
if not cH then return end
if not cz or not cz.Parent then
cz=Instance.new"Sky"
cz.Name="rat_hookCustomSkybox"
cz.Parent=ce
end
for cI,cJ in pairs(cH)do
pcall(function()cz[cI]=cJ end)
end
pcall(function()
cz.SkyboxOrientation=Vector3.new(0,cE,0)
end)
end

local function removeSkybox()
if cz then cz:Destroy();cz=nil end
end

local cG=cd:AddToggle('WorldSkyboxEnabled',{
Text="Custom Skybox",Default=false,
Callback=function(cG)
cA=cG
if cG then
applySkybox(cB)
else
removeSkybox()
end
end,
})
cd:AddDropdown('WorldSkyboxSelect',{
Text="Skybox",
Values={"Default","Nebula","Blue Nebula","Setting Hills","Blue Aurora","Red Aurora","Pink Vision","Twilight","Distopia","Peaceful"},
Default="Peaceful",Multi=false,
Callback=function(cH)
cB=cH
if cA then applySkybox(cH)end
end,
})

cd:AddToggle('WorldSkyboxSpin',{
Text="Skybox Spin",Default=false,
Tooltip="Continuously rotates the custom skybox around the vertical axis.",
Callback=function(cH)
cC=cH

if cH and not cG.Value then
cG:SetValue(true)
end

if cH and not ch.SkyboxSpin then
ch.SkyboxSpin=ah.RenderStepped:Connect(function(cI)
if not cC or not cz or not cz.Parent then return end
cE=(cE+cI*cD)%360
pcall(function()
cz.SkyboxOrientation=Vector3.new(0,cE,0)
end)
end)
elseif not cH then
worldDisconn"SkyboxSpin"
cE=0
if cz and cz.Parent then
pcall(function()cz.SkyboxOrientation=Vector3.zero end)
end
end
end,
})

cd:AddSlider('WorldSkyboxSpinSpeed',{
Text="Spin Speed",
Min=1,Max=180,Default=15,Rounding=0,Suffix="°/s",
Tooltip="Sets how fast the custom skybox rotates.",
Callback=function(cH)
cD=cH
end,
})

local cH=false
local cI=0.3
local cJ=0
local cK=Color3.fromRGB(192,192,192)
local cL=Color3.fromRGB(106,127,153)
local cM=0
local cN=10

local cO
local cP=ce:FindFirstChildOfClass"Atmosphere"

local function fogGetOrCreate()
if cO and cO.Parent then return cO end
cO=Instance.new"Atmosphere"
cO.Name="CustomFog"
cO.Parent=ce
return cO
end

local function fogApply()
local cQ=fogGetOrCreate()
cQ.Density=cI
cQ.Offset=cJ
cQ.Color=cK
cQ.Decay=cL
cQ.Glare=cM
cQ.Haze=cN
end

local function fogRemove()
if cO and cO.Parent then
cO:Destroy()
cO=nil
end
end

local cQ=aJ:AddRightGroupbox"Fog"

cQ:AddToggle('WorldFogEnabled',{
Text="Enabled",Default=false,
Callback=function(cR)
cH=cR
if cR then

if cP and cP.Parent then pcall(function()cP.Parent=nil end)end
fogApply()
else
fogRemove()

if cP then pcall(function()cP.Parent=ce end)end
end
end,
}):AddColorPicker('WorldFogColor',{
Title="Fog Color",
Default=Color3.fromRGB(192,192,192),Transparency=0,
Callback=function(cR)
cK=cR
if cH then fogApply()end
end,
})

cQ:AddLabel'Fog Decay':AddColorPicker('WorldFogDecay',{
Title="Fog Decay",
Default=Color3.fromRGB(106,127,153),Transparency=0,
Callback=function(cR)
cL=cR
if cH then fogApply()end
end,
})

cQ:AddSlider('WorldFogDensity',{
Text="Density",
Min=0,Max=1,Default=0.3,Rounding=2,
Callback=function(cR)
cI=cR
if cH then fogApply()end
end,
})

cQ:AddSlider('WorldFogOffset',{
Text="Offset",
Min=0,Max=1,Default=0,Rounding=2,
Callback=function(cR)
cJ=cR
if cH then fogApply()end
end,
})

cQ:AddSlider('WorldFogHaze',{
Text="Haze",
Min=0,Max=10,Default=10,Rounding=1,
Callback=function(cR)
cN=cR
if cH then fogApply()end
end,
})

cQ:AddSlider('WorldFogGlare',{
Text="Glare",
Min=0,Max=10,Default=0,Rounding=1,
Callback=function(cR)
cM=cR
if cH then fogApply()end
end,
})

cf.rat_hookLightingCleanup=function()
cC=false
removeSkybox()
ci=false
cr=nil
cj.Enabled=false
fbDisable()
worldSet("GlobalShadows",cg.GlobalShadows)

cH=false
fogRemove()
if cP then
pcall(function()
if not cP.Parent then cP.Parent=ce end
end)
end

if cg.Technology then
pcall(function()ce.Technology=cg.Technology end)
end
if cw then
cw:Destroy()
cw=nil
end
for cR,cS in pairs(ch)do
pcall(function()cS:Disconnect()end)
ch[cR]=nil
end
end

end)()

;(function()
local ce=aH:AddLeftGroupbox"Gun Chams"

local cf={
Enabled=false,
Color=Color3.fromRGB(100,149,237),
TargetColor=Color3.fromRGB(100,149,237),
Alpha=0,
TargetAlpha=0,
Material="Neon",
ForceFieldAnimation="Off",
NoTexture=true,
Mode="Material",
HighlightOutlineColor=Color3.fromRGB(255,255,255),
HighlightOutlineEnabled=false,
HighlightOutlineAlpha=0,
HighlightInstance=nil,

originals={},
parts={},
roots={},
rootOrder={},
sourceConnections={},
refreshQueued=false,
tweenConn=nil,
assertConn=nil,
lastAssert=0,
AssertInterval=6.666666666666666E-2,

SkipTransparencyThreshold=0.99,


ColorLerpSpeed=0.12,
}

local cg={
"Neon","ForceField","Glass","SmoothPlastic","Plastic",
"Metal","DiamondPlate","Foil","Ice","Custom","Reflective",
}

local function gcIsVisual(ch)
return ch and(ch:IsA"BasePart"or ch:IsA"SpecialMesh")
end

local function gcSave(ch)
if cf.originals[ch]then return end

local ci,cj=pcall(function()
local ci
local cj=false
if ch:IsA"BasePart"then
ci=ch.Transparency
cj=ci>=cf.SkipTransparencyThreshold
end

return{
Color=ch:IsA"BasePart"and ch.Color or nil,
BrickColor=ch:IsA"BasePart"and ch.BrickColor or nil,
Material=ch:IsA"BasePart"and ch.Material or nil,
TextureID=(ch:IsA"MeshPart"and ch.TextureID)or
(ch:IsA"SpecialMesh"and ch.TextureId)or nil,
Transparency=ci,
SkipTransparency=cj,
}
end)
if ci then cf.originals[ch]=cj end
end

local function gcApplyPart(ch,ci)
gcSave(ch)
local cj=cf.originals[ch]

pcall(function()
if ch:IsA"BasePart"then
local ck=resolveVisualMaterial(cf.Material,Enum.Material.Neon)
if ch.Color~=cf.Color then ch.Color=cf.Color end
if ch.Material~=ck then ch.Material=ck end

if not(cj and cj.SkipTransparency)then
local cl=ci and 1 or cf.Alpha
if ch.Transparency~=cl then ch.Transparency=cl end
end
end

local ck=cf.Material=="ForceField"
and forcefieldAnimationTexture(cf.ForceFieldAnimation)
or nil
if ch:IsA"MeshPart"then
if ck and ch.TextureID~=ck then
ch.TextureID=ck
elseif not ck and cf.NoTexture and ch.TextureID~=""then
ch.TextureID=""
end
elseif ch:IsA"SpecialMesh"then
if ck and ch.TextureId~=ck then
ch.TextureId=ck
elseif not ck and cf.NoTexture and ch.TextureId~=""then
ch.TextureId=""
end
end
end)
end

local function gcStartColorTween()

end

local function gcStopColorTween()
if cf.tweenConn then cf.tweenConn:Disconnect();cf.tweenConn=nil end
end

local function gcRestorePart(ch)
local ci=cf.originals[ch]
if not ci then return end
pcall(function()
if ch:IsA"BasePart"or ch:IsA"MeshPart"then
if ci.Color then ch.Color=ci.Color end
if ci.Material then ch.Material=ci.Material end
if ci.Transparency~=nil and not ci.SkipTransparency then
ch.Transparency=ci.Transparency
end
end
if ci.TextureID then
if ch:IsA"MeshPart"then ch.TextureID=ci.TextureID end
if ch:IsA"SpecialMesh"then ch.TextureId=ci.TextureID end
end
end)
cf.originals[ch]=nil
end

local function gcRecalculateForce(ch)
local ci=false
for cj,ck in pairs(ch.owners)do
if ck then
ci=true
break
end
end
ch.forceInvisible=ci
end

local function gcRegisterPart(ch,ci)
if not gcIsVisual(ci)or ch.parts[ci]then return end

ch.parts[ci]=true
local cj=cf.parts[ci]
if not cj then
cj={owners={},forceInvisible=false}
cf.parts[ci]=cj
end
cj.owners[ch.root]=ch.forceInvisible
gcRecalculateForce(cj)

if cf.Enabled and cf.Mode=="Material"then
gcApplyPart(ci,cj.forceInvisible)
end
end

local function gcUnregisterPart(ch,ci)
if not ch.parts[ci]then return end
ch.parts[ci]=nil

local cj=cf.parts[ci]
if not cj then return end
cj.owners[ch.root]=nil
if next(cj.owners)==nil then
gcRestorePart(ci)
cf.parts[ci]=nil
else
gcRecalculateForce(cj)
if cf.Enabled and cf.Mode=="Material"then
gcApplyPart(ci,cj.forceInvisible)
end
end
end

local ch

local function gcDisconnectList(ci)
for cj=#ci,1,-1 do
local ck=table.remove(ci,cj)
pcall(function()ck:Disconnect()end)
end
end

local function gcRegisterRoot(ci,cj)
local ck={
root=ci,
forceInvisible=cj==true,
parts={},
connections={},
}
cf.roots[ci]=ck

gcRegisterPart(ck,ci)
for cl,cm in ipairs(ci:GetDescendants())do
gcRegisterPart(ck,cm)
end

table.insert(ck.connections,ci.DescendantAdded:Connect(function(cl)
local cm=cf.roots[ci]
if cm then gcRegisterPart(cm,cl)end
end))
table.insert(ck.connections,ci.DescendantRemoving:Connect(function(cl)
local cm=cf.roots[ci]
if cm then gcUnregisterPart(cm,cl)end
if ch then ch()end
end))
table.insert(ck.connections,ci.AncestryChanged:Connect(function()
if ch then ch()end
end))
table.insert(ck.connections,ci:GetPropertyChangedSignal"Name":Connect(function()
if ch then ch()end
end))

return ck
end

local function gcUnregisterRoot(ci)
local cj=cf.roots[ci]
if not cj then return end

gcDisconnectList(cj.connections)
local ck={}
for cl in pairs(cj.parts)do
table.insert(ck,cl)
end
for cl,cm in ipairs(ck)do
gcUnregisterPart(cj,cm)
end
cf.roots[ci]=nil
end

local function gcCollectRoots()
local ci={}
local cj={}

local function addRoot(ck,cl)
if ck and ci[ck]==nil then
ci[ck]=cl==true
table.insert(cj,ck)
end
end

local ck=workspace.CurrentCamera
local cl=ck and ck:FindFirstChild"ViewModel"
local cm=cl and(cl:FindFirstChild"Tool"or cl:FindFirstChild("Tool",true))
addRoot(cm,false)

local cn=al.Character
if not cn then return ci,cj end


local co={}
for cp,cq in ipairs(cn:GetChildren())do
if cq:IsA"Tool"then
addRoot(cq,false)
co[cq.Name]=true
end
end


local cp=cn:FindFirstChild"DisplayItems"
if cp then
for cq,cr in ipairs(cp:GetChildren())do
local cs=cr:FindFirstChild"Parts"
if cs then
for ct,cu in ipairs(cs:GetChildren())do
local cv=cu:FindFirstChild"Model"
if cv then
local cw=cv:FindFirstChild("Handle",true)
or cv:FindFirstChildWhichIsA("BasePart",true)
or cv:FindFirstChildWhichIsA("SpecialMesh",true)
if cw then
local cx=cv
local cy=co[cr.Name]==true
addRoot(cx,cy)
end
end
end
end
end
end

return ci,cj
end

local function gcRestoreAll()
for ci in pairs(cf.originals)do
gcRestorePart(ci)
end
cf.originals={}
end

local function gcRefreshRoots()
local ci,cj=gcCollectRoots()

local ck={}
for cl in pairs(cf.roots)do
if ci[cl]==nil then table.insert(ck,cl)end
end
for cl,cm in ipairs(ck)do
gcUnregisterRoot(cm)
end

for cl,cm in ipairs(cj)do
local cn=ci[cm]
local co=cf.roots[cm]
if not co then
gcRegisterRoot(cm,cn)
elseif co.forceInvisible~=cn then
co.forceInvisible=cn
for cp in pairs(co.parts)do
local cq=cf.parts[cp]
if cq then
cq.owners[cm]=cn
gcRecalculateForce(cq)
if cf.Enabled and cf.Mode=="Material"then
gcApplyPart(cp,cq.forceInvisible)
end
end
end
end
end
cf.rootOrder=cj
end

local function gcDestroyHighlight()
if cf.HighlightInstance then
pcall(function()cf.HighlightInstance:Destroy()end)
cf.HighlightInstance=nil
end
end

local function gcApplyStyle()
if cf.Mode=="Material"and cf.Enabled then
gcDestroyHighlight()
for ci,cj in pairs(cf.parts)do
if ci.Parent then gcApplyPart(ci,cj.forceInvisible)end
end
else
gcRestoreAll()
end

if cf.Mode=="Highlight"and cf.Enabled then
if cf.HighlightInstance and not cf.HighlightInstance.Parent then
gcDestroyHighlight()
end
if not cf.HighlightInstance then
cf.HighlightInstance=Instance.new"Highlight"
cf.HighlightInstance.Name="GunHighlight"
end
local ci=cf.HighlightInstance
local cj=cf.HighlightOutlineEnabled and cf.HighlightOutlineAlpha or 1
if ci.FillColor~=cf.Color then ci.FillColor=cf.Color end
if ci.FillTransparency~=cf.Alpha then ci.FillTransparency=cf.Alpha end
if ci.OutlineColor~=cf.HighlightOutlineColor then ci.OutlineColor=cf.HighlightOutlineColor end
if ci.OutlineTransparency~=cj then ci.OutlineTransparency=cj end
if ci.DepthMode~=Enum.HighlightDepthMode.AlwaysOnTop then
ci.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
end

local ck=cf.rootOrder[1]
if ck then
pcall(function()
if ci.Adornee~=ck then ci.Adornee=ck end
if ci.Parent~=ck then ci.Parent=ck end
end)
else
gcDestroyHighlight()
end
else
gcDestroyHighlight()
end
end

local function gcApplyAll()
if not cf.Enabled then return end
gcRefreshRoots()
gcApplyStyle()
end

ch=function()
if not cf.Enabled or cf.refreshQueued then return end
cf.refreshQueued=true
task.defer(function()
cf.refreshQueued=false
if cf.Enabled then gcApplyAll()end
end)
end

local function gcBindSources()
gcDisconnectList(cf.sourceConnections)

local function rebind()
task.defer(function()
if not cf.Enabled then return end
gcBindSources()
ch()
end)
end
table.insert(cf.sourceConnections,workspace:GetPropertyChangedSignal"CurrentCamera":Connect(rebind))
table.insert(cf.sourceConnections,al.CharacterAdded:Connect(rebind))

local ci=workspace.CurrentCamera
if ci then
local function cameraChildChanged(cj)
if cj.Name=="ViewModel"then rebind()end
end
table.insert(cf.sourceConnections,ci.ChildAdded:Connect(cameraChildChanged))
table.insert(cf.sourceConnections,ci.ChildRemoved:Connect(cameraChildChanged))

local cj=ci:FindFirstChild"ViewModel"
if cj then
table.insert(cf.sourceConnections,cj.DescendantAdded:Connect(ch))
table.insert(cf.sourceConnections,cj.DescendantRemoving:Connect(ch))
end
end

local cj=al.Character
if cj then
local function characterChildChanged(ck)
if ck:IsA"Tool"then
ch()
elseif ck.Name=="DisplayItems"then
rebind()
end
end
table.insert(cf.sourceConnections,cj.ChildAdded:Connect(characterChildChanged))
table.insert(cf.sourceConnections,cj.ChildRemoved:Connect(characterChildChanged))

local ck=cj:FindFirstChild"DisplayItems"
if ck then
table.insert(cf.sourceConnections,ck.DescendantAdded:Connect(ch))
table.insert(cf.sourceConnections,ck.DescendantRemoving:Connect(ch))
end
end
end

local function gcStart()
gcBindSources()
gcApplyAll()
gcStartColorTween()

if not cf.assertConn then
cf.assertConn=ah.RenderStepped:Connect(function()
if not cf.Enabled then return end

local ci=os.clock()
if(ci-cf.lastAssert)<cf.AssertInterval then return end
cf.lastAssert=ci

gcApplyStyle()
end)
end
end

local function gcStop()
cf.Enabled=false
cf.refreshQueued=false
gcDisconnectList(cf.sourceConnections)
gcStopColorTween()

if cf.assertConn then
cf.assertConn:Disconnect()
cf.assertConn=nil
end

local ci={}
for cj in pairs(cf.roots)do table.insert(ci,cj)end
for cj,ck in ipairs(ci)do
gcUnregisterRoot(ck)
end
cf.rootOrder={}
cf.parts={}
gcDestroyHighlight()
gcRestoreAll()
end
aa:OnUnload(gcStop)
local ci

ce:AddToggle('GunChamsEnabled',{
Text="Enabled",
Default=false,
Callback=function(cj)
cf.Enabled=cj
if cj then gcStart()else gcStop()end
end,
}):AddColorPicker('GunChamsColor',{
Title="Color",
Default=Color3.fromRGB(100,149,237),
Transparency=0,
Callback=function(cj,ck)
cf.TargetColor=cj
cf.Color=cj
if type(ck)=="number"then
cf.TargetAlpha=math.clamp(ck,0,1)
cf.Alpha=cf.TargetAlpha
end
if cf.Enabled then gcApplyAll()end
end,
})

ce:AddDropdown('GunChamsMode',{
Text="Mode",
Values={"Material","Highlight"},
Default="Material",
Multi=false,
Callback=function(cj)
cf.Mode=cj
if ci then
ci.Holder.Visible=(cj=="Highlight")
end
if cf.Enabled then gcApplyAll()end
end,
})

ce:AddDropdown('GunChamsMaterial',{
Text="Material",
Values=cg,
Default="Neon",
Multi=false,
Callback=function(cj)
cf.Material=cj
if cf.Enabled then gcApplyAll()end
end,
})

ce:AddDropdown('GunChamsForceFieldAnimation',{
Text="ForceField Animation",
Values=at,
Default="Off",
Multi=false,
Callback=function(cj)
cf.ForceFieldAnimation=cj
if cf.Enabled then gcApplyAll()end
end,
})

ci=aI:AddLeftGroupbox"Gun Highlight Settings"
ci.Holder.Visible=false

ci:AddToggle('GunChamsHLOutline',{
Text="Outline",
Default=false,
Callback=function(cj)
cf.HighlightOutlineEnabled=cj
if cf.Enabled then gcApplyAll()end
end,
}):AddColorPicker('GunChamsHighlightOutline',{
Title="Outline Color",
Default=Color3.fromRGB(255,255,255),
Transparency=0,
Callback=function(cj,ck)
cf.HighlightOutlineColor=cj
if type(ck)=="number"then
cf.HighlightOutlineAlpha=math.clamp(ck,0,1)
end
if cf.Enabled then gcApplyAll()end
end,
})

end)()

;(function()
local ce=aH:AddLeftGroupbox"Arms"

local cf={
"Neon","ForceField","Glass","SmoothPlastic","Plastic",
"Metal","DiamondPlate","Foil","Ice","Custom","Reflective",
}

local cg={
Left={
Enabled=false,
Color=Color3.fromRGB(255,200,150),
TargetColor=Color3.fromRGB(255,200,150),
Alpha=0,
TargetAlpha=0,
Material="SmoothPlastic",
ForceFieldAnimation="Off",
partName="Left Arm",
vmPart=nil,
charPart=nil,
originals=setmetatable({},{__mode="k"}),
},
Right={
Enabled=false,
Color=Color3.fromRGB(255,200,150),
TargetColor=Color3.fromRGB(255,200,150),
Alpha=0,
TargetAlpha=0,
Material="SmoothPlastic",
ForceFieldAnimation="Off",
partName="Right Arm",
vmPart=nil,
charPart=nil,
originals=setmetatable({},{__mode="k"}),
},
}

local ch
local ci
local cj={}
local ck=false
local cl
local cm=0
local cn=6.666666666666666E-2

local co=setmetatable({},{__mode="k"})

local function acRestoreClothingObject(cp,cq)
if not cp or not cq then return end
pcall(function()
if cq.Kind=="Shirt"then
cp.ShirtTemplate=cq.Value
elseif cq.Kind=="Pants"then
cp.PantsTemplate=cq.Value
elseif cq.Kind=="ShirtGraphic"then
cp.Graphic=cq.Value
elseif cq.Kind=="CharacterMesh"then
if cq.BaseTextureId~=nil then cp.BaseTextureId=cq.BaseTextureId end
if cq.OverlayTextureId~=nil then cp.OverlayTextureId=cq.OverlayTextureId end
end
end)
end

local function acRestoreViewmodelClothing()
for cp,cq in pairs(co)do
acRestoreClothingObject(cp,cq)
co[cp]=nil
end
end

local function acUpdateViewmodelClothing()
local cp=false
for cq,cr in pairs(cg)do
if cr.Enabled and cr.Material=="ForceField"then
cp=true
break
end
end

local cq=workspace.CurrentCamera
local cr=cq and cq:FindFirstChild"ViewModel"
if not cp or not cr then
acRestoreViewmodelClothing()
return
end

for cs,ct in pairs(co)do
if not cs.Parent or not cs:IsDescendantOf(cr)then
acRestoreClothingObject(cs,ct)
co[cs]=nil
end
end

for cs,ct in ipairs(cr:GetDescendants())do
if ct:IsA"Shirt"then
if not co[ct]then
co[ct]={Kind="Shirt",Value=ct.ShirtTemplate}
end
ct.ShirtTemplate=""
elseif ct:IsA"Pants"then
if not co[ct]then
co[ct]={Kind="Pants",Value=ct.PantsTemplate}
end
ct.PantsTemplate=""
elseif ct:IsA"ShirtGraphic"then
if not co[ct]then
co[ct]={Kind="ShirtGraphic",Value=ct.Graphic}
end
ct.Graphic=""
elseif ct:IsA"CharacterMesh"then
if not co[ct]then
local cu={Kind="CharacterMesh"}
pcall(function()cu.BaseTextureId=ct.BaseTextureId end)
pcall(function()cu.OverlayTextureId=ct.OverlayTextureId end)
co[ct]=cu
end
pcall(function()ct.BaseTextureId=0 end)
pcall(function()ct.OverlayTextureId=0 end)
end
end
end


local function acDisconnectList(cp)
for cq=#cp,1,-1 do
local cr=table.remove(cp,cq)
pcall(function()cr:Disconnect()end)
end
end

local function acSave(cp,cq)
if not cq or cp.originals[cq]then return end
local cr,cs=pcall(function()
local cr=cq:FindFirstChildOfClass"SpecialMesh"
local cs={}
for ct,cu in ipairs(cq:GetDescendants())do
if cu:IsA"Decal"or cu:IsA"Texture"then
cs[#cs+1]={
Instance=cu,
Kind="Texture",
Transparency=cu.Transparency,
}
elseif cu:IsA"SurfaceAppearance"then
cs[#cs+1]={
Instance=cu,
Kind="SurfaceAppearance",
Parent=cu.Parent,
}
end
end
return{
Color=cq.Color,
Material=cq.Material,
Transparency=cq.Transparency,
LocalTransparencyModifier=cq.LocalTransparencyModifier,
TextureID=cq:IsA"MeshPart"and cq.TextureID or nil,
Mesh=cr,
MeshTextureID=cr and cr.TextureId or nil,
Overlays=cs,
}
end)
if cr then cp.originals[cq]=cs end
end

local function acIsThirdPerson()
local cp=al.Character and al.Character:FindFirstChild"HumanoidRootPart"
local cq=workspace.CurrentCamera
if not cp or not cq then return false end
local cr=cq.CFrame.Position
local cs=cp.Position
local ct=(cr-cs).Magnitude
return ct>3
end

local function acRestoreInstance(cp,cq)
local cr=cq and cp.originals[cq]
if not cr then return end
pcall(function()
if cq.Color~=cr.Color then cq.Color=cr.Color end
if cq.Material~=cr.Material then cq.Material=cr.Material end
if cq.Transparency~=cr.Transparency then cq.Transparency=cr.Transparency end
if cq.LocalTransparencyModifier~=cr.LocalTransparencyModifier then
cq.LocalTransparencyModifier=cr.LocalTransparencyModifier
end
if cq:IsA"MeshPart"and cr.TextureID~=nil and cq.TextureID~=cr.TextureID then
cq.TextureID=cr.TextureID
end
if cr.Mesh and cr.Mesh.Parent and cr.MeshTextureID~=nil
and cr.Mesh.TextureId~=cr.MeshTextureID then
cr.Mesh.TextureId=cr.MeshTextureID
end
for cs,ct in ipairs(cr.Overlays or{})do
local cu=ct.Instance
if cu then
if ct.Kind=="Texture"and cu.Parent then
cu.Transparency=ct.Transparency
elseif ct.Kind=="SurfaceAppearance"and ct.Parent and not cu.Parent then
cu.Parent=ct.Parent
end
end
end
end)
cp.originals[cq]=nil
end

local function acApplyInstance(cp,cq,cr,cs)
if not cq then return end
acSave(cp,cq)
local ct=cp.originals[cq]
if not ct then return end

pcall(function()
if cq.LocalTransparencyModifier~=cs then
cq.LocalTransparencyModifier=cs
end

if cr then
local cu=resolveVisualMaterial(cp.Material,Enum.Material.SmoothPlastic)
if cq.Color~=cp.Color then cq.Color=cp.Color end
if cq.Material~=cu then cq.Material=cu end
if cq.Transparency~=cp.Alpha then cq.Transparency=cp.Alpha end

local cv=cp.Material=="ForceField"
and forcefieldAnimationTexture(cp.ForceFieldAnimation)
or""
if cq:IsA"MeshPart"and cq.TextureID~=cv then
cq.TextureID=cv
end
if ct.Mesh and ct.Mesh.Parent and ct.Mesh.TextureId~=cv then
ct.Mesh.TextureId=cv
end
for cw,cx in ipairs(ct.Overlays or{})do
local cy=cx.Instance
if cy then
if cx.Kind=="Texture"and cy.Parent then
cy.Transparency=1
elseif cx.Kind=="SurfaceAppearance"and cy.Parent then
cy.Parent=nil
end
end
end
else
if cq.Color~=ct.Color then cq.Color=ct.Color end
if cq.Material~=ct.Material then cq.Material=ct.Material end
if cq.Transparency~=ct.Transparency then cq.Transparency=ct.Transparency end
if cq:IsA"MeshPart"and ct.TextureID~=nil then cq.TextureID=ct.TextureID end
if ct.Mesh and ct.Mesh.Parent and ct.MeshTextureID~=nil then
ct.Mesh.TextureId=ct.MeshTextureID
end
for cu,cv in ipairs(ct.Overlays or{})do
local cw=cv.Instance
if cw then
if cv.Kind=="Texture"and cw.Parent then
cw.Transparency=cv.Transparency
elseif cv.Kind=="SurfaceAppearance"and cv.Parent and not cw.Parent then
cw.Parent=cv.Parent
end
end
end
end
end)
end

local function acFindParts(cp)
local cq=workspace.CurrentCamera
local cr=cq and cq:FindFirstChild"ViewModel"
local cs=cr and cr:FindFirstChild(cp.partName,true)or nil
if cs and not cs:IsA"BasePart"then cs=nil end

local ct=al.Character
local cu=ct and ct:FindFirstChild(cp.partName,true)or nil
if cu and not cu:IsA"BasePart"then cu=nil end
return cs,cu
end

local function acRefreshCfg(cp)
local cq,cr=acFindParts(cp)
if cp.vmPart and cp.vmPart~=cq then
acRestoreInstance(cp,cp.vmPart)
end
if cp.charPart and cp.charPart~=cr then
acRestoreInstance(cp,cp.charPart)
end
cp.vmPart=cq
cp.charPart=cr
end

local function acApplyCfg(cp,cq)
if not cp.Enabled then return end
acApplyInstance(cp,cp.vmPart,not cq,cq and 1 or 0)
acApplyInstance(cp,cp.charPart,cq,cq and 0 or 1)
end

local function acApply(cp)
acRefreshCfg(cp)
acUpdateViewmodelClothing()
local cq=acIsThirdPerson()
cl=cq
acApplyCfg(cp,cq)
end

local function acApplyAll(cp)
acUpdateViewmodelClothing()
local cq=acIsThirdPerson()
cl=cq
for cr,cs in pairs(cg)do
if cs.Enabled and cp then acRefreshCfg(cs)end
acApplyCfg(cs,cq)
end
end

local function acRestore(cp)
local cq={}
for cr in pairs(cp.originals)do table.insert(cq,cr)end
for cr,cs in ipairs(cq)do acRestoreInstance(cp,cs)end
cp.vmPart=nil
cp.charPart=nil
end

local cp
local function acScheduleRefresh()
if ck or(not cg.Left.Enabled and not cg.Right.Enabled)then return end
ck=true
task.defer(function()
ck=false
if cg.Left.Enabled or cg.Right.Enabled then acApplyAll(true)end
end)
end

cp=function()
acDisconnectList(cj)

local function rebind()
task.defer(function()
if not cg.Left.Enabled and not cg.Right.Enabled then return end
cp()
acScheduleRefresh()
end)
end

table.insert(cj,workspace:GetPropertyChangedSignal"CurrentCamera":Connect(rebind))
table.insert(cj,al.CharacterAdded:Connect(rebind))

local cq=workspace.CurrentCamera
if cq then
local function cameraChildChanged(cr)
if cr.Name=="ViewModel"then rebind()end
end
table.insert(cj,cq.ChildAdded:Connect(cameraChildChanged))
table.insert(cj,cq.ChildRemoved:Connect(cameraChildChanged))

local cr=cq:FindFirstChild"ViewModel"
if cr then
local function viewModelChanged(cs)
if cs.Name=="Left Arm"or cs.Name=="Right Arm"then
acScheduleRefresh()
end
end
table.insert(cj,cr.DescendantAdded:Connect(viewModelChanged))
table.insert(cj,cr.DescendantRemoving:Connect(viewModelChanged))
end
end

local cr=al.Character
if cr then
local function characterChanged(cs)
if cs.Name=="Left Arm"
or cs.Name=="Right Arm"
or cs.Name=="HumanoidRootPart"then
acScheduleRefresh()
end
end
table.insert(cj,cr.DescendantAdded:Connect(characterChanged))
table.insert(cj,cr.DescendantRemoving:Connect(characterChanged))
end
end

local function acStart()
if not ch then
cp()
acApplyAll(true)
ch=ah.RenderStepped:Connect(function()
if not(cg.Left.Enabled or cg.Right.Enabled)then return end

local cq=os.clock()
local cr=acIsThirdPerson()

if cr==cl
and(cq-cm)<cn then
return
end

cl=cr
cm=cq
for cs,ct in pairs(cg)do acApplyCfg(ct,cr)end
end)
else
acApplyAll(true)
end
end

local function acStopIfNone()
if not cg.Left.Enabled and not cg.Right.Enabled then
if ch then ch:Disconnect();ch=nil end
acDisconnectList(cj)
ck=false
cl=nil
end
end

aa:OnUnload(function()
cg.Left.Enabled=false
cg.Right.Enabled=false
if ch then ch:Disconnect();ch=nil end
if ci then ci:Disconnect();ci=nil end
acDisconnectList(cj)
acRestoreViewmodelClothing()
for cq,cr in pairs(cg)do acRestore(cr)end
end)


ce:AddToggle('ArmsLeftEnabled',{
Text="Left Arm",
Default=false,
Callback=function(cq)
cg.Left.Enabled=cq
if cq then
acStart()
else
acRestore(cg.Left)
acUpdateViewmodelClothing()
acStopIfNone()
end
end,
}):AddColorPicker('ArmsLeftColor',{
Title="Left Arm Color",
Default=Color3.fromRGB(255,200,150),
Transparency=0,
Callback=function(cq,cr)
cg.Left.TargetColor=cq
cg.Left.Color=cq
cg.Left.TargetAlpha=cr or cg.Left.TargetAlpha
cg.Left.Alpha=cr or cg.Left.Alpha
if cg.Left.Enabled then acApply(cg.Left)end
end,
})

ce:AddDropdown('ArmsLeftMaterial',{
Text="Left Arm Material",
Values=cf,
Default="SmoothPlastic",
Multi=false,
Callback=function(cq)
cg.Left.Material=cq
if cg.Left.Enabled then acApply(cg.Left)end
end,
})

ce:AddDropdown('ArmsLeftForceFieldAnimation',{
Text="Left ForceField Animation",
Values=at,
Default="Off",
Multi=false,
Callback=function(cq)
cg.Left.ForceFieldAnimation=cq
if cg.Left.Enabled then acApply(cg.Left)end
end,
})

ce:AddToggle('ArmsRightEnabled',{
Text="Right Arm",
Default=false,
Callback=function(cq)
cg.Right.Enabled=cq
if cq then
acStart()
else
acRestore(cg.Right)
acUpdateViewmodelClothing()
acStopIfNone()
end
end,
}):AddColorPicker('ArmsRightColor',{
Title="Right Arm Color",
Default=Color3.fromRGB(255,200,150),
Transparency=0,
Callback=function(cq,cr)
cg.Right.TargetColor=cq
cg.Right.Color=cq
cg.Right.TargetAlpha=cr or cg.Right.TargetAlpha
cg.Right.Alpha=cr or cg.Right.Alpha
if cg.Right.Enabled then acApply(cg.Right)end
end,
})

ce:AddDropdown('ArmsRightMaterial',{
Text="Right Arm Material",
Values=cf,
Default="SmoothPlastic",
Multi=false,
Callback=function(cq)
cg.Right.Material=cq
if cg.Right.Enabled then acApply(cg.Right)end
end,
})

ce:AddDropdown('ArmsRightForceFieldAnimation',{
Text="Right ForceField Animation",
Values=at,
Default="Off",
Multi=false,
Callback=function(cq)
cg.Right.ForceFieldAnimation=cq
if cg.Right.Enabled then acApply(cg.Right)end
end,
})

end)()


end)()

;(function()

local aO=aI:AddColumnGroupbox(3,"Ammo UI")

local aP=g.rat_hookESPFontFaces or{}
local aQ=g.rat_hookESPFontMap or{}
local aR={
"Proggy Clean","Smallest Pixel-7","Tahoma","Minecraftia","Tahoma Modern Bold",
}

local aS={
"Magazine","Screen Center",
"Top Left","Top Center","Top Right",
"Bottom Left","Bottom Center","Bottom Right",
}

local aT={"Above","Below","Inside","Left","Right"}

local aU={
Enabled=false,
Anchor="Magazine",
OffsetX=0,
OffsetY=0,
Width=110,
Height=8,
Rounded=true,
Outline=true,
BackColor=Color3.fromRGB(12,12,12),
BackTransparency=0.45,
LowColor=Color3.fromRGB(215,45,45),
HighColor=Color3.fromRGB(70,160,255),
Gradient=true,
GradientRotation=0,
ShowText=true,
ShowReserve=true,
TextSpot="Above",
TextColor=Color3.fromRGB(255,255,255),
TextSize=14,
FontName="Smallest Pixel-7",

Gui=nil,
Bar=nil,
Fill=nil,
Grad=nil,
Label=nil,
Conn=nil,
MagCache=setmetatable({},{__mode="k"}),
LastText=nil,
LastPercent=-1,
}

local function ammoDestroy()
if aU.Conn then
aU.Conn:Disconnect()
aU.Conn=nil
end
if aU.Gui then
pcall(function()aU.Gui:Destroy()end)
end
aU.Gui,aU.Bar,aU.Fill,aU.Grad,aU.Label=nil,nil,nil,nil,nil
aU.LastText,aU.LastPercent=nil,-1
table.clear(aU.MagCache)
end

local function ammoStyle()
local aV,aW,aX=aU.Bar,aU.Fill,aU.Label
if not aV then return end

aV.Size=UDim2.fromOffset(aU.Width,aU.Height)
aV.BackgroundColor3=aU.BackColor
aV.BackgroundTransparency=aU.BackTransparency

local aY=aV:FindFirstChildOfClass"UICorner"
if aY then
aY.CornerRadius=UDim.new(0,aU.Rounded and math.max(2,aU.Height//2)or 0)
end
local aZ=aV:FindFirstChildOfClass"UIStroke"
if aZ then
aZ.Enabled=aU.Outline
aZ.Thickness=aU.OutlineThickness or 1
end

local a_=aW and aW:FindFirstChildOfClass"UICorner"
if a_ then
a_.CornerRadius=UDim.new(0,aU.Rounded and math.max(2,aU.Height//2)or 0)
end

if aX then
aX.TextColor3=aU.TextColor
aX.TextSize=aU.TextSize
aX.Font=aQ[aU.FontName]or Enum.Font.SourceSans
local a0=aP[aU.FontName]
if a0 then
pcall(function()aX.FontFace=a0 end)
end

local a1=aU.TextSpot
if a1=="Below"then
aX.AnchorPoint=Vector2.new(0.5,0)
aX.Position=UDim2.new(0.5,0,1,3)
elseif a1=="Inside"then
aX.AnchorPoint=Vector2.new(0.5,0.5)
aX.Position=UDim2.new(0.5,0,0.5,0)
elseif a1=="Left"then
aX.AnchorPoint=Vector2.new(1,0.5)
aX.Position=UDim2.new(0,-5,0.5,0)
elseif a1=="Right"then
aX.AnchorPoint=Vector2.new(0,0.5)
aX.Position=UDim2.new(1,5,0.5,0)
else
aX.AnchorPoint=Vector2.new(0.5,1)
aX.Position=UDim2.new(0.5,0,0,-3)
end
end

aU.LastPercent=-1
end

local function ammoBuild()
if aU.Gui then return true end

local aV=Instance.new"ScreenGui"
aV.Name="rat_hookAmmoHud"
aV.ResetOnSpawn=false
aV.IgnoreGuiInset=false
aV.DisplayOrder=998
aV.ZIndexBehavior=Enum.ZIndexBehavior.Global

local aW=false
local aX=al:FindFirstChildOfClass"PlayerGui"
if aX then
aW=pcall(function()aV.Parent=aX end)
end
if not aW then
aW=pcall(function()aV.Parent=game:GetService"CoreGui"end)
end
if not aW then
aV:Destroy()
return false
end

local aY=Instance.new"Frame"
aY.Name="Bar"
aY.AnchorPoint=Vector2.new(0.5,0.5)
aY.BorderSizePixel=0
aY.Visible=false
aY.ZIndex=10
aY.Parent=aV

Instance.new"UICorner".Parent=aY

local aZ=Instance.new"UIStroke"
aZ.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
aZ.Color=Color3.new(0,0,0)
aZ.Thickness=1
aZ.Transparency=0.25
aZ.Parent=aY

local a_=Instance.new"Frame"
a_.Name="Fill"
a_.BorderSizePixel=0
a_.Position=UDim2.fromScale(0,0)
a_.Size=UDim2.fromScale(1,1)
a_.BackgroundColor3=Color3.new(1,1,1)
a_.ZIndex=11
a_.Parent=aY

Instance.new"UICorner".Parent=a_

local a0=Instance.new"UIGradient"
a0.Rotation=0

local a1=Instance.new"TextLabel"
a1.Name="Readout"
a1.AutomaticSize=Enum.AutomaticSize.XY
a1.BackgroundTransparency=1
a1.Size=UDim2.fromOffset(0,0)
a1.Text=""
a1.RichText=false
a1.ZIndex=12
a1.Parent=aY

local a2=Instance.new"UIStroke"
a2.Color=Color3.new(0,0,0)
a2.Thickness=1
a2.Transparency=0.25
a2.Parent=a1

aU.Gui,aU.Bar,aU.Fill,aU.Grad,aU.Label=aV,aY,a_,a0,a1
ammoStyle()
return true
end

local aV=LPH_NO_VIRTUALIZE(function(aV)
local aW=workspace.CurrentCamera or am
local aX=aW and aW:FindFirstChild"ViewModel"
local aY=aX and aX:FindFirstChild("MagPart",true)
if aY then return aY,true end

local aZ=aU.MagCache[aV]
if aZ and aZ.Parent then return aZ,false end

local a_=aV:FindFirstChild"Handle"
local a0=a_ and a_:FindFirstChild"Parts"
aY=a0 and a0:FindFirstChild"MagPart"or a_

if aY then aU.MagCache[aV]=aY end
return aY,false
end)

local aW=LPH_NO_VIRTUALIZE(function(aW,aX)
local aY,aZ=aU.OffsetX,aU.OffsetY
local a_=aU.Anchor
local a0=60

if a_=="Magazine"and aX then
local a1,a2=aV(aX)
local a3=workspace.CurrentCamera or am

if a1 and a3 and a2 then
local a4,a5=a3:WorldToViewportPoint(a1.Position)
if a5 and a4.Z>0
and a4.X>=0 and a4.X<=aW.X
and a4.Y>=0 and a4.Y<=aW.Y then
return a4.X+aY,a4.Y+aZ
end
end

return aW.X*0.5+aY,aW.Y*0.5+aZ
end

if a_=="Top Left"then
return a0+aY,a0+aZ
elseif a_=="Top Center"then
return aW.X*0.5+aY,a0+aZ
elseif a_=="Top Right"then
return aW.X-a0+aY,a0+aZ
elseif a_=="Bottom Left"then
return a0+aY,aW.Y-a0+aZ
elseif a_=="Bottom Center"then
return aW.X*0.5+aY,aW.Y-a0+aZ
elseif a_=="Bottom Right"then
return aW.X-a0+aY,aW.Y-a0+aZ
end

return aW.X*0.5+aY,aW.Y*0.5+aZ
end)

local aX=LPH_NO_VIRTUALIZE(function()
local aX=aU.Bar
if not aX then return end

if not aU.Enabled then
if aX.Visible then aX.Visible=false end
return
end

local aY=al.Character
local aZ=aY and aY:FindFirstChildOfClass"Tool"
local a_=aZ and aZ:FindFirstChild"Values"
local a0=a_ and(a_:FindFirstChild"Ammo"or a_:FindFirstChild"SERVER_Ammo")
local a1=a_ and(a_:FindFirstChild"StoredAmmo"or a_:FindFirstChild"SERVER_StoredAmmo")

if not a0 then
if aX.Visible then aX.Visible=false end
return
end

local a2=a0.Value
local a3=a0.MaxValue
if not a3 or a3<=0 then a3=math.max(a2,1)end
local a4=math.clamp(a2/a3,0,1)

local a5=workspace.CurrentCamera or am
local a6=a5 and a5.ViewportSize or Vector2.new(1920,1080)
local a7,a8=aW(a6,aZ)
aX.Position=UDim2.fromOffset(math.floor(a7+0.5),math.floor(a8+0.5))

if a4~=aU.LastPercent then
aU.LastPercent=a4
aU.Fill.Size=UDim2.new(a4,0,1,0)

if aU.Gradient then
aU.Grad.Parent=aU.Fill
aU.Grad.Rotation=aU.GradientRotation
aU.Grad.Color=ColorSequence.new(aU.LowColor,aU.HighColor)
aU.Fill.BackgroundColor3=Color3.new(1,1,1)
else
aU.Grad.Parent=nil
aU.Fill.BackgroundColor3=aU.LowColor:Lerp(aU.HighColor,a4)
end
end

local a9=aU.Label
if aU.ShowText or aU.ShowReserve then
local ba=a1 and a1.Value or 0
local bb
if aU.ShowText and aU.ShowReserve then
bb=string.format("%d/%d (%d)",a2,a3,ba)
elseif aU.ShowText then
bb=string.format("%d/%d",a2,a3)
else
bb=string.format("(%d)",ba)
end

if bb~=aU.LastText then
aU.LastText=bb
a9.Text=bb
end
if not a9.Visible then a9.Visible=true end
elseif a9.Visible then
a9.Visible=false
end

if not aX.Visible then aX.Visible=true end
end)

local function ammoSetEnabled(aY)
aU.Enabled=aY

if not aY then
if aU.Bar then aU.Bar.Visible=false end
return
end

if not ammoBuild()then
aU.Enabled=false
aa:Notify(aa:Translate"Ammo HUD: could not create the overlay",4)
return
end

if not aU.Conn then
aU.Conn=ah.RenderStepped:Connect(aX)
aa:GiveSignal(aU.Conn)
end
end

if type(g.rat_hookAmmoHudCleanup)=="function"then
pcall(g.rat_hookAmmoHudCleanup)
end
g.rat_hookAmmoHudCleanup=ammoDestroy

local aY=aO:AddToggle('AmmoHudEnabled',{
Text="Enabled",
Default=false,
Tooltip="Draws a magazine bar with the live round count. Reads the same values the game HUD does.",
Callback=ammoSetEnabled,
})

aY:AddColorPicker('AmmoHudLowColor',{
Title="Low Ammo Color",
Default=Color3.fromRGB(215,45,45),
Callback=function(aZ)
aU.LowColor=aZ
aU.LastPercent=-1
end,
})

aO:AddDropdown('AmmoHudAnchor',{
Text="Position",
Values=aS,
Default="Magazine",
Multi=false,
Tooltip="Magazine pins the bar to your magazine, otherwise it sits in the center.",
Callback=function(aZ)aU.Anchor=aZ end,
})

aO:AddSlider('AmmoHudOffsetX',{
Text="Offset X",
Min=-400,
Max=400,
Default=0,
Rounding=0,
Suffix=" px",
Callback=function(aZ)aU.OffsetX=aZ end,
})

aO:AddSlider('AmmoHudOffsetY',{
Text="Offset Y",
Min=-400,
Max=400,
Default=0,
Rounding=0,
Suffix=" px",
Callback=function(aZ)aU.OffsetY=aZ end,
})

aO:AddSlider('AmmoHudWidth',{
Text="Bar Width",
Min=40,
Max=400,
Default=110,
Rounding=0,
Suffix=" px",
Callback=function(aZ)
aU.Width=aZ
ammoStyle()
end,
})

aO:AddSlider('AmmoHudHeight',{
Text="Bar Height",
Min=2,
Max=40,
Default=8,
Rounding=0,
Suffix=" px",
Callback=function(aZ)
aU.Height=aZ
ammoStyle()
end,
})

aO:AddToggle('AmmoHudRounded',{
Text="Rounded",
Default=true,
Callback=function(aZ)
aU.Rounded=aZ
ammoStyle()
end,
})

aO:AddSlider('AmmoHudOutlineThickness',{
Text="Outline thickness",
Min=1,
Max=5,
Default=1,
Rounding=0,
Suffix="px",
Callback=function(aZ)
aU.OutlineThickness=aZ
ammoStyle()
end,
})

aO:AddToggle('AmmoHudOutline',{
Text="Outline",
Default=true,
Callback=function(aZ)
aU.Outline=aZ
ammoStyle()
end,
}):AddColorPicker('AmmoHudBackColor',{
Title="Background Color",
Default=Color3.fromRGB(12,12,12),
Transparency=0.45,
Callback=function(aZ,a_)
aU.BackColor=aZ
if a_ then aU.BackTransparency=a_ end
ammoStyle()
end,
})

aO:AddDivider()

aO:AddToggle('AmmoHudGradient',{
Text="Gradient",
Default=true,
Tooltip="On, the bar runs from the low colour to the high colour across its own length.",
Callback=function(aZ)
aU.Gradient=aZ
aU.LastPercent=-1
end,
}):AddColorPicker('AmmoHudHighColor',{
Title="High Ammo Color",
Default=Color3.fromRGB(70,160,255),
Callback=function(aZ)
aU.HighColor=aZ
aU.LastPercent=-1
end,
})

aO:AddSlider('AmmoHudGradientRotation',{
Text="Gradient Angle",
Min=0,
Max=360,
Default=0,
Rounding=0,
Suffix="°",
Callback=function(aZ)
aU.GradientRotation=aZ
aU.LastPercent=-1
end,
})

aO:AddDivider()

aO:AddToggle('AmmoHudText',{
Text="Show Count",
Default=true,
Callback=function(aZ)aU.ShowText=aZ end,
}):AddColorPicker('AmmoHudTextColor',{
Title="Text Color",
Default=Color3.fromRGB(255,255,255),
Callback=function(aZ)
aU.TextColor=aZ
ammoStyle()
end,
})

aO:AddToggle('AmmoHudReserve',{
Text="Show Reserve",
Default=true,
Tooltip="Appends the spare ammo you carry in brackets.",
Callback=function(aZ)aU.ShowReserve=aZ end,
})

aO:AddDropdown('AmmoHudTextSpot',{
Text="Text Position",
Values=aT,
Default="Above",
Multi=false,
Callback=function(aZ)
aU.TextSpot=aZ
ammoStyle()
end,
})

aO:AddDropdown('AmmoHudFont',{
Text="Font",
Values=aR,
Default=aU.FontName,
Multi=false,
Callback=function(aZ)
aU.FontName=aZ
ammoStyle()
end,
})

aO:AddSlider('AmmoHudTextSize',{
Text="Text Size",
Min=8,
Max=40,
Default=14,
Rounding=0,
Callback=function(aZ)
aU.TextSize=aZ
ammoStyle()
end,
})

aa:OnUnload(function()
aU.Enabled=false
ammoDestroy()
g.rat_hookAmmoHudCleanup=nil
end)

end)()

rat_hookBootLog"all feature pages built"

local aO=ax:AddTab'Settings'
local aP=aO:AddCenterGroupbox'Player Status Colors'
local aQ=aO:AddColumnGroupbox(3,'Menu')
rat_hookBootLog"settings tab created"

do
local aR=aO:AddLeftGroupbox'Custom Background'
local aS={
Enabled=false,
Location='',
ImageTransparency=0.35,
PanelTransparency=0.2,
ScaleType='Crop',
}
local aT
local aU=0
local aV='rat.hook/Cache/custom_background_cache.txt'
local aW=getcustomasset or getsynasset

local function trim(aX)
return tostring(aX or''):match'^%s*(.-)%s*$'or''
end

local function notifyBackground(aX)
aa:Notify(aa:TranslateFormat('Custom Background: %s',tostring(aX)),6)
end

local function detectBackgroundSource(aX)
aX=trim(aX):lower()
return aX:match'^https?://'and'Raw URL'or'Workspace file'
end

local function refreshDetectedSource()
local aX=detectBackgroundSource(aS.Location)
if aT then
aT:SetText(aa:TranslateFormat('Detected source: %s',aX))
end
return aX
end

local function assetFromFile(aX)
aX=trim(aX)
if aX==''then
return nil,'enter a workspace file path'
end
if type(isfile)~='function'or not isfile(aX)then
return nil,'file was not found: '..aX
end
if type(aW)~='function'then
return nil,'your executor has no local asset loader'
end

local aY,aZ=pcall(aW,aX)
if not aY or type(aZ)~='string'or aZ==''then
return nil,'failed to load the workspace image'
end
return aZ
end

local function detectImageExtension(aX,aY)
if aX:sub(1,8)=='\137PNG\r\n\26\n'then
return'.png'
end
if aX:sub(1,3)=='\255\216\255'then
return'.jpg'
end
if aX:sub(1,4)=='RIFF'and aX:sub(9,12)=='WEBP'then
return'.webp'
end

local aZ=tostring(aY):match'^[^%?]+'or''
local a_=aZ:lower():match'(%.[%a%d]+)$'
if a_=='.png'or a_=='.jpg'or a_=='.jpeg'or a_=='.webp'then
return a_=='.jpeg'and'.jpg'or a_
end
return nil
end

local function ensureBackgroundFolder()
if type(isfolder)=='function'and type(makefolder)=='function'
and not isfolder'rat.hook'then
local aX=pcall(makefolder,'rat.hook')
if not aX then
return false
end
end
return true
end

local function cachedRawAsset(aX)
if type(isfile)~='function'or type(readfile)~='function'or not isfile(aV)then
return nil
end

local aY,aZ=pcall(readfile,aV)
if not aY or type(aZ)~='string'then
return nil
end

local a_,a0=aZ:match'^(.-)\n(.+)$'
if trim(a_)~=aX or not a0 or not isfile(a0)then
return nil
end

return assetFromFile(a0)
end

local function rawAsset(aX,aY)
aX=trim(aX)
if not aX:match'^https?://'then
return nil,'enter a direct http(s) raw image URL'
end
if type(game.HttpGet)~='function'or type(writefile)~='function'then
return nil,'your executor cannot download or cache files'
end

if not aY then
local aZ=cachedRawAsset(aX)
if aZ then
return aZ
end
end

local aZ,a_=pcall(function()
return game:HttpGet(aX)
end)
if not aZ or type(a_)~='string'or a_==''then
return nil,'the raw URL could not be downloaded'
end
if#a_>20971520 then
return nil,'image is larger than 20 MB'
end

local a0=detectImageExtension(a_,aX)
if not a0 then
return nil,'raw URL must return a PNG, JPG or WEBP image'
end
if not ensureBackgroundFolder()then
return nil,'failed to create the rat.hook folder'
end

local a1='rat.hook/Cache/custom_background_cache'..a0
local a2=pcall(writefile,a1,a_)
if not a2 then
return nil,'failed to cache the downloaded image'
end
pcall(writefile,aV,aX..'\n'..a1)

return assetFromFile(a1)
end

local function resolveBackgroundAsset(aX)
if detectBackgroundSource(aS.Location)=='Raw URL'then
return rawAsset(aS.Location,aX)
end
return assetFromFile(aS.Location)
end

local function disableBackgroundToggle()
local aX=ad.Settings_CustomBackgroundEnabled
if aX and aX.Value then
aX:SetValue(false)
else
aS.Enabled=false
aa:SetCustomBackgroundEnabled(false)
end
end

local function applyCustomBackground(aX)
aU+=1
local aY=aU

aa:SetCustomBackgroundTransparency(aS.ImageTransparency)
aa:SetCustomBackgroundPanelTransparency(aS.PanelTransparency)
aa:SetCustomBackgroundScaleType(aS.ScaleType)

if not aS.Enabled then
aa:SetCustomBackgroundEnabled(false)
return
end

local aZ,a_=resolveBackgroundAsset(aX)
if aY~=aU or not aS.Enabled then
return
end
if not aZ then
aa:SetCustomBackgroundEnabled(false)
notifyBackground(a_ or'failed to load image')
disableBackgroundToggle()
return
end

aa:SetCustomBackgroundAsset(aZ)
aa:SetCustomBackgroundEnabled(true)
notifyBackground(detectBackgroundSource(aS.Location)=='Raw URL'
and'raw image applied'
or'workspace image applied')
end

aR:AddToggle('Settings_CustomBackgroundEnabled',{
Text='Enabled',
Default=false,
Callback=function(aX)
aS.Enabled=aX
if not aX then
aU+=1
aa:SetCustomBackgroundEnabled(false)
return
end
task.spawn(function()
applyCustomBackground(false)
end)
end,
})

aR:AddInput('Settings_CustomBackgroundLocation',{
Text='Workspace path / raw URL (auto)',
Default='',
Finished=false,
Placeholder='rat.hook/background.png',
Tooltip='http(s) is detected as a raw URL. Every other value is treated as an executor workspace path.',
Callback=function(aX)
aS.Location=trim(aX)
refreshDetectedSource()
end,
})

aT=aR:AddLabel'Detected source: Workspace file'

aR:AddDropdown('Settings_CustomBackgroundScale',{
Text='Image scaling',
Values={'Crop','Fit','Stretch'},
Default='Crop',
Multi=false,
Callback=function(aX)
aS.ScaleType=aX
aa:SetCustomBackgroundScaleType(aX)
end,
})

aR:AddSlider('Settings_CustomBackgroundTransparency',{
Text='Image transparency',
Default=35,
Min=0,
Max=95,
Rounding=0,
Suffix='%',
Callback=function(aX)
aS.ImageTransparency=aX/100
aa:SetCustomBackgroundTransparency(aS.ImageTransparency)
end,
})

aR:AddSlider('Settings_CustomBackgroundPanelTransparency',{
Text='Panel transparency',
Default=20,
Min=0,
Max=90,
Rounding=0,
Suffix='%',
Callback=function(aX)
aS.PanelTransparency=aX/100
aa:SetCustomBackgroundPanelTransparency(aS.PanelTransparency)
end,
})

aR:AddButton{
Text='Apply / reload',
Func=function()
local aX=ad.Settings_CustomBackgroundEnabled
if aX and not aX.Value then
aX:SetValue(true)
return
end
task.spawn(function()
applyCustomBackground(true)
end)
end,
}:AddButton{
Text='Disable',
Func=disableBackgroundToggle,
}
end
rat_hookBootLog"custom background section built"

local function rat_hookSafeStage(aR,aS)
local aT,aU=pcall(aS)
if not aT then
local aV=tostring(aU)
print(string.format("[rat_hook] %s failed: %s",aR,aV))
warn(string.format("[rat_hook] %s failed: %s",aR,aV))
rat_hookBootDump(string.format("FAIL %s: %s",aR,aV))
end
rat_hookBootLog(aR)
return aT
end

rat_hookSafeStage("menu section built",function()
aP:AddLabel'Target name':AddColorPicker('Settings_TargetNameColor',{
Default=Color3.fromRGB(255,220,0),
Title='Target name color',
Callback=function(aR)
aN.PlayerStatusColors.Target=aR
if an and an.Refresh then an:Refresh()end
end,
})

aP:AddLabel'Friendly name':AddColorPicker('Settings_FriendlyNameColor',{
Default=Color3.fromRGB(0,255,0),
Title='Friendly name color',
Callback=function(aR)
aN.PlayerStatusColors.Friendly=aR
if an and an.Refresh then an:Refresh()end
end,
})

aQ:AddLabel'Menu keybind':AddKeyPicker('Settings_MenuKeybind',{
Default='RightControl',
NoUI=true,
Text='Menu keybind',
})
aa.ToggleKeybind=ae.Settings_MenuKeybind

aQ:AddButton{
Text='Unload script',
DoubleClick=true,
Func=function()
getgenv().rat_hook_loaded=false
getgenv().rat_hook_build=nil
toggleBb(false)
if type(getgenv().rat_hookLightingCleanup)=='function'then
pcall(getgenv().rat_hookLightingCleanup)
getgenv().rat_hookLightingCleanup=nil
end
aM:Unload()
aa:Unload()
pcall(function()clearoutput()end)
pcall(function()rconsole_clear()end)
end,
}

end)

rat_hookSafeStage("managers bound",function()
ab:SetLibrary(aa)
ac:SetLibrary(aa)
end)

rat_hookSafeStage("theme folder ready",function()
ab:SetFolder'rat.hook'
end)

rat_hookSafeStage("save folder ready",function()
ac:SetFolder'rat.hook'
end)

rat_hookSafeStage("save manager configured",function()
ac:IgnoreThemeSettings()
ac:SetIgnoreIndexes{'PlayerList_Priority'}
end)

rat_hookSafeStage("theme tab applied",function()
ab:ApplyToTab(aO)
end)

rat_hookSafeStage("settings page built, applying autoload config",function()
ac:BuildConfigSection(aO)
end)

rat_hookSafeStage("autoload config applied",function()
ac:LoadAutoloadConfig()
end)

rat_hookBootLog"done"




game:GetService"UserInputService".InputBegan:Connect(function(aR,aS)
if aS or not aa.MenuOpen then return end

if aR.KeyCode==Enum.KeyCode.One then
local aT=ax.Tabs.Ragebot if aT then aT:ShowTab()end
elseif aR.KeyCode==Enum.KeyCode.Two then
local aT=ax.Tabs.Legit if aT then aT:ShowTab()end
elseif aR.KeyCode==Enum.KeyCode.Three then
local aT=ax.Tabs.ESP if aT then aT:ShowTab()end
elseif aR.KeyCode==Enum.KeyCode.Four then
local aT=ax.Tabs.Visuals if aT then aT:ShowTab()end
end
end)

aa:Notify(aa:Translate'rat.hook loaded successfully',5)
g.rat_hook_build=f
local aR={
Enabled=false,
Ids={
'RageBotToggle','RageHitSlack','RagePathWallBang','RagePathWallAdaptive',
'RageServerRayRules','RageShotCache','RageLead',
'DesyncFakePos','DesyncFakeAng','DesyncRotate','DesyncAntiAim',
'DesyncFakePosSenderRate','DesyncAnim',
'MiscNoclip','MiscInvisible','MiscTPWalk','MiscNoBarriers',
'MiscInfStamina','MiscNoWireDamage','MiscInstantPickup',
'MiscAutoBlock','MiscMeleeAura','MiscMeleeSpoof','MiscFinishAura',
'TriggerBotMagnet',
'GunNoRecoil',
},
}


for aS,aT in ipairs(aR.Ids)do
local aU=ad[aT]
if aU and not aU.SafeWrapped then
aU.SafeWrapped=true
local aV=aU.Callback
aU.Callback=function(aW)
if aW and aR.Enabled then
aU.Value=false
if aU.Object then
pcall(function()aU.Object.BackgroundColor3=aa.Theme.Toggle end)
end
aa:Notify(aa:TranslateFormat('Safe mode: %s is blocked',aT),3)
return
end
if aV then return aV(aW)end
end
end
end

local aS=aO:AddColumnGroupbox(3,"Safe Mode")

aS:AddToggle('MiscCheatDetect',{
Text="Cheat detect",
Default=true,
Tooltip="Marks players in the player list when they play a known cheat animation.",
Callback=function(aT)
if type(g.rat_hookCheatDetectSet)=='function'then
g.rat_hookCheatDetectSet(aT)
end
end,
})

aS:AddToggle('MiscSafeMode',{
Text="Safe mode",
Default=false,
Tooltip="Blocks every feature marked with a warning",
Callback=function(aT)
aR.Enabled=aT
if not aT then return end

for aU,aV in ipairs(aR.Ids)do
local aW=ad[aV]
if aW and aW.Value then aW:SetValue(false)end
end
end,
})

if aa.FinishLanguage then aa.FinishLanguage()end
g.rat_hook_loaded=true
end,function(aa)
local ab=tostring(aa)
if debug and type(debug.traceback)=='function'then
return debug.traceback(ab,2)
end
return ab
end)

if not aa then
g.rat_hook_loaded=false
g.rat_hook_build=nil
rat_hookReportFail("load after "..tostring(e),ab)
end

end

if not game:IsLoaded()then
local aa=os.clock()+20
repeat task.wait(0.1)until game:IsLoaded()or os.clock()>aa
end

local function initAdonisBypass()
if not getreg or not getgc or not isfunctionhooked then return false end

for aa,ab in getreg()do
if typeof(ab)~="thread"then continue end
local ac=debug.info(ab,1,"s")
if ac and(ac:match".Core.Anti"or ac:match".Plugins.Anti_Cheat")then
pcall(coroutine.close,ab)
end
end

local aa={}
if filtergc then
local ab=filtergc("table",{Keys={"Detected","RLocked"}},false)
for ac,ad in ab do
if typeof(rawget(ad,"Detected"))=="function"then
table.insert(aa,ad)
end
end
else
for ab,ac in getgc(true)do
if typeof(ac)=="table"
and typeof(rawget(ac,"Detected"))=="function"
and rawget(ac,"RLocked")then
table.insert(aa,ac)
end
end
end

for ab,ac in aa do
for ad,ae in ac do
if typeof(ae)=="function"and not isfunctionhooked(ae)then
hookfunction(ae,function()
coroutine.yield()
return task.wait(9e9)
end)
end
end
end

return true
end

pcall(initAdonisBypass)
print"[rat.hook loaded beeeatchhhhh!]"

local aa,ab=pcall(runrat_hook)

if not aa then
rat_hookReportFail('rat_hook',ab)
end
