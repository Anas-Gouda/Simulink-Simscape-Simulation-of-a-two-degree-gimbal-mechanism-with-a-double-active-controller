% Simscape(TM) Multibody(TM) version: 7.6

% This is a model data file derived from a Simscape Multibody Import XML file using the smimport function.
% The data in this file sets the block parameter values in an imported Simscape Multibody model.
% For more information on this file, see the smimport function help page in the Simscape Multibody documentation.
% You can modify numerical values, but avoid any other changes to this file.
% Do not add code to this file. Do not edit the physical units shown in comments.

%%%VariableName:smiData


%============= RigidTransform =============%

%Initialize the RigidTransform structure array by filling in null values.
smiData.RigidTransform(5).translation = [0.0 0.0 0.0];
smiData.RigidTransform(5).angle = 0.0;
smiData.RigidTransform(5).axis = [0.0 0.0 0.0];
smiData.RigidTransform(5).ID = "";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(1).translation = [0 0 33.137499999999875];  % mm
smiData.RigidTransform(1).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(1).axis = [1 0 0];
smiData.RigidTransform(1).ID = "B[Base_Single_Part-1:-:Yaw_Single_Part-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(2).translation = [-3.509324453313085e-14 6.663331497948321e-15 63.137499999999903];  % mm
smiData.RigidTransform(2).angle = 3.1415926535897931;  % rad
smiData.RigidTransform(2).axis = [1 1.4664936540986253e-32 2.7791126139877954e-16];
smiData.RigidTransform(2).ID = "F[Base_Single_Part-1:-:Yaw_Single_Part-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(3).translation = [2.4381280729773649 -133.97889746179987 34.995864990316846];  % mm
smiData.RigidTransform(3).angle = 2.0816195853649733;  % rad
smiData.RigidTransform(3).axis = [-0.57302811921361718 -0.58589892403127741 -0.57302811921361763];
smiData.RigidTransform(3).ID = "B[Pitch_Single_Part-1:-:Yaw_Single_Part-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(4).translation = [2.9648812707574734 -133.46707263984476 214.99999999999989];  % mm
smiData.RigidTransform(4).angle = 2.0816195853649733;  % rad
smiData.RigidTransform(4).axis = [-0.57302811921361718 -0.58589892403127819 -0.57302811921361685];
smiData.RigidTransform(4).ID = "F[Pitch_Single_Part-1:-:Yaw_Single_Part-1]";

%Translation Method - Cartesian
%Rotation Method - Arbitrary Axis
smiData.RigidTransform(5).translation = [0 0 0];  % mm
smiData.RigidTransform(5).angle = 0;  % rad
smiData.RigidTransform(5).axis = [0 0 0];
smiData.RigidTransform(5).ID = "RootGround[Base_Single_Part-1]";


%============= Solid =============%
%Center of Mass (CoM) %Moments of Inertia (MoI) %Product of Inertia (PoI)

%Initialize the Solid structure array by filling in null values.
smiData.Solid(3).mass = 0.0;
smiData.Solid(3).CoM = [0.0 0.0 0.0];
smiData.Solid(3).MoI = [0.0 0.0 0.0];
smiData.Solid(3).PoI = [0.0 0.0 0.0];
smiData.Solid(3).color = [0.0 0.0 0.0];
smiData.Solid(3).opacity = 0.0;
smiData.Solid(3).ID = "";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(1).mass = 1.4759504733297149;  % kg
smiData.Solid(1).CoM = [0 0 10.029920667077297];  % mm
smiData.Solid(1).MoI = [11295.701900783615 7858.2019007836179 19055.986258261251];  % kg*mm^2
smiData.Solid(1).PoI = [0 0 0];  % kg*mm^2
smiData.Solid(1).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = "Base_Single_Part*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(2).mass = 0.27585868661047286;  % kg
smiData.Solid(2).CoM = [-0.24754240395775126 -0.0054989880477166395 16.106419605749331];  % mm
smiData.Solid(2).MoI = [1981.0843849917942 222.1747037523362 2030.2170061265715];  % kg*mm^2
smiData.Solid(2).PoI = [-0.016482065551570238 -0.74195653691568231 39.092286935253007];  % kg*mm^2
smiData.Solid(2).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = "Pitch_Single_Part*:*Default";

%Inertia Type - Custom
%Visual Properties - Simple
smiData.Solid(3).mass = 0.71728046279591662;  % kg
smiData.Solid(3).CoM = [0.00019789123695682518 -0.0088221402627054329 128.85860205306858];  % mm
smiData.Solid(3).MoI = [8238.7114389189173 2318.4572579832961 6964.0866769587265];  % kg*mm^2
smiData.Solid(3).PoI = [0.58328993307026289 -0.012976934588641943 131.57939594010404];  % kg*mm^2
smiData.Solid(3).color = [0.792156862745098 0.81960784313725488 0.93333333333333335];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = "Yaw_Single_Part*:*Default";


%============= Joint =============%
%X Revolute Primitive (Rx) %Y Revolute Primitive (Ry) %Z Revolute Primitive (Rz)
%X Prismatic Primitive (Px) %Y Prismatic Primitive (Py) %Z Prismatic Primitive (Pz) %Spherical Primitive (S)
%Constant Velocity Primitive (CV) %Lead Screw Primitive (LS)
%Position Target (Pos)

%Initialize the RevoluteJoint structure array by filling in null values.
smiData.RevoluteJoint(2).Rz.Pos = 0.0;
smiData.RevoluteJoint(2).ID = "";

smiData.RevoluteJoint(1).Rz.Pos = -30.867669621510508;  % deg
smiData.RevoluteJoint(1).ID = "[Base_Single_Part-1:-:Yaw_Single_Part-1]";

smiData.RevoluteJoint(2).Rz.Pos = 13.938609695290037;  % deg
smiData.RevoluteJoint(2).ID = "[Pitch_Single_Part-1:-:Yaw_Single_Part-1]";

