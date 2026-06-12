//
//  MKGTBXPTRemoteReminderPageModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2026/3/5.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPSReminderProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTBXPTRemoteReminderPageModel : NSObject<MKScannerBXPSReminderProtocol>

/// 是否支持蜂鸣器功能
@property (nonatomic, assign)BOOL supportBuzzer;

@end

NS_ASSUME_NONNULL_END
