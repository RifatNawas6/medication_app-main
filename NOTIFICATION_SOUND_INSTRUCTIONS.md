# Notification Sound Setup Instructions

To enable custom notification sounds for medication reminders, follow these steps:

## For Android:

1. Create a notification sound file (e.g., notification.mp3) with these specifications:
   - Format: MP3 or OGG
   - Duration: 5-10 seconds
   - Bitrate: 128kbps or lower
   - Sample rate: 44.1kHz

2. Place the file in the following directory:
   ```
   android/app/src/main/res/raw/notification.mp3
   ```

3. If the `raw` directory doesn't exist, create it:
   ```
   mkdir android/app/src/main/res/raw
   ```

## For iOS:

iOS uses the system default notification sound. Custom sounds can be added but require additional setup in the Xcode project.

## Fallback Behavior:

If the custom sound file is not found, the system will automatically fall back to:
- Android: Default notification sound
- iOS: Default system sound

The alarm functionality will work correctly in both cases, with vibration and full-screen intent still active even without custom sounds.

## Testing:

Use the test buttons in the Medication Schedule screen (visible only in debug mode):
- Alarm icon: Tests instant notification
- Pill icon: Tests medication notification (10 seconds delay)