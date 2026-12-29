#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>

@interface RootViewController : UIViewController <CLLocationManagerDelegate>
{
    CLLocationManager *_manager;
    UILabel *_statusLabel;
    UILabel *_latLabel;
    UILabel *_lonLabel;
    UILabel *_altLabel;
    UIButton *_refreshButton;
}
@end
