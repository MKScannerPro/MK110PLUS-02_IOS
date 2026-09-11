//
//  MKGTSyncDeviceController.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2025/3/7.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseViewController.h>

NS_ASSUME_NONNULL_BEGIN

@class MKGTDeviceModel;
@interface MKGTSyncDeviceController : MKBaseViewController

@property (nonatomic, strong)NSArray <MKGTDeviceModel *>*deviceList;

@end

NS_ASSUME_NONNULL_END
