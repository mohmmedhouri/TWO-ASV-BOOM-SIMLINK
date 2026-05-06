function [FX, FY, FTorque, FXBody, FYBody] = AVS_ForcesCalculator(ASV_PSI, BOOM_TIPX, BOOM_TIPY, l0, Sp)

XUSV = ASV_PSI(1);
YUSV = ASV_PSI(2);
PSIUSV = ASV_PSI(3);

XTip = BOOM_TIPX;
YTip = BOOM_TIPY;

dAVS_BOOM = [XTip-XUSV,YTip-YUSV] ;



dist = norm(dAVS_BOOM);


if norm(dAVS_BOOM)> 0

    FSPRING = Sp * (norm (dAVS_BOOM)-0);
     FX = 1*FSPRING*dAVS_BOOM(1)/(l0*1);

     FY = 1*FSPRING*dAVS_BOOM(2)/(l0*1);

     FTorque = 0.0*sin(PSIUSV)*FY;

        

else

    FX = 0;
    FY = 0;
    FTorque = 0;

end



%x′=xcos(θ)−ysin(θ),

%y′=xsin(θ)+ycos(θ) 



FXBody =   (FX*cos( PSIUSV) - FY*sin( PSIUSV));
FYBody =  -FX*sin( PSIUSV) + FY*cos( PSIUSV);
FXBody = max(-0.5, min(0.5, FXBody));
FYBody = max(-0.5, min(0.5, FYBody));


%FXBody =   FY*sin( pi/2 + PSIUSV) - FX*cos( pi/2+PSIUSV);
%FYBody =  -FY*cos( pi/2+PSIUSV) + FX*sin( pi/2+PSIUSV);


%FXBody =  -0; %0.1*FX/l0;
%FYBody =  0;

%FXBody =  FX*cos( PSIUSV) - FY*sin( PSIUSV);
%FYBody =  -FX*sin( PSIUSV) + FY*cos( PSIUSV);

end
