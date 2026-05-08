import { useState, useEffect } from 'react';
import * as SecureStore from 'expo-secure-store';

const ONBOARDING_KEY = 'hasOnboarded';

/**
 * Custom Hook: useOnboarding
 * Pattern: Custom Hook
 * Extracts the SecureStore-based first-run detection logic
 * out of the Index screen, making the screen thin.
 */
export function useOnboarding() {
  const [isLoading, setIsLoading] = useState(true);
  const [hasOnboarded, setHasOnboarded] = useState<boolean>(false);

  useEffect(() => {
    async function check() {
      const stored = await SecureStore.getItemAsync(ONBOARDING_KEY);
      setHasOnboarded(stored === 'true');
      setIsLoading(false);
    }
    check();
  }, []);

  const completeOnboarding = async () => {
    await SecureStore.setItemAsync(ONBOARDING_KEY, 'true');
    setHasOnboarded(true);
  };

  const resetOnboarding = async () => {
    await SecureStore.deleteItemAsync(ONBOARDING_KEY);
    setHasOnboarded(false);
  };

  return { isLoading, hasOnboarded, completeOnboarding, resetOnboarding };
}
