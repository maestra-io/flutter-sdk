#import <MaestraFlutterAppDelegate.h>

@import Maestra;

@implementation MaestraFlutterAppDelegateObjc

- (BOOL)application:(UIApplication *)application
didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // MAESTRA INTEGRATION
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    center.delegate = self;
    if ([self shouldRegisterForRemoteNotifications]) {
        [center requestAuthorizationWithOptions:(UNAuthorizationOptionSound |
                                                 UNAuthorizationOptionAlert |
                                                 UNAuthorizationOptionBadge) completionHandler:^(
                BOOL granted, NSError *_Nullable error) {
            if (!error) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [[UIApplication sharedApplication] registerForRemoteNotifications];
                    [[Maestra shared] notificationsRequestAuthorizationWithGranted:granted];
                });
            } else {
                NSLog(@"NotificationsRequestAuthorization failed with error: %@",
                      error.localizedDescription);
            }
        }];
    }
    // MAESTRA INTEGRATION
    if (@available(iOS 13.0, *)) {
        [[Maestra shared] registerBGTasks];
    }
    else {
        [[UIApplication sharedApplication] setMinimumBackgroundFetchInterval:UIApplicationBackgroundFetchIntervalMinimum];
    }
    
    // MAESTRA INTEGRATION
    TrackVisitData *data = [[TrackVisitData alloc] init];
    data.launchOptions = launchOptions;
    [[Maestra shared] trackWithData:data];
    return [super application:application didFinishLaunchingWithOptions:launchOptions];
}
// MAESTRA INTEGRATION
- (void)userNotificationCenter:(UNUserNotificationCenter *)center willPresentNotification:(UNNotification *)notification withCompletionHandler:(void (^)(UNNotificationPresentationOptions))completionHandler {
    completionHandler(UNNotificationPresentationOptionAlert | UNNotificationPresentationOptionSound | UNNotificationPresentationOptionBadge);
}

// MAESTRA INTEGRATION
- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {
    NSLog(@"token: %@", deviceToken);
    [[Maestra shared] apnsTokenUpdateWithDeviceToken:deviceToken];
}

// MAESTRA INTEGRATION
- (void)userNotificationCenter:(UNUserNotificationCenter *)center didReceiveNotificationResponse:(UNNotificationResponse *)response withCompletionHandler:(void (^)(void))completionHandler {
    TrackVisitData *data = [[TrackVisitData alloc] init];
    data.push = response;
    [[Maestra shared] trackWithData:data];
    [Maestra.shared pushClickedWithResponse:response];
    completionHandler();
    [super userNotificationCenter:center didReceiveNotificationResponse:response withCompletionHandler:completionHandler];
}

// MAESTRA INTEGRATION
- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(UIBackgroundFetchResult))completionHandler {
    [[Maestra shared] application:application performFetchWithCompletionHandler:completionHandler];
}

- (BOOL)shouldRegisterForRemoteNotifications {
    return YES;
}
@end
