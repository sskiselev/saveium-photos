import * as React from 'react';
import { Body, Container, Head, Hr, Html, Preview, Section, Tailwind, Text } from 'react-email';
// @ts-expect-error
import tailwindPresetEmail from 'tailwindcss-preset-email';
import { SaveiumFooter } from 'src/emails/components/saveium-footer.template.js';

interface ImmichLayoutProps {
  children: React.ReactNode;
  preview: string;
}

export const ImmichLayout = ({ children, preview }: ImmichLayoutProps) => (
  <Html>
    <Tailwind
      config={{
        presets: [tailwindPresetEmail],
        theme: {
          extend: {
            colors: {
              // Light Theme
              'immich-primary': '#2F74BB',
              'immich-bg': 'white',
              'immich-fg': 'black',
              'immich-gray': '#F6F6F4',
              'immich-footer': '#6A737D',
            },
            fontFamily: {
              sans: ['Overpass', 'sans-serif'],
              mono: ['Overpass Mono', 'monospace'],
            },
          },
        },
      }}
    >
      <Head />
      <Preview>{preview}</Preview>
      <Body className="bg-[#F4F4f4] my-auto mx-auto px-2 font-sans text-base text-gray-800">
        <Container className="my-[40px] mx-auto max-w-[465px]">
          <Section className="my-6 p-12 border border-immich-gray rounded-[50px] bg-gray-50">
            <Section className="flex justify-center mb-12">
              <Text className="text-center text-2xl font-bold text-immich-primary">Saveium Photos</Text>
            </Section>

            {children}
          </Section>

          <Hr className="my-2 text-immich-gray" />

          <SaveiumFooter />
        </Container>
      </Body>
    </Tailwind>
  </Html>
);

ImmichLayout.PreviewProps = {
  preview: 'This is the preview shown on some mail clients',
  children: <Text>Email body goes here.</Text>,
} as ImmichLayoutProps;

export default ImmichLayout;
