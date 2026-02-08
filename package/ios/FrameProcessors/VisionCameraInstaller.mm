//
//  VisionCameraInstaller.mm
//  DoubleConversion
//
//  Created by Marc Rousavy on 20.04.24.
//

#import "VisionCameraInstaller.h"
#import "VisionCameraProxy.h"
#import <Foundation/Foundation.h>

#import <React/RCTBridge+Private.h>
#import <React/RCTBridge.h>

@implementation VisionCameraInstaller

+ (BOOL)installWithDelegate:(id<VisionCameraProxyDelegate>)delegate {
  RCTBridge* bridge = delegate.getBridge;
  if (!bridge) {
    return NO;
  }

  // We use the private property 'runtime' which is exposed by RCTBridge+Private.h
  // This avoids explicit casting to RCTCxxBridge.
  if (!bridge.runtime) {
    return NO;
  }

  jsi::Runtime& runtime = *(jsi::Runtime*)bridge.runtime;

  // global.VisionCameraProxy
  auto visionCameraProxy = std::make_shared<VisionCameraProxy>(runtime, bridge.jsCallInvoker, delegate);
  runtime.global().setProperty(runtime, "VisionCameraProxy", jsi::Object::createFromHostObject(runtime, visionCameraProxy));

  return YES;
}

@end
