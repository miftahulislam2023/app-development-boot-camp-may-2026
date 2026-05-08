import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, SafeAreaView, Dimensions } from 'react-native';
import { Redirect, useRouter } from 'expo-router';
import { Ionicons } from '@expo/vector-icons';
import { Colors, Spacing, Typography, Radius } from '../constants/Theme';
import { StatusBar } from 'expo-status-bar';
import { useOnboarding } from '../hooks/useOnboarding';

const { width } = Dimensions.get('window');

/**
 * Screen: Onboarding / Entry (Container)
 * Pattern: Container + Custom Hook
 * All first-run detection logic lives in useOnboarding hook.
 * This screen only handles layout and user interaction.
 */
export default function Index() {
  const router = useRouter();
  const { isLoading, hasOnboarded, completeOnboarding } = useOnboarding();

  if (isLoading) return null;

  if (hasOnboarded) {
    return <Redirect href="/home" />;
  }

  const handleGetStarted = async () => {
    await completeOnboarding();
    router.replace('/home');
  };

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar style="light" />

      <View style={styles.backgroundCircle} />

      <View style={styles.content}>
        <View style={styles.imageContainer}>
          <View style={styles.logoCircle}>
            <Ionicons name="wallet-outline" size={80} color={Colors.white} />
          </View>
        </View>

        <View style={styles.textContainer}>
          <Text style={styles.title}>Master Your Money</Text>
          <Text style={styles.subtitle}>
            Effortlessly track your expenses and reach your savings goals with precision.
          </Text>
        </View>

        <View style={styles.featuresList}>
          {[
            'Smart Budget Tracking',
            'Detailed Spending Insights',
            'Secure Local Data',
          ].map(feature => (
            <View key={feature} style={styles.featureItem}>
              <Ionicons name="checkmark-circle" size={24} color={Colors.secondary} />
              <Text style={styles.featureText}>{feature}</Text>
            </View>
          ))}
        </View>

        <View style={styles.footer}>
          <TouchableOpacity style={styles.primaryButton} onPress={handleGetStarted}>
            <Text style={styles.buttonText}>Get Started</Text>
            <Ionicons name="arrow-forward" size={20} color={Colors.white} />
          </TouchableOpacity>
          <Text style={styles.footerNote}>Your data stays on your device. Always.</Text>
        </View>
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.primary },
  backgroundCircle: {
    position: 'absolute',
    top: -width * 0.2,
    right: -width * 0.2,
    width: width * 1.2,
    height: width * 1.2,
    borderRadius: width * 0.6,
    backgroundColor: Colors.secondary + '15',
  },
  content: { flex: 1, padding: Spacing.xl, justifyContent: 'space-between' },
  imageContainer: { alignItems: 'center', marginTop: Spacing.xl * 2 },
  logoCircle: {
    width: 160,
    height: 160,
    borderRadius: 80,
    backgroundColor: Colors.secondary,
    justifyContent: 'center',
    alignItems: 'center',
    elevation: 10,
    shadowColor: Colors.secondary,
    shadowOffset: { width: 0, height: 10 },
    shadowOpacity: 0.3,
    shadowRadius: 20,
  },
  textContainer: { alignItems: 'center' },
  title: {
    ...Typography.displayLarge,
    color: Colors.white,
    textAlign: 'center',
    marginBottom: Spacing.md,
  },
  subtitle: {
    ...Typography.bodyLarge,
    color: Colors.white + '80',
    textAlign: 'center',
    paddingHorizontal: Spacing.md,
  },
  featuresList: { gap: Spacing.md },
  featureItem: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm },
  featureText: { ...Typography.bodyMedium, color: Colors.white + 'B3', fontWeight: '500' as const },
  footer: { alignItems: 'center', gap: Spacing.md },
  primaryButton: {
    width: '100%',
    backgroundColor: Colors.secondary,
    flexDirection: 'row',
    height: 60,
    borderRadius: Radius.lg,
    justifyContent: 'center',
    alignItems: 'center',
    gap: Spacing.sm,
    elevation: 5,
    shadowColor: Colors.secondary,
    shadowOffset: { width: 0, height: 5 },
    shadowOpacity: 0.3,
    shadowRadius: 10,
  },
  buttonText: { ...Typography.bodyLarge, color: Colors.white, fontWeight: '700' as const },
  footerNote: { ...Typography.labelSmall, color: Colors.white + '40' },
});
