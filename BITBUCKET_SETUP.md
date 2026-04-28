# Bitbucket Pipelines Setup for QA Builds

This document explains how to configure Bitbucket Pipelines for QA builds with Firebase App Distribution.

## Overview

- **Codemagic**: Handles production/release builds (main branch)
- **Bitbucket Pipelines**: Handles QA builds (qa branch) and publishes to Firebase App Distribution
- **Shorebird**: Enables over-the-air (OTA) updates for both platforms without app store approval
- **FVM**: Manages Flutter version (currently **3.41.4** as specified in `.fvmrc`)

### Flutter Version Management

This project uses **FVM (Flutter Version Management)** to ensure consistent Flutter versions across all environments:

- **Local development**: FVM reads from `.fvmrc` file
- **Bitbucket Pipelines**: FVM automatically installs Flutter 3.41.4 from `.fvmrc`
- **Codemagic**: Uses `flutter: fvm` in `codemagic.yaml`

**Current Flutter version**: `3.41.4` (defined in `.fvmrc`)

To update Flutter version:
1. Update `.fvmrc` file with new version
2. Run `fvm use <version>` locally
3. Commit `.fvmrc` changes
4. Both Bitbucket and Codemagic will use the new version automatically

## Required Bitbucket Repository Variables

Go to **Repository Settings → Pipelines → Repository variables** and add the following secured variables:

### Environment Files
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `ENV_DEV` | Base64-encoded Dev environment file | Run: `base64 -i packages/core/.dev.env` (macOS/Linux) or `base64 -w 0 packages/core/.dev.env` (Linux) |
| `ENV_QA` | Base64-encoded QA environment file | Run: `base64 -i packages/core/.qa.env` (macOS/Linux) or `base64 -w 0 packages/core/.qa.env` (Linux) |
| `ENV_PROD` | Base64-encoded Prod environment file | Run: `base64 -i packages/core/.prod.env` (macOS/Linux) or `base64 -w 0 packages/core/.prod.env` (Linux) |

### Firebase Configuration - Android
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `GOOGLE_SERVICE_DEV` | Android google-services.json for Dev | Copy content from `android/app/src/dev/google-services.json` |
| `GOOGLE_SERVICE_QA` | Android google-services.json for QA | Copy content from `android/app/src/qa/google-services.json` |
| `GOOGLE_SERVICE_PROD` | Android google-services.json for Prod | Copy content from `android/app/src/prod/google-services.json` |

### Firebase Configuration - iOS
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `GOOGLE_SERVICE_INFO_DEV` | iOS GoogleService-Info.plist for Dev | Copy content from `ios/Runner/Firebase/Dev/GoogleService-Info.plist` |
| `GOOGLE_SERVICE_INFO_QA` | iOS GoogleService-Info.plist for QA | Copy content from `ios/Runner/Firebase/QA/GoogleService-Info.plist` |
| `GOOGLE_SERVICE_INFO_PROD` | iOS GoogleService-Info.plist for Prod | Copy content from `ios/Runner/Firebase/Prod/GoogleService-Info.plist` |

### Firebase App Distribution
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `FIREBASE_SERVICE_ACCOUNT_QA` | Firebase service account JSON | See instructions below |
| `FIREBASE_APP_ID_ANDROID_QA` | Android app ID from Firebase | Firebase Console → Project Settings → Your Apps → Android App ID (format: `1:xxxxx:android:xxxxx`) |
| `FIREBASE_APP_ID_IOS_QA` | iOS app ID from Firebase | Firebase Console → Project Settings → Your Apps → iOS App ID (format: `1:xxxxx:ios:xxxxx`) |

#### How to get Firebase Service Account JSON:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project
3. Click the gear icon → **Project Settings**
4. Go to **Service Accounts** tab
5. Click **Generate New Private Key**
6. Download the JSON file
7. Copy the **entire JSON content** and add it as `FIREBASE_SERVICE_ACCOUNT_QA` variable in Bitbucket

**Example format:**
```json
{
  "type": "service_account",
  "project_id": "your-project-id",
  "private_key_id": "...",
  "private_key": "-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n",
  "client_email": "firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com",
  ...
}
```

### Android Signing
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `LOCAL_PROPERTIES` | Android local.properties content | Copy from `android/local.properties` |
| `KEY_PROPERTIES` | Android key.properties content | Copy from `android/key.properties` |
| `ANDROID_KEYSTORE` | Base64-encoded Android keystore file | Run: `base64 -w 0 android/app/upload-keystore.jks` (Linux) or `base64 -i android/app/upload-keystore.jks` (macOS) |

### iOS Signing (for self-hosted macOS runner)
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `PROVISIONING_PROFILE_DEV` | Base64-encoded Dev provisioning profile | Run: `base64 -w 0 dev-profile.mobileprovision` |
| `PROVISIONING_PROFILE_QA` | Base64-encoded QA provisioning profile | Run: `base64 -w 0 qa-profile.mobileprovision` |
| `PROVISIONING_PROFILE_PROD` | Base64-encoded Prod provisioning profile | Run: `base64 -w 0 prod-profile.mobileprovision` |
| `P12_DISTRIBUTION_CERTIFICATE` | Base64-encoded P12 distribution certificate | Run: `base64 -w 0 your-distribution-cert.p12` |
| `P12_PASSWORD` | Password for P12 certificate | Your certificate password |

**Note:** Each flavor (dev, qa, prod) requires its own provisioning profile with the correct bundle identifier:
- Dev: `com.yourapp.dev`
- QA: `com.yourapp.qa`
- Prod: `com.yourapp` (or your production bundle ID)

### Translation
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `TRANSLATION_CREDENTIALS` | Google Sheets API credentials | Copy from `packages/common/credentials.json` |

### Shorebird (for OTA updates)
| Variable Name | Description | How to Get |
|--------------|-------------|------------|
| `SHOREBIRD_TOKEN` | Shorebird CI token | Run: `shorebird login:ci` or get from Shorebird Console |

## Setup Steps

### 1. Enable Pipelines
1. Go to your Bitbucket repository
2. Navigate to **Repository Settings → Pipelines → Settings**
3. Enable Pipelines

### 2. Add Repository Variables
1. Go to **Repository Settings → Pipelines → Repository variables**
2. Add all variables listed above
3. Mark sensitive variables as **Secured** (they will be masked in logs)

### 3. Configure Firebase App Distribution

**Using Service Account (Recommended)**

Service account authentication is more secure and doesn't expire like CI tokens.

1. Generate service account JSON from Firebase Console (see instructions above)
2. Copy the entire JSON content as `FIREBASE_SERVICE_ACCOUNT_QA` variable
3. Get your app IDs from Firebase Console:
   - Android: `FIREBASE_APP_ID_ANDROID_QA`
   - iOS: `FIREBASE_APP_ID_IOS_QA`

**Benefits of Service Account:**
- ✅ More secure than CI tokens
- ✅ Never expires
- ✅ Consistent with Codemagic setup
- ✅ Better audit trail in Firebase Console

### 4. Android Build (Free Tier Compatible)
The Android build runs on Linux containers and works on Bitbucket's free tier.

**Triggers**: Automatically runs on push to `qa` branch

**Output**: 
- APK uploaded to Firebase App Distribution
- Android testers group notified

### 5. iOS Build (Uses Bitbucket's Managed macOS Runner)
The iOS build uses Bitbucket's managed macOS runners (included with paid plans).

**Configuration**: 
- Uses `runs-on: [macos]` to run on Bitbucket's macOS infrastructure
- No self-hosted runner setup required
- Xcode and iOS build tools pre-installed

**Triggers**: Automatically runs on push to `qa` branch (after Android build)

**Output**: 
- IPA uploaded to Firebase App Distribution
- iOS testers group notified

**Note**: If you're on the free tier, you can either:
1. Upgrade to a paid plan for managed macOS runners
2. Set up a self-hosted macOS runner (change `runs-on: [macos]` to `runs-on: [self.hosted, macos]`)

## Testing the Pipeline

1. Make a change and push to `qa` branch:
   ```bash
   git checkout qa
   git add .
   git commit -m "Test Bitbucket Pipeline"
   git push origin qa
   ```

2. Go to **Pipelines** in Bitbucket to watch the build

3. Check Firebase App Distribution for the uploaded build

## Build Artifacts

After successful builds, artifacts are available in Bitbucket:
- **Android**: `build/app/outputs/**/*.apk`
- **iOS**: `build/ios/ipa/*.ipa`
- **Symbols**: For crash reporting (obfuscated builds)

## Troubleshooting

### Build fails with "command not found: fvm"
- FVM installation failed. Check if `dart pub global activate fvm` succeeded.

### Firebase deployment fails
- Verify `FIREBASE_TOKEN` is valid (tokens expire)
- Check `FIREBASE_APP_ID_*` variables match your Firebase project

### Android signing fails
- Verify `LOCAL_PROPERTIES` and `KEY_PROPERTIES` are correct
- Ensure keystore file path in `key.properties` is correct

### iOS build not running
- iOS builds require macOS runner (not available on free tier)
- Consider using self-hosted runner or keeping iOS on Codemagic

## Cost Comparison

| Service | Free Tier | Cost for QA Builds |
|---------|-----------|-------------------|
| **Bitbucket (Android only)** | 50 min/month | ~5-10 min per build = 5-10 builds/month free |
| **Bitbucket (with macOS)** | Not available | Paid plan required |
| **Codemagic (current)** | 500 min/month | ~15-20 min per build = 25-33 builds/month free |

## Recommended Setup

**Option 1: Hybrid (Recommended)**
- Bitbucket: QA Android builds only
- Codemagic: QA iOS builds + All production builds
- Saves Codemagic minutes while keeping iOS builds simple

**Option 2: All Codemagic**
- Keep current setup if you have enough free minutes
- Simpler to maintain

**Option 3: Self-hosted Runner**
- Set up Mac mini as Bitbucket runner
- Unlimited free builds for both platforms
- Requires maintenance and setup

## Firebase App Distribution Groups

Ensure these groups exist in Firebase Console:
- **android**: Android testers
- **ios**: iOS testers

Add testers to groups in Firebase Console → App Distribution → Testers & Groups

## Next Steps

1. ✅ Add all required repository variables
2. ✅ Test Android build by pushing to `qa` branch
3. ⚠️ Decide on iOS build strategy (self-hosted vs keep on Codemagic)
4. ✅ Configure Firebase App Distribution tester groups
5. ✅ Update team documentation with new workflow
