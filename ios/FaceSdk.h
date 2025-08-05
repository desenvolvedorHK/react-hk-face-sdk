#import <React/RCTBridgeModule.h>
#import "LuxandFaceSDK.h"

@interface LuxandFaceSDK: NSObject <RCTBridgeModule>
@property(readonly) HTracker tracker;


@end
