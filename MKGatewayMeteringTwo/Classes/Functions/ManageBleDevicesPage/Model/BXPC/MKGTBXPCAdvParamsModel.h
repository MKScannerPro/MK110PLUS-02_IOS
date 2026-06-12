//
//  MKGTBXPCAdvParamsModel.h
//  MKGatewayMeteringTwo_Example
//
//  Created by aa on 2025/1/21.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerBXPDAdvParamsProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKGTBXPCAdvParamsModel : NSObject<MKScannerBXPDAdvParamsProtocol>

/// 是否是Tag
@property (nonatomic, assign)BOOL isTag;

@end

NS_ASSUME_NONNULL_END
