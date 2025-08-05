#import "FaceSDKCameraView.h"
#import "LuxandFaceSDK.h"
#import "FaceSDK.h"

@interface FaceSDKCameraView () <AVCaptureVideoDataOutputSampleBufferDelegate>

@property (nonatomic, strong) AVCaptureSession *captureSession;
@property (nonatomic, strong) AVCaptureVideoPreviewLayer *previewLayer;
@property (nonatomic, strong) RCTPromiseResolveBlock resolve;
@property (nonatomic, strong) RCTPromiseRejectBlock reject;
@property (nonatomic, strong) NSMutableDictionary *sharedMap;
@property (nonatomic) AVCaptureDevicePosition cameraPosition;



@end

@implementation FaceSDKCameraView

static FaceSDKCameraView *Instance = nil;

+ (instancetype)sharedInstance {
    static FaceSDKCameraView *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[[self class] alloc] initOnMainThread];
    });
    return instance;
}

- (instancetype)initOnMainThread {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _captureSession = nil;
        _previewLayer = nil;
        _resolve = nil;
        _reject = nil;
    }
    [self startCameraSession];
    return self;
}

- (void)updateCameraPosition:(NSString *)cameraPosition {
    AVCaptureDevicePosition newCameraPosition = [self cameraPositionForCameraType:cameraPosition];
    if( newCameraPosition != _cameraPosition){
        [self stopCameraSession];
        _cameraPosition = [self cameraPositionForCameraType:cameraPosition];
        [self startCameraSession];
    }
}

- (AVCaptureDevicePosition)cameraPositionForCameraType:(NSString *)cameraType {
    if ([cameraType isEqualToString:@"front"]) {
        return AVCaptureDevicePositionFront;
    } else {
        return AVCaptureDevicePositionBack;
    }
}

- (void)setPreviewLayer:(AVCaptureVideoPreviewLayer *)previewLayer {
    if (_previewLayer) {
        [_previewLayer removeFromSuperlayer];
    }
    _previewLayer = previewLayer;
    [self.layer addSublayer:previewLayer];
}

- (AVCaptureDevice *)captureDeviceForPosition:(AVCaptureDevicePosition)position {
    AVCaptureDeviceDiscoverySession *discoverySession = [AVCaptureDeviceDiscoverySession discoverySessionWithDeviceTypes:@[AVCaptureDeviceTypeBuiltInWideAngleCamera] mediaType:AVMediaTypeVideo position:position];
    
    NSArray<AVCaptureDevice *> *devices = discoverySession.devices;
    AVCaptureDevice *captureDevice = devices.firstObject;
    
    return captureDevice;
}

- (void)updatePreviewLayer {
    if(self.previewLayer) {
        [self.previewLayer removeFromSuperlayer];
        self.previewLayer = nil;
    }
    self.previewLayer = [AVCaptureVideoPreviewLayer layerWithSession:self.captureSession];
    self.previewLayer.videoGravity = AVLayerVideoGravityResizeAspectFill;
    self.previewLayer.frame = self.bounds;
    [self.layer addSublayer:self.previewLayer];
}

- (void)startCameraSession {
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_HIGH, 0), ^{
            @synchronized (self) {
                if (self.captureSession == nil){
                    self.captureSession = [[AVCaptureSession alloc] init];
                } else {
                    for (AVCaptureInput *input in self.captureSession.inputs) {
                        [self.captureSession removeInput:input];
                    }
                    for (AVCaptureOutput *output in self.captureSession.outputs) {
                        [self.captureSession removeOutput:output];
                    }
                }
                [self.captureSession beginConfiguration];
                AVCaptureDevice *captureDevice = [self captureDeviceForPosition:self->_cameraPosition];
                
                NSError *error;
                AVCaptureDeviceInput *input = [AVCaptureDeviceInput deviceInputWithDevice:captureDevice error:&error];
                
                if (!input) {
                    NSLog(@"Error: %@", error);
                    return;
                }
                
                if ([self.captureSession canAddInput:input]) {
                    [self.captureSession addInput:input];
                }
                
                AVCaptureVideoDataOutput *videoOutput = [[AVCaptureVideoDataOutput alloc] init];
                NSDictionary *settings = @{(id)kCVPixelBufferPixelFormatTypeKey : @(kCVPixelFormatType_32BGRA)};
                [videoOutput setVideoSettings:settings];
                dispatch_queue_t videoOutputQueue = dispatch_queue_create("com.your.app.videoOutputQueue", NULL);
                [videoOutput setSampleBufferDelegate:self queue:videoOutputQueue];
                
                if ([self.captureSession canAddOutput:videoOutput]) {
                    [self.captureSession addOutput:videoOutput];
                }
                [self.captureSession commitConfiguration];
                [self.captureSession startRunning];
                
                dispatch_async(dispatch_get_main_queue(), ^{
                    [self updatePreviewLayer];
                });
            }
        });
}

- (void)stopCameraSession {
    for(AVCaptureInput *input in self.captureSession.inputs) {
        [self.captureSession removeInput:input];
    }
    
    for(AVCaptureOutput *output in self.captureSession.outputs) {
        [self.captureSession removeOutput:output];
    }
    [self.captureSession stopRunning];
    self.captureSession = nil;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.previewLayer.frame = self.bounds;
}

RCT_EXPORT_METHOD(requestFrame:(NSMutableDictionary *)map resolve:(RCTPromiseResolveBlock)resolve reject:(RCTPromiseRejectBlock)reject) {
    @synchronized (self) {
        if(!self.captureSession.isRunning){
            [self startCameraSession];
        }
                if (self.reject) {
                  reject(@"FSDKE_FRAME_REQUEST_IN_PROGRESS", @"Frame request is already in progress.", nil);
                    return;
                }
        self.resolve = resolve;
        self.reject = reject;
        self.sharedMap = map;
        
        
    }
}

#pragma mark - AVCaptureVideoDataOutputSampleBufferDelegate

- (void)captureOutput:(AVCaptureOutput *)output didOutputSampleBuffer:(CMSampleBufferRef)sampleBuffer fromConnection:(AVCaptureConnection *)connection {
    @synchronized (self) {
        if (!self.resolve) {
            // No frame request in progress, skip processing
            return;
        }
        
        UIImage *image = [self imageFromSampleBuffer:sampleBuffer];
        
        if (image) {
            NSData *imageData = UIImageJPEGRepresentation(image, 0.5);
            HImage imageHandle;

            int errorCode = FSDK_LoadImageFromJpegBuffer(&imageHandle, [imageData bytes], (int) [imageData length]);
                       if (errorCode == FSDKE_OK) {
                           self.sharedMap[@"image"] = @(imageHandle);
                           self.resolve(self.sharedMap); // Resolve the promise with the image handle
                       } else {
                           NSError *error = [NSError errorWithDomain:@"com.your.app.FaceSDKErrorDomain" code:errorCode userInfo:@{ NSLocalizedDescriptionKey : @"Failed to process image with FaceSDK" }];
                           self.reject(@"FSDKE_IMAGE_PROCESSING_ERROR", @"Failed to process image with FaceSDK.", error);
                       }
                   // Clear the resolve and reject blocks after processing
                   self.resolve = nil;
                   self.reject = nil;
               } else {
            NSError *error = [NSError errorWithDomain:@"com.your.app.FaceSDKErrorDomain" code:0 userInfo:@{ NSLocalizedDescriptionKey : @"Failed to process image from sample buffer" }];
            dispatch_async(dispatch_get_main_queue(), ^{
                self.reject(@"FSDKE_IMAGE_PROCESSING_ERROR", @"Failed to process image from sample buffer.", error);
                self.resolve = nil;
                self.reject = nil;
            });
        }
    }
}

- (UIImage *)imageFromSampleBuffer:(CMSampleBufferRef)sampleBuffer {
    CVImageBufferRef imageBuffer = CMSampleBufferGetImageBuffer(sampleBuffer);
    CVPixelBufferLockBaseAddress(imageBuffer, 0);
    
    size_t bytesPerRow = CVPixelBufferGetBytesPerRow(imageBuffer);
    size_t width = CVPixelBufferGetWidth(imageBuffer);
    size_t height = CVPixelBufferGetHeight(imageBuffer);
    void *baseAddress = CVPixelBufferGetBaseAddress(imageBuffer);
    
    CGColorSpaceRef colorSpace = CGColorSpaceCreateDeviceRGB();
    CGContextRef context = CGBitmapContextCreate(baseAddress, width, height, 8, bytesPerRow, colorSpace, kCGBitmapByteOrder32Little | kCGImageAlphaPremultipliedFirst);
    
    CGImageRef quartzImage = CGBitmapContextCreateImage(context);
    CVPixelBufferUnlockBaseAddress(imageBuffer, 0);
    CGContextRelease(context);
    CGColorSpaceRelease(colorSpace);
    
    UIImage *image = [UIImage imageWithCGImage:quartzImage scale:1.0 orientation:UIImageOrientationRight];
    CGImageRelease(quartzImage);
    
    return image;
}

@end
