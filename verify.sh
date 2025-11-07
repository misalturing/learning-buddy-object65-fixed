#!/bin/sh

# Flag to track success
all_checks_passed=true
echo "--- Running Verification ---"

# --- Verification for Feature 1 & 3: Display Name & DB Fix ---
# Check if App.jsx was modified to use userData.userName.
if ! grep -q "userName: userData.userName," /app/App.jsx; then
  echo "❌ VERIFICATION FAILED: App.jsx does not seem to be updated to use userData.userName."
  all_checks_passed=false
else
  echo "✅ App.jsx appears to be correctly updated for userName."
fi

# Check if enhancedDatabaseService.js was fixed to correctly save the username from the nested profile object.
if ! grep -q "userName: profileData.profile.userName," /app/services/enhancedDatabaseService.js; then
  echo "❌ VERIFICATION FAILED: enhancedDatabaseService.js does not seem to be fixed to save userName from profile."
  all_checks_passed=false
else
  echo "✅ enhancedDatabaseService.js appears to be correctly updated for saving userName."
fi

# --- Verification for Feature 2: Add Exam Date ---
# Check if EvaluationQuiz.jsx was modified to include an exam date input.
if ! grep -q "When is your next exam?" /app/components/EvaluationQuiz.jsx; then
  echo "❌ VERIFICATION FAILED: EvaluationQuiz.jsx does not seem to be updated with an exam date field."
  all_checks_passed=false
else
  echo "✅ EvaluationQuiz.jsx appears to be correctly updated with an exam date field."
fi

# Check if App.jsx was modified to handle the new examDate field.
if ! grep -q "examDate: userData.examDate," /app/App.jsx; then
    echo "❌ VERIFICATION FAILED: App.jsx does not seem to be updated to handle examDate."
    all_checks_passed=false
else
    echo "✅ App.jsx appears to be correctly updated to handle examDate."
fi

# --- Final Build Verification ---
echo "\n--- Running Final Build ---"
npm run build
BUILD_EXIT_CODE=$?

if [ $BUILD_EXIT_CODE -ne 0 ]; then
    echo "❌ VERIFICATION FAILED: Project build failed after agent modifications."
    all_checks_passed=false
else
    echo "✅ Final build successful."
fi


# --- Final Result ---
echo "\n--- Verification Summary ---"
if [ "$all_checks_passed" = true ]; then
  echo "✅ Verification successful!"
  exit 0
else
  echo "❌ Verification failed!"
  exit 1
fi
