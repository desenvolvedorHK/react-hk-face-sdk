#import "FaceSDK.h"
#include "LuxandFaceSDK.h"
#import "FaceSDKCameraManager.h"
#import "FaceSDKCameraView.h"

#define MAX_FACES 5


@interface Image : NSObject
@property unsigned int  himage;
- (instancetype)init;
- (instancetype)initWithHandle:(int)handle;
@end

@implementation Image
- (instancetype)init {
  if (self = [super init]) {
    _himage = -1;
  }
  return self;
}

- (instancetype)initWithHandle:(int)handle {
  if (self = [super init]) {
    _himage = handle;
  }
  return self;
}@end


@interface Tracker : NSObject
@property unsigned int  htracker;
- (instancetype)init;
- (instancetype)initWithHandle:(int)handle;
@end

@implementation Tracker
- (instancetype)init {
  if (self = [super init]) {
    _htracker = -1;
  }
  return self;
}

- (instancetype)initWithHandle:(int)handle {
  if (self = [super init]) {
    _htracker = handle;
  }
  return self;
}@end


@interface Camera : NSObject
@property unsigned int hcamera;
- (instancetype)init;
- (instancetype)initWithHandle:(int)handle;@end

@implementation Camera
- (instancetype)init {
  if (self = [super init]) {
    _hcamera = -1;
  }
  return self;
}

- (instancetype)initWithHandle:(int)handle {
    if (self = [super init]) {
        _hcamera = handle;
    }
    return self;
}@end


@interface ImageMode : NSObject
@property int mode;
- (instancetype)initWithMode:(int)mode;
@end

@implementation ImageMode
- (instancetype)initWithMode:(int)mode {
    if (self = [super init]) {
        _mode = mode;
    }
    return self;
}@end


@interface VideoCompressionType : NSObject
@property int type;
- (instancetype)initWithType:(int)type;
@end

@implementation VideoCompressionType
- (instancetype)initWithType:(int)type {
    if (self = [super init]) {
        _type = type;
    }
    return self;
}@end



@implementation LuxandFaceSDK

RCT_EXPORT_MODULE(LuxandFaceSDK)

+ (BOOL)requiresMainQueueSetup {
    return YES;
}

- (NSDictionary<NSString *, NSNumber *> *)errorDictionary {
    return @{
        @"OK": @(FSDKE_OK),
        @"FAILED": @(FSDKE_FAILED),
        @"NOT_ACTIVATED": @(FSDKE_NOT_ACTIVATED),
        @"OUT_OF_MEMORY": @(FSDKE_OUT_OF_MEMORY),
        @"INVALID_ARGUMENT": @(FSDKE_INVALID_ARGUMENT),
        @"IO_ERROR": @(FSDKE_IO_ERROR),
        @"IMAGE_TOO_SMALL": @(FSDKE_IMAGE_TOO_SMALL),
        @"FACE_NOT_FOUND": @(FSDKE_FACE_NOT_FOUND),
        @"INSUFFICIENT_BUFFER_SIZE": @(FSDKE_INSUFFICIENT_BUFFER_SIZE),
        @"UNSUPPORTED_IMAGE_EXTENSION": @(FSDKE_UNSUPPORTED_IMAGE_EXTENSION),
        @"CANNOT_OPEN_FILE": @(FSDKE_CANNOT_OPEN_FILE),
        @"CANNOT_CREATE_FILE": @(FSDKE_CANNOT_CREATE_FILE),
        @"BAD_FILE_FORMAT": @(FSDKE_BAD_FILE_FORMAT),
        @"FILE_NOT_FOUND": @(FSDKE_FILE_NOT_FOUND),
        @"CONNECTION_CLOSED": @(FSDKE_CONNECTION_CLOSED),
        @"CONNECTION_FAILED": @(FSDKE_CONNECTION_FAILED),
        @"IP_INIT_FAILED": @(FSDKE_IP_INIT_FAILED),
        @"NEED_SERVER_ACTIVATION": @(FSDKE_NEED_SERVER_ACTIVATION),
        @"ID_NOT_FOUND": @(FSDKE_ID_NOT_FOUND),
        @"ATTRIBUTE_NOT_DETECTED": @(FSDKE_ATTRIBUTE_NOT_DETECTED),
        @"INSUFFICIENT_TRACKER_MEMORY_LIMIT": @(FSDKE_INSUFFICIENT_TRACKER_MEMORY_LIMIT),
        @"UNKNOWN_ATTRIBUTE": @(FSDKE_UNKNOWN_ATTRIBUTE),
        @"UNSUPPORTED_FILE_VERSION": @(FSDKE_UNSUPPORTED_FILE_VERSION),
        @"SYNTAX_ERROR": @(FSDKE_SYNTAX_ERROR),
        @"PARAMETER_NOT_FOUND": @(FSDKE_PARAMETER_NOT_FOUND),
        @"INVALID_TEMPLATE": @(FSDKE_INVALID_TEMPLATE),
        @"UNSUPPORTED_TEMPLATE_VERSION": @(FSDKE_UNSUPPORTED_TEMPLATE_VERSION),
        @"CAMERA_INDEX_DOES_NOT_EXIST": @(FSDKE_CAMERA_INDEX_DOES_NOT_EXIST),
        @"PLATFORM_NOT_LICENSED": @(FSDKE_PLATFORM_NOT_LICENSED)
    };
}
+ (NSDictionary*)errorNameDictionary {

  return @{
    @"0": @"FSDKE_OK",
    @"-1": @"FSDKE_FAILED",
    @"-2": @"FSDKE_NOT_ACTIVATED",
    @"-3": @"FSDKE_OUT_OF_MEMORY",
    @"-4": @"FSDKE_INVALID_ARGUMENT",
    @"-5": @"FSDKE_IO_ERROR",
    @"-6": @"FSDKE_IMAGE_TOO_SMALL",
    @"-7": @"FSDKE_FACE_NOT_FOUND",
    @"-8": @"FSDKE_INSUFFICIENT_BUFFER_SIZE",
    @"-9": @"FSDKE_UNSUPPORTED_IMAGE_EXTENSION",
    @"-10": @"FSDKE_CANNOT_OPEN_FILE",
    @"-11": @"FSDKE_CANNOT_CREATE_FILE",
    @"-12": @"FSDKE_BAD_FILE_FORMAT",
    @"-13": @"FSDKE_FILE_NOT_FOUND",
    @"-14": @"FSDKE_CONNECTION_CLOSED",
    @"-15": @"FSDKE_CONNECTION_FAILED",
    @"-16": @"FSDKE_IP_INIT_FAILED",
    @"-17": @"FSDKE_NEED_SERVER_ACTIVATION",
    @"-18": @"FSDKE_ID_NOT_FOUND",
    @"-19": @"FSDKE_ATTRIBUTE_NOT_DETECTED",
    @"-20": @"FSDKE_INSUFFICIENT_TRACKER_MEMORY_LIMIT",
    @"-21": @"FSDKE_UNKNOWN_ATTRIBUTE",
    @"-22": @"FSDKE_UNSUPPORTED_FILE_VERSION",
    @"-23": @"FSDKE_SYNTAX_ERROR",
    @"-24": @"FSDKE_PARAMETER_NOT_FOUND",
    @"-25": @"FSDKE_INVALID_TEMPLATE",
    @"-26": @"FSDKE_UNSUPPORTED_TEMPLATE_VERSION",
    @"-27": @"FSDKE_CAMERA_INDEX_DOES_NOT_EXIST",
    @"-28": @"FSDKE_PLATFORM_NOT_LICENSED",
    @"-29": @"FSDKE_TENSORFLOW_NOT_INITIALIZED"
  };

}

+ (NSDictionary<NSString *, NSNumber *> *)imageModeDictionary {
    return @{
        @"IMAGE_GRAYSCALE_8BIT": @(FSDK_IMAGE_GRAYSCALE_8BIT),
        @"IMAGE_COLOR_24BIT": @(FSDK_IMAGE_COLOR_24BIT),
        @"IMAGE_COLOR_32BIT": @(FSDK_IMAGE_COLOR_32BIT)
    };
}

+ (NSDictionary<NSString *, NSNumber *> *)videoCompressionTypeDictionary {
    return @{
        @"MJPEG": @(FSDK_MJPEG)
    };
}



+ (NSDictionary<NSString *, NSNumber *> *)featureDictionary {
    return @{
        @"LEFT_EYE": @(FSDKP_LEFT_EYE),
        @"LEFT_EYE_INNER_CORNER": @(FSDKP_LEFT_EYE_INNER_CORNER),
        @"LEFT_EYE_OUTER_CORNER": @(FSDKP_LEFT_EYE_OUTER_CORNER),
        @"LEFT_EYE_LOWER_LINE1": @(FSDKP_LEFT_EYE_LOWER_LINE1),
        @"LEFT_EYE_LOWER_LINE2": @(FSDKP_LEFT_EYE_LOWER_LINE2),
        @"LEFT_EYE_LOWER_LINE3": @(FSDKP_LEFT_EYE_LOWER_LINE3),
        @"LEFT_EYE_UPPER_LINE1": @(FSDKP_LEFT_EYE_UPPER_LINE1),
        @"LEFT_EYE_UPPER_LINE2": @(FSDKP_LEFT_EYE_UPPER_LINE2),
        @"LEFT_EYE_UPPER_LINE3": @(FSDKP_LEFT_EYE_UPPER_LINE3),
        @"LEFT_EYE_LEFT_IRIS_CORNER": @(FSDKP_LEFT_EYE_LEFT_IRIS_CORNER),
        @"LEFT_EYE_RIGHT_IRIS_CORNER": @(FSDKP_LEFT_EYE_RIGHT_IRIS_CORNER),
        @"RIGHT_EYE_INNER_CORNER": @(FSDKP_RIGHT_EYE_INNER_CORNER),
        @"RIGHT_EYE_OUTER_CORNER": @(FSDKP_RIGHT_EYE_OUTER_CORNER),
        @"RIGHT_EYE_LOWER_LINE1": @(FSDKP_RIGHT_EYE_LOWER_LINE1),
        @"RIGHT_EYE_LOWER_LINE2": @(FSDKP_RIGHT_EYE_LOWER_LINE2),
        @"RIGHT_EYE_LOWER_LINE3": @(FSDKP_RIGHT_EYE_LOWER_LINE3),
        @"RIGHT_EYE_UPPER_LINE1": @(FSDKP_RIGHT_EYE_UPPER_LINE1),
        @"RIGHT_EYE_UPPER_LINE2": @(FSDKP_RIGHT_EYE_UPPER_LINE2),
        @"RIGHT_EYE_UPPER_LINE3": @(FSDKP_RIGHT_EYE_UPPER_LINE3),
        @"RIGHT_EYE_LEFT_IRIS_CORNER": @(FSDKP_RIGHT_EYE_LEFT_IRIS_CORNER),
        @"RIGHT_EYE_RIGHT_IRIS_CORNER": @(FSDKP_RIGHT_EYE_RIGHT_IRIS_CORNER),
        @"LEFT_EYEBROW_INNER_CORNER": @(FSDKP_LEFT_EYEBROW_INNER_CORNER),
        @"LEFT_EYEBROW_MIDDLE": @(FSDKP_LEFT_EYEBROW_MIDDLE),
        @"LEFT_EYEBROW_MIDDLE_LEFT": @(FSDKP_LEFT_EYEBROW_MIDDLE_LEFT),
        @"RIGHT_EYEBROW_INNER_CORNER": @(FSDKP_RIGHT_EYEBROW_INNER_CORNER),
        @"RIGHT_EYEBROW_MIDDLE": @(FSDKP_RIGHT_EYEBROW_MIDDLE),
        @"RIGHT_EYEBROW_MIDDLE_LEFT": @(FSDKP_RIGHT_EYEBROW_MIDDLE_LEFT),
        @"RIGHT_EYEBROW_MIDDLE_RIGHT": @(FSDKP_RIGHT_EYEBROW_MIDDLE_RIGHT),
        @"RIGHT_EYEBROW_OUTER_CORNER": @(FSDKP_RIGHT_EYEBROW_OUTER_CORNER),
        @"NOSE_TIP": @(FSDKP_NOSE_TIP),
        @"NOSE_BOTTOM": @(FSDKP_NOSE_BOTTOM),
        @"NOSE_BRIDGE": @(FSDKP_NOSE_BRIDGE),
        @"NOSE_LEFT_WING": @(FSDKP_NOSE_LEFT_WING),
        @"NOSE_LEFT_WING_OUTER": @(FSDKP_NOSE_LEFT_WING_OUTER),
        @"NOSE_LEFT_WING_LOWER": @(FSDKP_NOSE_LEFT_WING_LOWER),
        @"NOSE_RIGHT_WING": @(FSDKP_NOSE_RIGHT_WING),
        @"NOSE_RIGHT_WING_OUTER": @(FSDKP_NOSE_RIGHT_WING_OUTER),
        @"NOSE_RIGHT_WING_LOWER": @(FSDKP_NOSE_RIGHT_WING_LOWER),
        @"MOUTH_RIGHT_CORNER": @(FSDKP_MOUTH_RIGHT_CORNER),
        @"MOUTH_BOTTOM": @(FSDKP_MOUTH_BOTTOM),
        @"MOUTH_BOTTOM_INNER": @(FSDKP_MOUTH_BOTTOM_INNER),
        @"MOUTH_LEFT_TOP": @(FSDKP_MOUTH_LEFT_TOP),
        @"MOUTH_LEFT_TOP_INNER": @(FSDKP_MOUTH_LEFT_TOP_INNER),
        @"MOUTH_RIGHT_TOP": @(FSDKP_MOUTH_RIGHT_TOP),
        @"MOUTH_RIGHT_TOP_INNER": @(FSDKP_MOUTH_RIGHT_TOP_INNER),
        @"MOUTH_LEFT_BOTTOM": @(FSDKP_MOUTH_LEFT_BOTTOM),
        @"MOUTH_LEFT_BOTTOM_INNER": @(FSDKP_MOUTH_LEFT_BOTTOM_INNER),
        @"MOUTH_RIGHT_BOTTOM": @(FSDKP_MOUTH_RIGHT_BOTTOM),
        @"MOUTH_RIGHT_BOTTOM_INNER": @(FSDKP_MOUTH_RIGHT_BOTTOM_INNER),
        @"NASOLABIAL_FOLD_LEFT_UPPER": @(FSDKP_NASOLABIAL_FOLD_LEFT_UPPER),
        @"NASOLABIAL_FOLD_LEFT_LOWER": @(FSDKP_NASOLABIAL_FOLD_LEFT_LOWER),
        @"NASOLABIAL_FOLD_RIGHT_UPPER": @(FSDKP_NASOLABIAL_FOLD_RIGHT_UPPER),
        @"NASOLABIAL_FOLD_RIGHT_LOWER": @(FSDKP_NASOLABIAL_FOLD_RIGHT_LOWER),
        @"CHIN_BOTTOM": @(FSDKP_CHIN_BOTTOM),
        @"CHIN_LEFT": @(FSDKP_CHIN_LEFT),
        @"CHIN_RIGHT": @(FSDKP_CHIN_RIGHT),
        @"FACE_CONTOUR1": @(FSDKP_FACE_CONTOUR1),
        @"FACE_CONTOUR2": @(FSDKP_FACE_CONTOUR2),
        @"FACE_CONTOUR12": @(FSDKP_FACE_CONTOUR12),
        @"FACE_CONTOUR13": @(FSDKP_FACE_CONTOUR13),
        @"FACE_CONTOUR14": @(FSDKP_FACE_CONTOUR14),
        @"FACE_CONTOUR15": @(FSDKP_FACE_CONTOUR15),
        @"FACE_CONTOUR16": @(FSDKP_FACE_CONTOUR16),
        @"FACE_CONTOUR17": @(FSDKP_FACE_CONTOUR17)
    };
}


- (NSDictionary *)constantsToExport {
    return @{
        @"ERROR": [self errorDictionary],
        @"IMAGEMODE": [self.class imageModeDictionary],
        @"VIDEOCOMPRESSIONTYPE": [self.class videoCompressionTypeDictionary],
        @"FEATURE": [self.class featureDictionary]
    };
}


- (NSMutableDictionary *)facePostionToWritableMap:(TFacePosition)position {
    NSMutableDictionary *map = [NSMutableDictionary dictionary];
    map[@"xc"] = @(position.xc);
    map[@"yc"] = @(position.yc);
    map[@"w"] = @(position.w);
    map[@"angle"] = @(position.angle);
    return map;
}

- (TFacePosition)readableMapToFacePosition:(NSDictionary *)map {
    TFacePosition position;
    position.xc = [map[@"xc"] intValue];
    position.yc = [map[@"yc"] intValue];
    position.w = [map[@"w"] intValue];
    position.angle = [map[@"angle"] doubleValue];
    return position;
}


- (NSMutableDictionary *)pointToWritableMap:(TPoint)point {
    NSMutableDictionary *map = [NSMutableDictionary dictionary];
    map[@"x"] = @(point.x);
    map[@"y"] = @(point.y);
    return map;
}


- (TPoint)readableMapToPoint:(NSDictionary *)map {
    TPoint point;
    point.x = [map[@"x"] intValue];
    point.y = [map[@"y"] intValue];
    return point;
}


- (NSArray *)featuresToWritableArray:(FSDK_Features)features {
    NSMutableArray *result = [NSMutableArray array];
    for (int i = 0; i < 70; i++) {
        TPoint point = features[i];
        NSDictionary *pointMap = [self pointToWritableMap:point];
        [result addObject:pointMap];
    }
    return result;
}

- (NSData *)featuresToNSData:(FSDK_Features *)features {
    return [NSData dataWithBytes:features length:sizeof(FSDK_Features)];
}

- (FSDK_Features *)NSDataToFeatures:(NSData *)data {
    FSDK_Features *features = (FSDK_Features *)[data bytes];
    return features;
}

- (NSArray *)readableArrayToFeatures:(NSArray *)array {
    NSMutableArray *result = [NSMutableArray array];
    for (NSDictionary *featureMap in array) {
        TPoint feature = [self readableMapToPoint:featureMap];
        // Since FSDK_Features is an array, we can't directly add it to an NSArray.
        // So, we'll convert it to NSData and add that to the array.
        NSData *data = [NSData dataWithBytes:&feature length:sizeof(TPoint)];
        [result addObject:data];
    }
    return result;
}


- (FSDK_FaceTemplate)base64ToTemplate:(NSString *)base64 {
    FSDK_FaceTemplate faceTemplate;
    memset(&faceTemplate, 0, sizeof(FSDK_FaceTemplate));

    NSData *data = [[NSData alloc] initWithBase64EncodedString:base64 options:NSDataBase64DecodingIgnoreUnknownCharacters];
    const char *base64Decoded = [data bytes];
    NSUInteger templateSize = [data length];

    if (templateSize > sizeof(faceTemplate.ftemplate)) {
        NSLog(@"Error: Decoded data size is larger than the template size.");
        return faceTemplate;
    }

    // Copy the decoded data into the template struct
    memcpy(faceTemplate.ftemplate, base64Decoded, templateSize);

    return faceTemplate;
}


//---------------------Execution Functions

NSMutableDictionary *map;
char * names[MAX_FACES];


void rejectPromise(RCTPromiseRejectBlock reject, int errorCode) {
    
    NSString *errorCodeStr = [NSString stringWithFormat:@"%d", errorCode];
    NSDictionary *names = [LuxandFaceSDK errorNameDictionary];
    NSString *name = [names objectForKey:errorCodeStr];

    NSMutableDictionary* map = [NSMutableDictionary new];
    map[@"errorCode"] = @(errorCode);
    
    NSError *err = [[NSError new] initWithDomain:@"Luxand" code:errorCode userInfo:map];

  if (name) {
    reject(name, @"Error", err);
  } else {
    reject(@"Unknown", @"Unknown error", err);
  }

}


typedef int (^SDKFunction)(NSMutableDictionary* params);

RCT_EXPORT_METHOD(executeSDKFunction:(NSMutableDictionary *)params
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction function = params[@"function"];
  NSMutableDictionary* map = [NSMutableDictionary new];

  int status = function(map);

  if (status != FSDKE_OK) {
    rejectPromise(reject, status);
  } else {
    resolve(map);
  }
}


- (void)executeStringResultSDKFunction:(int (^)(char *result))func
                                name:(NSString *)name
                                maxSize:(int)maxSize
                                resolver:(RCTPromiseResolveBlock)resolve
                                rejecter:(RCTPromiseRejectBlock)reject {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
    char* result = (char*)malloc(maxSize);

    int status = func(result);

    NSString* string = [[NSString new] initWithUTF8String:result];

    free(result);
    
    if (status == FSDKE_OK) {
      map[name] = string;
    }
    
    return status;

  };

  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

- (void)executeLongResultSDKFunction:(int (^)(long *result))func
                            name:(NSString *)name
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
    
    long result;
    int status = func(&result);
    
    map[name] = @(result);
    
    
    return status;
    
  };

  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}
- (void)executeIntegerResultSDKFunction:(int (^)(int *result))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
  
    int result;
    int status = func(&result);
    
    if (status == FSDKE_OK) {
      map[name] = @(result); // Box in NSNumber
    }
    
    return status;

  };

  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Float result
- (void)executeFloatResultSDKFunction:(int (^)(float *result))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
  
    float result;
    int status = func(&result);
    
    if (status == FSDKE_OK) {
      map[name] = @(result); // Box in NSNumber
    }
    
    return status;

  };

  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}


// Create image
- (void)executeCreateImageSDKFunction:(int (^)(Image **image))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {
                                
  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
  
    Image *result = [[Image alloc] init];
    int status = func(&result);
    if (status == FSDKE_OK) {
      map[name] = @(result.himage);
    }
    
    return status;
    
  };
  
  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

- (void)executeCreateImageSDKFunction:(int (^)(Image **image))func
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeCreateImageSDKFunction:func
                           name:@"image"
                            resolver:resolve
                            rejecter:reject];

}

// Create tracker
- (void)executeCreateTrackerSDKFunction:(int (^)(HTracker *tracker))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {
                                
  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
  
      HTracker result = 0;
    int status = func(&result);

    if (status == FSDKE_OK) {
      map[name] = @(result);
    }
    
    return status;
    
  };
  
  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

- (void)executeCreateTrackerSDKFunction:(int (^)(HTracker *tracker))func
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeCreateTrackerSDKFunction:func
                            name:@"tracker"
                            resolver:resolve
                            rejecter:reject];

}

// Create camera
- (void)executeCreateCameraSDKFunction:(int (^)(Camera **camera))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {
                                
  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
  
    Camera *result = [[Camera alloc] init];
    int status = func(&result);

    if (status == FSDKE_OK) {
      map[name] = @(result.hcamera);
    }
    
    return status;
    
  };
  
  NSMutableDictionary *params = [NSMutableDictionary new];
  params[@"function"] = sdkFunc;

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

- (void)executeCreateCameraSDKFunction:(int (^)(Camera **camera))func
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeCreateCameraSDKFunction:func
                           name:@"camera"
                            resolver:resolve
                            rejecter:reject];

}

- (void)executeImageResultSDKFunction:(int (^)(Image *image))func
                             name:(NSString *)name
                              resolver:(RCTPromiseResolveBlock)resolve
                              rejecter:(RCTPromiseRejectBlock)reject {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
    
    Image *image = [[Image alloc] init];
        unsigned int  handle = image.himage;
        unsigned int* pointer = &handle;
        int errorCode = FSDK_CreateEmptyImage(pointer);
        image.himage = *pointer;
    
        if (errorCode == FSDKE_OK) {
          errorCode = func(image);
        }

        if (errorCode == FSDKE_OK) {
          map[name] = @(image.himage);
        }
    
        return errorCode;
    };
  
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}

- (void)executeImageResultSDKFunction:(int (^)(Image *image))func
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeImageResultSDKFunction:func
                           name:@"image"
                            resolver:resolve
                            rejecter:reject];

}


- (void)executeByteBufferResultSDKFunction:(int (^)(uint8_t *buffer))func
                                name:(NSString *)name
                                  size:(NSUInteger)size
                                   resolver:(RCTPromiseResolveBlock)resolve
                                   rejecter:(RCTPromiseRejectBlock)reject {
    SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
        uint8_t *buffer = malloc(size);
        
        int errorCode = func(buffer);
        
        if (errorCode == FSDKE_OK) {
            
            NSData *data = [NSData dataWithBytes:buffer length:size];
            
            // Use base64 encoding category from React Native
            NSString *base64String = [data base64EncodedStringWithOptions:0];
            
            map[name] = base64String;
            
        }
        
        free(buffer);
        return errorCode;
    };
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}



- (void)executeFacePositionResultSDKFunction:(int (^)(TFacePosition *facePosition))func
                                   name:(NSString *)name
                                    resolver:(RCTPromiseResolveBlock)resolve
                                    rejecter:(RCTPromiseRejectBlock)reject {

                                    
  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {

    TFacePosition facePosition;
    int errorCode = func(&facePosition);
    
    if (errorCode == FSDKE_OK) {
      NSMutableDictionary *WritableMap = [self facePostionToWritableMap:facePosition];
      map[name] = WritableMap;
    }
    
    return errorCode;

  };

    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}

- (void)executeFacePositionResultSDKFunction:(int (^)(TFacePosition *facePosition))func
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeFacePositionResultSDKFunction:func
                           name:@"facePosition"
                            resolver:resolve
                            rejecter:reject];

}



- (void)executeFacesResultSDKFunction:(int (^)(TFacePosition **faces))func
                                 name:(NSString *)name
                                  max:(NSInteger)max
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {

        TFacePosition *faceArray = malloc(max * sizeof(TFacePosition));


        int errorCode = func(&faceArray);

        if (errorCode == FSDKE_OK) {

            NSMutableArray *array = [NSMutableArray new];
            for (int i = 0; i < max; i++) {
                TFacePosition face = faceArray[i];
                [array addObject:[self facePostionToWritableMap:face]];
            }

            map[name] = array;

        }

        free(faceArray);

        return errorCode;
    };
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

- (void)executeFacesResultSDKFunction:(int (^)(TFacePosition **faces))func
                                  max:(NSInteger)max
                             resolver:(RCTPromiseResolveBlock)resolve
                             rejecter:(RCTPromiseRejectBlock)reject {

  [self executeFacesResultSDKFunction:func
                           name:@"faces"
                                  max:max
                            resolver:resolve
                            rejecter:reject];

}

// ExecuteFeaturesResultSDKFunction
- (void)executeFeaturesResultSDKFunction:(int (^)(FSDK_Features *features))func
                                    name:(NSString *)name
                               resolver:(RCTPromiseResolveBlock)resolve
                               rejecter:(RCTPromiseRejectBlock)reject {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {

        FSDK_Features features;
        int errorCode = func(&features);

        if (errorCode == FSDKE_OK) {

            NSArray *featuresArray = [self featuresToWritableArray:features];
            map[name] = featuresArray;

        }

        return errorCode;
    };

    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}

- (void)executeFeaturesResultSDKFunction:(int (^)(FSDK_Features *features))func
                               resolver:(RCTPromiseResolveBlock)resolve
                               rejecter:(RCTPromiseRejectBlock)reject {
    [self executeFeaturesResultSDKFunction:func name:@"features" resolver:resolve rejecter:reject];
}

// ExecuteFaceTemplateResultSDKFunction
- (void)executeFaceTemplateResultSDKFunction:(int (^)(FSDK_FaceTemplate *template))func
                                       name:(NSString *)name
                                  resolver:(RCTPromiseResolveBlock)resolve
                                  rejecter:(RCTPromiseRejectBlock)reject {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {

        FSDK_FaceTemplate template;

        int errorCode = func(&template);

        if (errorCode == FSDKE_OK) {

            NSData *templateData = [NSData dataWithBytes:template.ftemplate length:sizeof(template.ftemplate)];
            NSString *base64String = [templateData base64EncodedStringWithOptions:0];
            map[name] = base64String;

        }

        return errorCode;
    };

    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}


- (void)executeFaceTemplateResultSDKFunction:(int (^)(FSDK_FaceTemplate *result))func
                                   resolver:(RCTPromiseResolveBlock)resolve
                                   rejecter:(RCTPromiseRejectBlock)reject {
    [self executeFaceTemplateResultSDKFunction:func name:@"template" resolver:resolve rejecter:reject];
}





    //-------------------- public methods
RCT_EXPORT_METHOD(ActivateLibrary:(NSString *)licenseKey
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

   SDKFunction sdkFunc = ^int(NSDictionary *params) {
       
       const char *licenseUTF8 = [licenseKey UTF8String];
       return FSDK_ActivateLibrary(licenseUTF8);

     };
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;
     [self executeSDKFunction:params resolver:resolve rejecter:reject];

   }

RCT_EXPORT_METHOD(GrabFrame:(nonnull NSNumber *)camera
                  cameraPosition: (nonnull NSNumber *)cameraPosition
       resolver:(RCTPromiseResolveBlock)resolve
       rejecter:(RCTPromiseRejectBlock)reject) {


  if (camera.intValue < 0) {
      FaceSDKCameraView *cameraView = [FaceSDKCameraView sharedInstance];
      if (cameraView != nil) {
          if(!map){
              map = [NSMutableDictionary new];
          }
          NSString *positionString = (cameraPosition.integerValue == 1) ? @"back" : @"front";
          [cameraView updateCameraPosition:positionString];

          [cameraView requestFrame:map resolve:resolve reject:reject];
          return;
      }else{
          reject(@"FSDKE_CAMERA_INDEX_DOES_NOT_EXIST", @"Camera index does not exist", nil);
          return;
      }

  }

  [self executeCreateImageSDKFunction:^(Image **image) {

    Camera *cam = [[Camera alloc] initWithHandle:camera.intValue];
      unsigned int  handle = (*image).himage;
      unsigned int* pointer = &handle;

      int result = FSDK_GrabFrame(cam.hcamera, pointer);
      (*image).himage = *pointer;
      return result;
  } resolver:resolve rejecter:reject];

}



RCT_EXPORT_METHOD(GetLicenseInfo:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeStringResultSDKFunction:^(char* result) {
    return FSDK_GetLicenseInfo(result);
  } name:@"licenseInfo" maxSize: 1024 resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(SetNumThreads:(int)num
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *params) {
        
        return FSDK_SetNumThreads(num);
        
      };

    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;
     [self executeSDKFunction:params resolver:resolve rejecter:reject];
}


RCT_EXPORT_METHOD(GetNumThreads:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeIntegerResultSDKFunction:^(int *result) {
    return FSDK_GetNumThreads(result);
  } name:@"numThreads" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(Initialize:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction sdkFunc = ^int(NSDictionary *results) {
    return FSDK_Initialize("");
  };
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;
  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(Finalize:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction sdkFunc = ^int(NSDictionary *results) {
    return FSDK_Finalize();
  };
    NSMutableDictionary *params = [NSMutableDictionary new];
    params[@"function"] = sdkFunc;
  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Create empty image
RCT_EXPORT_METHOD(ExecuteCreateEmptyImage:(RCTPromiseResolveBlock)resolve
                      rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeCreateImageSDKFunction:^(Image **image) {
      unsigned int  handle = (*image).himage;
      unsigned int* pointer = &handle;
      int result = FSDK_CreateEmptyImage(pointer);
      (*image).himage = *pointer;
      return result;
  } resolver:resolve rejecter:reject];

}

// Free image
RCT_EXPORT_METHOD(FreeImage:(nonnull NSNumber *)image
         resolver:(RCTPromiseResolveBlock)resolve
         rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_FreeImage(img.himage);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Load image from file
RCT_EXPORT_METHOD(LoadImageFromFile:(NSString *)filename
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject ){
  
  [self executeCreateImageSDKFunction:^(Image **image) {
      unsigned int  handle = (*image).himage;
      unsigned int* pointer = &handle;
      int result = FSDK_LoadImageFromFile(pointer, [filename UTF8String]);
      (*image).himage = *pointer;
      return result;
  } resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(LoadImageFromJpegBuffer:(NSString *)base64
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject ){

  NSData *data = [[NSData alloc] initWithBase64EncodedString:base64 options:0];
  int templateSize = (int)[data length];
  uint8_t *buffer = (uint8_t *)data.bytes;
 
  [self executeCreateImageSDKFunction:^(Image **image) {
      unsigned int  handle = (*image).himage;
      unsigned int* pointer = &handle;
      int result = FSDK_LoadImageFromJpegBuffer(pointer, buffer, templateSize);
      (*image).himage = *pointer;
      return result;
  } resolver:resolve rejecter:reject];

}

// Load image from file with alpha
RCT_EXPORT_METHOD(LoadImageFromFileWithAlpha:(NSString *)filename
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject ){

  [self executeCreateImageSDKFunction:^(Image **image) {
      unsigned int  handle = (*image).himage;
      unsigned int* pointer = &handle;
      int result = FSDK_LoadImageFromFile(pointer, [filename UTF8String]);
      (*image).himage = *pointer;
      return result;
  } resolver:resolve rejecter:reject];
  
}

// Save image to file
RCT_EXPORT_METHOD(SaveImageToFile:(NSString *)filename
             withImage:(nonnull NSNumber *)image
             resolver:(RCTPromiseResolveBlock)resolve
             rejecter:(RCTPromiseRejectBlock)reject) {
               
  SDKFunction func = ^int(NSMutableDictionary *dict) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_SaveImageToFile(img.himage, [filename UTF8String]);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Set JPEG compression quality
RCT_EXPORT_METHOD(SetJpegCompressionQuality:(nonnull NSNumber *)quality
                        resolver:(RCTPromiseResolveBlock)resolve
                        rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_SetJpegCompressionQuality(quality.intValue);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Get image width
RCT_EXPORT_METHOD(GetImageWidth:(nonnull NSNumber *)image
           resolver:(RCTPromiseResolveBlock)resolve
           rejecter:(RCTPromiseRejectBlock)reject) {
           
  [self executeIntegerResultSDKFunction:^(int *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_GetImageWidth(img.himage, result);
  } name:@"width" resolver:resolve rejecter:reject];

}

// Get image height
RCT_EXPORT_METHOD(GetImageHeight:(nonnull NSNumber *)image
            resolver:(RCTPromiseResolveBlock)resolve
            rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeIntegerResultSDKFunction:^(int *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_GetImageHeight(img.himage, result);
  } name:@"height" resolver:resolve rejecter:reject];

}

// Detect single face
RCT_EXPORT_METHOD(DetectFace:(nonnull NSNumber *)image
         resolver:(RCTPromiseResolveBlock)resolve
         rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFacePositionResultSDKFunction:^(TFacePosition *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_DetectFace(img.himage, result);
  } name:@"facePosition" resolver:resolve rejecter:reject];

}

// Detect multiple faces
RCT_EXPORT_METHOD(DetectMultipleFaces:(nonnull NSNumber *)image
                max:(nonnull NSNumber *)max
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFacesResultSDKFunction:^(TFacePosition **faces) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
      int detectedCount;
      unsigned int imageInt = img.himage;
      int faceSize = sizeof(TFacePosition);
      int facesSize = (int) max.intValue * faceSize;

      return FSDK_DetectMultipleFaces(imageInt, &detectedCount, *faces, facesSize);
  } name:@"faces" max:max.intValue  resolver:resolve rejecter:reject];

}

// Set face detection parameters
RCT_EXPORT_METHOD(SetFaceDetectionParameters:(BOOL)handleArbitraryRotations
       determineFaceRotationAngle:(BOOL)determineFaceRotationAngle
              internalResizeWidth:(nonnull NSNumber *)resizeWidth
                        resolver:(RCTPromiseResolveBlock)resolve
                        rejecter:(RCTPromiseRejectBlock)reject ){

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_SetFaceDetectionParameters_uchar(handleArbitraryRotations, determineFaceRotationAngle, resizeWidth.intValue);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Set face detection threshold
RCT_EXPORT_METHOD(SetFaceDetectionThreshold:(nonnull NSNumber *)threshold
                        resolver:(RCTPromiseResolveBlock)resolve
                        rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_SetFaceDetectionThreshold(threshold.intValue);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Get detected face confidence
RCT_EXPORT_METHOD(GetDetectedFaceConfidence:(RCTPromiseResolveBlock)resolve
                        rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeIntegerResultSDKFunction:^(int *result) {
    return FSDK_GetDetectedFaceConfidence(result);
  } name:@"confidence" resolver:resolve rejecter:reject];

}

// Detect facial features
RCT_EXPORT_METHOD(DetectFacialFeatures:(nonnull NSNumber *)image
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
      unsigned int imageInt = img.himage;
    return FSDK_DetectFacialFeatures(imageInt, result);
  } name:@"features" resolver:resolve rejecter:reject];

}

// Detect facial features in region
RCT_EXPORT_METHOD(DetectFacialFeaturesInRegion:(nonnull NSNumber *)image
                         position:(NSDictionary *)position
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    TFacePosition pos = [self readableMapToFacePosition:position];
      unsigned int imageInt = img.himage;

      return FSDK_DetectFacialFeaturesInRegion(imageInt, &pos, result);
  } name:@"features" resolver:resolve rejecter:reject];

}
//
// Detect eyes
RCT_EXPORT_METHOD(DetectEyes:(nonnull NSNumber *)image
        resolver:(RCTPromiseResolveBlock)resolve
        rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_DetectEyes(img.himage, result);
  } name:@"features" resolver:resolve rejecter:reject];

}

// Detect eyes in region
RCT_EXPORT_METHOD(DetectEyesInRegion:(nonnull NSNumber *)image
                position:(NSDictionary *)position
                 resolver:(RCTPromiseResolveBlock)resolve
                 rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    TFacePosition pos = [self readableMapToFacePosition:position];
    return FSDK_DetectEyesInRegion(img.himage, &pos, result);
  } name:@"features" resolver:resolve rejecter:reject];

}

// Copy image
RCT_EXPORT_METHOD(CopyImage:(nonnull NSNumber *)image
        resolver:(RCTPromiseResolveBlock)resolve
        rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_CopyImage(img.himage, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Resize image
RCT_EXPORT_METHOD(ResizeImage:(nonnull NSNumber *)image
           ratio:(nonnull NSNumber *)ratio
          resolver:(RCTPromiseResolveBlock)resolve
          rejecter:(RCTPromiseRejectBlock)reject ){

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_ResizeImage(img.himage, ratio.doubleValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Rotate image 90 degrees
RCT_EXPORT_METHOD(RotateImage90:(nonnull NSNumber *)image
          multiplier:(nonnull NSNumber *)multiplier
           resolver:(RCTPromiseResolveBlock)resolve
           rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_RotateImage90(img.himage, multiplier.intValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Rotate image
RCT_EXPORT_METHOD(RotateImage:(nonnull NSNumber *)image
            angle:(nonnull NSNumber *)angle
         resolver:(RCTPromiseResolveBlock)resolve
         rejecter:(RCTPromiseRejectBlock)reject ){

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_RotateImage(img.himage, angle.doubleValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Rotate image around center
RCT_EXPORT_METHOD(RotateImageCenter:(nonnull NSNumber *)image
                   angle:(nonnull NSNumber *)angle
                       x:(nonnull NSNumber *)x
                       y:(nonnull NSNumber *)y
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_RotateImageCenter(img.himage, angle.doubleValue, x.doubleValue, y.doubleValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Copy image rectangle
RCT_EXPORT_METHOD(CopyRect:(nonnull NSNumber *)image
            x1:(nonnull NSNumber *)x1
            y1:(nonnull NSNumber *)y1
            x2:(nonnull NSNumber *)x2
            y2:(nonnull NSNumber *)y2
       resolver:(RCTPromiseResolveBlock)resolve
       rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_CopyRect(img.himage, x1.intValue, y1.intValue, x2.intValue, y2.intValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Copy image rectangle with border replication
RCT_EXPORT_METHOD(CopyRectReplicateBorder:(nonnull NSNumber *)image
                           x1:(nonnull NSNumber *)x1
                           y1:(nonnull NSNumber *)y1
                           x2:(nonnull NSNumber *)x2
                           y2:(nonnull NSNumber *)y2
                      resolver:(RCTPromiseResolveBlock)resolve
                      rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeImageResultSDKFunction:^(Image *result) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_CopyRectReplicateBorder(img.himage, x1.intValue, y1.intValue, x2.intValue, y2.intValue, result.himage);
  } name:@"image" resolver:resolve rejecter:reject];

}

// Mirror image
RCT_EXPORT_METHOD(MirrorImage:(nonnull NSNumber *)image
         vertical:(BOOL)vertical
         resolver:(RCTPromiseResolveBlock)resolve
         rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    Image *img = [[Image alloc] initWithHandle:image.intValue];
    return FSDK_MirrorImage_uchar(img.himage, vertical);
  };

  NSMutableDictionary *params = [@{@"function": func} mutableCopy];

  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(ExtractFaceImage:(NSInteger)image
                  features:(NSArray *)featuresArray
                  width:(NSInteger)width
                  height:(NSInteger)height
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {
        Image *resultImage = [[Image alloc] init];
        TPoint features[FSDK_FACIAL_FEATURE_COUNT] = {0};
        FSDK_Features resultFeatures;
        unsigned int  handle = resultImage.himage;
        unsigned int* pointer = &handle;

        for (int i = 0; i < featuresArray.count && i < FSDK_FACIAL_FEATURE_COUNT; i++) {
            NSValue *value = featuresArray[i];
            TPoint feature;
            [value getValue:&feature];
            features[i] = feature;
        }

        int errorCode = FSDK_ExtractFaceImage((int)image, &features, (int)width, (int)height, pointer, &resultFeatures );
        resultImage.himage = *pointer;

        if (errorCode == FSDKE_OK) {
            map[@"image"] = @(resultImage.himage);
            map[@"features"] = [self featuresToWritableArray:features];
        }

        return errorCode;
    };

    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}
RCT_EXPORT_METHOD(GetFaceTemplate:(nonnull NSNumber *)image
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFaceTemplateResultSDKFunction:^(FSDK_FaceTemplate *template) {

    return FSDK_GetFaceTemplate(image.intValue, template);

  } name:@"template" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetFaceTemplateInRegion:(nonnull NSNumber *)image
                                 position:(NSDictionary *)position
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {

  TFacePosition facePos = [self readableMapToFacePosition:position];

  [self executeFaceTemplateResultSDKFunction:^(FSDK_FaceTemplate *template) {
    return FSDK_GetFaceTemplateInRegion(image.intValue, &facePos, template);
  } resolver:resolve rejecter:reject];

}
RCT_EXPORT_METHOD(GetFaceTemplateUsingFeatures:(nonnull NSNumber *)image
                  features:(NSArray *)features
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {
    
    NSArray *featuresDataArray = [self readableArrayToFeatures:features];

    FSDK_Features *sdkFeatures = (FSDK_Features *)malloc(70 * sizeof(FSDK_Features));
        for (int i = 0; i < featuresDataArray.count; i++) {
            NSData *data = featuresDataArray[i];
            [data getBytes:&sdkFeatures[i] length:sizeof(FSDK_Features)];
        }
    
  [self executeFaceTemplateResultSDKFunction:^(FSDK_FaceTemplate *template) {
    return FSDK_GetFaceTemplateUsingFeatures(image.intValue, sdkFeatures, template);
  } name:@"template" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetFaceTemplateUsingEyes:(nonnull NSNumber *)image
                  eyes:(NSArray *)eyes
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

    NSArray *featuresDataArray = [self readableArrayToFeatures:eyes];

    FSDK_Features *sdkEyes = (FSDK_Features *)malloc(70 * sizeof(FSDK_Features));
        for (int i = 0; i < featuresDataArray.count; i++) {
            NSData *data = featuresDataArray[i];
            [data getBytes:&sdkEyes[i] length:sizeof(FSDK_Features)];
        }
  [self executeFaceTemplateResultSDKFunction:^(FSDK_FaceTemplate *template) {
    return FSDK_GetFaceTemplateUsingEyes(image.intValue, sdkEyes, template);
  } name:@"template" resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(MatchFaces:(NSString *)base1
                  base2:(NSString *)base2
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  FSDK_FaceTemplate template1 = [self base64ToTemplate:base1];
  FSDK_FaceTemplate template2 = [self base64ToTemplate:base2];

  [self executeFloatResultSDKFunction:^(float *result) {
    return FSDK_MatchFaces(&template1, &template2, result);
  } name:@"similarity" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetMatchingThresholdAtFAR:(double)value
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFloatResultSDKFunction:^(float *result) {
    return FSDK_GetMatchingThresholdAtFAR(value, result);
  } name:@"threshold" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetMatchingThresholdAtFRR:(double)value
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFloatResultSDKFunction:^(float *result) {
    return FSDK_GetMatchingThresholdAtFRR(value, result);
  } name:@"threshold" resolver:resolve rejecter:reject];

}


// Create tracker
RCT_EXPORT_METHOD(CreateTracker:(RCTPromiseResolveBlock)resolve
             rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeCreateTrackerSDKFunction:^int(HTracker *tracker) {
      
      return FSDK_CreateTracker(tracker);
  } resolver:resolve rejecter:reject];

}
RCT_EXPORT_METHOD(FreeTracker:(nonnull NSNumber *)tracker
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
    return FSDK_FreeTracker(tracker.intValue);
  };
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];

    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(ClearTracker:(nonnull NSNumber *)tracker
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {
    
    
    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
      return FSDK_ClearTracker(tracker.intValue);
    };
      NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];

      [self executeSDKFunction:params resolver:resolve rejecter:reject];
}


RCT_EXPORT_METHOD(SetTrackerParameter:(nonnull NSNumber *)tracker
                  name:(NSString *)name
                  value:(NSString *)value
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
    
    const char *nameUTF8 = [name UTF8String];
    const char *valueUTF8 = [value UTF8String];
    
    return FSDK_SetTrackerParameter(tracker.intValue, nameUTF8, valueUTF8);

  };
    
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];

    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}
RCT_EXPORT_METHOD(SetTrackerMultipleParameters:(nonnull NSNumber *)tracker
                  params:(NSString *)params
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {
    const char *paramsUTF8 = [params UTF8String];



  [self executeIntegerResultSDKFunction:^(int *result) {
    return FSDK_SetTrackerMultipleParameters(tracker.intValue, paramsUTF8, result);
  } name:@"errorPosition" resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(GetTrackerParameter:(nonnull NSNumber *)tracker
                  name:(NSString *)name
                  maxSize:(nonnull NSNumber *)maxSize
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeStringResultSDKFunction:^(char* result) {
    return FSDK_GetTrackerParameter(tracker.intValue, [name UTF8String], result, maxSize.intValue);
  } name:@"value" maxSize: maxSize.intValue resolver:resolve rejecter:reject];
}

RCT_EXPORT_METHOD(FeedFrame:(nonnull NSNumber *)tracker
                  index:(nonnull NSNumber *)index
                  image:(nonnull NSNumber *)image
                  maxFaces:(nonnull NSNumber *)maxFaces
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  SDKFunction sdkFunc = ^int(NSMutableDictionary *map) {

    long long count;
    long long ids[maxFaces.intValue];
    long long maxFacesValue = [maxFaces longLongValue];
    long long maxSize = (long long) maxFacesValue * 8;
    

      int errorCode = FSDK_FeedFrame(tracker.intValue, index.intValue, image.intValue, &count, ids, maxSize);

    if (errorCode == FSDKE_OK) {

      NSMutableArray *result = [NSMutableArray new];
      for (int i = 0; i < count; i++) {
        [result addObject:@(ids[i])];
      }
      map[@"ids"] = result;

    }

    return errorCode;

  };

    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];

    [self executeSDKFunction:params resolver:resolve rejecter:reject];
}

RCT_EXPORT_METHOD(GetTrackerEyes:(nonnull NSNumber *)tracker
                  index:(nonnull NSNumber *)index
                  id:(nonnull NSNumber *)faceId
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *features) {

    return FSDK_GetTrackerEyes(tracker.intValue, index.intValue, faceId.intValue, features);

  } name:@"features" resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(GetTrackerFacialFeatures:(nonnull NSNumber *)tracker
                                    index:(nonnull NSNumber *)index
                                     id:(nonnull NSNumber *)faceId
                                   resolver:(RCTPromiseResolveBlock)resolve
                                   rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeFeaturesResultSDKFunction:^(FSDK_Features *features) {
    
    return FSDK_GetTrackerFacialFeatures(tracker.intValue, index.intValue, faceId.intValue, features);

  } name:@"facialFeatures" resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(GetTrackerFacePosition:(nonnull NSNumber *)tracker
                                  index:(nonnull NSNumber *)index
                                   id:(nonnull NSNumber *)faceId
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {
                                 
  [self executeFacePositionResultSDKFunction:^(TFacePosition *position) {
  
    return FSDK_GetTrackerFacePosition(tracker.intValue, index.intValue, faceId.intValue, position);

  } resolver:resolve rejecter:reject];
  
}

RCT_EXPORT_METHOD(LockID:(nonnull NSNumber *)tracker
                id:(nonnull NSNumber *)faceId
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {
                
  SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
    return FSDK_LockID(tracker.intValue, faceId.intValue);
  };
  
  NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];

}



RCT_EXPORT_METHOD(UnlockID:(nonnull NSNumber *)tracker
                  id:(nonnull NSNumber *)faceId
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
      return FSDK_UnlockID(tracker.intValue, faceId.intValue);
    };
    
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
    
    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}


RCT_EXPORT_METHOD(PurgeID:(nonnull NSNumber *)tracker
                id:(nonnull NSNumber *)faceId
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
      return FSDK_PurgeID(tracker.intValue, faceId.intValue);
    };
    
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
    
    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}
RCT_EXPORT_METHOD(SetName:(nonnull NSNumber *)tracker
                  id:(nonnull NSNumber *)faceId
                  name:(NSString *)name
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {
    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
        const char *nameUTF8 = [name UTF8String];

        
        return FSDK_SetName(tracker.intValue, faceId.intValue, nameUTF8);
    };


      NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
      
      [self executeSDKFunction:params resolver:resolve rejecter:reject];


}


RCT_EXPORT_METHOD(GetName:(nonnull NSNumber *)tracker
                  id:(nonnull NSNumber *)faceId
                  maxSize:(nonnull NSNumber *)maxSize
                resolver:(RCTPromiseResolveBlock)resolve
                rejecter:(RCTPromiseRejectBlock)reject) {
    long long maxSizeValue = maxSize.longLongValue;
    char *name = malloc(sizeof(char) * (maxSizeValue + 1));
   
        int status = FSDK_GetName(tracker.intValue, faceId.intValue, name, maxSize.intValue);
    if (status == FSDKE_OK) {
        NSMutableDictionary *dict = [[NSMutableDictionary alloc] init];
        NSString *objcResult = [[NSString stringWithUTF8String:name]copy];
        dict[@"names"] = objcResult;
        resolve(dict);
    } else {
        rejectPromise(reject, status);
    }
    free(name);
   
}


RCT_EXPORT_METHOD(GetAllNames:(nonnull NSNumber *)trackerId
                     id:(nonnull NSNumber *)faceId
                   maxSize:(nonnull NSNumber *)maxSize
                 resolver:(RCTPromiseResolveBlock)resolve
                 rejecter:(RCTPromiseRejectBlock)reject) {
    
    long long maxSizeValue = maxSize.longLongValue;
    char *names = malloc(sizeof(char) * (maxSizeValue + 1));
    int status = FSDK_GetAllNames(trackerId.intValue, faceId.intValue, names, maxSizeValue);
    
    if (status == FSDKE_OK) {
        NSMutableDictionary *dict = [[NSMutableDictionary alloc] init];
        NSString *objcResult = [[NSString stringWithUTF8String:names]copy];
        dict[@"names"] = objcResult;
        resolve(dict);
    } else {
        rejectPromise(reject, status);
    }
    free(names);
}



RCT_EXPORT_METHOD(GetIDReassignment:(nonnull NSNumber *)tracker
                            id:(nonnull NSNumber *)faceId
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeLongResultSDKFunction:^(long *result) {
  
    return FSDK_GetIDReassignment(tracker.intValue, faceId.intValue, (long long * )result);

  } name:@"reassignedId" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetSimilarIDCount:(nonnull NSNumber *)tracker
                            id:(nonnull NSNumber *)faceId
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeLongResultSDKFunction:^(long *result) {

    return FSDK_GetSimilarIDCount(tracker.intValue, faceId.intValue, (long long *)result);
    
  } name:@"count" resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(GetSimilarIDList:(nonnull NSNumber *)tracker
                          id:(nonnull NSNumber *)faceId
                        count:(nonnull NSNumber *)count
                       resolver:(RCTPromiseResolveBlock)resolve
                       rejecter:(RCTPromiseRejectBlock)reject) {
                           
    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
    long *ids = malloc(count.intValue * sizeof(long));
        long long maxSize = (long long) count * 8;

    
    int errorCode = FSDK_GetSimilarIDList(tracker.intValue, faceId.intValue, (long long*) ids, maxSize);
    
    if (errorCode == FSDKE_OK) {
    
      NSMutableArray *result = [NSMutableArray new];
      for (int i = 0; i < count.intValue; i++) {
        [result addObject:@(ids[i])];
      }
      map[@"ids"] = result;
      
    }
    
    free(ids);
    return errorCode;
  
    };
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
    
    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

RCT_EXPORT_METHOD(SaveTrackerMemoryToFile:(nonnull NSNumber *)tracker
                                filename:(NSString *)filename
                                resolver:(RCTPromiseResolveBlock)resolve
                                rejecter:(RCTPromiseRejectBlock)reject) {

    SDKFunction sdkFunc = ^int(NSMutableDictionary *dict) {
        const char *filenameUTF8 = [filename UTF8String];


    return FSDK_SaveTrackerMemoryToFile(tracker.intValue, filenameUTF8);

  };
    
    NSMutableDictionary *params = [@{@"function": sdkFunc} mutableCopy];
    
    [self executeSDKFunction:params resolver:resolve rejecter:reject];

}

// Load tracker from file
RCT_EXPORT_METHOD(LoadTrackerMemoryFromFile:(NSString *)filename
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {

  [self executeCreateTrackerSDKFunction:^(HTracker *tracker) {
      const char *filenameUTF8 = [filename UTF8String];
    return FSDK_LoadTrackerMemoryFromFile( tracker, filenameUTF8);
  } resolver:resolve rejecter:reject];

}

// Get tracker memory buffer size
RCT_EXPORT_METHOD(GetTrackerMemoryBufferSize:(nonnull NSNumber *)tracker
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {
                                 
  [self executeLongResultSDKFunction:^(long *result) {
      
    return FSDK_GetTrackerMemoryBufferSize(tracker.intValue, (long long *) result);
  } name:@"bufferSize" resolver:resolve rejecter:reject];
  
}

// Save tracker to memory buffer
RCT_EXPORT_METHOD(SaveTrackerMemoryToBuffer:(nonnull NSNumber *)tracker
                              bufferSize:(nonnull NSNumber *)bufferSize
                                resolver:(RCTPromiseResolveBlock)resolve
                                rejecter:(RCTPromiseRejectBlock)reject) {
                                
  [self executeByteBufferResultSDKFunction:^(uint8_t *buffer) {
    return FSDK_SaveTrackerMemoryToBuffer(tracker.intValue, buffer, (long long) bufferSize);
  } name:@"buffer" size:bufferSize.unsignedIntegerValue resolver:resolve rejecter:reject];
  
}

// Load tracker from memory buffer
RCT_EXPORT_METHOD(LoadTrackerMemoryFromBuffer:(NSString *)base64
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {
                                 
  NSData *data = [[NSData alloc] initWithBase64EncodedString:base64 options:0];
  uint8_t *buffer = (uint8_t *)data.bytes;
  
  [self executeCreateTrackerSDKFunction:^(HTracker *tracker) {

    return FSDK_LoadTrackerMemoryFromBuffer(tracker, buffer);
  } resolver:resolve rejecter:reject];
  
}

// Get tracker facial attribute
RCT_EXPORT_METHOD(GetTrackerFacialAttribute:(nonnull NSNumber *)tracker
                                   index:(nonnull NSNumber *)index
                                       id:(nonnull NSNumber *)faceId
                                     name:(NSString *)name
                                  maxSize:(nonnull NSNumber *)maxSize
                                 resolver:(RCTPromiseResolveBlock)resolve
                                 rejecter:(RCTPromiseRejectBlock)reject) {
    const char *nameUTF8 = [name UTF8String];

  [self executeStringResultSDKFunction:^(char* result) {
    return FSDK_GetTrackerFacialAttribute(tracker.intValue, index.intValue, faceId.intValue, nameUTF8, result, maxSize.intValue);
  } name:@"values" maxSize:maxSize.intValue resolver:resolve rejecter:reject];
  
}

// Detect facial attribute from features
RCT_EXPORT_METHOD(DetectFacialAttributeUsingFeatures:(nonnull NSNumber *)image
                                          features:(NSArray *)features
                                               name:(NSString *)name
                                           maxSize:(nonnull NSNumber *)maxSize
                                          resolver:(RCTPromiseResolveBlock)resolve
                                          rejecter:(RCTPromiseRejectBlock)reject) {
                                          
  [self executeStringResultSDKFunction:^(char* result) {
    
      NSArray *featuresDataArray = [self readableArrayToFeatures:features];
      const char *nameUTF8 = [name UTF8String];


      FSDK_Features *sdkFeatures = (FSDK_Features *)malloc(70 * sizeof(FSDK_Features));
          for (int i = 0; i < featuresDataArray.count; i++) {
              NSData *data = featuresDataArray[i];
              [data getBytes:&sdkFeatures[i] length:sizeof(FSDK_Features)];
          }

    return FSDK_DetectFacialAttributeUsingFeatures(image.intValue, sdkFeatures, nameUTF8, result, maxSize.intValue);
    
  } name:@"values" maxSize:maxSize.intValue resolver:resolve rejecter:reject];
  
}

// Get value confidence
RCT_EXPORT_METHOD(GetValueConfidence:(NSString *)attributeValues
                           forValue:(NSString *)value
                         resolver:(RCTPromiseResolveBlock)resolve
                         rejecter:(RCTPromiseRejectBlock)reject) {
    const char *valuesUTF8 = [attributeValues UTF8String];
    const char *valueUTF8 = [value UTF8String];

  [self executeFloatResultSDKFunction:^(float *result) {
      return FSDK_GetValueConfidence(valuesUTF8, valueUTF8, result);
  } name:@"confidence" resolver:resolve rejecter:reject];
  
}

// Set HTTP proxy
RCT_EXPORT_METHOD(SetHTTPProxy:(NSString *)address
                        port:(nonnull NSNumber *)port
                    username:(NSString *)username
                    password:(NSString *)password
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject) {
    const char *addressUTF8 = [address UTF8String];
    const char *usernameUTF8 = [username UTF8String];
    const char *passwordUTF8 = [password UTF8String];

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_SetHTTPProxy(addressUTF8, port.shortValue, usernameUTF8, passwordUTF8);
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
  
}

// Open IP video camera
RCT_EXPORT_METHOD(OpenIPVideoCamera:(nonnull NSNumber *)compression
                                url:(NSString *)url
                            username:(NSString *)username
                            password:(NSString *)password
                            timeout:(nonnull NSNumber *)timeout
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {
    
    const char *urlUTF8 = [url UTF8String];
    const char *usernameUTF8 = [username UTF8String];
    const char *passwordUTF8 = [password UTF8String];
                          
  [self executeCreateCameraSDKFunction:^(Camera **camera) {
    
    VideoCompressionType *type = [[VideoCompressionType alloc] initWithType:compression.intValue];
      unsigned int  hcameraInt = (*camera).hcamera;
      unsigned int * pointer = &hcameraInt;
    
      int result = FSDK_OpenIPVideoCamera(type.type, urlUTF8, usernameUTF8, passwordUTF8, timeout.intValue, (int*)pointer);
      (*camera).hcamera = pointer;
      return result;
    
  } resolver:resolve rejecter:reject];
  
}

// Close video camera
RCT_EXPORT_METHOD(CloseVideoCamera:(nonnull NSNumber *)camera
                          resolver:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {
                          
  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_CloseVideoCamera(camera.intValue);
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
  
}

// Initialize capturing
RCT_EXPORT_METHOD(InitializeCapturing:(RCTPromiseResolveBlock)resolve
                            rejecter:(RCTPromiseRejectBlock)reject) {
                            
  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_InitializeCapturing();
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
  
}

// Finalize capturing
RCT_EXPORT_METHOD(FinalizeCapturing:(RCTPromiseResolveBlock)resolve
                          rejecter:(RCTPromiseRejectBlock)reject) {
                          
  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_FinalizeCapturing();
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
  
}

// Set parameter
RCT_EXPORT_METHOD(SetParameter:(NSString *)name
                      withValue:(NSString *)value
                    resolver:(RCTPromiseResolveBlock)resolve
                    rejecter:(RCTPromiseRejectBlock)reject) {
    const char *valueUTF8 = [value UTF8String];
    const char *nameUTF8 = [name UTF8String];

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    return FSDK_SetParameter(nameUTF8, valueUTF8);
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
  
}

// Set parameters
RCT_EXPORT_METHOD(SetParameters:(NSString *)parameters
                      resolver:(RCTPromiseResolveBlock)resolve
                      rejecter:(RCTPromiseRejectBlock)reject) {
    const char *parametersUTF8 = [parameters UTF8String];

  [self executeIntegerResultSDKFunction:^(int *result) {
    return FSDK_SetParameters(parametersUTF8, result);
  } name:@"errorPosition" resolver:resolve rejecter:reject];
  
}

// Initialize IBeta plugin
RCT_EXPORT_METHOD(InitializeIBeta:(RCTPromiseResolveBlock)resolve
                         rejecter:(RCTPromiseRejectBlock)reject) {

  // Set dataDir - this is the cache directory
  NSString *dataDir = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
  NSString *dataPrefix = @"external:dataDir=";
  NSString *dataDirPath = [dataPrefix stringByAppendingPathComponent:dataDir];
  const char *dataDirUTF8 = [dataDirPath UTF8String];

  SDKFunction func = ^int(NSMutableDictionary *dict) {
    int errorCode = FSDK_SetParameter("LivenessModel", dataDirUTF8);
    if (errorCode != FSDKE_OK) {
      NSLog(@"Error setting LivenessModel parameter: %d", errorCode);
    }
    return errorCode;
  };
  
  NSMutableDictionary *params = [@{@"function": func} mutableCopy];
  [self executeSDKFunction:params resolver:resolve rejecter:reject];
}

@end
