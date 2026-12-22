// Runs inside the simulator for capture.py, which builds it once:
//   xcrun simctl spawn <udid> build/store/simtool lock
//   xcrun simctl spawn <udid> build/store/simtool wallpaper <png>
// lock: locks the screen, as the side button does (simctl has no button).
// wallpaper: writes the image as the legacy lock screen wallpaper; iOS
// makes a poster of it when it boots without a poster store, which
// capture.py's setup then arranges.
// Both are private SpringBoard calls: the simulator reads the
// entitlements they need from the binary's __TEXT,__entitlements section
// (simtool.entitlements), not from its signature.
#import <UIKit/UIKit.h>
#import <dlfcn.h>
#import <objc/message.h>

static int fail(NSString *message) {
  fprintf(stderr, "%s\n", message.UTF8String);
  return 1;
}

static int lock(void) {
  dlopen("/System/Library/PrivateFrameworks/SpringBoardServices.framework/SpringBoardServices", RTLD_NOW);
  id service = [[NSClassFromString(@"SBSLockScreenService") alloc] init];
  SEL lock = NSSelectorFromString(@"lockDeviceAnimated:withCompletion:");
  if (![service respondsToSelector:lock]) return fail(@"SBSLockScreenService cannot lock here");
  dispatch_semaphore_t done = dispatch_semaphore_create(0);
  void (^completion)(void) = ^{ dispatch_semaphore_signal(done); };
  ((void (*)(id, SEL, BOOL, id))objc_msgSend)(service, lock, NO, completion);
  long late = dispatch_semaphore_wait(done, dispatch_time(DISPATCH_TIME_NOW, 5 * NSEC_PER_SEC));
  // The service throws when released without it.
  ((void (*)(id, SEL))objc_msgSend)(service, NSSelectorFromString(@"invalidate"));
  return late ? fail(@"SpringBoard did not answer") : 0;
}

static int wallpaper(NSString *path) {
  dlopen("/System/Library/PrivateFrameworks/SpringBoardUIServices.framework/SpringBoardUIServices", RTLD_NOW);
  dlopen("/System/Library/PrivateFrameworks/SpringBoardFoundation.framework/SpringBoardFoundation", RTLD_NOW);
  int (*set)(NSDictionary *, NSDictionary *, int, int) = dlsym(RTLD_DEFAULT, "SBSUIWallpaperSetImages");
  UIImage *image = [UIImage imageWithContentsOfFile:path];
  id options = [[NSClassFromString(@"SBFWallpaperOptions") alloc] init];
  if (!set || !options) return fail(@"SBSUIWallpaperSetImages is not here");
  if (!image) return fail([@"no image at " stringByAppendingString:path]);
  // Location 1 is the lock screen, style 2 dark.
  int ok = set(@{@"light": image, @"dark": image}, @{@"light": options, @"dark": options}, 1, 2);
  return ok ? 0 : fail(@"SpringBoard refused the wallpaper");
}

int main(int argc, char **argv) {
  @autoreleasepool {
    if (argc == 2 && !strcmp(argv[1], "lock")) return lock();
    if (argc == 3 && !strcmp(argv[1], "wallpaper")) return wallpaper(@(argv[2]));
    return fail(@"usage: simtool lock | wallpaper <png>");
  }
}
