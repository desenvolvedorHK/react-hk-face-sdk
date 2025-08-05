#import "FaceSDKCameraManager.h"
#import "FaceSDKCameraView.h"
#import <React/RCTUIManager.h>

@implementation FaceSDKCameraManager

RCT_EXPORT_MODULE(CameraWrapper)

+ (BOOL)requiresMainQueueSetup {
    return YES;
}

- (UIView *)view
{
    FaceSDKCameraView *cameraView = [FaceSDKCameraView sharedInstance];
    return cameraView;
    
}

@end
