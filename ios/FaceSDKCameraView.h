#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import "LuxandFaceSDK.h"
#import <React/RCTBridgeModule.h>

NS_ASSUME_NONNULL_BEGIN

@interface FaceSDKCameraView : UIView <RCTBridgeModule>

+ (instancetype)sharedInstance;
- (void)requestFrame:(NSMutableDictionary *)sharedMap resolve:(RCTPromiseResolveBlock)resolve reject:(RCTPromiseRejectBlock)reject;
- (void)rejectPromise:(RCTPromiseRejectBlock)reject withErrorCode:(int)errorCode;
- (void)updateCameraPosition:(NSString *)cameraPosition;




@end

NS_ASSUME_NONNULL_END
